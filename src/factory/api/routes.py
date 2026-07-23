"""Rotas da API (Portais de Submissão e Consumo)."""

from __future__ import annotations

import json
import re
import uuid
import zipfile
from datetime import datetime, timezone
from pathlib import Path
from typing import Any

from fastapi import APIRouter, BackgroundTasks, Depends, File, Form, HTTPException, UploadFile
from fastapi.concurrency import run_in_threadpool
from fastapi.responses import HTMLResponse, JSONResponse, Response

from factory.api import runtime_config
from factory.api.deps import (
    Principal,
    current_user,
    require_api_key,
    require_project_owner,
    require_role,
)
from factory.config import get_settings
from factory.docs import generator as docs_generator
from factory.governance import rag_admin
from factory.governance.audit import AuditTrail
from factory.governance.finops import FinOps
from factory.governance.monitoring import Monitoring
from factory.ingest import (
    UnsafeArchiveError,
    classify_file,
    extract_text,
    safe_extract_zip,
)
from factory.intake import (
    BUSINESS_CASE_CRITERIA,
    NAVIGABILITY_CRITERIA,
    load_complements,
    recommend_complement,
    save_complement,
)
from factory.intake.business_case_advisor import (
    apply_advice_and_prepare_resubmit,
    build_business_case_advice,
)
from factory.memory.agent_memory import AgentMemory
from factory.memory.store import get_store
from factory.models.schemas import (
    AdminCreateUserRequest,
    AdminUpdateUserRequest,
    CatalogUpdate,
    DomainConfirmationRequest,
    infer_navigation_mode,
)
from factory.security.passwords import hash_password
from factory.observability.logging import get_logger
from factory.orchestration.agents.base import workspace
from factory.orchestration.service import create_project, run
from factory.packaging.source_zip import build_source_zip
from factory.runtime import app_runtime

log = get_logger("api-routes")

router = APIRouter(prefix="/api", dependencies=[Depends(require_api_key)])

# Autorização de administrador (ADR-004): ações destrutivas/curatoriais exigem papel admin.
# Máquina (X-API-Key) tem acesso total. Reutilizável nas rotas via dependencies=[_ADMIN].
_ADMIN = Depends(require_role("admin"))
# Autorização por dono do projeto: dono, admin ou máquina. Reutilizável via dependencies=[_OWNER].
_OWNER = Depends(require_project_owner)

# ids dos critérios de cada scorecard, usados para validar/varrer complementos.
_CRITERIA_IDS = {
    "business_case": [c.id for c in BUSINESS_CASE_CRITERIA],
    "navigability": [c.id for c in NAVIGABILITY_CRITERIA],
}


async def _save_files(files: list[UploadFile], dest: Path) -> list[Path]:
    dest.mkdir(parents=True, exist_ok=True)
    saved: list[Path] = []
    for f in files:
        if not f.filename:
            continue
        target = dest / Path(f.filename).name  # nome seguro (sem componentes de caminho)
        target.write_bytes(await f.read())
        saved.append(target)
    return saved


# Limite defensivo de texto por arquivo agregado ao contexto (evita contexto gigante).
_MAX_CONSTRAINT_TEXT_CHARS = 50_000


def _extracted_text(path: Path) -> str | None:
    """Texto de um arquivo textual/código; None se for binário opaco ou sem texto útil."""
    if classify_file(path.name) != "document":
        return None
    text = extract_text(path)
    if not text or text.startswith("["):  # nota de "[binário]"/"[erro]" não é conteúdo útil
        return None
    return text[:_MAX_CONSTRAINT_TEXT_CHARS]


def _ingest_constraint_file(path: Path, texts: list[str], refs: list[str]) -> None:
    """Processa um anexo de restrição: aceita QUALQUER tipo, sempre persistido (já salvo).

    - `.zip`: preserva o original e extrai com segurança para `<stem>_extracted/`,
      agregando ao contexto o texto/código dos arquivos textuais e ignorando binários;
    - textual/código: extrai o conteúdo para o contexto;
    - binário opaco: apenas registrado como referência (sem texto extraível).
    Nunca rejeita por tipo — só limita `.zip` por segurança (path traversal / zip bomb).
    """
    if path.suffix.lower() == ".zip":
        dest = path.parent / f"{path.stem}_extracted"
        try:
            members = safe_extract_zip(path, dest)
        except (UnsafeArchiveError, zipfile.BadZipFile, OSError) as exc:
            # ZIP fica persistido; extração recusada por segurança/erro, sem quebrar o fluxo.
            refs.append(f"{path.name} (ZIP preservado; não extraído: {exc})")
            return
        added = 0
        for member in members:
            text = _extracted_text(member)
            if text:
                texts.append(f"# {path.name}/{member.relative_to(dest)}\n{text}")
                added += 1
        refs.append(f"{path.name} (ZIP: {len(members)} arquivos, {added} com texto extraído)")
        return

    text = _extracted_text(path)
    if text:
        texts.append(f"# {path.name}\n{text}")
    else:
        refs.append(f"{path.name} (anexo de restrição, sem texto extraível)")


# ---- Portal de Submissão (multipart: arquivos + texto + referências) -------
@router.post("/submissions")
async def submit(
    background: BackgroundTasks,
    business_case_text: str = Form(default=""),
    navigation_spec: str = Form(default=""),
    data_spec: str = Form(default=""),
    constraints_text: str = Form(default=""),
    references: str = Form(default=""),
    auto_cutoff: bool = Form(default=True),
    business_case_files: list[UploadFile] = File(default=[]),
    interface_files: list[UploadFile] = File(default=[]),
    constraint_files: list[UploadFile] = File(default=[]),
    principal: Principal = Depends(require_api_key),
) -> dict:
    """Recebe o business case (texto/arquivos), exemplos de interface e restrições.

    O nome do projeto NÃO é pedido — o Intake o sugere a partir do business case.
    Nenhuma API key trafega aqui. O projeto é vinculado ao usuário autenticado (ownership).
    """
    store = get_store()
    # Identidade do submissor: e-mail do usuário (ou "máquina" via X-API-Key). owner_id liga o
    # projeto ao dono para a filtragem por posse (ADR-004).
    owner_id = principal.user_id
    submitted_by = principal.user["email"] if principal.user else "máquina"
    # Cria o projeto (nome provisório) para termos um workspace onde salvar os anexos.
    project_id = create_project({"name": "", "business_case": business_case_text,
                                 "navigation_spec": navigation_spec,
                                 "submitted_by": submitted_by, "owner_id": owner_id})
    input_dir = workspace(project_id) / "input"

    bc_parts = [business_case_text.strip()] if business_case_text.strip() else []
    constraint_texts = [constraints_text.strip()] if constraints_text.strip() else []
    refs = [r.strip() for r in re.split(r"[\n,]+", references) if r.strip()]
    sketches: list[str] = []

    # Business case: extrai texto de .docx/.pptx/.pdf/.txt; binários viram referência.
    for path in await _save_files(business_case_files, input_dir / "business-case"):
        if classify_file(path.name) == "document":
            bc_parts.append(extract_text(path))
        else:
            refs.append(f"{path.name} (anexo do business case)")

    # Exemplos de interface: imagens/PDF/PPT são guardados como esboços.
    for path in await _save_files(interface_files, input_dir / "interface"):
        sketches.append(str(path.relative_to("data")))

    # Informações adicionais/restrições/specs: aceita QUALQUER arquivo (docs, código, ZIP).
    # Texto/código é extraído para o contexto; ZIP é extraído com segurança; binários
    # opacos ficam persistidos e referenciados. Nada é rejeitado por tipo.
    for path in await _save_files(constraint_files, input_dir / "constraints"):
        _ingest_constraint_file(path, constraint_texts, refs)

    business_case = "\n\n".join(p for p in bc_parts if p).strip()
    constraints: dict = {}
    if constraints_text.strip():
        try:
            constraints = json.loads(constraints_text)
        except json.JSONDecodeError:
            constraints = {}
    constraints.setdefault("texto", "\n\n".join(constraint_texts))
    constraints["referencias"] = refs

    submission = {
        "name": "", "submitted_by": submitted_by, "owner_id": owner_id,
        "business_case": business_case,
        "navigation_spec": navigation_spec, "data_spec": data_spec,
        # Navegação é opcional: preenchida → user_provided; vazia → o Design (03) desenha.
        "navigation_mode": infer_navigation_mode(navigation_spec),
        "ui_sketches": sketches, "constraints": constraints, "references": refs,
        "auto_cutoff": auto_cutoff, "user_approved": False,
    }
    store.memory_put("_system", project_id, "submission", submission)
    store.update_project(project_id, business_case=business_case)
    _start_pipeline(project_id, background)
    return {"project_id": project_id, "status": "running"}


def _start_pipeline(project_id: str, background: BackgroundTasks) -> None:
    """Inicia o pipeline conforme FACTORY_ORCH_MODE (MSG-ORCH-001).

    async → enfileira `project.submitted` no broker (Orchestrator + workers executam à
    parte). Se o broker estiver indisponível, cai para o modo sync (não perde a submissão).
    sync (default) → executa o pipeline inline via BackgroundTasks, como sempre.
    """
    if get_settings().factory_orch_mode == "async":
        from factory.orchestration.messaging.client import enqueue_submitted
        try:
            enqueue_submitted(project_id, orch_mode="async")
            return
        except Exception as exc:  # noqa: BLE001 — broker fora → fallback sync
            log.warning("orch_enqueue_fallback_sync", project_id=project_id, reason=repr(exc))
    background.add_task(run, project_id)


# ---- Acompanhamento --------------------------------------------------------
@router.get("/projects")
async def list_projects(principal: Principal = Depends(require_api_key)) -> list[dict]:
    """Lista projetos. Admin/máquina veem todos; usuário comum vê apenas os seus (ownership)."""
    projects = get_store().list_projects()
    if principal.kind == "machine" or principal.role == "admin":
        return projects
    return [p for p in projects if p.get("owner_id") == principal.user_id]


def _intake_summary(artifacts: list[dict]) -> dict | None:
    # list_artifacts() vem em ordem cronológica; após um reenvio (resubmit) pode haver
    # mais de um artefato "intake-assessment" — usar o MAIS RECENTE, não o primeiro.
    for a in reversed(artifacts):
        if a.get("kind") == "intake-assessment":
            c = a.get("content", {})
            return {
                "is_business_case": c.get("is_business_case"),
                "navigability_ok": c.get("navigability_ok"),
                # Origem da navegação: designed (Design desenha) | user_provided (fornecida).
                "navigation_mode": c.get("navigation_mode"),
                "navigation_deferred": c.get("navigation_deferred"),
                "decision": c.get("decision"),
                "auto_cutoff": c.get("auto_cutoff"),
                "cutoff": c.get("cutoff", 80),
                "suggested_name": c.get("suggested_name"),
                "value_score": c.get("value_score"),
                "clarity_score": c.get("clarity_score"),
                # Dual-gate de fidelidade (ADR-005): natureza da demanda + jornada derivável.
                "classification": c.get("classification"),
                "classification_confidence": c.get("classification_confidence"),
                "classification_signals": c.get("classification_signals"),
                "journey_evidence": c.get("journey_evidence"),
                "gaps": c.get("gaps", []),
                "extracted": c.get("extracted", {}),
                # Scorecards completos (critérios, pesos, motivos e referências RAG).
                "business_case_evaluation": c.get("business_case_evaluation"),
                "navigability_evaluation": c.get("navigability_evaluation"),
            }
    return None


def _review_summary(artifacts: list[dict]) -> dict | None:
    """Estado de entrega honesto (ADR-005 C5), do artefato review-report mais recente."""
    for a in reversed(artifacts):
        if a.get("kind") == "review-report":
            c = a.get("content", {})
            return {
                "decision": c.get("decision"),
                "go_live": c.get("go_live"),
                "go_live_faithful": c.get("go_live_faithful"),
                "faithful": c.get("faithful"),
                "structural_ok": c.get("structural_ok"),
                "domain_faithful": c.get("domain_faithful"),
                # delivered_faithful | delivered_demo | failed
                "delivery_state": c.get("delivery_state"),
                "residual_risk": c.get("residual_risk"),
                "rubric_weighted_pct": c.get("rubric_weighted_pct"),
            }
    return None


def _confirmation_summary(project_id: str, project: dict, artifacts: list[dict]) -> dict | None:
    """Payload de confirmação humana de domínio (ADR-005 C6), só quando faz sentido:
    projeto parado, natureza de produto e confiança baixa (entidades sem evidência forte ou
    navegação híbrida). Para não-produto/ambíguo, corrige-se o BC — não se confirma domínio."""
    if project.get("status") not in ("blocked", "awaiting_decision", "needs_input"):
        return None
    intake = _intake_summary(artifacts) or {}
    if intake.get("classification") not in (None, "product_bc"):
        return None
    submission = get_store().memory_get("_system", project_id, "submission") or {}
    if not submission.get("business_case"):
        return None
    from factory.orchestration import ux_journey  # lazy: só em projetos pendentes
    conf = ux_journey.journey_confidence(submission)
    if not conf["needs_confirmation"]:
        return None
    payload = ux_journey.build_confirmation_payload(submission)
    payload["already_confirmed"] = bool(submission.get("domain_confirmed"))
    return payload


@router.get("/projects/{project_id}", dependencies=[_OWNER])
async def get_project(project_id: str) -> dict:
    store = get_store()
    project = store.get_project(project_id)
    if not project:
        raise HTTPException(404, "projeto não encontrado")
    artifacts = store.list_artifacts(project_id)
    mem = AgentMemory("01-intake", project_id)
    review = _review_summary(artifacts)
    return {
        **project,
        "artifacts": artifacts,
        "audit": store.list_audit(project_id),
        "intake": _intake_summary(artifacts),
        "review": review,
        # Campo estável para o portal escolher o badge (verde/âmbar/…), sem parsear artefatos.
        "delivery_state": (review or {}).get("delivery_state"),
        # Confirmação humana de domínio (ADR-005 C6) — null quando não aplicável.
        "domain_confirmation": _confirmation_summary(project_id, project, artifacts),
        "complements": load_complements(mem, _CRITERIA_IDS),
        "finops": {"cost_project": FinOps().cost_project(project_id)},
    }


@router.get("/projects/{project_id}/audit", dependencies=[_OWNER])
async def get_audit(project_id: str) -> list[dict]:
    return AuditTrail().history(project_id)


@router.post("/projects/{project_id}/decision", dependencies=[_OWNER])
async def user_decision(project_id: str, background: BackgroundTasks,
                        approve: bool = Form(...)) -> dict:
    """Decisão manual do usuário quando a nota de corte automática está desmarcada.

    Só se aplica a projetos em `awaiting_decision` (o Intake analisou e devolveu os dois
    scorecards). Aprovar retoma o pipeline; rejeitar encerra o projeto.
    """
    store = get_store()
    project = store.get_project(project_id)
    if not project:
        raise HTTPException(404, "projeto não encontrado")
    if project.get("status") != "awaiting_decision":
        raise HTTPException(409, "projeto não está aguardando decisão do usuário")

    AuditTrail().log_event("user_decision", project_id=project_id,
                           status="ok", detail={"approve": approve})
    if not approve:
        store.update_project(project_id, status="failed")
        return {"project_id": project_id, "status": "failed"}

    # Aprovado: marca override e retoma o pipeline (o Intake não bloqueia mais).
    submission = store.memory_get("_system", project_id, "submission") or {}
    submission["user_approved"] = True
    store.memory_put("_system", project_id, "submission", submission)
    background.add_task(run, project_id)
    return {"project_id": project_id, "status": "running"}


@router.post("/projects/{project_id}/confirm-domain", dependencies=[_OWNER])
async def confirm_domain(project_id: str, background: BackgroundTasks,
                         req: DomainConfirmationRequest) -> dict:
    """Confirmação humana de domínio (ADR-005 C6): promove entidades a canônicas e, opcionalmente,
    fixa o happy path, então retoma o pipeline. Emite auditoria `domain_confirmed_by_user`.

    Só se aplica a projetos parados aguardando input (baixa confiança / jornada híbrida).
    """
    store = get_store()
    project = store.get_project(project_id)
    if not project:
        raise HTTPException(404, "projeto não encontrado")
    if project.get("status") not in ("blocked", "awaiting_decision", "needs_input", "failed"):
        raise HTTPException(409, "projeto não está aguardando confirmação de domínio")
    entities = [e.strip() for e in (req.entities or []) if e and e.strip()]
    if not entities:
        raise HTTPException(400, "informe ao menos uma entidade confirmada")

    submission = store.memory_get("_system", project_id, "submission") or {}
    # Fase 2: `confirmed_entities` tem proveniência `user_confirmed` (confiança 1.0) → canônica.
    submission["confirmed_entities"] = entities
    happy = [s.strip() for s in (req.happy_path or []) if s and s.strip()]
    if happy:
        submission["confirmed_happy_path"] = happy
    submission["domain_confirmed"] = True
    submission["user_approved"] = True                 # confirmação humana destrava o pipeline
    store.memory_put("_system", project_id, "submission", submission)

    AuditTrail().log_event("domain_confirmed_by_user", project_id=project_id,
                           agent_id="03-uiux", status="ok",
                           detail={"entities": entities, "happy_path": happy})
    if req.resume:
        background.add_task(run, project_id)
        return {"project_id": project_id, "status": "running", "confirmed_entities": entities}
    return {"project_id": project_id, "status": project.get("status"),
            "confirmed_entities": entities}


def _latest_intake_content(project_id: str) -> dict | None:
    for a in reversed(get_store().list_artifacts(project_id)):
        if a.get("kind") == "intake-assessment":
            return a.get("content", {})
    return None


@router.get("/projects/{project_id}/recommendations", dependencies=[_OWNER])
async def get_recommendations(project_id: str) -> dict:
    """Recomendações por critério (legado) + mapa de complements do advisor.

    Preferir `GET /api/projects/{id}/business-case-advice` para adequação completa
    com referências fora do texto.
    """
    content = _latest_intake_content(project_id)
    if not content:
        raise HTTPException(404, "avaliação do intake ainda não disponível")
    out: dict[str, dict[str, str]] = {"business_case": {}, "navigability": {}}
    for key, eval_key in (("business_case", "business_case_evaluation"),
                          ("navigability", "navigability_evaluation")):
        card = content.get(eval_key) or {}
        for c in card.get("criteria", []):
            out[key][c["id"]] = recommend_complement(c)
    # Enriquece com proposed_complement do advisor (se disponível / gerável).
    try:
        advice = build_business_case_advice(project_id, persist=False)
        for key in ("business_case", "navigability"):
            for cid, text in (advice.get("complements_by_criterion") or {}).get(key, {}).items():
                out[key][cid] = text
        out["references_by_criterion"] = advice.get("references_by_criterion") or {}
        out["advice_summary"] = advice.get("summary")
    except Exception:  # noqa: BLE001
        out.setdefault("references_by_criterion", {"business_case": {}, "navigability": {}})
    return out


@router.get("/projects/{project_id}/business-case-advice", dependencies=[_OWNER])
async def get_business_case_advice(project_id: str) -> dict:
    """Adequação de Business Case para status 'precisa de info' (referências fora do texto)."""
    store = get_store()
    project = store.get_project(project_id)
    if not project:
        raise HTTPException(404, "projeto não encontrado")
    try:
        return build_business_case_advice(project_id, persist=True)
    except ValueError as exc:
        raise HTTPException(404, str(exc)) from exc


@router.post("/projects/{project_id}/apply-advice", dependencies=[_OWNER])
async def apply_advice(project_id: str, background: BackgroundTasks) -> dict:
    """Aplica a reescrita pronta (BC + navegação) e reenvia para nova avaliação."""
    try:
        prepared = apply_advice_and_prepare_resubmit(project_id)
    except ValueError as exc:
        msg = str(exc)
        code = 404 if "não encontrado" in msg else 409
        raise HTTPException(code, msg) from exc

    store = get_store()
    store.update_project(project_id, status="running",
                         business_case=prepared["business_case"])
    AuditTrail().log_event(
        "project_resubmitted", project_id=project_id, status="ok",
        detail={"source": "apply_advice", "ready_for_submission": True})
    background.add_task(run, project_id)
    return {"project_id": project_id, "status": "running",
            "summary": prepared.get("summary")}


@router.get("/projects/{project_id}/complements", dependencies=[_OWNER])
async def get_complements(project_id: str) -> dict:
    return load_complements(AgentMemory("01-intake", project_id), _CRITERIA_IDS)


@router.post("/projects/{project_id}/complements", dependencies=[_OWNER])
async def post_complement(
    project_id: str, scorecard: str = Form(...), criterion_id: str = Form(...),
    text: str = Form(...), source: str = Form(default="user"),
) -> dict:
    """Salva o complemento de um critério (texto próprio ou recomendação aceita).

    Sempre persistido (memória long-term do agente 01-intake), independentemente do
    resultado — mantém o registro das escolhas mesmo em resubmissões futuras.
    """
    if scorecard not in _CRITERIA_IDS or criterion_id not in _CRITERIA_IDS[scorecard]:
        raise HTTPException(400, "scorecard ou critério inválido")
    if not text.strip():
        raise HTTPException(400, "texto do complemento vazio")
    mem = AgentMemory("01-intake", project_id)
    entry = save_complement(mem, scorecard, criterion_id, text.strip(), source)
    AuditTrail().log_event(
        "complement_saved", project_id=project_id, agent_id="01-intake", status="ok",
        detail={"scorecard": scorecard, "criterion_id": criterion_id, "source": source})
    return {"ok": True, "entry": entry}


@router.post("/projects/{project_id}/resubmit", dependencies=[_OWNER])
async def resubmit(project_id: str, background: BackgroundTasks) -> dict:
    """Reenvia o projeto para nova avaliação, incorporando os complementos salvos.

    Só se aplica quando o projeto está `blocked` (abaixo do corte automático),
    `awaiting_decision` (usuário decide manualmente) ou `failed` (foi rejeitado antes).
    """
    store = get_store()
    project = store.get_project(project_id)
    if not project:
        raise HTTPException(404, "projeto não encontrado")
    if project.get("status") not in ("blocked", "awaiting_decision", "failed", "needs_input"):
        raise HTTPException(409, "projeto não está em um estado que aceite complementos")

    submission = store.memory_get("_system", project_id, "submission") or {}
    complements = load_complements(AgentMemory("01-intake", project_id), _CRITERIA_IDS)
    bc_add = "\n\n".join(v["text"] for v in complements.get("business_case", {}).values()
                         if v.get("text"))
    ux_add = "\n\n".join(v["text"] for v in complements.get("navigability", {}).values()
                         if v.get("text"))
    if bc_add:
        submission["business_case"] = (submission.get("business_case", "") + "\n\n" + bc_add).strip()
    if ux_add:
        submission["navigation_spec"] = (submission.get("navigation_spec", "") + "\n\n" + ux_add).strip()

    store.memory_put("_system", project_id, "submission", submission)
    store.update_project(project_id, status="running", business_case=submission["business_case"])
    AuditTrail().log_event(
        "project_resubmitted", project_id=project_id, status="ok",
        detail={"bc_complements": len(complements.get("business_case", {})),
               "ux_complements": len(complements.get("navigability", {}))})
    background.add_task(run, project_id)
    return {"project_id": project_id, "status": "running"}


# ---- Portal de Consumo -----------------------------------------------------
# Vitrine curada: quais projetos delivered aparecem, com destaque e ordem. A curadoria
# (catalog_*) é persistida no backend e é independente do status do pipeline.
def _catalog_item(p: dict) -> dict:
    """Projeção da vitrine (só o necessário para os cards e o gerenciamento)."""
    return {
        "id": p.get("id"),
        "name": p.get("name"),
        "app_url": p.get("app_url"),
        "source_url": p.get("source_url"),
        "docs_url": p.get("docs_url"),
        "catalog_visible": bool(p.get("catalog_visible", True)),
        "catalog_featured": bool(p.get("catalog_featured", False)),
        "catalog_order": int(p.get("catalog_order") or 0),
        "catalog_published_at": p.get("catalog_published_at"),
        "updated_at": p.get("updated_at"),
    }


@router.get("/catalog")
async def get_catalog(include_hidden: bool = False) -> list[dict]:
    """Vitrine do Portal de Consumo. Só projetos delivered.

    Sem `include_hidden` (visitante): apenas os visíveis, na ordem de curadoria.
    `include_hidden=true` (modo admin): também os ocultos, para o gerenciamento.
    """
    return [_catalog_item(p) for p in get_store().list_catalog(include_hidden=include_hidden)]


@router.patch("/projects/{project_id}/catalog", dependencies=[_ADMIN])
async def update_catalog(project_id: str, body: CatalogUpdate) -> dict:
    """Curadoria da vitrine: liga/desliga visibilidade, destaque e ordem.

    Regras: 404 se inexistente; 409 se não estiver delivered (não cataloga rascunho/blocked);
    ao tornar visível pela 1ª vez marca a data de publicação; ocultar NÃO apaga URLs —
    só some da vitrine pública.
    """
    store = get_store()
    project = store.get_project(project_id)
    if not project:
        raise HTTPException(404, "projeto não encontrado")
    if project.get("status") != "delivered":
        raise HTTPException(409, "apenas projetos entregues (delivered) podem ser catalogados")

    fields: dict = {}
    if body.visible is not None:
        fields["catalog_visible"] = body.visible
    if body.featured is not None:
        fields["catalog_featured"] = body.featured
    if body.order is not None:
        fields["catalog_order"] = int(body.order)
    if not fields:
        raise HTTPException(400, "nada a atualizar (envie visible, featured e/ou order)")
    # Publicar: ao tornar visível e ainda sem data de publicação, marca agora.
    if fields.get("catalog_visible") and not project.get("catalog_published_at"):
        fields["catalog_published_at"] = datetime.now(timezone.utc)

    store.update_project(project_id, **fields)
    AuditTrail().log_event(
        "catalog_updated", project_id=project_id, status="ok",
        detail={k: v for k, v in fields.items() if k != "catalog_published_at"})
    return _catalog_item(store.get_project(project_id))


@router.get("/projects/{project_id}/source", dependencies=[_OWNER])
async def get_source(project_id: str) -> dict:
    app_dir = workspace(project_id) / "app"
    if not app_dir.exists():
        raise HTTPException(404, "código-fonte ainda não gerado")
    tree = [str(p.relative_to(app_dir)) for p in sorted(app_dir.rglob("*")) if p.is_file()]
    return {"project_id": project_id, "files": tree}


@router.get("/projects/{project_id}/source/{path:path}", dependencies=[_OWNER])
async def get_source_file(project_id: str, path: str) -> JSONResponse:
    target = (workspace(project_id) / "app" / path).resolve()
    root = (workspace(project_id) / "app").resolve()
    if root not in target.parents or not target.is_file():
        raise HTTPException(404, "arquivo não encontrado")
    return JSONResponse({"path": path, "content": target.read_text("utf-8")})


def _project_slug(name: str, project_id: str) -> str:
    """Slug seguro do nome do projeto para nome de arquivo (fallback: id)."""
    slug = re.sub(r"[^A-Za-z0-9]+", "-", (name or "").strip()).strip("-")[:60]
    return slug or project_id


@router.get("/projects/{project_id}/source.zip", dependencies=[_OWNER])
async def get_source_zip(project_id: str) -> Response:
    """Baixa só a aplicação do produto (`app/` + `specs/`) como `<nome-do-projeto>.zip`.

    Não inclui `artifacts/` dos agentes, `input/` nem segredos (.env, chaves, etc.).
    """
    store = get_store()
    project = store.get_project(project_id)
    if not project:
        raise HTTPException(404, "projeto não encontrado")
    ws = workspace(project_id)
    if not (ws / "app").exists():
        raise HTTPException(404, "código-fonte ainda não gerado")

    name = project.get("name") or project_id
    slug = _project_slug(name, project_id)
    data = build_source_zip(ws, slug, name, project_id)
    headers = {"Content-Disposition": f'attachment; filename="{slug}.zip"'}
    return Response(data, media_type="application/zip", headers=headers)


def _docs_root(project_id: str) -> Path:
    return workspace(project_id) / "app" / "docs"


@router.get("/projects/{project_id}/docs", response_class=HTMLResponse, dependencies=[_OWNER])
async def get_docs(project_id: str) -> HTMLResponse:
    """Hub navegável da documentação do produto."""
    root = _docs_root(project_id)
    if not root.exists():
        raise HTTPException(404, "documentação ainda não gerada")
    project = get_store().get_project(project_id) or {}
    # Todos os .md sob app/docs (exceto o índice), inclui projetos antigos (technical/user).
    docs = sorted(str(p.relative_to(root)) for p in root.rglob("*.md") if p.name != "README.md")
    if not docs:
        readme = root / "README.md"
        body = docs_generator.markdown_to_html(readme.read_text("utf-8")) if readme.exists() else \
            "<p>Sem documentação estruturada. Regere em POST /docs/regenerate.</p>"
        return HTMLResponse(_doc_page(project.get("name", "Documentação"), body))
    return HTMLResponse(docs_generator.hub_html(
        project.get("name") or project_id, project_id, docs))


@router.get("/projects/{project_id}/docs/{path:path}", response_class=HTMLResponse,
            dependencies=[_OWNER])
async def get_doc(project_id: str, path: str) -> HTMLResponse:
    """Renderiza um documento específico (markdown → HTML), path-safe sob app/docs."""
    root = _docs_root(project_id).resolve()
    target = (_docs_root(project_id) / path).resolve()
    if root not in target.parents or target.suffix != ".md" or not target.is_file():
        raise HTTPException(404, "documento não encontrado")
    project = get_store().get_project(project_id) or {}
    body = docs_generator.markdown_to_html(target.read_text("utf-8"))
    back = f"<p><a href='/api/projects/{project_id}/docs'>← Voltar ao índice</a></p>"
    return HTMLResponse(_doc_page(project.get("name", "Documentação"), back + body))


def _doc_page(title: str, body_html: str) -> str:
    style = ("body{margin:0;font-family:system-ui,-apple-system,Segoe UI,Roboto,sans-serif;"
             "background:#070912;color:#eef1f8;padding:40px 24px;line-height:1.65}"
             "main{max-width:820px;margin:0 auto}a{color:#7c86ff}"
             "h1,h2,h3{letter-spacing:-.3px}code{background:rgba(255,255,255,.08);"
             "padding:1px 6px;border-radius:6px}")
    return (f"<!doctype html><html lang='pt-br'><head><meta charset='utf-8'>"
            f"<meta name='viewport' content='width=device-width, initial-scale=1'>"
            f"<title>{title}</title><style>{style}</style></head>"
            f"<body><main>{body_html}</main></body></html>")


@router.post("/projects/{project_id}/docs/regenerate", dependencies=[_OWNER])
async def regenerate_docs(project_id: str) -> dict:
    """(Re)gera a árvore de docs a partir dos artefatos salvos em `artifacts/*.json`.

    Permite obter a documentação completa em projetos gerados antes desta versão, sem
    re-executar o pipeline.
    """
    store = get_store()
    project = store.get_project(project_id)
    if not project:
        raise HTTPException(404, "projeto não encontrado")
    artifacts = {a.get("kind"): a.get("content", {}) for a in store.list_artifacts(project_id)}
    if not artifacts:
        raise HTTPException(409, "sem artefatos do projeto para gerar documentação")
    submission = store.memory_get("_system", project_id, "submission") or {}
    name = project.get("name") or project_id
    tree = docs_generator.build_docs(name, submission, artifacts)
    ws = workspace(project_id)
    for rel, text in tree.items():
        dest = ws / rel
        dest.parent.mkdir(parents=True, exist_ok=True)
        dest.write_text(text, encoding="utf-8")
    AuditTrail().log_event("docs_regenerated", project_id=project_id, agent_id="12-reviewer",
                           status="ok", detail={"files": len(tree)})
    return {"project_id": project_id, "files": len(tree),
            "docs_url": f"/api/projects/{project_id}/docs"}


# ---- Runtime das aplicações geradas (Abrir aplicação) ---------------------
# app_runtime.* são síncronos e bloqueantes (spawn de processo, poll de /health,
# terminação). Rodam no threadpool para não travar o event loop da API.
async def _runtime(fn, project_id: str) -> dict:
    try:
        return await run_in_threadpool(fn, project_id)
    except (app_runtime.AppIncompleteError, app_runtime.RuntimeStartError) as exc:
        raise HTTPException(exc.status_code, str(exc)) from exc


@router.post("/projects/{project_id}/runtime/start", dependencies=[_OWNER])
async def runtime_start(project_id: str) -> dict:
    return await _runtime(app_runtime.ensure_started, project_id)


@router.get("/projects/{project_id}/runtime/status", dependencies=[_OWNER])
async def runtime_status(project_id: str) -> dict:
    return await run_in_threadpool(app_runtime.status, project_id)


@router.post("/projects/{project_id}/runtime/stop", dependencies=[_OWNER])
async def runtime_stop(project_id: str) -> dict:
    return await run_in_threadpool(app_runtime.stop, project_id)


# ---- FinOps / Dashboards ---------------------------------------------------
@router.get("/finops")
async def finops() -> dict:
    # Mantido por compatibilidade (#finops). O Monitoramento é o painel canônico.
    return FinOps().summary()


# ---- Monitoramento (observabilidade de agentes; escopo global ou por solução) ----
def _scope_params(scope: str, project_id: str | None) -> tuple[str, str | None]:
    scope = (scope or "global").lower()
    if scope == "project" and not project_id:
        raise HTTPException(400, "project_id é obrigatório quando scope=project")
    return scope, project_id


@router.get("/monitoring/summary")
async def monitoring_summary(scope: str = "global", project_id: str | None = None,
                             period: str = "all") -> dict:
    scope, project_id = _scope_params(scope, project_id)
    return Monitoring().summary(scope, project_id, period)


@router.get("/monitoring/agents")
async def monitoring_agents(scope: str = "global", project_id: str | None = None,
                            period: str = "all") -> dict:
    scope, project_id = _scope_params(scope, project_id)
    return Monitoring().agents(scope, project_id, period)


@router.get("/monitoring/metrics")
async def monitoring_metrics(scope: str = "global", project_id: str | None = None,
                             period: str = "all", group: str | None = None) -> dict:
    scope, project_id = _scope_params(scope, project_id)
    return Monitoring().metrics(scope, project_id, period, group)


@router.get("/monitoring/catalog")
async def monitoring_catalog() -> dict:
    return Monitoring().catalog()


# ---- Administração das bases RAG dos agentes (CRUD) ------------------------
def _admin(fn, *args, **kwargs):
    """Executa uma operação do rag_admin traduzindo RagAdminError → HTTPException."""
    try:
        return fn(*args, **kwargs)
    except rag_admin.RagAdminError as exc:
        raise HTTPException(exc.status_code, str(exc)) from exc


@router.get("/admin/rag/collections", dependencies=[_ADMIN])
async def admin_collections() -> list[dict]:
    return rag_admin.list_collections()


@router.get("/admin/rag/collections/{name}/documents", dependencies=[_ADMIN])
async def admin_list_documents(name: str, q: str = "", limit: int = 50,
                               offset: int = 0) -> dict:
    return _admin(rag_admin.list_documents, name, q=q, limit=limit, offset=offset)


@router.get("/admin/rag/documents/{collection}/{doc_id:path}", dependencies=[_ADMIN])
async def admin_get_document(collection: str, doc_id: str) -> dict:
    return _admin(rag_admin.get_document, collection, doc_id)


@router.post("/admin/rag/collections/{name}/documents", dependencies=[_ADMIN])
async def admin_create_document(
    name: str, text: str = Form(...), metadata: str = Form(default="{}"),
    doc_id: str | None = Form(default=None), chunk: bool = Form(default=True),
) -> dict:
    meta = _parse_metadata(metadata)
    return _admin(rag_admin.create_document, name, text, meta, doc_id=doc_id, chunk=chunk)


@router.put("/admin/rag/collections/{name}/documents/{doc_id:path}", dependencies=[_ADMIN])
async def admin_update_document(
    name: str, doc_id: str, text: str = Form(...), metadata: str = Form(default="{}"),
) -> dict:
    meta = _parse_metadata(metadata)
    return _admin(rag_admin.update_document, name, doc_id, text, meta)


@router.delete("/admin/rag/collections/{name}/documents/{doc_id:path}", dependencies=[_ADMIN])
async def admin_delete_document(name: str, doc_id: str) -> dict:
    return _admin(rag_admin.delete_document, name, doc_id)


@router.post("/admin/rag/collections/{name}/ingest", dependencies=[_ADMIN])
async def admin_ingest(name: str, files: list[UploadFile] = File(...),
                       metadata: str = Form(default="{}")) -> dict:
    meta = _parse_metadata(metadata)
    results = []
    for f in files:
        if not f.filename:
            continue
        raw = await f.read()
        results.append(_admin(rag_admin.ingest_file, name, f.filename, raw, meta))
    if not results:
        raise HTTPException(400, "nenhum arquivo enviado")
    return {"collection": name, "ingested": results,
            "chunks": sum(r["chunks"] for r in results)}


def _parse_metadata(raw: str) -> dict:
    """Metadados vêm como JSON no formulário; JSON inválido é rejeitado com 400."""
    if not raw or not raw.strip():
        return {}
    try:
        data = json.loads(raw)
    except json.JSONDecodeError as exc:
        raise HTTPException(400, f"metadata inválido (JSON): {exc}") from exc
    if not isinstance(data, dict):
        raise HTTPException(400, "metadata deve ser um objeto JSON")
    return data


# ============================================================================
# Gestão de usuários (admin) — ADR-004
# ============================================================================
_EMAIL_RE = re.compile(r"^[^@\s]+@[^@\s]+\.[^@\s]+$")
_VALID_ROLES = {"admin", "user"}


def _public_user(u: dict) -> dict:
    """Representação pública — NUNCA inclui password_hash."""
    return {"id": u["id"], "email": u["email"], "display_name": u.get("display_name", ""),
            "role": str(u.get("role", "user")), "disabled": bool(u.get("disabled_at"))}


def _check_email(email: str) -> str:
    norm = (email or "").strip().lower()
    if not _EMAIL_RE.match(norm):
        raise HTTPException(422, "E-mail inválido.")
    return norm


def _check_password(password: str) -> None:
    p = password or ""
    if len(p) < 8 or not re.search(r"[A-Za-z]", p) or not re.search(r"\d", p):
        raise HTTPException(422, "Senha fraca: use ao menos 8 caracteres, com letras e números.")


def _check_role(role: str) -> str:
    if role not in _VALID_ROLES:
        raise HTTPException(422, "Papel inválido (use 'admin' ou 'user').")
    return role


@router.get("/admin/users", dependencies=[_ADMIN])
async def admin_list_users() -> list[dict]:
    return [_public_user(u) for u in get_store().list_users()]


@router.post("/admin/users", dependencies=[_ADMIN], status_code=201)
async def admin_create_user(body: AdminCreateUserRequest) -> dict:
    email = _check_email(body.email)
    _check_password(body.password)
    role = _check_role(body.role)
    user = {"id": f"usr-{uuid.uuid4().hex[:12]}", "email": email,
            "password_hash": hash_password(body.password),
            "display_name": (body.display_name or "").strip(), "role": role}
    try:
        get_store().create_user(user)
    except ValueError:
        raise HTTPException(409, "E-mail já cadastrado.") from None
    AuditTrail().log_event("admin_user_created", status="ok", detail={"user_id": user["id"]})
    return _public_user(user)


@router.patch("/admin/users/{user_id}", dependencies=[_ADMIN])
async def admin_update_user(user_id: str, body: AdminUpdateUserRequest) -> dict:
    store = get_store()
    if not store.get_user(user_id):
        raise HTTPException(404, "usuário não encontrado")
    fields: dict = {}
    if body.display_name is not None:
        fields["display_name"] = body.display_name.strip()
    if body.role is not None:
        fields["role"] = _check_role(body.role)
    if body.password:
        _check_password(body.password)
        fields["password_hash"] = hash_password(body.password)
    if body.disabled is not None:
        fields["disabled_at"] = datetime.now(timezone.utc) if body.disabled else None
    if not fields:
        raise HTTPException(400, "nada a atualizar")
    store.update_user(user_id, **fields)
    AuditTrail().log_event("admin_user_updated", status="ok",
                           detail={"user_id": user_id, "campos": sorted(fields)})
    return _public_user(store.get_user(user_id))


@router.delete("/admin/users/{user_id}", dependencies=[_ADMIN], status_code=204)
async def admin_delete_user(
    user_id: str, principal: Principal = Depends(current_user)
) -> Response:
    store = get_store()
    if not store.get_user(user_id):
        raise HTTPException(404, "usuário não encontrado")
    # Não permite remover a própria conta (evita lockout do admin logado).
    if principal is not None and principal.user_id == user_id:
        raise HTTPException(400, "não é possível remover a própria conta")
    store.delete_user(user_id)
    AuditTrail().log_event("admin_user_deleted", status="ok", detail={"user_id": user_id})
    return Response(status_code=204)


# ============================================================================
# Configuração da fábrica (admin) — orçamento FinOps, limites e roteamento
# ============================================================================
# Subconjunto seguro das Settings (nunca segredos/DSNs/chaves). Ver api/runtime_config.py.


@router.get("/admin/config", dependencies=[_ADMIN])
async def admin_get_config() -> dict:
    """Config efetiva editável (schema dos campos + valores atuais)."""
    return runtime_config.effective_config()


@router.put("/admin/config", dependencies=[_ADMIN])
async def admin_update_config(body: dict[str, Any]) -> dict:
    """Valida, persiste e aplica alterações em tempo real. Retorna a config efetiva."""
    try:
        config, changed = runtime_config.update_config(body)
    except ValueError as exc:
        raise HTTPException(422, str(exc)) from exc
    AuditTrail().log_event("admin_config_updated", status="ok", detail={"campos": changed})
    return config
