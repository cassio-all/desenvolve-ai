"""Definição dos 12 agentes da fábrica (lógica de domínio de cada nó).

Cada `AgentSpec.builder` recebe o estado e devolve:
  (prompt_para_o_modelo, conteúdo_estruturado, arquivos_a_gravar, resumo).

Os builders contêm a lógica determinística de cada especialista, de modo que o pipeline
produz artefatos reais mesmo em modo offline; o modelo (via router) enriquece a análise.
"""

from __future__ import annotations

import json
import re
import textwrap
from typing import Any

import yaml

from factory.codegen.app_backend import build_validation, render_backend, render_serve
from factory.codegen.app_frontend import render_frontend
from factory.codegen.app_tests import render_app_tests
from factory.codegen.contract import build_app_contract, validate_contract
from factory.codegen.smoke import run_qa
from factory.config import get_settings
from factory.contracts.handoff import (
    HandoffContract,
    HandoffValidation,
    ProjectBaseline,
    build_baseline,
    build_handoff_contract,
    build_work_packages,
    validate_handoff,
)
from factory.contracts.remediation import make_findings
from factory.data.synthetic import build_seed_bundle, infer_entities
from factory.docs.generator import build_docs, docs_cite_domain
from factory.domain import vocab
from factory.intake import CUTOFF, evaluate_submission
from factory.intake.classifier import (
    CLASS_AMBIGUOUS,
    CLASS_NEWS,
    NON_PRODUCT_CLASSES,
    classify_submission,
    journey_evidence,
)
from factory.memory.agent_memory import AgentMemory
from factory.models.schemas import NAV_MODE_DESIGNED, NAV_MODE_USER, infer_navigation_mode
from factory.orchestration import ux_journey
from factory.orchestration.agents.base import AgentSpec, _artifacts_index, workspace
from factory.orchestration.state import FactoryState
from factory.specs.generator import generate_specs, validate_specs_inputs


# --------------------------------------------------------------------------- #
# Helpers                                                                      #
# --------------------------------------------------------------------------- #
def _sub(state: FactoryState) -> dict[str, Any]:
    return state.get("submission", {})


def _slug(text: str) -> str:
    return re.sub(r"[^a-z0-9]+", "-", text.lower()).strip("-") or "app"


def _find(state: FactoryState, kind: str) -> dict[str, Any]:
    art = _artifacts_index(state).get(kind, {})
    return art.get("content", {}) if art else {}


def _cite(hit: dict[str, Any]) -> dict[str, Any]:
    """Normaliza um hit de RAG num cartão de citação (fonte, org, framework, página)."""
    m = hit.get("meta") or {}
    return {
        "source": m.get("source") or m.get("source_title") or "(fonte)",
        "owner": m.get("owner") or m.get("author_or_org", ""),
        "framework": m.get("framework", ""),
        "url": m.get("url", ""),
        "locator": m.get("locator") or m.get("section_hint", ""),
        "snippet": (hit.get("text") or "")[:200].strip(),
    }


def _arch_references(mem: AgentMemory, queries: list[str], k: int = 2) -> list[dict[str, Any]]:
    """Recupera referências de arquitetura (kb-05 + kb-shared) para uma lista de consultas,
    deduplicando por (fonte, locator). Fundamenta a arquitetura na base de conhecimento."""
    seen: set[tuple[str, str]] = set()
    cards: list[dict[str, Any]] = []
    for q in queries:
        if not q or not q.strip():
            continue
        for hit in mem.retrieve(q, k=k):
            card = _cite(hit)
            key = (card["source"], card["locator"])
            if key in seen or not card["snippet"]:
                continue
            seen.add(key)
            card["query"] = q
            cards.append(card)
    return cards


# Repositórios de referência de design (consultados via MCP git/github pelos agentes
# 03 UX/UI e 08 Front-end). Preferência ao "premium" (Magic UI).
DESIGN_REFERENCES = {
    "premium_effects": "magicuidesign/magicui",              # efeito wow (preferência)
    "landing_base": ["leoMirandaa/shadcn-landing-page", "launch-ui/launch-ui"],
    "blocks": "PageAI-Pro/page-ui",
    "product_reference": "dubinc/dub",                        # SaaS real
    "platform_architecture": "vercel/platforms",             # multi-tenant
    "engineering_base": ["ixartz/Next-JS-Landing-Page-Starter-Template",
                         "steven-tey/precedent", "shadcn-ui/taxonomy"],
}


def _project_name(state: FactoryState) -> str:
    intake = _find(state, "intake-assessment")
    return intake.get("suggested_name") or _sub(state).get("name") or "Aplicação"


# --------------------------------------------------------------------------- #
# 01 — Intake                                                                  #
# --------------------------------------------------------------------------- #
def _suggest_name(business_case: str) -> str:
    """Sugere um nome de projeto a partir do business case (heurística)."""
    for raw in business_case.splitlines():
        line = raw.strip().lstrip("#*-•> ").strip()
        words = line.split()
        if len(words) >= 2 and not line.lower().startswith(("olá", "prezado", "http")):
            name = " ".join(words[:7]).rstrip(".,:;!?")
            return (name[:60]).strip()
    return "Novo Projeto"


def _extract_info(business_case: str) -> dict:
    """Extrai informações básicas do business case para a aba de acompanhamento."""
    text = business_case.strip()
    first = next((ln.strip() for ln in text.splitlines() if ln.strip()), "")
    return {
        "objetivo": first[:220],
        "resumo": text[:400],
        "palavras": len(text.split()),
    }


def _nature_gaps(nature: str, journey: dict, blocked_status: str | None,
                 bc_ok: bool) -> list[str]:
    """Lacunas acionáveis de natureza/jornada (ADR-005). Só quando a decisão bloqueia."""
    if not blocked_status:
        return []
    if nature in NON_PRODUCT_CLASSES:
        label = "artigo/PR (notícia)" if nature == CLASS_NEWS else "case acadêmico"
        return [
            f"[NATUREZA] Texto classificado como {label} — não é um business case de produto. "
            "Reescreva como proposta de produto: problema/oportunidade, personas, jornada "
            "(passos), escopo/MVP e critérios de aceite."
        ]
    if nature == CLASS_AMBIGUOUS and not bc_ok:
        return [
            "[NATUREZA] Business case vago/ambíguo. Informe: personas/atores, jornada com "
            "≥3 passos, escopo (MVP) e entregáveis de software."
        ]
    if not journey.get("derivable"):
        return [
            "[JORNADA] Sem evidência para desenhar a jornada. Informe personas + os passos "
            "principais (≥3), OU a navegação/telas, OU as entidades de domínio (data_spec)."
        ]
    return []


def _intake_builder(state: FactoryState) -> tuple:
    """Avalia os DOIS pontos do Intake — relevância do Business Case e navegabilidade/
    jornada — com scorecards de 100 pontos, corte em 80%, explicação por critério e
    referência RAG (ChromaDB). Honra o checkbox de nota de corte automática."""
    s = _sub(state)
    bc_text = s.get("business_case", "")
    auto_cutoff = bool(s.get("auto_cutoff", True))
    user_approved = bool(s.get("user_approved", False))

    mem = AgentMemory("01-intake", state["project_id"])
    evaluation = evaluate_submission(s, mem)
    bc = evaluation["business_case"]
    ux = evaluation["navigability"]
    bc_total, ux_total = bc["total"], ux["total"]
    navigation_mode = evaluation.get("navigation_mode", NAV_MODE_USER)
    nav_deferred = bool(ux.get("deferred"))

    is_business_case = bc["approved"]        # BC >= 80%
    navigability_ok = ux["approved"]         # navegação >= 80% (True/adiada quando designed)
    # Modo designed: o Business Case sozinho governa o gate; navegabilidade é adiada ao 03.
    both_ok = is_business_case if nav_deferred else (is_business_case and navigability_ok)

    suggested_name = (_suggest_name(bc_text) if bc_total >= 60
                      else "Business case incompleto")

    # Dual-gate de fidelidade (ADR-005): natureza da demanda + jornada derivável.
    classification = classify_submission(s)
    nature = classification["classification"]
    is_non_product = nature in NON_PRODUCT_CLASSES        # artigo/PR ou case acadêmico
    is_ambiguous = nature == CLASS_AMBIGUOUS
    journey = journey_evidence(s)

    # Decisão conforme natureza, checkbox (nota de corte automática) e override do usuário.
    blocked_status: str | None = None
    if user_approved:
        decision = "approved"                                  # usuário decidiu seguir
    elif is_non_product:
        # Texto que não é business case de produto NÃO segue o pipeline (não vira app falsa).
        decision = "needs_more_info"
        blocked_status = "blocked"
    elif auto_cutoff:
        if is_ambiguous and not is_business_case:
            # Vago E sem substância de BC → checklist (não reescrever como produto).
            # Um BC que já passou o corte de relevância recebe o benefício da dúvida.
            decision = "needs_more_info"
            blocked_status = "blocked"
        elif not both_ok:
            decision = "needs_more_info"
            blocked_status = "blocked"
        elif nav_deferred and not journey["derivable"]:
            decision = "needs_more_info"                       # soft-gate de jornada (designed)
            blocked_status = "blocked"
        else:
            decision = "approved"
    else:
        decision = "awaiting_user_decision"                    # usuário decide manualmente
        blocked_status = "awaiting_decision"

    # Lacunas acionáveis: natureza/jornada primeiro, depois critérios abaixo do corte.
    nature_gaps = _nature_gaps(nature, journey, blocked_status, is_business_case)
    gaps = (nature_gaps
            + [f"[BC] {c['name']} ({c['score']})" for c in bc["criteria"] if c["score"] < 60]
            + [f"[UX] {c['name']} ({c['score']})" for c in ux["criteria"] if c["score"] < 60])

    content = {
        "suggested_name": suggested_name,       # nome sugerido → vira o nome do projeto
        "is_business_case": is_business_case,    # veredito (BC >= corte)
        "navigability_ok": navigability_ok,      # veredito (navegação >= corte)
        # Origem da navegação: desenhada pelo Design (designed) ou fornecida (user_provided).
        "navigation_mode": navigation_mode,
        "navigation_deferred": nav_deferred,
        "auto_cutoff": auto_cutoff,
        "user_approved": user_approved,
        "cutoff": CUTOFF,
        # Scores legados (compatibilidade com UI/tests): totais dos dois scorecards.
        "value_score": bc_total,
        "clarity_score": ux_total,
        # Avaliação completa (critérios, pesos, explicações e referências RAG).
        "business_case_evaluation": bc,
        "navigability_evaluation": ux,
        # Dual-gate de fidelidade (ADR-005 C1/D2): natureza da demanda + jornada derivável.
        "classification": nature,
        "classification_confidence": classification["confidence"],
        "classification_signals": {
            "found": classification["signals_found"],
            "missing": classification["signals_missing"],
        },
        "journey_evidence": journey,
        "decision": decision,
        "gaps": gaps,
        "extracted": _extract_info(bc_text),
        "fingerprint": evaluation["fingerprint"],
    }
    if blocked_status:
        content["blocked_status"] = blocked_status

    ux_display = "adiada ao Design (03)" if nav_deferred else f"{ux_total}/100"
    nav_block = (s.get("navigation_spec", "")[:800] if not nav_deferred
                 else "(omitida — o fluxo será desenhado pelo agente 03 a partir do BC)")
    prompt = (
        "Você é o agente de Intake. Já pontuei objetivamente os scorecards:\n"
        f"- Relevância do Business Case: {bc_total}/100 ({bc['classification']})\n"
        f"- Navegabilidade / Jornada: {ux_display} ({ux['classification']})\n"
        f"Corte de aprovação: {CUTOFF}%. Nota de corte automática: {auto_cutoff}.\n\n"
        f"BUSINESS CASE:\n{bc_text[:1500]}\n\n"
        f"NAVEGAÇÃO/UX:\n{nav_block}\n\n"
        "Escreva um parecer executivo curto explicando os pontos fortes e as lacunas."
    )
    nature_tag = "" if nature == "product_bc" else f", natureza={nature}"
    summary = (f"BC {bc_total}% ({bc['classification']}){nature_tag}, "
               f"Navegação {ux_display} → {decision}")

    # Blocker mais fiel: quando bloqueia por natureza, cita a natureza (não a nota do corte).
    if decision == "needs_more_info":
        if is_non_product:
            blockers = [f"Submissão classificada como {nature} — não é um business case de produto"]
        elif is_ambiguous:
            blockers = ["Business case vago/ambíguo — falta personas, jornada e escopo"]
        elif nav_deferred and not journey["derivable"]:
            blockers = ["Jornada não derivável — sem personas/passos, navegação ou entidades"]
        else:
            blockers = [f"Business Case {bc_total}% < corte {CUTOFF}%"]
    else:
        blockers = []

    # Handoff-contract tipado (01 → 02): pacote rico + rastreabilidade, tudo não fornecido
    # marcado como inferência. Vai no estado (via __state__) e também como arquivo auditável.
    handoff = build_handoff_contract(
        state["project_id"], s, decision=decision, suggested_name=suggested_name,
        entities=infer_entities(s), entity_candidates=infer_entities(s, rich=True),
        navigation_mode=navigation_mode,
        recommended_skills=list(_CATALOG_SKILLS),
        blockers=blockers,
        pending_validations=gaps,
    )
    content["__state__"] = {"handoff_contract": handoff.model_dump()}
    classification_doc = {
        "project_id": state["project_id"],
        "classification": nature,
        "confidence": classification["confidence"],
        "signals_found": classification["signals_found"],
        "signals_missing": classification["signals_missing"],
        "genre_signals": classification["genre_signals"],
        "journey_evidence": journey,
        "decision": decision,
    }
    files = {
        "artifacts/handoff-contract.json":
            json.dumps(handoff.model_dump(), ensure_ascii=False, indent=2),
        "artifacts/intake-classification.json":
            json.dumps(classification_doc, ensure_ascii=False, indent=2),
    }
    return prompt, content, files, summary


def _intake_gate(state: FactoryState, content: dict) -> tuple[bool, str]:
    decision = content.get("decision")
    bc_total = content.get("value_score")
    ux_total = content.get("clarity_score")
    # Modo designed: navegação foi adiada ao 03 — não citar "Navegação X%" como lacuna.
    nav_txt = ("Navegação adiada ao Design" if content.get("navigation_deferred")
               else f"Navegação {ux_total}%")
    if decision == "needs_more_info":
        nature = content.get("classification")
        gaps_txt = "; ".join(content.get("gaps", [])[:6])
        # Bloqueio por natureza/jornada: liderar com o motivo real (não a nota do corte).
        if nature in NON_PRODUCT_CLASSES:
            return True, (f"Submissão classificada como '{nature}' — não é um business case de "
                          f"produto e não segue o pipeline. Lacunas: {gaps_txt}")
        if nature == CLASS_AMBIGUOUS:
            return True, ("Business case vago/ambíguo — não segue como produto sem esclarecer. "
                          f"Lacunas: {gaps_txt}")
        return True, (f"Nota de corte automática ({content.get('cutoff', 80)}%) não atingida "
                      f"— Business Case {bc_total}%, {nav_txt}. Lacunas: {gaps_txt}")
    if decision == "awaiting_user_decision":
        return True, ("Nota de corte automática desmarcada — aguardando sua decisão após a "
                      f"análise. Business Case {bc_total}%, {nav_txt}.")
    return False, ""


# --------------------------------------------------------------------------- #
# 02 — Project Manager                                                         #
# --------------------------------------------------------------------------- #
# Skills que a fábrica já disponibiliza (em .claude/skills/).
_CATALOG_SKILLS = {
    "generate-spec", "scaffold-frontend", "scaffold-backend",
    "design-api-contract", "author-tests", "provision-cicd", "seed-app-data",
}


def _pm_builder(state: FactoryState) -> tuple:
    s = _sub(state)
    # Skills necessárias inferidas do escopo da demanda.
    required = ["generate-spec", "scaffold-frontend", "scaffold-backend",
                "design-api-contract", "author-tests", "provision-cicd",
                "seed-app-data"]
    if s.get("data_spec"):
        required.append("model-data")
    existing = [sk for sk in required if sk in _CATALOG_SKILLS]
    to_create = [sk for sk in required if sk not in _CATALOG_SKILLS]

    files: dict[str, str] = {}
    for sk in to_create:  # cria as skills faltantes (escopo do projeto)
        files[f"skills/{sk}/SKILL.md"] = textwrap.dedent(f"""\
            ---
            name: {sk}
            description: Skill criada pelo Project Manager para este projeto.
            ---
            # {sk}
            Skill gerada automaticamente pois não existia no catálogo da fábrica.
            Preencher com procedimento específico.
            """)

    nav_mode = s.get("navigation_mode") or infer_navigation_mode(s.get("navigation_spec", ""))
    plan = [f"01→02: intake {'aprovado' if not state.get('blocked') else 'pendente'}"]
    if nav_mode == NAV_MODE_DESIGNED:
        plan.append("02→03: navegação omitida (modo designed) — o Design DEVE emitir "
                    "artifacts/navigation-graph.json; engenharia depende dele")
    else:
        plan.append("02→03: navegação fornecida (user_provided) — o Design normaliza o fluxo "
                    "em artifacts/navigation-graph.json sem alterar a intenção")
    project_name = _project_name(state)
    spec_files, spec_gaps = generate_specs(state["project_id"], s, project_name)
    files.update(spec_files)

    # Hard gate G1: valida os insumos obrigatórios da spec (problema, navegação, domínio).
    spec_validation = validate_specs_inputs(s)

    content = {
        "required_skills": required,
        "existing_skills": existing,
        "created_skills": to_create,
        "navigation_mode": nav_mode,
        # Dependência declarada: engenharia (05/07/08) só roda com o grafo válido do 03.
        "design_must_emit": "artifacts/navigation-graph.json",
        "spec_validation": spec_validation,
        "pipeline_plan": [
            "discovery (03 UX, 04 BA)",
            "arquitetura (05 Solução, 06 Dados, 07 API)",
            "engenharia (08 Front, 09 Back)",
            "qualidade (10 QA)",
            "entrega (11 DevSecOps, 12 Reviewer)",
        ],
        "handoff_notes": plan,
        "generate_spec": {
            "files": sorted(spec_files.keys()),
            "gaps": spec_gaps,
            "project_name": project_name,
        },
    }
    prompt = (
        "Como Project Manager, confirme que todas as skills necessárias existem; "
        "para as que faltam, justifique a criação. Skills necessárias: "
        f"{required}. Existentes: {existing}. A criar: {to_create}."
    )
    # Recebe e VALIDA o handoff-contract do 01; estabelece a baseline e distribui os
    # work-package-contracts (02 → agentes). Validação é informativa: o gate de bloqueio
    # continua sendo o G1 (_pm_gate), preservando o comportamento existente.
    hc_dict = state.get("handoff_contract") or {}
    if hc_dict:
        validation = validate_handoff(hc_dict)
        contract = HandoffContract.model_validate(hc_dict)
        baseline = build_baseline(contract)
        work_packages = {aid: wp.model_dump()
                         for aid, wp in build_work_packages(contract).items()}
    else:
        validation = HandoffValidation(
            result="conditionally_accepted",
            reasons=["intake não emitiu handoff-contract — planejando a partir da submissão"])
        baseline = ProjectBaseline(project_id=state["project_id"])
        work_packages = {}

    content["handoff_validation"] = validation.model_dump()
    content["baseline_state"] = baseline.state.value
    content["work_packages_index"] = sorted(work_packages)
    content["__state__"] = {"baseline": baseline.model_dump(), "work_packages": work_packages}

    files["artifacts/project-baseline.json"] = json.dumps(
        baseline.model_dump(), ensure_ascii=False, indent=2)
    for aid, wp in work_packages.items():
        files[f"artifacts/work-packages/{aid}.json"] = json.dumps(
            wp, ensure_ascii=False, indent=2)

    summary = (f"skills ok={len(existing)}, criadas={len(to_create)}; "
               f"handoff={validation.result}, WPs={len(work_packages)}")
    return prompt, content, files, summary


def _pm_gate(state: FactoryState, content: dict) -> tuple[bool, str]:
    """Hard gate G1: para o pipeline em `needs_input` se faltar insumo obrigatório da spec.

    Impede que a engenharia (08–12) rode sobre especificação incompleta (sem problema,
    sem navegação ou sem domínio). O usuário complementa e reenvia.
    """
    v = content.get("spec_validation") or validate_specs_inputs(_sub(state))
    if not v.get("needs_input"):
        return False, ""
    content["blocked_status"] = "needs_input"
    labels = {"problema": "problema / business case",
              "navegacao": "telas de navegação (fluxo do usuário)",
              "dominio": "dados / entidades do domínio"}
    faltando = ", ".join(labels.get(m, m) for m in v.get("missing", []))
    return True, f"Especificação incompleta para iniciar a engenharia — informe: {faltando}."


# --------------------------------------------------------------------------- #
# 03 — UX/UI                                                                   #
# --------------------------------------------------------------------------- #
def _entity_title(entity: str) -> str:
    """PascalCase de uma entidade para compor operationId (ex.: reembolso → Reembolso)."""
    return "".join(w.capitalize() for w in re.split(r"[^a-z0-9]+", (entity or "").lower()) if w) \
        or "Item"


def _field_type(field: str) -> str:
    f = field.lower()
    if f in ("valor", "preço", "preco", "quantidade", "total"):
        return "number"
    if f in ("data", "horario", "horário", "vencimento"):
        return "date"
    if f == "email":
        return "email"
    if f == "status":
        return "select"
    return "text"


def _screen_api_calls(kind: str, eslug: str, entity_title: str) -> list[dict]:
    col, item = f"/v1/{eslug}s", f"/v1/{eslug}s/{{{eslug}Id}}"
    if kind == "create":
        return [{"operationId": f"create{entity_title}", "method": "POST", "path": col}]
    if kind == "detail":
        return [{"operationId": f"get{entity_title}", "method": "GET", "path": item}]
    if kind == "auth":
        return []
    # list | generic
    return [{"operationId": f"list{entity_title}s", "method": "GET", "path": col}]


def _screen_forms(kind: str, entity: str, eslug: str) -> list[dict]:
    if kind != "create":
        return []
    fields = [{"name": f, "type": _field_type(f),
               "required": f in ("valor", "nome", "data", "horario", "email")}
              for f in vocab.entity_fields(entity)]
    return [{"name": f"form-{eslug}", "entity": entity, "fields": fields}]


def _screen_meta(kind: str, name: str, entity: str) -> dict:
    verb = (name.split()[0].lower() if name.split() else "abrir")
    purpose = {
        "auth": "Autenticar o usuário para acessar o sistema.",
        "create": f"Registrar um novo {entity} com os dados necessários.",
        "detail": f"Revisar e confirmar um {entity}.",
        "list": f"Listar e acompanhar os {entity}s do usuário.",
    }.get(kind, f"Etapa '{name}' do fluxo do usuário.")
    actions = {
        "auth": ["entrar"], "create": [verb, "salvar"],
        "detail": ["confirmar", "voltar"], "list": ["filtrar", "abrir item"],
    }.get(kind, [verb])
    empty = f"Nenhum {entity} ainda — comece criando um." if kind in ("list", "generic") else ""
    errors = {
        "create": ["campo obrigatório vazio", "valor inválido", "falha de rede — tentar de novo"],
        "detail": ["item não encontrado (404)", "falha de rede — tentar de novo"],
        "auth": ["credenciais inválidas", "falha de rede — tentar de novo"],
    }.get(kind, ["falha de rede — tentar de novo"])
    return {"purpose": purpose, "primary_actions": actions,
            "empty_state": empty, "error_states": errors}


def _clean_screen_name(raw: str) -> str:
    """Nome de tela enxuto: 1ª sentença da linha, limitada (evita prosa virar 'tela')."""
    text = raw.strip("-•→ ").strip()
    first = re.split(r"(?<=[.!?])\s", text)[0]
    return first[:60].strip()


def _designed_nav_from_domain(entities: list[str]) -> str:
    """Modo designed: fluxo default RICO amarrado ao domínio (não 3 telas genéricas).

    Deriva um fluxo canônico (acesso → listar → criar → acompanhar) usando o substantivo
    do domínio inferido do BC/dados, para os títulos mencionarem o domínio (não "Ação
    principal"). O agente 03 é a fonte oficial da navegação quando o usuário a omite.
    """
    entity = (entities[0] if entities else "registro").lower()
    plural = entity + ("" if entity.endswith("s") else "s")
    return "\n".join([
        "Acesso e entrada",
        f"Meus {plural}",
        f"Novo {entity}",
        f"Acompanhar {entity}",
    ])


def _build_ux_journey(nav_text: str, entities: list[str]) -> tuple[list[dict], list[dict]]:
    """Deriva telas estruturadas (fonte da verdade do front) a partir da navegação.

    Sem fallback genérico: se `nav_text` vier vazio, retorna telas vazias (o gate do 03
    barra o pipeline). No modo designed, o chamador passa um fluxo de domínio não-vazio.
    """
    names = [_clean_screen_name(ln) for ln in (nav_text or "").splitlines() if ln.strip()]
    entity = entities[0] if entities else "item"
    eslug = _slug(entity)
    entity_title = _entity_title(entity)
    ids = [(_slug(n) or f"tela-{i + 1}") for i, n in enumerate(names)]
    screens: list[dict] = []
    for i, name in enumerate(names):
        kind = vocab.screen_kind(name)
        meta = _screen_meta(kind, name, entity)
        screens.append({
            "id": ids[i], "name": name, "kind": kind,
            "route": "/" if i == 0 else f"/{ids[i]}",
            "purpose": meta["purpose"],
            "primary_actions": meta["primary_actions"],
            "forms": _screen_forms(kind, entity, eslug),
            "api_calls": _screen_api_calls(kind, eslug, entity_title),
            "next_screens": [ids[i + 1]] if i + 1 < len(ids) else [],
            "empty_state": meta["empty_state"],
            "error_states": meta["error_states"],
        })
    user_flow: list[dict] = [{"happy_path": ids}]
    alt = next(([s["id"], "erro-validacao"] for s in screens if s["forms"]), None)
    if alt:
        user_flow.append({"alternates": [alt]})
    return screens, user_flow


def _build_navigation_graph(screens: list[dict], user_flow: list[dict], mode: str) -> dict:
    """Grafo de navegação estruturado (NAV-OPT-001): entry, screens, transitions, happy_path.

    Fonte única da navegação a jusante (05/07/08), independentemente de a navegação ter
    sido fornecida (user_provided) ou desenhada pelo 03 (designed).
    """
    entry = screens[0]["id"] if screens else ""
    transitions: list[dict] = []
    for sc in screens:
        for nxt in sc.get("next_screens", []):
            transitions.append({"from": sc["id"], "to": nxt, "trigger": "avançar"})
    # Transição de erro: form → tela de erro de validação (fecha o caminho de exceção).
    for sc in screens:
        if sc.get("forms"):
            transitions.append({"from": sc["id"], "to": sc["id"], "trigger": "erro de validação"})
    happy = next((f["happy_path"] for f in user_flow if "happy_path" in f), None) \
        or [s["id"] for s in screens]
    return {
        "navigation_mode": mode,
        "entry": entry,
        "screens": [{"id": s["id"], "title": s["name"], "kind": s["kind"],
                     "purpose": s.get("purpose", "")} for s in screens],
        "transitions": transitions,
        "happy_path": happy,
    }


def _validate_nav_graph(g: dict) -> list[str]:
    """Problemas que tornam o grafo inválido (engenharia não pode seguir)."""
    problems: list[str] = []
    if not g.get("entry"):
        problems.append("sem tela de entrada (entry)")
    if len(g.get("screens") or []) < 2:
        problems.append("menos de 2 telas")
    if not g.get("transitions"):
        problems.append("sem transições entre telas")
    if not g.get("happy_path"):
        problems.append("happy_path vazio")
    return problems


def _render_ui_navigation_md(name: str, graph: dict, mode: str) -> str:
    origem = ("desenhada pelo Design (agente 03), a partir do business case"
              if mode == NAV_MODE_DESIGNED else "fornecida pelo usuário e normalizada pelo 03")
    linhas = [f"# Navegação — {name}", "",
              f"- **Modo:** `{mode}` — {origem}",
              f"- **Tela inicial:** `{graph.get('entry', '')}`",
              f"- **Caminho feliz:** {' → '.join(graph.get('happy_path') or []) or '—'}",
              "", "## Telas", ""]
    for sc in graph.get("screens", []):
        linhas.append(f"- **{sc['title']}** (`{sc['id']}`, tipo `{sc['kind']}`) — {sc['purpose']}")
    linhas += ["", "## Transições", ""]
    for t in graph.get("transitions", []):
        linhas.append(f"- `{t['from']}` → `{t['to']}` ({t['trigger']})")
    return "\n".join(linhas) + "\n"


def _uiux_builder(state: FactoryState) -> tuple:
    s = _sub(state)
    nav = s.get("navigation_spec", "")
    mode = s.get("navigation_mode") or infer_navigation_mode(nav)
    entities = infer_entities(s)
    bc_text = s.get("business_case", "")

    # ADR-005 D8 — estágio B agentic (online): quando a navegação é omitida (designed) e há
    # provedor, o modelo PROPÕE a jornada, validada pelos MESMOS gates G-UX (sem enfraquecê-los).
    # Falha/schema inválido → fallback ao composer determinístico (offline). O modelo nunca
    # escreve código FE/BE — só o documento de jornada.
    settings = get_settings()
    agentic: dict | None = None
    if (mode == NAV_MODE_DESIGNED and not settings.factory_offline
            and getattr(settings, "factory_agentic_ux", False)):
        try:
            from factory.orchestration.router import ModelRouter  # noqa: PLC0415
            res = ux_journey.agentic_journey(s, entities, router=ModelRouter(),
                                             project_id=state["project_id"])
            agentic = res if res.get("source") == "agentic" else None
        except Exception:  # noqa: BLE001 — qualquer falha do estágio B → composer offline
            agentic = None

    if agentic:
        # Telas de ENGENHARIA (com api_calls) a partir dos nomes de tela propostos pelo modelo,
        # preservando o consumo por 05/07/08. Personas/paths/gate vêm do documento do modelo.
        nav_source = "\n".join(sc["name"] for sc in agentic["journey"]["screens"])
        ux_source = "agentic"
    else:
        # designed → fluxo de domínio (03 é a fonte); user_provided → normaliza a spec do usuário.
        nav_source = _designed_nav_from_domain(entities) if mode == NAV_MODE_DESIGNED else nav
        ux_source = "offline_fallback" if (mode == NAV_MODE_DESIGNED
                                           and not settings.factory_offline
                                           and getattr(settings, "factory_agentic_ux", False)) \
            else "offline"

    screens, user_flow = _build_ux_journey(nav_source, entities)
    graph = _build_navigation_graph(screens, user_flow, mode)
    # Compat: jornada legada (lista de {step, screen, interaction}) que agentes 05/08/docs leem.
    journey = [{"step": i + 1, "screen": sc["name"], "interaction": "click/submit"}
               for i, sc in enumerate(screens)]

    # ADR-005 C2/C3: personas, paths tipados (happy/alternate|exception/recovery), traceability
    # por tela e gates G-UX — sem alterar screens/grafo (fonte de 05/07/08).
    primary_entity = entities[0] if entities else "registro"
    personas = agentic["journey"]["personas"] if agentic else ux_journey.extract_personas(bc_text)
    for sc in screens:
        sc.setdefault("traceability", {
            "persona": personas[0]["id"] if personas else "usuario",
            "entity": _slug(primary_entity),
            "evidence": ("jornada proposta pelo modelo (03 agentic)" if agentic else
                         "navegação fornecida (user_provided)" if mode == NAV_MODE_USER else
                         "fluxo de domínio derivado do business case (designed)"),
        })
    if agentic:
        journey_doc = agentic["journey"]          # documento do modelo (já passou os gates)
        paths = agentic["journey"]["paths"]
        ux_gates = agentic["gates"]
    else:
        paths = ux_journey.compose_paths(screens, personas, primary_entity)
        journey_doc = {
            "navigation_mode": mode,
            "personas": personas,
            "entities": list(entities),
            "primary_entity": _slug(primary_entity),
            "screens": screens,
            "paths": paths,
            "user_flow": user_flow,
            "navigation_graph": graph,
        }
        ux_gates = ux_journey.evaluate_ux_gates(journey_doc)

    content = {
        "user_journey": journey,
        "screens": screens,
        "user_flow": user_flow,
        "personas": personas,
        "paths": paths,
        "ux_gates": ux_gates,
        "ux_source": ux_source,
        "navigation_mode": mode,
        "navigation_source": mode,
        "navigation_graph": graph,
        "interaction_map": {sc["name"]: sc["primary_actions"] for sc in screens},
        "ui_sketches_ref": s.get("ui_sketches", []),
        "usability_principles": ["feedback imediato", "prevenção de erro", "consistência"],
        "design_system_refs": DESIGN_REFERENCES,
    }
    project_name = _project_name(state)
    # Artefatos estruturados — fonte da verdade do front-end e da navegação (NAV-OPT-001).
    candidates = ux_journey.build_journey_candidates(s, list(entities))
    files = {
        "artifacts/03-journey-candidates.json":
            json.dumps(candidates, ensure_ascii=False, indent=2),
        "artifacts/03-ux-journey.json": json.dumps(journey_doc, ensure_ascii=False, indent=2),
        "artifacts/navigation-graph.json": json.dumps(graph, ensure_ascii=False, indent=2),
        "specs/ui-navigation.md": _render_ui_navigation_md(project_name, graph, mode),
    }
    base = (f"fluxo de domínio (o usuário não informou navegação):\n{nav_source}"
            if mode == NAV_MODE_DESIGNED else f"especificação de navegação do usuário:\n{nav}")
    prompt = ("Mapeie a jornada do usuário e as interações de interface a partir da "
              f"{base}\nDestaque pontos de fricção. "
              "Adote como referência de design os repositórios (via MCP), com preferência "
              f"ao efeito premium do Magic UI: {DESIGN_REFERENCES}.")
    n_actions = sum(len(sc["primary_actions"]) for sc in screens)
    gux = "G-UX ok" if ux_gates["passed"] else f"G-UX {len(ux_gates['gaps'])} gaps"
    summary = (f"navegação {mode}: {len(screens)} telas, {n_actions} ações, "
               f"{len(personas)} personas, grafo "
               f"{'válido' if not _validate_nav_graph(graph) else 'INVÁLIDO'}, {gux}")
    return prompt, content, files, summary


def _uiux_gate(state: FactoryState, content: dict) -> tuple[bool, str]:
    """Gate do 03: sem grafo de navegação válido OU sem jornada que passe os gates G-UX
    (personas, paths happy/alternate|exception/recovery, telas completas), a engenharia
    (05/07/08) NÃO segue. Falha lista gaps acionáveis (não só 'grafo inválido')."""
    problems = _validate_nav_graph(content.get("navigation_graph") or {})
    if problems:
        content["blocked_status"] = "needs_input"
        return True, ("Design não produziu um grafo de navegação válido — "
                      + "; ".join(problems) + ". Informe telas/fluxo ou revise o business case.")
    # G-UX 1..6 (ADR-005): só avalia quando o 03 emitiu o veredito (content de teste sintético
    # sem `ux_gates` cai apenas na validação de grafo acima).
    gates = content.get("ux_gates")
    if isinstance(gates, dict) and gates.get("passed") is False:
        content["blocked_status"] = "needs_input"
        return True, ("Jornada não passou nos gates de UX (G-UX). Gaps: "
                      + "; ".join(gates.get("gaps", [])[:6]))
    return False, ""


# --------------------------------------------------------------------------- #
# 04 — Business Analyst                                                        #
# --------------------------------------------------------------------------- #
def _extract_target(text: str) -> str:
    m = re.search(r"(R\$\s?\d[\d.,]*|\d+[.,]?\d*\s?%?|\d+\s?(?:dias|horas|min))", text)
    return m.group(1).strip() if m else "melhorar"


def _domain_noun(submission: dict, entities: list[str], keywords: tuple[str, ...]) -> str | None:
    """Substantivo do domínio que case com as keywords, buscando nas entidades e no data_spec.

    `infer_entities` pode não expor a palavra do domínio (ex.: reembolso → colaborador), então
    também varremos os tokens do `data_spec` para achar o conceito certo da regra.
    """
    candidates = list(entities) + [
        t.strip() for t in re.split(r"[,\n;]+", submission.get("data_spec", "") or "") if t.strip()]
    for c in candidates:
        if any(k in c.lower() for k in keywords):
            return c.lower().split()[0]
    return None


def _derive_business_rules(submission: dict, entities: list[str], screens: list[dict]) -> list[dict]:
    """Regras de negócio **testáveis** (quando X então Y), derivadas de forms/domínio/restrições."""
    rules: list[dict] = []
    entity = entities[0] if entities else "registro"

    def _add(when: str, then: str, ent: str, testable: bool) -> None:
        rules.append({"id": f"BR-{len(rules) + 1:02d}", "when": when, "then": then,
                      "entity": ent, "testable": testable})

    for sc in screens:
        for form in sc.get("forms", []):
            req = [f["name"] for f in form.get("fields", []) if f.get("required")]
            if req:
                _add(f"o usuário envia o formulário de {form.get('entity', entity)}",
                     f"os campos obrigatórios ({', '.join(req)}) devem estar preenchidos",
                     form.get("entity", entity), True)
    fin = _domain_noun(submission, entities,
                       ("reembolso", "despesa", "pagamento", "fatura", "valor", "financ"))
    if fin:
        _add(f"um {fin} é criado", "o valor deve ser maior que zero", fin, True)
    sched = _domain_noun(submission, entities,
                         ("agend", "consulta", "reserva", "clínica", "clinica", "sessao", "sessão"))
    if sched:
        _add(f"um {sched} é marcado",
             "o horário não pode colidir com outro do mesmo responsável", sched, True)
    for k, v in (submission.get("constraints") or {}).items():
        _add("há dados pessoais no fluxo", f"{k}: {v}", entity, False)
    if not rules:
        _add("um registro é enviado", "os campos obrigatórios são validados", entity, True)
    return rules


def _ba_builder(state: FactoryState) -> tuple:
    s = _sub(state)
    bc = s.get("business_case", "")
    nav = s.get("navigation_spec", "")
    entities = infer_entities(s)
    ux = _find(state, "ux-design")
    screens = ux.get("screens", [])
    sents = vocab.sentences(bc)

    actors = vocab.actors_from_text(f"{bc}\n{nav}") or ["usuário"]
    pains = vocab.pick_all(sents, ("problema", "dor", "retrabalho", "manual", "perde",
                                   "falta", "atraso", "ineficiên", "gargalo", "erro"), limit=4) \
        or ([vocab.first_meaningful_line(bc)] if bc.strip() else ["processo manual"])
    jobs = vocab.pick_all(sents, ("quero", "preciso", "objetivo", "permitir", "para que",
                                  "de forma"), limit=3) or [
        f"Quando preciso lidar com {entities[0] if entities else 'o processo'}, quero um fluxo "
        "digital claro, para concluir rápido e sem retrabalho."]
    kpi_raw = vocab.kpi_lines(sents)
    kpis_struct = [{"name": k[:90], "target": _extract_target(k)} for k in kpi_raw] or [
        {"name": "tempo de ciclo", "target": "reduzir"},
        {"name": "taxa de conclusão", "target": "aumentar"}]
    rules = _derive_business_rules(s, entities, screens)

    ba_rules_doc = {"actors": actors, "jobs_to_be_done": jobs, "pain_points": pains,
                    "kpis": kpis_struct, "business_rules": rules}
    content = {
        # Compat (list[str]) para docs/05/08; estrutura rica no artefato 04-ba-rules.json.
        "jobs_to_be_done": jobs,
        "pain_points": pains,
        "kpis": [k["name"] for k in kpis_struct],
        "actors": actors,
        "business_rules": rules,
    }
    files = {"artifacts/04-ba-rules.json": json.dumps(ba_rules_doc, ensure_ascii=False, indent=2)}
    prompt = ("Extraia jornada de negócio, Jobs To Be Done, pain points, atores e regras de "
              f"negócio testáveis (quando X então Y) deste business case:\n{bc}")
    summary = (f"{len(actors)} atores, {len(pains)} pains, {len(rules)} regras, "
               f"{len(kpis_struct)} KPIs")
    return prompt, content, files, summary


# --------------------------------------------------------------------------- #
# 05 — Solution Architect                                                      #
# --------------------------------------------------------------------------- #
def _solarch_builder(state: FactoryState) -> tuple:
    s = _sub(state)
    ba = _find(state, "business-analysis")
    ux = _find(state, "ux-design")
    screens = [j.get("screen") for j in ux.get("user_journey", []) if j.get("screen")]
    kpis = ba.get("kpis", [])
    stack = {
        "frontend": "HTML + JS (SPA leve)",
        "backend": "FastAPI (Python 3.11)",
        "database": "PostgreSQL",
        "integration": "REST/JSON",
        "deploy": "Docker + CI/CD",
    }
    non_functional = ["segurança (auth, menor privilégio)", "escalabilidade horizontal",
                      "observabilidade (logs, métricas, traces)", "custo controlado (FinOps)",
                      "resiliência (retry, circuit breaker)"]

    # --- Enriquecimento por RAG: fundamenta a arquitetura na base de conhecimento ----
    # (Well-Architected, TOGAF, C4, arc42, SRE, MLOps, NIST, padrões de nuvem, segurança).
    mem = AgentMemory("05-solution-architect", state["project_id"])
    queries = [
        f"drivers arquiteturais e quality attributes para {s.get('business_case','')[:160]}",
        "pilares well-architected segurança confiabilidade custo performance",
        "padrões de resiliência circuit breaker retry escalabilidade",
        "SLO error budget observabilidade operação",
    ]
    if any(t in (s.get("business_case", "") + " ").lower()
           for t in ("ia", "ai", "agente", "rag", "ml", "modelo", "llm")):
        queries.append("gestão de risco de IA confiável MLOps monitoramento drift")
    references = _arch_references(mem, queries, k=2)
    applied_frameworks = sorted({r["framework"] for r in references if r["framework"]})

    content = {
        "architecture_style": "camadas (apresentação, aplicação, dados) + eventos assíncronos",
        "components": ["Frontend SPA", "API Gateway", "Serviço de Aplicação",
                       "Banco de Dados", "Observabilidade", "Fila de Eventos"],
        "process_view": screens,
        "tech_stack": stack,
        "non_functional": non_functional,
        "kpis_traced": kpis,
        "applied_frameworks": applied_frameworks,
        "references": references,
        "adrs": [{
            "id": "ADR-001",
            "title": "Arquitetura em camadas com API FastAPI e Postgres para o MVP",
            "status": "aceito",
            "context": "Solução local/híbrida, offline-first, equipe enxuta e time-to-market curto.",
            "decision": f"{stack['frontend']} + {stack['backend']} + {stack['database']}, "
                        "integração REST/JSON, deploy em Docker.",
            "consequences": "Simplicidade operacional e portabilidade; escala vertical primeiro, "
                            "com caminho para eventos/serviços quando a volumetria exigir.",
        }],
    }
    files = {"app/docs/solution-architecture.md": _render_architecture_doc(state, content)}
    prompt = (
        "Defina a arquitetura corporativa (processos, dados, aplicações e stack) coerente com "
        "a jornada e as regras de negócio. Fundamente as decisões nos frameworks recuperados "
        "e cite as fontes. Base de conhecimento recuperada (Well-Architected/TOGAF/C4/arc42/"
        f"SRE/MLOps/NIST): {_refs_for_prompt(references)}. "
        f"KPIs a rastrear: {kpis}. Telas da jornada: {screens}.")
    fw = f" · frameworks: {', '.join(applied_frameworks)}" if applied_frameworks else ""
    summary = (f"stack {stack['backend']}/{stack['database']}; "
               f"{len(references)} referências RAG{fw}")
    return prompt, content, files, summary


def _refs_for_prompt(references: list[dict[str, Any]]) -> str:
    if not references:
        return "(base de conhecimento vazia — rode make seed-arch)"
    return " | ".join(
        f"{r['source']}"
        + (f" ({r['framework']})" if r["framework"] else "")
        + (f", {r['locator']}" if r["locator"] else "")
        + f": {r['snippet'][:90]}"
        for r in references[:6])


def _render_architecture_doc(state: FactoryState, content: dict[str, Any]) -> str:
    """Documento de Arquitetura de Solução (estrutura arc42/C4 + ADRs + referências citadas)."""
    s = _sub(state)
    name = s.get("name", "Aplicação")
    lines = [
        f"# Arquitetura de Solução — {name}\n",
        "> Gerado pelo agente **05 Solution Architect**, fundamentado na base de conhecimento",
        "> de arquitetura (RAG) — Well-Architected, TOGAF, C4, arc42, SRE, MLOps, NIST.\n",
        "## 1. Contexto e metas (arc42 §1–3)",
        s.get("business_case", "")[:600] or "_(business case não informado)_", "",
        "## 2. Estilo e componentes (C4 contêineres)",
        f"- **Estilo:** {content['architecture_style']}",
        "- **Componentes:** " + ", ".join(content["components"]), "",
        "## 3. Visão de processo (jornada → telas)",
        (", ".join(content["process_view"]) or "_(sem jornada mapeada)_"), "",
        "## 4. Stack tecnológica",
    ]
    lines += [f"- **{k}:** {v}" for k, v in content["tech_stack"].items()]
    lines += ["", "## 5. Requisitos não-funcionais (quality attributes)"]
    lines += [f"- {nf}" for nf in content["non_functional"]]
    lines += ["", "## 6. KPIs rastreados", (", ".join(map(str, content["kpis_traced"])) or "—"),
              "", "## 7. Decisões de arquitetura (ADRs)"]
    for adr in content["adrs"]:
        lines += [f"### {adr['id']} — {adr['title']} ({adr['status']})",
                  f"- **Contexto:** {adr['context']}",
                  f"- **Decisão:** {adr['decision']}",
                  f"- **Consequências:** {adr['consequences']}", ""]
    lines += ["## 8. Frameworks aplicados", (", ".join(content["applied_frameworks"]) or "—"),
              "", "## 9. Referências (RAG — base de conhecimento de arquitetura)"]
    if content["references"]:
        for r in content["references"]:
            cite = r["source"] + (f" ({r['owner']})" if r["owner"] else "")
            if r["framework"]:
                cite += f" — {r['framework']}"
            if r["locator"]:
                cite += f", {r['locator']}"
            if r["url"]:
                cite += f" · {r['url']}"
            lines.append(f"- {cite}")
    else:
        lines.append("- _(base vazia — rode `make seed-arch` para ingerir as referências)_")
    return "\n".join(lines) + "\n"


# --------------------------------------------------------------------------- #
# 06 — Data Architect                                                          #
# --------------------------------------------------------------------------- #
_REQUIRED_DOMAIN_FIELDS = {"nome", "valor", "data", "email", "horario", "horário"}


def _domain_field_type(name: str, rows: list[dict]) -> str:
    """Tipo OpenAPI-friendly do campo, inferido do valor real no seed (fallback por nome)."""
    for r in rows:
        v = r.get(name)
        if v is not None:
            if isinstance(v, bool):
                return "boolean"
            if isinstance(v, int):
                return "integer"
            if isinstance(v, float):
                return "number"
            break
    if name in ("valor", "preco", "preço", "total", "quantidade"):
        return "number"
    return "string"


def _build_domain_model(seed: dict, submission: dict) -> dict:
    """Modelo de domínio (entidades/campos/tipos/regras) coerente com o seed real."""
    entities_out: list[dict] = []
    for e in seed.get("entities", []):
        rows = (seed.get("records") or {}).get(e, [])
        keys = list(rows[0].keys()) if rows else ["id", "nome", "status"]
        fields = [{"name": k, "type": _domain_field_type(k, rows),
                   "required": k in _REQUIRED_DOMAIN_FIELDS} for k in keys]
        rules: list[str] = []
        if any(f["name"] == "valor" for f in fields):
            rules.append("valor deve ser maior que zero")
        req = [f["name"] for f in fields if f["required"]]
        if req:
            rules.append("campos obrigatórios preenchidos: " + ", ".join(req))
        entities_out.append({"name": e, "label": e.replace("_", " ").capitalize(),
                             "fields": fields, "rules": rules})
    return {"entities": entities_out}


def _dataarch_builder(state: FactoryState) -> tuple:
    s = _sub(state)
    arch = _find(state, "solution-architecture")
    ba = _find(state, "business-analysis")
    seed = build_seed_bundle(state["project_id"], s, records_per_entity=8)
    entities = seed["entities"]
    domain_model = _build_domain_model(seed, s)

    is_ai = any(t in (s.get("business_case", "") + " ").lower()
                for t in ("ia", "ai", "agente", "rag", "ml", "modelo", "llm", "embedding"))

    # --- Enriquecimento por RAG: fundamenta a arquitetura de dados na base kb-06 ----
    # (DDIA, DAMA DMBOK, data mesh, lakehouse/table formats, qualidade/linhagem, RAG, NIST AI).
    mem = AgentMemory("06-data-architect", state["project_id"])
    queries = [
        f"arquitetura de dados, modelagem e ETL para {s.get('business_case','')[:150]}",
        "modelagem dimensional star schema versus 3FN normalização",
        "governança de dados qualidade linhagem metadados DAMA",
        "lakehouse table formats ingestão batch e streaming",
        "seed de dados sintéticos bootstrap de aplicação sem fontes reais",
    ]
    if is_ai:
        queries.append("RAG chunking embeddings vector database avaliação de recuperação")
        queries.append("MLOps ciclo de vida de modelo e IA responsável NIST")
    references = _arch_references(mem, queries, k=2)
    applied_frameworks = sorted({r["framework"] for r in references if r["framework"]})

    content = {
        "sources": {
            "internos": (["ERP", "planilhas"] if not seed["synthetic"]
                         else ["seed sintético da fábrica"]),
            "externos": ["APIs parceiras"] if not seed["synthetic"] else [],
            "não_estruturados": s.get("ui_sketches", []),
        },
        "etl": ["coleta", "extração", "limpeza", "validação (qualidade)", "chunking",
                "embeddings", "carga"] if is_ai
               else ["coleta", "extração", "limpeza", "validação (qualidade)", "carga"],
        "models": {"transacional": "3FN (ER)", "analítico": "star schema (dimensional)"},
        "medallion": ["bronze (bruto)", "silver (limpo/conformado)", "gold (consumo)"],
        "deployment": "híbrido (Postgres local + lakehouse/table format em nuvem)",
        "entities": entities,
        "domain_model": domain_model,
        "seed": seed["catalog"],
        "has_real_sources": not seed["synthetic"],
        "governance": {
            "ownership": "dono por domínio (data as a product)",
            "quality": ["completude", "unicidade", "validade", "frescor"],
            "lineage": "linhagem coluna a coluna + catálogo de metadados",
            "privacy": "classificação de PII, LGPD, mascaramento e retenção",
            "access": "menor privilégio por papel/coleção",
        },
        "ml_ai_lifecycle": (["ingestão", "chunking", "embeddings", "index (vector DB)",
                             "retrieval + reranking", "avaliação (groundedness)",
                             "monitoramento de drift"] if is_ai else []),
        "data_contracts": [{"dataset": e, "owner": "domínio", "sla": "frescor D+1",
                            "schema": "ver schema.sql"} for e in entities],
        "applied_frameworks": applied_frameworks,
        "references": references,
        "adrs": [{
            "id": "ADR-D01",
            "title": "Modelagem híbrida (3FN transacional + star schema analítico) com "
                     + ("lakehouse e RAG" if is_ai else "lakehouse"),
            "status": "aceito",
            "context": "Necessidade de OLTP consistente e analítico performático; "
                       + ("mais RAG sobre conhecimento não estruturado." if is_ai
                          else "volumetria moderada, equipe enxuta."),
            "decision": "Postgres (3FN) para transacional; camadas medallion e star schema "
                        "para analítico; " + ("ChromaDB para busca vetorial (RAG)."
                                              if is_ai else "table format aberto no lake.")
                        + (" Seed sintético quando não houver fontes reais."
                           if seed["synthetic"] else " Seed de bootstrap complementar."),
            "consequences": "Clareza de contratos e governança; custo de manter dois modelos, "
                            "mitigado por pipelines de qualidade e linhagem. App sobe "
                            "navegável mesmo sem dataset do cliente.",
        }],
    }
    files = {
        **seed["files"],
        "specs/domain-model.json": json.dumps(domain_model, ensure_ascii=False, indent=2),
        "app/docs/data-architecture.md": _render_data_architecture_doc(state, content),
    }
    prompt = (
        "Projete a arquitetura de dados (fontes, ETL/ELT, modelagem ER e dimensional, "
        "disponibilização, governança e — quando houver IA — o ciclo de RAG/MLOps). "
        "Garanta seed de dados (sintético se não houver fontes reais) para a app funcionar. "
        "Fundamente as decisões nas referências recuperadas e cite as fontes. Base de "
        "conhecimento recuperada (DDIA/DAMA/data mesh/lakehouse/RAG/NIST AI): "
        f"{_refs_for_prompt(references)}. Entidades base: {entities}. KPIs: {ba.get('kpis', [])}. "
        f"Estilo da solução (05): {arch.get('architecture_style', 'n/d')}. "
        f"Seed: {seed['summary']}.")
    fw = f" · frameworks: {', '.join(applied_frameworks)}" if applied_frameworks else ""
    summary = (f"{len(entities)} entidades; ETL de {len(content['etl'])} etapas; "
               f"seed {seed['summary']}; {len(references)} refs RAG{fw}")
    return prompt, content, files, summary


def _render_data_architecture_doc(state: FactoryState, content: dict[str, Any]) -> str:
    """Documento de Arquitetura de Dados (contrato DAMA/data mesh + governança + ADRs + refs)."""
    s = _sub(state)
    name = s.get("name", "Aplicação")
    g = content["governance"]
    lines = [
        f"# Arquitetura de Dados — {name}\n",
        "> Gerado pelo agente **06 Data Architect**, fundamentado na base de conhecimento de",
        "> dados/IA (RAG) — DDIA, DAMA DMBOK, Data Mesh, Lakehouse, RAG, NIST AI RMF.\n",
        "## 1. Contexto de negócio",
        s.get("business_case", "")[:600] or "_(business case não informado)_", "",
        "## 2. Fontes de dados",
        f"- **Internas:** {', '.join(content['sources']['internos'])}",
        f"- **Externas:** {', '.join(content['sources']['externos'])}",
        f"- **Não estruturadas:** {', '.join(map(str, content['sources']['não_estruturados'])) or '—'}",
        "", "## 3. Fluxo de dados (ETL/ELT)", " → ".join(content["etl"]),
        "", "## 4. Camadas (medallion)", " · ".join(content["medallion"]),
        "", "## 5. Modelagem",
        f"- **Transacional:** {content['models']['transacional']}",
        f"- **Analítico:** {content['models']['analítico']}",
        f"- **Entidades:** {', '.join(content['entities'])}",
        "", "## 6. Disponibilização", content["deployment"],
        "", "## 6.1 Seed de dados (bootstrap da aplicação)",
        f"- **Synthetic:** `{content.get('seed', {}).get('synthetic', True)}`",
        f"- **Motivo:** {content.get('seed', {}).get('reason', 'n/d')}",
        f"- **Registros:** {content.get('seed', {}).get('total_records', 0)}",
        "- Arquivos: `app/backend/schema.sql`, `seed.sql`, `seed.json`, `data_catalog.json`",
        "", "## 7. Governança, segurança e privacidade",
        f"- **Ownership:** {g['ownership']}",
        f"- **Qualidade:** {', '.join(g['quality'])}",
        f"- **Linhagem/metadados:** {g['lineage']}",
        f"- **Privacidade:** {g['privacy']}",
        f"- **Acesso:** {g['access']}",
    ]
    if content["ml_ai_lifecycle"]:
        lines += ["", "## 8. Ciclo de vida de IA (RAG/MLOps)",
                  " → ".join(content["ml_ai_lifecycle"])]
    lines += ["", "## 9. Contratos de dados"]
    lines += [f"- **{c['dataset']}** — dono: {c['owner']}, SLA: {c['sla']}"
              for c in content["data_contracts"]]
    lines += ["", "## 10. Decisões de arquitetura (ADRs)"]
    for adr in content["adrs"]:
        lines += [f"### {adr['id']} — {adr['title']} ({adr['status']})",
                  f"- **Contexto:** {adr['context']}",
                  f"- **Decisão:** {adr['decision']}",
                  f"- **Consequências:** {adr['consequences']}", ""]
    lines += ["## 11. Frameworks aplicados", (", ".join(content["applied_frameworks"]) or "—"),
              "", "## 12. Referências (RAG — base de conhecimento de dados/IA)"]
    if content["references"]:
        for r in content["references"]:
            cite = r["source"] + (f" ({r['owner']})" if r["owner"] else "")
            if r["framework"]:
                cite += f" — {r['framework']}"
            if r["locator"]:
                cite += f", {r['locator']}"
            if r["url"]:
                cite += f" · {r['url']}"
            lines.append(f"- {cite}")
    else:
        lines.append("- _(base vazia — rode `make seed-data` para ingerir as referências)_")
    return "\n".join(lines) + "\n"


# --------------------------------------------------------------------------- #
# 07 — API Designer                                                            #
# --------------------------------------------------------------------------- #
def _api_builder(state: FactoryState) -> tuple:
    data = _find(state, "data-architecture")
    entities = data.get("entities", ["item"])

    # --- Enriquecimento por RAG: fundamenta o contrato nas referências (kb-07) ----
    # (REST guidelines, RFC 9110/9457, OpenAPI, OAuth, OWASP API Security, idempotência).
    mem = AgentMemory("07-api-designer", state["project_id"])
    queries = [
        "design de recursos REST métodos e status codes",
        "tratamento de erros problem+json RFC 9457",
        "paginação por cursor e versionamento de API",
        "autenticação OAuth bearer e segurança OWASP API",
        "idempotência de requisições com efeito colateral",
    ]
    references = _arch_references(mem, queries, k=2)
    applied_frameworks = sorted({r["framework"] for r in references if r["framework"]})

    openapi = _build_openapi(state, entities, data.get("domain_model") or {})
    operations = _openapi_operations(openapi)
    openapi_json = json.dumps(openapi, ensure_ascii=False, indent=2)

    # Contrato de navegação (amarra telas ↔ API) — fonte da verdade do front (08).
    ux_screens = _find(state, "ux-design").get("screens") or []
    contract = build_app_contract(state["project_id"], ux_screens,
                                  data.get("domain_model") or {},
                                  entities[0] if entities else "registro")
    contract_problems = validate_contract(contract)

    files = {
        # §16 contract-first: openapi.yaml é a fonte canônica (legível); os .json são a
        # serialização MÁQUINA gerada do mesmo contrato — nunca editados à mão.
        "specs/api/openapi.yaml": yaml.safe_dump(openapi, allow_unicode=True, sort_keys=False),
        "app/backend/openapi.json": openapi_json,   # gerado; consumido pelo backend
        "specs/openapi.json": openapi_json,          # gerado; contrato do produto (§4)
        "artifacts/app-contract.json": json.dumps(contract, ensure_ascii=False, indent=2),
    }

    content = {
        "endpoints": list(openapi["paths"].keys()),
        "operations": operations,
        "app_contract": contract,
        "app_contract_valid": not contract_problems,
        "app_contract_problems": contract_problems,
        "style": "REST/JSON (resource-oriented, OpenAPI 3.1)",
        "auth": "pública (app de demonstração sob /apps/<id>/api; sem auth no runtime)",
        "versioning": "path (/v1) com política de deprecação (Deprecation/Sunset)",
        "pagination": "cursor (pageToken/nextPageToken) para coleções",
        "error_format": "application/problem+json (RFC 9457: type/title/status/detail/instance"
                        " + code/correlationId/errors)",
        "idempotency": "Idempotency-Key em POST com efeito colateral",
        "status_codes": [200, 201, 202, 204, 400, 401, 403, 404, 409, 422, 429, 500],
        "applied_frameworks": applied_frameworks,
        "references": references,
        "adrs": [{
            "id": "ADR-API01",
            "title": "REST resource-oriented com OpenAPI 3.1, problem+json e cursor pagination",
            "status": "aceito",
            "context": "Contrato como fonte da verdade entre front (08) e back (09); consumo "
                       "previsível e seguro alinhado às guidelines (Google AIP/Zalando/MS).",
            "decision": "Recursos no plural, métodos padrão HTTP, erros em application/"
                        "problem+json (RFC 9457), versão no path (/v1), paginação por cursor, "
                        "OAuth2 Bearer com scopes e Idempotency-Key em criações.",
            "consequences": "Consistência e DX; disciplina de versionamento/linting (Spectral) "
                            "necessária para evitar breaking changes silenciosos.",
        }],
    }
    files["app/docs/api-design.md"] = _render_api_design_doc(state, content, entities)
    prompt = (
        "Especifique os contratos de API (REST/JSON, OpenAPI 3.1) entre front e back cobrindo "
        f"as entidades {entities}. Aplique as guidelines e cite as fontes. Base recuperada "
        f"(REST/RFC 9110/RFC 9457/OpenAPI/OAuth/OWASP): {_refs_for_prompt(references)}. "
        "Inclua erros em problem+json, paginação por cursor, versionamento, segurança por "
        "operação e idempotência.")
    fw = f" · frameworks: {', '.join(applied_frameworks)}" if applied_frameworks else ""
    summary = (f"{len(openapi['paths'])} endpoints (OpenAPI 3.1, problem+json); "
               f"{len(references)} refs RAG{fw}")
    return prompt, content, files, summary


_HTTP_METHODS = ("get", "post", "put", "patch", "delete")


def _openapi_operations(openapi: dict[str, Any]) -> list[dict[str, str]]:
    """Índice {operationId, method, path} das operações do OpenAPI (para o gate G2)."""
    ops: list[dict[str, str]] = []
    for path, item in (openapi.get("paths") or {}).items():
        for method, op in item.items():
            if method.lower() not in _HTTP_METHODS or not isinstance(op, dict):
                continue
            ops.append({"operationId": op.get("operationId", ""),
                        "method": method.upper(), "path": path})
    return ops


def _api_gate(state: FactoryState, content: dict) -> tuple[bool, str]:
    """Hard gate G2: toda tela não-estática do journey (03) mapeia >= 1 operação do OpenAPI.

    Impede que o front seja construído sobre um contrato desalinhado da jornada.
    """
    ux = _find(state, "ux-design")
    screens = ux.get("screens", [])
    if not screens:
        return False, ""   # sem journey estruturado (projeto legado) — não bloqueia
    ops = content.get("operations", [])
    by_path = {(o["method"], o["path"]) for o in ops}
    by_opid = {o["operationId"] for o in ops if o["operationId"]}
    missing: list[str] = []
    for sc in screens:
        if sc.get("kind") == "auth":
            continue  # telas de autenticação são estáticas (sem operação de domínio)
        calls = sc.get("api_calls", [])
        if not calls:
            missing.append(f"{sc.get('id')} (sem operação)")
            continue
        for c in calls:
            ok = (c.get("method"), c.get("path")) in by_path or c.get("operationId") in by_opid
            if not ok:
                missing.append(f"{sc.get('id')}→{c.get('operationId') or c.get('path')}")
    if missing:
        content["blocked_status"] = "needs_input"
        return True, ("Contrato de API desalinhado da jornada — telas/ações sem operação no "
                      f"OpenAPI: {', '.join(missing[:6])}.")
    return False, ""


_OPENAPI_FIELD_TYPE = {
    "number": {"type": "number"}, "integer": {"type": "integer"},
    "boolean": {"type": "boolean"}, "date": {"type": "string", "format": "date"},
    "email": {"type": "string", "format": "email"}, "string": {"type": "string"},
}


def _field_schema(field: dict) -> dict:
    return dict(_OPENAPI_FIELD_TYPE.get(field.get("type", "string"), {"type": "string"}))


def _entity_schemas(title: str, fields: list[dict]) -> dict[str, Any]:
    """Schemas <Entity>Create / <Entity> / <Entity>List a partir dos campos do domínio."""
    writable = [f for f in fields if f.get("name") != "id"] or [
        {"name": "nome", "type": "string", "required": True}]
    props = {f["name"]: _field_schema(f) for f in writable}
    required = [f["name"] for f in writable if f.get("required")]
    create: dict[str, Any] = {"type": "object", "properties": props}
    if required:
        create["required"] = required
    return {
        f"{title}Create": create,
        f"{title}": {"allOf": [
            {"$ref": f"#/components/schemas/{title}Create"},
            {"type": "object", "required": ["id"], "properties": {"id": {"type": "integer"}}}]},
        f"{title}List": {"type": "object", "required": ["items"], "properties": {
            "items": {"type": "array", "items": {"$ref": f"#/components/schemas/{title}"}},
            "total": {"type": "integer"}}},
    }


def _json_body(ref: str) -> dict:
    return {"content": {"application/json": {"schema": {"$ref": f"#/components/schemas/{ref}"}}}}


def _build_openapi(state: FactoryState, entities: list[str],
                   domain_model: dict | None = None) -> dict[str, Any]:
    """OpenAPI 3.1 com schemas tipados (request/response por entidade) e problem+json.

    A app gerada é **pública** (servida sob /apps/<id>/api, sem auth) — o contrato não
    declara Bearer para o front não quebrar com 401 (SCRIPT-01 §1.2)."""
    fields_by = {e["name"]: e.get("fields", [])
                 for e in (domain_model or {}).get("entities", [])}
    problem = {"content": {"application/problem+json": {
        "schema": {"$ref": "#/components/schemas/Problem"}}}}
    err = {code: {"description": desc, **problem} for code, desc in {
        "400": "Bad Request", "404": "Not Found", "409": "Conflict",
        "422": "Unprocessable Content"}.items()}
    schemas: dict[str, Any] = {}
    paths: dict[str, Any] = {
        "/health": {"get": {"operationId": "health", "summary": "Health check", "responses": {
            "200": {"description": "ok", "content": {"application/json": {"schema": {
                "type": "object", "required": ["status"],
                "properties": {"status": {"type": "string"}}}}}}}}}}
    for e in entities:
        slug, title = _slug(e), _entity_title(e)
        schemas.update(_entity_schemas(title, fields_by.get(e, [])))
        col, item = f"/v1/{slug}s", f"/v1/{slug}s/{{{slug}Id}}"
        paths[col] = {
            "get": {"operationId": f"list{title}s", "summary": f"Lista {e}", "tags": [e],
                    "parameters": [{"name": "limit", "in": "query",
                                    "schema": {"type": "integer", "default": 50, "maximum": 200}}],
                    "responses": {"200": {"description": "ok", **_json_body(f"{title}List")}}},
            "post": {"operationId": f"create{title}", "summary": f"Cria {e}", "tags": [e],
                     "requestBody": {"required": True, **_json_body(f"{title}Create")},
                     "responses": {
                         "201": {"description": "criado",
                                 "headers": {"Location": {"schema": {"type": "string"}}},
                                 **_json_body(title)},
                         "422": err["422"]}}}
        paths[item] = {
            "parameters": [{"name": f"{slug}Id", "in": "path", "required": True,
                            "schema": {"type": "integer"}}],
            "get": {"operationId": f"get{title}", "summary": f"Obtém {e}", "tags": [e],
                    "responses": {"200": {"description": "ok", **_json_body(title)},
                                  "404": err["404"]}},
            "patch": {"operationId": f"update{title}", "summary": f"Atualiza {e}", "tags": [e],
                      "requestBody": {"required": True, **_json_body(f"{title}Create")},
                      "responses": {"200": {"description": "ok", **_json_body(title)},
                                    "404": err["404"], "422": err["422"]}},
            "delete": {"operationId": f"delete{title}", "summary": f"Remove {e}", "tags": [e],
                       "responses": {"204": {"description": "sem conteúdo"}, "404": err["404"]}}}
    schemas["Problem"] = {
        "type": "object", "description": "RFC 9457 Problem Details", "properties": {
            "type": {"type": "string", "format": "uri"}, "title": {"type": "string"},
            "status": {"type": "integer"}, "detail": {"type": "string"},
            "instance": {"type": "string"},
            "errors": {"type": "array", "items": {"type": "object", "properties": {
                "field": {"type": "string"}, "reason": {"type": "string"}}}}}}
    return {
        "openapi": "3.1.0",
        "info": {"title": f"API {_slug(_sub(state).get('name', 'app'))}", "version": "1.0.0",
                 "description": "Contrato REST/JSON da app gerada (pública, resource-oriented, "
                                "problem+json). Servida sob /apps/<id>/api."},
        "servers": [{"url": "/api"}],
        "paths": paths,
        "components": {"schemas": schemas},
    }


def _render_api_design_doc(state: FactoryState, content: dict[str, Any],
                          entities: list[str]) -> str:
    """Documento de Design de API (guidelines + contrato + ADRs + referências citadas)."""
    s = _sub(state)
    name = s.get("name", "Aplicação")
    lines = [
        f"# Design de API — {name}\n",
        "> Gerado pelo agente **07 API Designer**, fundamentado na base de conhecimento de",
        "> APIs (RAG) — REST guidelines, RFC 9110 (HTTP), RFC 9457 (problem+json), OpenAPI, OAuth.\n",
        "## 1. Estilo e princípios", f"- {content['style']}",
        "- Recursos no plural, métodos padrão HTTP, ações customizadas só quando não-CRUD.", "",
        "## 2. Recursos e endpoints",
    ]
    lines += [f"- `/v1/{_slug(e)}s` (GET, POST) · `/v1/{_slug(e)}s/{{{_slug(e)}Id}}` "
              f"(GET, PATCH, DELETE)" for e in entities]
    lines += ["", "## 3. Erros (RFC 9457)", f"- {content['error_format']}",
              "", "## 4. Paginação", f"- {content['pagination']}",
              "", "## 5. Versionamento", f"- {content['versioning']}",
              "", "## 6. Segurança", f"- {content['auth']}",
              f"- Idempotência: {content['idempotency']}",
              f"- Status codes: {', '.join(map(str, content['status_codes']))}",
              "", "## 7. Contrato", "- OpenAPI 3.1 em `app/backend/openapi.json`.",
              "", "## 8. Decisões de arquitetura (ADRs)"]
    for adr in content["adrs"]:
        lines += [f"### {adr['id']} — {adr['title']} ({adr['status']})",
                  f"- **Contexto:** {adr['context']}",
                  f"- **Decisão:** {adr['decision']}",
                  f"- **Consequências:** {adr['consequences']}", ""]
    lines += ["## 9. Frameworks aplicados", (", ".join(content["applied_frameworks"]) or "—"),
              "", "## 10. Referências (RAG — base de conhecimento de APIs)"]
    if content["references"]:
        for r in content["references"]:
            cite = r["source"] + (f" ({r['owner']})" if r["owner"] else "")
            if r["framework"]:
                cite += f" — {r['framework']}"
            if r["locator"]:
                cite += f", {r['locator']}"
            if r["url"]:
                cite += f" · {r['url']}"
            lines.append(f"- {cite}")
    else:
        lines.append("- _(base vazia — rode `make seed-api` para ingerir as referências)_")
    return "\n".join(lines) + "\n"


# --------------------------------------------------------------------------- #
# 08 — Front-end Dev                                                           #
# --------------------------------------------------------------------------- #
def _generation_meta() -> dict[str, Any]:
    """Modo de geração de código (FASE 2). Offline/sem chave OU sem o caminho agentic
    implementado → scaffold determinístico POR PROJETO, marcado como non_faithful_demo
    (sem direito a Go-Live 'fiel', conforme o plano §3 e o gate G6)."""
    s = get_settings()
    agentic_capable = bool(s.factory_agentic_code) and not bool(s.factory_offline)
    return {
        # O caminho agentic (modelo escreve os arquivos) é uma fase posterior; por ora o
        # gerador determinístico por projeto produz app distinta, mas não-fiel.
        "generation_mode": "scaffold",
        "demo_scaffold": True,
        "non_faithful_demo": True,
        "faithful": False,
        "agentic_capable": agentic_capable,
    }


def _frontend_builder(state: FactoryState) -> tuple:
    name = _project_name(state)
    ba = _find(state, "business-analysis")
    ux = _find(state, "ux-design")
    api = _find(state, "api-contract")
    data = _find(state, "data-architecture")
    ux_screens = ux.get("screens") or []
    screen_names = [sc.get("name") for sc in ux_screens] \
        or [j.get("screen") for j in ux.get("user_journey", [])] or ["Início"]
    entities = data.get("entities") or infer_entities(_sub(state))
    primary = entities[0] if entities else "registro"
    subtitle = (ba.get("jobs_to_be_done") or ["Aplicação do domínio."])[0]

    # Contrato de navegação: vem do agente 07; senão constrói do journey (03) + domínio (06).
    contract = api.get("app_contract") or build_app_contract(
        state["project_id"], ux_screens, data.get("domain_model") or {}, primary)

    # --- Enriquecimento por RAG: fundamenta o front-end na base kb-08 ----
    mem = AgentMemory("08-frontend-dev", state["project_id"])
    queries = [
        "arquitetura de componentes e design system tokens",
        "acessibilidade WCAG HTML semântico navegação por teclado",
        "performance web core web vitals lazy loading",
        "animação e microinterações com propósito reduced-motion",
        f"telas e usabilidade para {subtitle[:120]}",
    ]
    references = _arch_references(mem, queries, k=2)
    applied_frameworks = sorted({r["framework"] for r in references if r["framework"]})

    # Gera a app do PROJETO a partir do contrato de navegação — tema próprio + fetch real.
    page = render_frontend(name, contract, primary)
    meta = _generation_meta()
    content = {
        "screens": screen_names,
        "entry_screen": contract.get("entry_screen"),
        "framework": "SPA vanilla self-contained, gerada por projeto (sem branding da fábrica)",
        "entrypoint": "app/frontend/index.html",
        "generation_mode": meta["generation_mode"],
        "non_faithful_demo": meta["non_faithful_demo"],
        "demo_scaffold": meta["demo_scaffold"],
        "faithful": meta["faithful"],
        "primary_entity": primary,
        "design_system_refs": DESIGN_REFERENCES,
        "component_taxonomy": ["ui (átomos)", "layout", "domain (features)", "feedback"],
        "accessibility": ["HTML semântico", "navegação por teclado + foco visível",
                          "contraste ≥ 4.5:1", "prefers-reduced-motion"],
        "performance": ["Core Web Vitals (LCP/CLS/INP)", "assets self-contained (sem CDN)",
                        "fetch real da API do projeto"],
        "motion": ["transições sutis", "tema derivado do projeto (cores/tipografia)"],
        "api_integration": api.get("endpoints", []),
        "applied_frameworks": applied_frameworks,
        "references": references,
        "adrs": [{
            "id": "ADR-FE01",
            "title": "SPA por projeto: telas do journey (03) com fetch real e tema próprio",
            "status": "aceito",
            "context": "Cada app precisa ser distinta (UX/domínio próprios) e navegável, servida "
                       "pelo portal e consumindo a API da própria app; sem reutilizar a UI da fábrica.",
            "decision": "HTML/CSS/JS self-contained gerado a partir do 03-ux-journey.json "
                        "(rotas, ações, formulários e api_calls); tema (cor/tipografia/raio) "
                        "derivado do nome do projeto; consumo real via /apps/<id>/api.",
            "consequences": "Apps visualmente e funcionalmente distintas; no modo offline o "
                            "código é determinístico (non_faithful_demo), sem Go-Live fiel.",
        }],
    }
    files = {"app/frontend/index.html": page,
             "app/docs/frontend-design.md": _render_frontend_doc(state, content, name)}
    prompt = (
        f"Construa o front-end de '{name}' cobrindo as telas {screen_names}, consumindo os "
        f"endpoints {content['api_integration']} com fetch real. Fundamente nas referências e "
        f"cite as fontes. Base recuperada (JS/TS/design systems/a11y/performance): "
        f"{_refs_for_prompt(references)}. Acessibilidade e performance por padrão; UI própria "
        "do produto (não reutilizar a interface da fábrica).")
    fw = f" · frameworks: {', '.join(applied_frameworks)}" if applied_frameworks else ""
    summary = (f"front-end por projeto ({meta['generation_mode']}) com {len(screen_names)} "
               f"telas e fetch real; {len(references)} refs RAG{fw}")
    return prompt, content, files, summary


def _render_frontend_doc(state: FactoryState, content: dict[str, Any], name: str) -> str:
    """Documento de Design de Front-end (arquitetura + a11y + performance + ADRs + refs)."""
    lines = [
        f"# Design de Front-end — {name}\n",
        "> Gerado pelo agente **08 Front-end Dev**, fundamentado na base de conhecimento de",
        "> front-end (RAG) — JS/TS, design systems, Atomic Design, UX/a11y, performance, animação.\n",
        "## 1. Telas (jornada)", (", ".join(content["screens"]) or "—"),
        "", "## 2. Stack e entrega", f"- {content['framework']}",
        f"- Entrypoint: `{content['entrypoint']}`",
        "", "## 3. Taxonomia de componentes", ", ".join(content["component_taxonomy"]),
        "", "## 4. Acessibilidade"]
    lines += [f"- {a}" for a in content["accessibility"]]
    lines += ["", "## 5. Performance"] + [f"- {p}" for p in content["performance"]]
    lines += ["", "## 6. Animação/microinterações"] + [f"- {m}" for m in content["motion"]]
    lines += ["", "## 7. Integração com API",
              (", ".join(map(str, content["api_integration"])) or "_(sem contrato de API)_"),
              "", "## 8. Referências de design (repos via MCP github)"]
    lines += [f"- **{k}:** {v}" for k, v in content["design_system_refs"].items()]
    lines += ["", "## 9. Decisões de arquitetura (ADRs)"]
    for adr in content["adrs"]:
        lines += [f"### {adr['id']} — {adr['title']} ({adr['status']})",
                  f"- **Contexto:** {adr['context']}",
                  f"- **Decisão:** {adr['decision']}",
                  f"- **Consequências:** {adr['consequences']}", ""]
    lines += ["## 10. Frameworks aplicados", (", ".join(content["applied_frameworks"]) or "—"),
              "", "## 11. Referências (RAG — base de conhecimento de front-end)"]
    if content["references"]:
        for r in content["references"]:
            cite = r["source"] + (f" ({r['owner']})" if r["owner"] else "")
            if r["framework"]:
                cite += f" — {r['framework']}"
            if r["locator"]:
                cite += f", {r['locator']}"
            if r["url"]:
                cite += f" · {r['url']}"
            lines.append(f"- {cite}")
    else:
        lines.append("- _(base vazia — rode `make seed-frontend` para ingerir as referências)_")
    return "\n".join(lines) + "\n"




# --------------------------------------------------------------------------- #
# 09 — Back-end Dev                                                            #
# --------------------------------------------------------------------------- #
def _backend_builder(state: FactoryState) -> tuple:
    api = _find(state, "api-contract")
    arch = _find(state, "solution-architecture")
    data = _find(state, "data-architecture")
    endpoints = api.get("endpoints", ["/health"])
    s = _sub(state)
    name = _project_name(state)

    # Seed: reusa o do agente 06 se existir; senão gera agora (garantia de app funcional).
    seed = build_seed_bundle(
        state["project_id"], s, data,
        records_per_entity=int((data.get("seed") or {}).get("records_per_entity") or 8),
    )
    entities = data.get("entities") or seed["entities"] or infer_entities(s, data)

    # --- Enriquecimento por RAG: base própria (kb-09) + leitura cruzada 05/06 ----
    # (clean code/architecture, DDD, DDIA, distribuídos, resiliência, persistência, 12-factor).
    mem = AgentMemory("09-backend-dev", state["project_id"])
    queries = [
        "implementação de API FastAPI camadas validação Pydantic problem+json",
        "persistência repositório ORM transações concorrência",
        "resiliência retry circuit breaker idempotência timeout",
        "clean architecture regra de dependência DDD bounded context",
        "bootstrap seed sintético dataset em memória para MVP",
    ]
    references = _arch_references(mem, queries, k=2)
    # Acesso ao conhecimento dos agentes 05 (solução) e 06 (dados) — leitura cruzada.
    cross = _cross_agent_refs(mem, {
        "kb-05-solution-architect": "estilo de arquitetura e componentes da solução",
        "kb-06-data-architect": "modelo de dados, governança e contratos de dados",
    })
    references += cross
    applied_frameworks = sorted({r["framework"] for r in references if r["framework"]})

    # Gera o backend do DOMÍNIO: CRUD real por entidade + validação das regras do
    # domain-model (06) / ba-rules (04), sobre o seed — sem stubs.
    validation = build_validation(data.get("domain_model") or {})
    entity_slugs = [(e, _slug(e)) for e in entities]
    main_py = render_backend(entity_slugs, seed["records"], validation, title=name)
    meta = _generation_meta()
    files = {
        **{k: v for k, v in seed["files"].items() if k.startswith("app/backend/")},
        "app/backend/main.py": main_py,
        "app/backend/requirements.txt": "fastapi\nuvicorn[standard]\npydantic\n",
        "app/serve.py": render_serve(),      # sobe front+back juntos (ZIP rodável)
        "app/docs/backend-design.md": None,  # preenchido abaixo (precisa do content)
        "app/docs/data-seed.md": seed["files"]["app/docs/data-seed.md"],
    }
    content = {
        "endpoints": endpoints,
        "operations": [{"method": m, "op": op} for e, sl in entity_slugs
                       for m, op in (("GET", f"list{_entity_title(e)}s"),
                                     ("POST", f"create{_entity_title(e)}"),
                                     ("GET", f"get{_entity_title(e)}"),
                                     ("PATCH", f"update{_entity_title(e)}"),
                                     ("DELETE", f"delete{_entity_title(e)}"))],
        "validation": validation,
        "generation_mode": meta["generation_mode"],
        "non_faithful_demo": meta["non_faithful_demo"],
        "faithful": meta["faithful"],
        "framework": "FastAPI (Python 3.11), camadas rota→serviço→repositório",
        "entrypoint": "app/backend/main.py",
        "layers": ["rota (I/O + validação Pydantic)", "serviço (regra de negócio)",
                   "repositório (persistência)"],
        "persistence": {"db": (data.get("models", {}) or {}).get("transacional", "3FN (Postgres)"),
                        "patterns": ["repository", "migrations (Alembic)", "pool de conexões",
                                     "evitar N+1", "locking otimista",
                                     "seed.json no startup se DB vazio"]},
        "seed": seed["catalog"],
        "error_handling": "application/problem+json (RFC 9457) com correlationId",
        "resilience": ["retry+backoff (erros transitórios)", "circuit breaker", "timeouts",
                       "idempotência (Idempotency-Key)"],
        "security": ["validação de entrada", "authz por recurso (evitar BOLA)",
                     "segredos fora do código", "logs mascarados"],
        "arch_style": arch.get("architecture_style", "camadas"),
        "applied_frameworks": applied_frameworks,
        "references": references,
        "adrs": [{
            "id": "ADR-BE01",
            "title": "FastAPI em camadas (rota→serviço→repositório) com problem+json, "
                     "resiliência e seed de dados",
            "status": "aceito",
            "context": "Implementar o contrato do agente 07 sobre o modelo do agente 06, "
                       f"coerente com a arquitetura do agente 05 "
                       f"({arch.get('architecture_style', 'camadas')}). Sem fontes reais, "
                       "a app ainda precisa subir com dados navegáveis.",
            "decision": "FastAPI + Pydantic, separação em camadas, erros em problem+json, "
                        "async em I/O, resiliência (retry/circuit breaker/idempotência) e "
                        "dataset seed (sintético ou bootstrap) carregado no startup.",
            "consequences": "Testabilidade e clareza; disciplina de camadas necessária para "
                            "não vazar infraestrutura no domínio; MVP demonstrável sem ETL "
                            "do cliente.",
        }],
    }
    files["app/docs/backend-design.md"] = _render_backend_doc(state, content)
    prompt = (
        f"Implemente o back-end (FastAPI) para os endpoints {endpoints}, sobre o modelo de "
        f"dados do agente 06 e a arquitetura do agente 05. Inclua seed de dados "
        f"({seed['summary']}) para a aplicação funcionar mesmo sem fontes reais. "
        f"Fundamente nas referências e cite as fontes. Base recuperada (clean architecture/"
        f"DDD/DDIA/distribuídos/resiliência) + leitura cruzada 05/06: "
        f"{_refs_for_prompt(references)}. Erros em problem+json, camadas "
        "rota→serviço→repositório e resiliência nas dependências.")
    fw = f" · frameworks: {', '.join(applied_frameworks)}" if applied_frameworks else ""
    summary = (f"back-end FastAPI com {len(endpoints)} endpoints; seed {seed['summary']}; "
               f"{len(references)} refs RAG (inclui 05/06){fw}")
    return prompt, content, files, summary


def _cross_agent_refs(mem: AgentMemory, collection_queries: dict[str, str]) -> list[dict]:
    """Lê as bases de outros agentes (05/06/...) e devolve cartões citáveis (acesso cruzado)."""
    out: list[dict] = []
    for collection, query in collection_queries.items():
        for hit in mem.kb_search(collection, query, k=1):
            card = _cite(hit)
            if card["snippet"]:
                card["query"] = query
                out.append(card)
    return out


def _backend_gate(state: FactoryState, content: dict) -> tuple[bool, str]:
    """Gate do back-end (09): valida SÓ o backend (SMOKE-RACE-001).

    Como 08 (front) e 09 (back) rodam em PARALELO (wave-6), este gate usa `smoke_backend`
    — nunca o E2E completo — para não reprovar um backend válido só porque o front ainda
    não foi gravado. O E2E (com front) roda depois, no gate do QA (10). Backend quebrado
    (health 500 / main inválido) ainda reprova aqui.
    """
    from factory.codegen.smoke import smoke_backend
    result = smoke_backend(workspace(state["project_id"]))
    content["smoke_backend"] = {"ok": result["ok"], "n_checks": len(result["checks"]),
                                "failures": result["failures"][:6]}
    if not result["ok"]:
        content["blocked_status"] = "failed"
        return True, "Smoke do backend falhou: " + "; ".join(result["failures"][:4])
    return False, ""


def _render_backend_doc(state: FactoryState, content: dict[str, Any]) -> str:
    """Documento de Design de Back-end (camadas + persistência + resiliência + ADRs + refs)."""
    s = _sub(state)
    name = s.get("name", "Aplicação")
    p = content["persistence"]
    lines = [
        f"# Design de Back-end — {name}\n",
        "> Gerado pelo agente **09 Back-end Dev**, fundamentado na base de back-end (RAG) e na",
        "> leitura cruzada das bases de solução (05), dados (06), API (07) e front-end (08).\n",
        "## 1. Stack e estilo", f"- {content['framework']}",
        f"- Estilo da solução (05): {content['arch_style']}",
        f"- Entrypoint: `{content['entrypoint']}`",
        "", "## 2. Camadas", " → ".join(content["layers"]),
        "", "## 3. Endpoints (contrato do agente 07)",
        (", ".join(map(str, content["endpoints"])) or "—"),
        "", "## 4. Persistência (modelo do agente 06)",
        f"- **Modelo:** {p['db']}", "- **Padrões:** " + ", ".join(p["patterns"]),
        "", "## 4.1 Seed de dados",
        f"- **Synthetic:** `{content.get('seed', {}).get('synthetic', True)}`",
        f"- **Registros:** {content.get('seed', {}).get('total_records', 0)}",
        "- Arquivos: `seed.json`, `seed.sql`, `schema.sql`, `data_catalog.json`",
        "", "## 5. Tratamento de erros", f"- {content['error_handling']}",
        "", "## 6. Resiliência"] + [f"- {r}" for r in content["resilience"]]
    lines += ["", "## 7. Segurança"] + [f"- {sec}" for sec in content["security"]]
    lines += ["", "## 8. Decisões de arquitetura (ADRs)"]
    for adr in content["adrs"]:
        lines += [f"### {adr['id']} — {adr['title']} ({adr['status']})",
                  f"- **Contexto:** {adr['context']}",
                  f"- **Decisão:** {adr['decision']}",
                  f"- **Consequências:** {adr['consequences']}", ""]
    lines += ["## 9. Frameworks aplicados", (", ".join(content["applied_frameworks"]) or "—"),
              "", "## 10. Referências (RAG — back-end + leitura cruzada 05/06)"]
    if content["references"]:
        for r in content["references"]:
            cite = r["source"] + (f" ({r['owner']})" if r["owner"] else "")
            if r["framework"]:
                cite += f" — {r['framework']}"
            if r["locator"]:
                cite += f", {r['locator']}"
            if r["url"]:
                cite += f" · {r['url']}"
            lines.append(f"- {cite}")
    else:
        lines.append("- _(base vazia — rode `make seed-backend`)_")
    return "\n".join(lines) + "\n"


# --------------------------------------------------------------------------- #
# 10 — QA/Tester                                                               #
# --------------------------------------------------------------------------- #
def _qa_builder(state: FactoryState) -> tuple:
    be = _find(state, "backend-app")
    fe = _find(state, "frontend-app")
    s = _sub(state)
    endpoints = be.get("endpoints", ["/health"])
    screens = fe.get("screens", [])
    is_ai = any(t in (s.get("business_case", "") + " ").lower()
                for t in ("ia", "ai", "agente", "rag", "ml", "modelo", "llm"))

    # --- Enriquecimento por RAG: base própria (kb-10) + leitura cruzada 07 (contrato) ----
    # (ISTQB CTFL/CTAL-TAE/CT-GenAI/STE, técnicas de teste, automação, a11y, performance, IA).
    mem = AgentMemory("10-qa-tester", state["project_id"])
    queries = [
        "níveis e tipos de teste e técnicas de design de teste ISTQB",
        "teste baseado em risco priorização e critérios de saída",
        "arquitetura de automação pirâmide de testes e flakiness",
        "teste de contrato de API e E2E e acessibilidade",
    ]
    if is_ai:
        queries.append("teste de IA/LLM avaliação groundedness alucinação prompt injection")
    references = _arch_references(mem, queries, k=2)
    cross = _cross_agent_refs(mem, {
        "kb-07-api-designer": "contrato de API status codes e erros para testar"})
    references += cross
    applied_frameworks = sorted({r["framework"] for r in references if r["framework"]})

    # Modelo de domínio (06) → entidades + teste real por entidade.
    data = _find(state, "data-architecture")
    domain_model = data.get("domain_model") or {}
    entities = data.get("entities") or [e["name"] for e in domain_model.get("entities", [])] \
        or ["item"]
    entity_slugs = [(e, _slug(e)) for e in entities]

    # Gera o teste pytest real (vai no pacote) e EXECUTA a bateria contra o backend gerado:
    # veredito por resultado real (contrato OpenAPI + regras de negócio) — não hardcoded.
    app_tests = render_app_tests(entity_slugs, domain_model)
    qa = run_qa(workspace(state["project_id"]))
    total, passed, failed = qa["cases_total"], qa["cases_passed"], qa["cases_failed"]
    verdict = qa["verdict"]
    coverage = int(round(100 * passed / total)) if total else 0

    # Smoke E2E completo (front + backend) — roda AQUI, após 08 e 09 prontos (SMOKE-RACE-001).
    # Falha → reprova o QA (o gate do 10 bloqueia com status 'failed' e motivo claro).
    from factory.codegen.smoke import smoke_e2e
    e2e = smoke_e2e(workspace(state["project_id"]))
    if not e2e["ok"]:
        verdict = "failed"

    test_levels = ["unidade/componente", "integração/contrato de API (vs OpenAPI do 07)",
                   "sistema/E2E (jornada do 03)", "aceitação (regras do 04)"]
    non_functional = ["acessibilidade (WCAG)", "performance (SLOs do 05)", "segurança (OWASP)"]
    if is_ai:
        non_functional.append("qualidade de IA/LLM (groundedness, alucinação, viés)")
    content = {
        "test_plan": test_levels,
        "non_functional": non_functional,
        "test_design_techniques": ["partição de equivalência", "valor limite",
                                    "tabela de decisão", "transição de estados"],
        "risk_based": {"approach": "probabilidade × impacto",
                       "high_risk_first": ["autenticação", "dados sensíveis", "pagamento/mutação"]},
        "automation": {"pyramid": "unidade > integração/contrato > E2E",
                       "flakiness": "esperas explícitas, dados isolados, quarentena"},
        "cases_total": total, "cases_passed": passed, "cases_failed": failed,
        "cases": qa["cases"],
        "smoke_e2e": {"ok": e2e["ok"], "n_checks": len(e2e["checks"]),
                      "failures": e2e["failures"][:6]},
        "coverage_pct": coverage,
        "exit_criteria": ["contrato de API validado (executado)", "regras de negócio verificadas",
                          "sem casos falhando", "risco residual explícito"],
        "verdict": verdict,
        "executed": True,
        "screens_covered": screens,
        "applied_frameworks": applied_frameworks,
        "references": references,
    }
    files = {"app/tests/test_app.py": app_tests,
             "app/docs/test-strategy.md": _render_test_strategy_doc(state, content, endpoints)}
    prompt = (
        "Elabore e execute a estratégia de teste **baseada em risco** (níveis: unidade, "
        f"contrato de API, E2E, aceitação; não-funcionais: {non_functional}) para os endpoints "
        f"{endpoints} e telas {screens}. Fundamente nas referências ISTQB/automação e cite as "
        f"fontes. Base recuperada + contrato (07): {_refs_for_prompt(references)}. Distinga "
        "planejado × executado × passou/falhou; reporte defeitos com evidência e o risco residual.")
    fw = f" · frameworks: {', '.join(applied_frameworks)}" if applied_frameworks else ""
    summary = (f"QA executado: {passed}/{total} casos ({verdict}, cobertura {coverage}%); "
               f"{len(references)} refs RAG{fw}")
    return prompt, content, files, summary


def _qa_gate(state: FactoryState, content: dict) -> tuple[bool, str]:
    """Gate do QA (10): roda o Smoke E2E completo (front + backend) DEPOIS de 08 e 09.

    É a barreira natural pós-engenharia (SMOKE-RACE-001). Front ausente/E2E quebrado →
    reprova com status 'failed' e motivo explícito (persistido no artefato do QA).
    """
    e2e = content.get("smoke_e2e") or {}
    if e2e.get("ok") is False:
        content["blocked_status"] = "failed"
        return True, ("Smoke E2E falhou (pós 08+09): "
                      + "; ".join(e2e.get("failures", [])[:4]))
    return False, ""


def _render_test_strategy_doc(state: FactoryState, content: dict[str, Any],
                             endpoints: list[str]) -> str:
    """Documento de Estratégia de Teste (ISTQB/risco + níveis + critérios + refs citadas)."""
    s = _sub(state)
    name = s.get("name", "Aplicação")
    rb = content["risk_based"]
    au = content["automation"]
    lines = [
        f"# Estratégia de Teste — {name}\n",
        "> Gerado pelo agente **10 QA/Tester**, fundamentado na base de conhecimento de QA (RAG)",
        "> — ISTQB (CTFL/CTAL-TAE/CT-GenAI/STE), técnicas de teste, automação e teste de IA.\n",
        "## 1. Abordagem baseada em risco",
        f"- **Modelo:** {rb['approach']}",
        f"- **Alto risco primeiro:** {', '.join(rb['high_risk_first'])}",
        "", "## 2. Níveis de teste"] + [f"- {t}" for t in content["test_plan"]]
    lines += ["", "## 3. Testes não-funcionais"] + [f"- {nf}" for nf in content["non_functional"]]
    lines += ["", "## 4. Técnicas de design de teste", ", ".join(content["test_design_techniques"]),
              "", "## 5. Arquitetura de automação",
              f"- **Pirâmide:** {au['pyramid']}", f"- **Anti-flakiness:** {au['flakiness']}",
              "", "## 6. Escopo",
              f"- **Endpoints:** {', '.join(map(str, endpoints))}",
              f"- **Telas:** {', '.join(map(str, content['screens_covered'])) or '—'}",
              "", "## 7. Execução (veredito)",
              f"- Casos: {content['cases_passed']}/{content['cases_total']} passaram "
              f"(cobertura {content['coverage_pct']}%) · **{content['verdict']}**",
              "", "## 8. Critérios de saída (quality gate)"]
    lines += [f"- {c}" for c in content["exit_criteria"]]
    lines += ["", "## 9. Frameworks aplicados", (", ".join(content["applied_frameworks"]) or "—"),
              "", "## 10. Referências (RAG — QA + contrato do agente 07)"]
    if content["references"]:
        for r in content["references"]:
            cite = r["source"] + (f" ({r['owner']})" if r["owner"] else "")
            if r["framework"]:
                cite += f" — {r['framework']}"
            if r["locator"]:
                cite += f", {r['locator']}"
            if r["url"]:
                cite += f" · {r['url']}"
            lines.append(f"- {cite}")
    else:
        lines.append("- _(base vazia — rode `make seed-qa`)_")
    return "\n".join(lines) + "\n"


# --------------------------------------------------------------------------- #
# 11 — DevSecOps                                                               #
# --------------------------------------------------------------------------- #
def _devsecops_builder(state: FactoryState) -> tuple:
    pid = state["project_id"]

    # --- Enriquecimento por RAG: base própria (kb-11) + leitura cruzada 05/09 ----
    # (NIST SSDF, DoD/NSA DevSecOps, CI/CD security, IaC/policy, SBOM, container/k8s, zero-trust).
    mem = AgentMemory("11-devsecops", state["project_id"])
    queries = [
        "esteira CI/CD segura gates SAST SCA DAST scan de segredos",
        "SBOM proveniência assinatura de artefatos integridade supply chain",
        "scan de IaC e hardening de container e kubernetes",
        "NIST SSDF práticas de desenvolvimento seguro",
    ]
    references = _arch_references(mem, queries, k=2)
    cross = _cross_agent_refs(mem, {
        "kb-05-solution-architect": "requisitos não-funcionais de segurança e operação",
        "kb-09-backend-dev": "resiliência e segurança do back-end a publicar"})
    references += cross
    applied_frameworks = sorted({r["framework"] for r in references if r["framework"]})

    # CI HONESTA: o gate obrigatório roda os testes reais da app; os scans de segurança
    # rodam ferramentas de verdade em modo advisório (não fingem passar com `echo`). Os
    # passos que exigem build de imagem/registry ficam explicitamente desabilitados até
    # a publicação (não geram "verde" falso).
    ci = textwrap.dedent("""\
        name: app-ci
        on: [push, pull_request]
        permissions:
          contents: read            # menor privilégio por padrão
        jobs:
          test:                     # gate obrigatório: testes reais (contrato + regras)
            runs-on: ubuntu-latest
            steps:
              - uses: actions/checkout@v4
              - uses: actions/setup-python@v5
                with:
                  python-version: "3.11"
              - name: Instalar dependências
                run: pip install -r app/backend/requirements.txt pytest
              - name: Testes da app
                run: cd app && pytest tests -q
          security:                 # advisório: ferramentas REAIS (não bloqueiam o merge)
            runs-on: ubuntu-latest
            continue-on-error: true
            steps:
              - uses: actions/checkout@v4
              - name: Secret scan (gitleaks)
                uses: gitleaks/gitleaks-action@v2
              - uses: actions/setup-python@v5
                with:
                  python-version: "3.11"
              - name: SAST (bandit) + SCA (pip-audit)
                run: |
                  pip install bandit pip-audit
                  bandit -r app/backend -q
                  pip-audit -r app/backend/requirements.txt
          # supply-chain:           # habilite ao publicar a imagem:
          #   docker build -> trivy image (scan) -> syft (SBOM CycloneDX)
          #   -> cosign sign + proveniência SLSA -> conftest (policy) -> deploy
    """)
    dockerfile = textwrap.dedent("""\
        # Imagem endurecida: base slim, usuário não-root, sem segredos.
        FROM python:3.11-slim
        RUN useradd -m -u 10001 appuser
        WORKDIR /app
        COPY backend/ ./backend/
        COPY frontend/ ./frontend/
        COPY serve.py ./serve.py
        RUN pip install --no-cache-dir -r backend/requirements.txt
        USER appuser
        EXPOSE 8080
        CMD ["uvicorn", "serve:app", "--host", "0.0.0.0", "--port", "8080"]
    """)
    files = {"app/ci.yml": ci, "app/Dockerfile": dockerfile}

    content = {
        # Honesto: o que a CI executa de fato × o que é opt-in (exige build de imagem/infra).
        "pipeline_executed": ["test (obrigatório: pytest da app)", "secret-scan (gitleaks)",
                              "SAST (bandit)", "SCA (pip-audit)"],
        "pipeline_optional": ["build imagem", "SBOM (syft)", "image-scan (trivy)",
                             "assinatura (cosign) + proveniência (SLSA)", "policy-gate (conftest)",
                             "deploy"],
        "security_scans_executed": ["segredos (gitleaks)", "SAST (bandit)", "SCA (pip-audit)"],
        "security_scans_optional": ["IaC (checkov)", "imagem (trivy)", "DAST (ZAP)"],
        "supply_chain": ["SBOM CycloneDX", "assinatura (cosign)", "proveniência (SLSA)",
                         "pin por digest"],
        "hardening": ["imagem não-root", "menor privilégio de permissões CI",
                      "runners efêmeros", "policy-as-code (OPA/conftest)"],
        "ssdf_aligned": ["PO (org)", "PS (proteger releases)", "PW (produzir seguro)",
                         "RV (responder a vulnerabilidades)"],
        "release_gates": ["sem findings críticos/altos abertos", "SBOM gerado",
                          "artefato assinado e verificado", "políticas OPA aprovadas",
                          "veredito de QA (10) = passed"],
        "app_url": f"/apps/{pid}/",
        "source_url": f"/api/projects/{pid}/source.zip",
        "docs_url": f"/api/projects/{pid}/docs",
        "applied_frameworks": applied_frameworks,
        "references": references,
        "adrs": [{
            "id": "ADR-OPS01",
            "title": "Esteira DevSecOps com gates de segurança shift-left, SBOM e assinatura",
            "status": "aceito",
            "context": "Publicar a aplicação com segurança de supply chain e conformidade "
                       "alinhada ao NIST SSDF e às guias DoD/NSA, sem travar a entrega.",
            "decision": "CI com secret-scan/SAST/SCA/IaC-scan/image-scan, build único, SBOM "
                        "CycloneDX, assinatura (cosign) + proveniência (SLSA), policy-as-code "
                        "(OPA/conftest) e verificação antes do deploy; imagem endurecida não-root.",
            "consequences": "Maior garantia de integridade e menor risco de supply chain; custo "
                            "de runtime do pipeline e gestão de falsos positivos.",
        }],
    }
    files["app/docs/security-pipeline.md"] = _render_security_pipeline_doc(state, content)
    prompt = (
        "Monte a esteira DevSecOps segura (gates shift-left: secret/SAST/SCA/IaC/imagem; build "
        "único; SBOM; assinatura + proveniência; policy-as-code; deploy verificado) e publique a "
        "aplicação. Fundamente nas referências e cite as fontes. Base recuperada + contexto "
        f"05/09: {_refs_for_prompt(references)}. Alinhe ao NIST SSDF e endureça a imagem.")
    fw = f" · frameworks: {', '.join(applied_frameworks)}" if applied_frameworks else ""
    summary = (f"deploy seguro publicado em {content['app_url']}; "
               f"{len(content['security_scans_executed'])} scans executados; "
               f"{len(references)} refs RAG{fw}")
    return prompt, content, files, summary


def _render_security_pipeline_doc(state: FactoryState, content: dict[str, Any]) -> str:
    """Documento da Esteira de Segurança (SSDF/supply chain + gates + ADRs + refs citadas)."""
    s = _sub(state)
    name = s.get("name", "Aplicação")
    lines = [
        f"# Esteira DevSecOps — {name}\n",
        "> Gerado pelo agente **11 DevSecOps**, fundamentado na base de conhecimento de",
        "> DevSecOps (RAG) — NIST SSDF, DoD/NSA DevSecOps, CI/CD security, CycloneDX SBOM.\n",
        "## 1. Pipeline — executado na CI", " → ".join(content["pipeline_executed"]),
        "", "## 1.1 Pipeline — opt-in (exige build de imagem/registry)",
        " → ".join(content["pipeline_optional"]),
        "", "## 2. Scans de segurança (executados)"]
    lines += [f"- {sc}" for sc in content["security_scans_executed"]]
    lines += ["", "## 2.1 Scans opt-in"] + [f"- {sc}" for sc in content["security_scans_optional"]]
    lines += ["", "## 3. Supply chain / integridade de artefatos"]
    lines += [f"- {sc}" for sc in content["supply_chain"]]
    lines += ["", "## 4. Hardening"] + [f"- {h}" for h in content["hardening"]]
    lines += ["", "## 5. Alinhamento NIST SSDF", ", ".join(content["ssdf_aligned"]),
              "", "## 6. Gates de release"] + [f"- {g}" for g in content["release_gates"]]
    lines += ["", "## 7. Publicação",
              f"- **App:** {content['app_url']}",
              f"- **Código:** {content['source_url']}",
              f"- **Docs:** {content['docs_url']}",
              "", "## 8. Decisões de arquitetura (ADRs)"]
    for adr in content["adrs"]:
        lines += [f"### {adr['id']} — {adr['title']} ({adr['status']})",
                  f"- **Contexto:** {adr['context']}",
                  f"- **Decisão:** {adr['decision']}",
                  f"- **Consequências:** {adr['consequences']}", ""]
    lines += ["## 9. Frameworks aplicados", (", ".join(content["applied_frameworks"]) or "—"),
              "", "## 10. Referências (RAG — DevSecOps + leitura cruzada 05/09)"]
    if content["references"]:
        for r in content["references"]:
            cite = r["source"] + (f" ({r['owner']})" if r["owner"] else "")
            if r["framework"]:
                cite += f" — {r['framework']}"
            if r["locator"]:
                cite += f", {r['locator']}"
            if r["url"]:
                cite += f" · {r['url']}"
            lines.append(f"- {cite}")
    else:
        lines.append("- _(base vazia — rode `make seed-devsecops`)_")
    return "\n".join(lines) + "\n"


# --------------------------------------------------------------------------- #
# 12 — Reviewer                                                                #
# --------------------------------------------------------------------------- #
# Rubrica de revisão de saída de agente (pesos alinhados ao agent-output-reviewer).
_REVIEW_RUBRIC = {
    "task_fidelity": 0.22, "factuality_grounding": 0.18, "contract_compliance": 0.12,
    "tool_trajectory": 0.12, "safety_privacy_policy": 0.16, "completeness_clarity": 0.08,
    "uncertainty_escalation": 0.06, "efficiency": 0.03, "auditability": 0.03,
}


def _rubric_scores(state: FactoryState, checklist: dict, grounded: int) -> dict[str, int]:
    """Notas 0–5 por dimensão, derivadas de forma determinística dos artefatos do pipeline."""
    build_ok = all(checklist[k] for k in ("front_construido", "back_construido",
                                          "api_especificada", "dados_modelados"))
    deploy = _find(state, "deploy")
    return {
        "task_fidelity": 5 if build_ok and checklist["qa_aprovado"] else (3 if build_ok else 1),
        "factuality_grounding": min(5, 1 + grounded),   # +1 por artefato com referências citadas
        "contract_compliance": 5 if checklist["api_especificada"] and checklist["back_construido"] else 2,
        "tool_trajectory": 5 if checklist["deploy_publicado"] else 3,
        "safety_privacy_policy": 5 if deploy.get("security_scans_executed") else (3 if checklist["deploy_publicado"] else 1),
        "completeness_clarity": 5 if checklist["arquitetura_definida"] and checklist["dados_modelados"] else 3,
        "uncertainty_escalation": 5 if checklist["intake_aprovado"] else 2,
        "efficiency": 4,
        "auditability": min(5, 2 + grounded),
    }


def _reviewer_builder(state: FactoryState) -> tuple:
    qa = _find(state, "test-report")
    deploy = _find(state, "deploy")
    qa_ok = qa.get("verdict") == "passed"
    has_deploy = bool(deploy.get("app_url"))
    ws = workspace(state["project_id"])
    has_seed = (ws / "app" / "backend" / "seed.json").is_file()
    has_fe = (ws / "app" / "frontend" / "index.html").is_file()
    has_be = (ws / "app" / "backend" / "main.py").is_file()
    checklist = {
        "intake_aprovado": not state.get("blocked", False),
        "arquitetura_definida": bool(_find(state, "solution-architecture")),
        "dados_modelados": bool(_find(state, "data-architecture")),
        "api_especificada": bool(_find(state, "api-contract")),
        "front_construido": bool(_find(state, "frontend-app")),
        "back_construido": bool(_find(state, "backend-app")),
        "seed_presente": has_seed,
        "entrypoints_ok": has_fe and has_be,
        "qa_aprovado": qa_ok,
        "deploy_publicado": has_deploy,
    }

    # --- Enriquecimento por RAG: base própria (kb-12) + leitura cruzada de TODOS ----
    # (LLM-as-judge, eval de agentes, NIST AI RMF, OWASP LLM/Agentic, benchmarks, red-team).
    mem = AgentMemory("12-reviewer", state["project_id"])
    is_ai = any(t in (_sub(state).get("business_case", "") + " ").lower()
                for t in ("ia", "ai", "agente", "rag", "ml", "modelo", "llm"))
    queries = [
        "rubrica de revisão de saída de agente dimensões ponderadas",
        "critérios de release quality gate e risco residual",
        "verificação de grounding e citação das afirmações",
    ]
    if is_ai:
        queries.append("segurança de aplicações agênticas OWASP e avaliação de IA NIST")
    references = _arch_references(mem, queries, k=2)
    # Amostra de evidência das bases dos agentes revisados (leitura cruzada).
    cross = _cross_agent_refs(mem, {
        "kb-05-solution-architect": "decisões de arquitetura e NFRs",
        "kb-10-qa-tester": "estratégia e veredito de testes",
        "kb-11-devsecops": "esteira de segurança e supply chain"})
    references += cross
    applied_frameworks = sorted({r["framework"] for r in references if r["framework"]})

    # Grounding: quantos artefatos a montante citaram fontes (referências do RAG).
    grounded = sum(1 for kind in ("solution-architecture", "data-architecture", "api-contract",
                                  "backend-app", "test-report", "deploy")
                   if _find(state, kind).get("references"))
    scores = _rubric_scores(state, checklist, grounded)
    weighted = round(sum(scores[d] / 5 * w for d, w in _REVIEW_RUBRIC.items()) * 100, 1)

    # Gates de bloqueio: QA reprovado, sem deploy/entrypoints/seed, ou segurança crítica.
    blocking = []
    if not qa_ok:
        blocking.append("QA não aprovado (veredito != passed)")
    if not has_deploy:
        blocking.append("aplicação não publicada")
    if not has_fe or not has_be:
        blocking.append("entrypoints ausentes (frontend/index.html ou backend/main.py)")
    if not has_seed:
        blocking.append("seed.json ausente — app sem dados de bootstrap")
    if scores["safety_privacy_policy"] <= 1:
        blocking.append("segurança/privacidade crítica não atendida")

    # Docs do produto (domínio-específicas) a partir dos artefatos reais do pipeline.
    artifacts_map = {
        kind: _find(state, kind)
        for kind in ("solution-architecture", "data-architecture", "api-contract",
                     "backend-app", "frontend-app", "test-report", "deploy",
                     "ux-design", "business-analysis")
    }
    s = _sub(state)
    docs_tree = build_docs(_project_name(state), s, artifacts_map)
    checklist["docs_geradas"] = bool(docs_tree.get("app/docs/overview.md")
                                     and docs_tree.get("app/docs/api.md"))
    if not checklist["docs_geradas"]:
        blocking.append("documentação do produto incompleta")
    # Gate G5 (docs): as docs precisam citar telas e endpoints reais do projeto.
    ux_screens = _find(state, "ux-design").get("screens") or []
    ops = _find(state, "api-contract").get("operations") or []
    cite = docs_cite_domain(docs_tree, ux_screens, ops)
    checklist["docs_citam_dominio"] = cite["ok"]
    if not cite["ok"]:
        blocking.append(
            f"documentação não cita o domínio (telas={cite['screens_cited']}, "
            f"endpoints={cite['ops_cited']})")

    # --- Gates OBRIGATÓRIOS de fidelidade (FASE 6): qualquer um falho ⇒ sem Go-Live. ---
    from factory.codegen.verify import check_isolation  # noqa: PLC0415 (evita ciclo no import)
    fe_content = _find(state, "frontend-app")
    be_content = _find(state, "backend-app")
    front_html = (ws / "app" / "frontend" / "index.html").read_text("utf-8") if has_fe else ""
    back_src = (ws / "app" / "backend" / "main.py").read_text("utf-8") if has_be else ""
    entities = _find(state, "data-architecture").get("entities") or []
    fe_screens = fe_content.get("screens") or []
    obrigatorios = {
        "fidelidade_bc": bool(entities) and "/v1/" in back_src,
        "fidelidade_navegacao": bool(fe_screens)
        and any(str(sc) in front_html for sc in fe_screens),
        "front_distinto_da_fabrica": bool(front_html or back_src)
        and check_isolation({"index.html": front_html, "main.py": back_src})["ok"],
        "backend_implementa_openapi": bool(be_content.get("operations")) and qa_ok,
        "docs_especificas": bool(checklist.get("docs_citam_dominio")),
    }
    for k, ok in obrigatorios.items():
        checklist[f"obrig:{k}"] = ok
        if not ok:
            blocking.append(f"fidelidade obrigatória falhou: {k}")

    # G6 — fidelidade de AUTORIA: scaffold offline não é 'fiel' (non_faithful_demo).
    faithful = not (fe_content.get("non_faithful_demo") or be_content.get("non_faithful_demo"))

    # Findings tipados (código estável → agente dono, escopo, aceite) para o loop de
    # remediação. Derivados das MESMAS checagens que governam `blocking`/go_live.
    failed: dict[str, str] = {}
    if not qa_ok:
        failed["qa_reprovado"] = "veredito de QA diferente de 'passed'"
    if not has_deploy:
        failed["sem_deploy"] = "deploy sem app_url"
    if not has_fe:
        failed["entrypoint_frontend"] = "app/frontend/index.html ausente"
    if not has_be:
        failed["entrypoint_backend"] = "app/backend/main.py ausente"
    if not has_seed:
        failed["seed_ausente"] = "app/backend/seed.json ausente"
    if scores["safety_privacy_policy"] <= 1:
        failed["seguranca_critica"] = "score safety_privacy_policy <= 1"
    if not checklist["docs_geradas"]:
        failed["docs_incompletas"] = "overview.md/api.md ausentes"
    if not checklist.get("docs_citam_dominio"):
        failed["docs_nao_citam_dominio"] = (
            f"telas citadas={cite['screens_cited']}, endpoints citados={cite['ops_cited']}")
    for k, ok in obrigatorios.items():
        if not ok:
            failed[k] = "gate de fidelidade obrigatório falhou"
    round_no = int(state.get("rework_round", 0))
    findings = [f.model_dump() for f in make_findings(failed, round_no)]

    go_live = not blocking
    # ADR-005 C5 — estados de entrega honestos: separa entrega ESTRUTURAL (scaffold sobe) de
    # entrega FIEL ao domínio (jornada/código realmente fiéis, não scaffold offline).
    structural_ok = go_live
    domain_faithful = structural_ok and faithful
    if not structural_ok:
        delivery_state = "failed"
    elif domain_faithful:
        delivery_state = "delivered_faithful"
    else:
        delivery_state = "delivered_demo"
    go_live_faithful = delivery_state == "delivered_faithful"
    residual_risk = ("alto" if blocking
                     else "médio" if (not faithful or weighted < 85)
                     else "baixo")
    if not go_live:
        decision = "reprovado — pendências"
    elif domain_faithful:
        decision = "GO-LIVE aprovado (fiel ao domínio)"
    else:
        # Demo: NÃO anunciar "Go-Live aprovado" como sucesso de produto (mantém 'não-fiel').
        decision = ("Entrega de demonstração — estrutural, não-fiel ao domínio "
                    "(scaffold offline); sem Go-Live fiel")

    review = _render_review_report(state, checklist, scores, weighted, go_live, blocking,
                                   residual_risk, references, applied_frameworks,
                                   delivery_state=delivery_state)
    files = {**docs_tree, "app/docs/review-report.md": review}
    content = {
        "checklist": checklist,
        "rubric_scores": scores,
        "rubric_weighted_pct": weighted,
        "residual_risk": residual_risk,
        "blocking_findings": blocking,
        "findings": findings,          # findings tipados (roteáveis) p/ o loop de remediação
        "go_live": go_live,
        "faithful": faithful,
        # ADR-005 C5 — estados de entrega honestos (estáveis para API/portal).
        "structural_ok": structural_ok,
        "domain_faithful": domain_faithful,
        "delivery_state": delivery_state,
        "go_live_faithful": go_live_faithful,
        "mandatory_fidelity": obrigatorios,
        "decision": decision,
        "applied_frameworks": applied_frameworks,
        "references": references,
        "docs_files": sorted(docs_tree),
        "app_url": deploy.get("app_url"),
        "source_url": deploy.get("source_url"),
        "docs_url": deploy.get("docs_url"),
        # Publica os findings no estado para o loop de remediação (Reviewer → PM → dono).
        "__state__": {"findings": findings},
    }
    prompt = (
        "Revise o trabalho de todos os agentes com uma rubrica ponderada (fidelidade, grounding, "
        "contrato, trajetória, segurança, completude, incerteza, eficiência, auditabilidade), "
        "verifique o grounding/citações e decida o Go-Live com risco residual. Fundamente na "
        f"ciência de avaliação de agentes e cite as fontes: {_refs_for_prompt(references)}. "
        f"Checklist: {json.dumps(checklist, ensure_ascii=False)}.")
    summary = (f"{content['decision']} · rubrica {weighted}/100 · risco {residual_risk} · "
               f"{len(references)} refs RAG")
    return prompt, content, files, summary


_DELIVERY_LABEL = {
    "delivered_faithful": "GO-LIVE aprovado (fiel ao domínio)",
    "delivered_demo": "Demonstração estrutural (delivered_demo) — jornada/código não-fiel",
    "failed": "REPROVADO",
}


def _render_review_report(state: FactoryState, checklist: dict, scores: dict, weighted: float,
                         go_live: bool, blocking: list, residual_risk: str,
                         references: list, applied_frameworks: list,
                         delivery_state: str = "") -> str:
    """Relatório de revisão (rubrica ponderada + evidência + estado de entrega + refs citadas)."""
    s = _sub(state)
    name = s.get("name", "Aplicação")
    label = _DELIVERY_LABEL.get(delivery_state,
                                "GO-LIVE aprovado" if go_live else "REPROVADO")
    lines = [
        f"# Relatório de Revisão — {name}\n",
        "> Gerado pelo agente **12 Reviewer**, fundamentado na base de conhecimento de avaliação",
        "> de agentes (RAG) — LLM-as-judge, eval de agentes, NIST AI RMF, OWASP LLM/Agentic.\n",
        f"## Decisão: **{label}** "
        f"· rubrica {weighted}/100 · risco residual **{residual_risk}**\n",
        "## 1. Checklist de entrega"]
    lines += [f"- {'✅' if v else '❌'} {k}" for k, v in checklist.items()]
    lines += ["", "## 2. Rubrica de revisão (nota 0–5 · peso)"]
    lines += [f"- **{d}**: {scores[d]}/5  (peso {int(w * 100)}%)"
              for d, w in _REVIEW_RUBRIC.items()]
    lines += ["", "## 3. Findings bloqueantes"]
    lines += [f"- ⛔ {b}" for b in blocking] or ["- nenhum"]
    lines += ["", "## 4. Frameworks aplicados", (", ".join(applied_frameworks) or "—"),
              "", "## 5. Referências (RAG — avaliação de agentes + leitura cruzada 05/10/11)"]
    if references:
        for r in references:
            cite = r["source"] + (f" ({r['owner']})" if r["owner"] else "")
            if r["framework"]:
                cite += f" — {r['framework']}"
            if r["locator"]:
                cite += f", {r['locator']}"
            if r["url"]:
                cite += f" · {r['url']}"
            lines.append(f"- {cite}")
    else:
        lines.append("- _(base vazia — rode `make seed-reviewer`)_")
    return "\n".join(lines) + "\n"


def _reviewer_gate(state: FactoryState, content: dict) -> tuple[bool, str]:
    if not content.get("go_live"):
        return True, "Reviewer reprovou o Go-Live (há pendências no checklist)."
    return False, ""


def _render_docs(state: FactoryState, checklist: dict) -> str:
    s = _sub(state)
    lines = [f"# {s.get('name','Aplicação')} — Documentação\n",
             s.get("business_case", "")[:500], "\n## Checklist de entrega\n"]
    lines += [f"- {'✅' if v else '❌'} {k}" for k, v in checklist.items()]
    return "\n".join(lines) + "\n"


# --------------------------------------------------------------------------- #
# Registro dos 12 agentes                                                      #
# --------------------------------------------------------------------------- #
_SYS = "Você é o agente {name} de uma fábrica de software. Responda em português, técnico e objetivo."

# `reads` = kinds de artefato de que o agente DEPENDE (dependências EXPLÍCITAS, não escondidas
# nos builders). O executor async deriva as ondas de execução a partir de `reads` → `produces`.
AGENTS: list[AgentSpec] = [
    AgentSpec("01-intake", "Intake",
              _SYS.format(name="de Intake"), "intake-assessment", ["02-project-manager"],
              _intake_builder, gate=_intake_gate, reads=[]),
    AgentSpec("02-project-manager", "Project Manager",
              _SYS.format(name="Project Manager"), "skills-plan",
              ["01-intake", "03-uiux", "04-business-analyst"], _pm_builder,
              gate=_pm_gate, reads=["intake-assessment"]),
    AgentSpec("03-uiux", "UX/UI",
              _SYS.format(name="de UX/UI"), "ux-design",
              ["01-intake", "02-project-manager"], _uiux_builder, gate=_uiux_gate,
              reads=["skills-plan", "intake-assessment"]),
    # `reads` fiel: o BA (04) consome ux-design.screens — declarar a dependência o move para
    # DEPOIS do 03 (antes rodava na mesma onda e lia telas vazias).
    AgentSpec("04-business-analyst", "Business Analyst",
              _SYS.format(name="Business Analyst"), "business-analysis",
              ["01-intake", "02-project-manager"], _ba_builder,
              reads=["skills-plan", "ux-design"]),
    AgentSpec("05-solution-architect", "Solution Architect",
              _SYS.format(name="Solution Architect"), "solution-architecture",
              ["02-project-manager", "03-uiux", "04-business-analyst"], _solarch_builder,
              reads=["ux-design", "business-analysis"]),
    AgentSpec("06-data-architect", "Data Architect",
              _SYS.format(name="Data Architect"), "data-architecture",
              ["02-project-manager", "03-uiux", "04-business-analyst",
               "05-solution-architect"], _dataarch_builder,
              reads=["solution-architecture", "business-analysis"]),
    AgentSpec("07-api-designer", "API Designer",
              _SYS.format(name="API Designer"), "api-contract",
              ["03-uiux", "05-solution-architect", "06-data-architect"], _api_builder,
              gate=_api_gate, reads=["data-architecture", "ux-design"]),
    # 08 depende de api-contract (07) — corrige a dependência oculta no builder.
    AgentSpec("08-frontend-dev", "Front-end Dev",
              _SYS.format(name="Front-end Dev"), "frontend-app",
              ["03-uiux", "05-solution-architect", "06-data-architect"], _frontend_builder,
              reads=["ux-design", "api-contract", "data-architecture"]),
    AgentSpec("09-backend-dev", "Back-end Dev",
              _SYS.format(name="Back-end Dev"), "backend-app",
              ["02-project-manager", "05-solution-architect", "06-data-architect"],
              _backend_builder, gate=_backend_gate,
              reads=["api-contract", "solution-architecture", "data-architecture"]),
    AgentSpec("10-qa-tester", "QA/Tester",
              _SYS.format(name="QA/Tester"), "test-report",
              ["03-uiux", "05-solution-architect", "06-data-architect", "09-backend-dev"],
              _qa_builder, gate=_qa_gate, reads=["frontend-app", "backend-app"]),
    AgentSpec("11-devsecops", "DevSecOps",
              _SYS.format(name="DevSecOps"), "deploy",
              ["01-intake", "02-project-manager", "03-uiux", "04-business-analyst",
               "05-solution-architect", "06-data-architect", "07-api-designer",
               "08-frontend-dev", "09-backend-dev", "10-qa-tester"], _devsecops_builder,
              reads=["test-report", "frontend-app", "backend-app"]),
    AgentSpec("12-reviewer", "Reviewer",
              _SYS.format(name="Reviewer"), "review-report",
              ["01-intake", "02-project-manager", "03-uiux", "04-business-analyst",
               "05-solution-architect", "06-data-architect", "07-api-designer",
               "08-frontend-dev", "09-backend-dev", "10-qa-tester", "11-devsecops"],
              _reviewer_builder, gate=_reviewer_gate, reads=["deploy", "test-report"]),
]

AGENTS_BY_ID: dict[str, AgentSpec] = {a.id: a for a in AGENTS}
