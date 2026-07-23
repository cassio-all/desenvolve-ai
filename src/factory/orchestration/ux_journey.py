"""Composição e validação da jornada de UX (ADR-005 C2/C3, Fase 3).

Pipeline em estágios, offline-first e determinístico:
  A. `build_journey_candidates` — candidatos (personas, entidades, verbos de fluxo) do BC/dados.
  B. `build_ux_journey`         — compõe o documento de jornada RICO (personas, telas com
                                  purpose/primary_actions/error_states/traceability, paths
                                  tipados happy/alternate|exception/recovery) — não um CRUD fixo.
  C. `evaluate_ux_gates`        — gates G-UX 1..6, com gaps acionáveis.

Módulo **standalone** (não importa `registry`) para ser testável isolado e evitar ciclos.
Mantém `screens`/`navigation_graph`/`user_flow` compatíveis com 05/07/08.
"""

from __future__ import annotations

import json
import re
import unicodedata
from typing import Any

from factory.data.synthetic import entity_candidates, infer_entities
from factory.models.schemas import (
    NAV_MODE_DESIGNED,
    NAV_MODE_HYBRID,
    NAV_MODE_USER,
    NAV_ORIGIN_NEWLY_DESIGNED,
    NAV_ORIGIN_USER,
    infer_navigation_mode,
)

# Limiar de confiança abaixo do qual o domínio/jornada exige confirmação humana (ADR-005 C6).
CONFIRMATION_CONFIDENCE_THRESHOLD = 0.7

# --- Verbos de fluxo por arquétipo de tela (PT/EN) -------------------------- #
_ACCESS = ("login", "entrar", "acessar", "autenticar", "sign in", "acesso")
_BROWSE = ("buscar", "busca", "listar", "lista", "escolher", "escolhe", "selecionar",
           "seleciona", "filtrar", "visualizar", "consultar", "acompanhar minhas")
_CREATE = ("preencher", "preenche", "criar", "cria", "cadastrar", "cadastra", "agendar",
           "agenda", "abrir solicit", "nova solicit", "solicitar", "enviar", "submeter", "anexar")
_APPROVE = ("aprovar", "aprova", "recusar", "recusa", "revisar", "aprovação", "aprovacao")
_TRACK = ("acompanhar", "acompanha", "status", "acompanhamento", "rastrear")
_COMPLETE = ("concluir", "conclui", "finalizar", "pagar", "marca como", "encerrar")

_TERMINAL_ERROR = "falha de rede — tentar de novo"


def _slug(text: str) -> str:
    ascii_name = unicodedata.normalize("NFKD", str(text).lower().strip()) \
        .encode("ascii", "ignore").decode("ascii")
    s = re.sub(r"[^a-z0-9_]+", "-", ascii_name).strip("-")
    return s or "tela"


def _plural(word: str) -> str:
    return word if word.endswith("s") else word + "s"


def _title(word: str) -> str:
    return word.replace("_", " ").replace("-", " ").strip().capitalize()


# --------------------------------------------------------------------------- #
# Estágio A — candidatos                                                       #
# --------------------------------------------------------------------------- #
def extract_personas(business_case: str) -> list[dict[str, Any]]:
    """Personas do BC: bullets sob uma seção 'Personas'/'Usuários' ou papéis reconhecidos.

    Formato `- **Nome** — descrição/jobs`. Sem nenhuma, devolve uma persona provisória.
    """
    text = business_case or ""
    personas: list[dict[str, Any]] = []
    seen: set[str] = set()

    for m in re.finditer(r"(?m)^\s*[-*]\s*\*\*(.+?)\*\*\s*[—:–-]\s*(.+)$", text):
        name = m.group(1).strip()
        job = m.group(2).strip().rstrip(".")
        pid = _slug(name.split("(")[0])
        if pid in seen:
            continue
        seen.add(pid)
        personas.append({"id": pid, "name": name.split("(")[0].strip(),
                         "jobs": [job][:1], "provisional": False})

    if personas:
        return personas[:8]

    # Fallback: papéis reconhecidos citados no texto.
    role_kw = ("paciente", "recepcionista", "médico", "medico", "profissional", "gestor",
               "colaborador", "administrador", "analista", "cliente", "operador", "aluno",
               "atendente", "solicitante", "aprovador", "vendedor")
    low = text.lower()
    for role in role_kw:
        if role in low:
            pid = _slug(role)
            if pid in seen:
                continue
            seen.add(pid)
            personas.append({"id": pid, "name": _title(role), "jobs": [], "provisional": True})
    if personas:
        return personas[:8]
    return [{"id": "usuario", "name": "Usuário", "jobs": [], "provisional": True}]


def _primary_entity(entities: list[str], personas: list[dict]) -> str:
    """Objeto de domínio principal: primeira entidade que não é (também) uma persona."""
    persona_ids = {p["id"] for p in personas}
    for e in entities:
        if _slug(e) not in persona_ids:
            return e
    return entities[0] if entities else "registro"


def build_journey_candidates(submission: dict[str, Any],
                             entities: list[str] | None = None) -> dict[str, Any]:
    """Estágio A: candidatos determinísticos (personas, entidades, verbos de fluxo)."""
    bc = str(submission.get("business_case") or "")
    nav = str(submission.get("navigation_spec") or "")
    ents = entities if entities is not None else infer_entities(submission)
    personas = extract_personas(bc)
    corpus = f"{bc}\n{nav}".lower()
    archetypes = _archetypes_present(corpus)
    return {
        "personas": personas,
        "entities": list(ents),
        "primary_entity": _primary_entity(list(ents), personas),
        "flow_archetypes": archetypes,
        "has_navigation": bool(nav.strip()),
    }


def _archetypes_present(corpus: str) -> list[str]:
    present: list[str] = ["access"]
    if any(k in corpus for k in _BROWSE):
        present.append("browse")
    if any(k in corpus for k in _CREATE):
        present.append("create")
    if any(k in corpus for k in _APPROVE):
        present.append("approve")
    if any(k in corpus for k in _TRACK):
        present.append("track")
    if any(k in corpus for k in _COMPLETE):
        present.append("complete")
    # Garante um mínimo navegável quando o fluxo textual é pobre.
    for fallback in ("browse", "create", "track"):
        if fallback not in present:
            present.append(fallback)
    return present


# --------------------------------------------------------------------------- #
# Estágio B — composer                                                         #
# --------------------------------------------------------------------------- #
def _screen_from_archetype(arch: str, entity: str, persona_id: str) -> dict[str, Any]:
    ent = _slug(entity).replace("-", "_")
    plural = _plural(entity)
    art = "uma" if entity.endswith("a") else "um"
    table = {
        "access": ("auth", "Acesso e entrada", f"Autenticar o usuário para acessar {plural}.",
                   ["entrar"], ["credenciais inválidas", _TERMINAL_ERROR], False),
        "browse": ("list", f"Meus {plural}", f"Listar e acompanhar {plural}.",
                   ["filtrar", "abrir item"], [_TERMINAL_ERROR], False),
        "create": ("create", f"Novo {entity}", f"Registrar {art} {entity} com os dados necessários.",
                   ["novo", "salvar", "enviar"],
                   ["campo obrigatório vazio", "valor inválido", _TERMINAL_ERROR], True),
        "approve": ("review", f"Aprovação de {plural}", f"Aprovar ou recusar {plural} pendentes.",
                    ["aprovar", "recusar"], ["justificativa obrigatória", _TERMINAL_ERROR], False),
        "track": ("detail", f"Acompanhar {entity}", f"Acompanhar o status de {art} {entity}.",
                  ["ver status", "abrir item"], ["item não encontrado", _TERMINAL_ERROR], False),
        "complete": ("action", f"Concluir {entity}", f"Concluir {art} {entity}.",
                     ["concluir"], ["ação não permitida", _TERMINAL_ERROR], False),
    }
    kind, name, purpose, actions, errors, is_form = table[arch]
    sid = _slug(name)
    forms = [{"name": f"form-{ent}", "entity": ent, "fields": [
        {"name": "nome", "type": "text", "required": True},
        {"name": "descricao", "type": "text", "required": False},
    ]}] if is_form else []
    return {
        "id": sid, "name": name, "kind": kind, "route": "/" if arch == "access" else f"/{sid}",
        "purpose": purpose, "primary_actions": actions, "forms": forms, "api_calls": [],
        "empty_state": f"Nenhum {entity} ainda." if arch == "browse" else "",
        "error_states": errors, "next_screens": [],
        "origin": NAV_ORIGIN_NEWLY_DESIGNED,
        "traceability": {"persona": persona_id, "entity": ent,
                         "evidence": f"arquétipo de fluxo '{arch}' derivado do business case"},
    }


def _screens_from_navigation(nav: str, entity: str, persona_id: str) -> list[dict[str, Any]]:
    """Modo user_provided: preserva as telas informadas, completando os campos exigidos."""
    lines = [ln.strip().lstrip("-*•").strip() for ln in nav.splitlines()
             if ln.strip() and not ln.strip().startswith("#")]
    # Só linhas curtas parecem títulos de tela (ignora frases longas de descrição).
    names: list[str] = []
    for ln in lines:
        head = re.split(r"[—:–-]", ln, 1)[0].strip()
        head = re.sub(r"\*\*", "", head)
        if 2 <= len(head) <= 40 and len(head.split()) <= 6 and not head[0].isdigit():
            names.append(head)
    seen: set[str] = set()
    screens: list[dict[str, Any]] = []
    for i, name in enumerate(names):
        sid = _slug(name)
        if not sid or sid in seen:
            continue
        seen.add(sid)
        low = name.lower()
        is_form = any(k in low for k in ("nova", "novo", "cadastr", "solicit", "formul"))
        screens.append({
            "id": sid, "name": name,
            "kind": ("auth" if i == 0 or "login" in low else
                     "create" if is_form else "list"),
            "route": "/" if i == 0 else f"/{sid}",
            "purpose": f"Tela '{name}' do fluxo informado pelo solicitante.",
            "primary_actions": (["entrar"] if i == 0 else
                                ["salvar", "enviar"] if is_form else ["abrir item", "filtrar"]),
            "forms": ([{"name": f"form-{_slug(entity)}", "entity": _slug(entity),
                        "fields": [{"name": "nome", "type": "text", "required": True}]}]
                      if is_form else []),
            "api_calls": [],
            "empty_state": "",
            "error_states": (["campo obrigatório vazio", _TERMINAL_ERROR] if is_form
                             else [_TERMINAL_ERROR]),
            "next_screens": [],
            "origin": NAV_ORIGIN_USER,
            "traceability": {"persona": persona_id, "entity": _slug(entity),
                             "evidence": "tela fornecida na navegação (user_provided)"},
        })
    return screens


def _link_next(screens: list[dict]) -> None:
    for i, sc in enumerate(screens):
        sc["next_screens"] = [screens[i + 1]["id"]] if i + 1 < len(screens) else []


def compose_paths(screens: list[dict], personas: list[dict], entity: str) -> list[dict[str, Any]]:
    ids = [s["id"] for s in screens]
    persona_id = personas[0]["id"] if personas else "usuario"
    paths: list[dict[str, Any]] = [{"type": "happy", "persona": persona_id, "steps": ids}]

    form_screen = next((s["id"] for s in screens if s.get("forms")), None)
    browse_screen = next((s["id"] for s in screens if s["kind"] == "list"), None)
    anchor = form_screen or browse_screen or (ids[min(1, len(ids) - 1)] if ids else "")

    # Exceção: um caminho distinto do happy (ex.: recusa/indisponível).
    if anchor:
        paths.append({"type": "exception", "persona": persona_id,
                      "steps": [anchor, f"{_slug(entity)}-excecao"]})
    # Recuperação: erro → correção → retomada.
    if anchor:
        paths.append({"type": "recovery", "persona": persona_id,
                      "steps": [anchor, f"{_slug(entity)}-corrigir", anchor]})
    return paths


def _navigation_graph(screens: list[dict], happy: list[str], mode: str) -> dict[str, Any]:
    transitions: list[dict[str, Any]] = []
    for sc in screens:
        for nxt in sc.get("next_screens", []):
            transitions.append({"from": sc["id"], "to": nxt, "trigger": "avançar"})
        if sc.get("forms"):
            transitions.append({"from": sc["id"], "to": sc["id"], "trigger": "erro de validação"})
    return {
        "navigation_mode": mode,
        "entry": screens[0]["id"] if screens else "",
        "screens": [{"id": s["id"], "title": s["name"], "kind": s["kind"],
                     "purpose": s.get("purpose", "")} for s in screens],
        "transitions": transitions,
        "happy_path": happy,
    }


def build_ux_journey(submission: dict[str, Any],
                     entities: list[str] | None = None,
                     navigation_graph: dict[str, Any] | None = None) -> dict[str, Any]:
    """Estágio B: documento de jornada rico e fiel ao domínio (ADR-005 C2)."""
    bc = str(submission.get("business_case") or "")
    nav = str(submission.get("navigation_spec") or "")
    ents = list(entities) if entities is not None else infer_entities(submission)
    personas = extract_personas(bc)
    entity = _primary_entity(ents, personas)
    persona_id = personas[0]["id"]

    nav_screens = _screens_from_navigation(nav, entity, persona_id) if nav.strip() else []
    if len(nav_screens) >= 3:
        mode = NAV_MODE_USER
        screens = nav_screens
    elif nav_screens:
        # Navegação PARCIAL: parte fornecida + parte desenhada → hybrid (ADR-005 C6).
        mode = NAV_MODE_HYBRID
        screens = _augment_with_archetypes(nav_screens, bc, nav, entity, persona_id)
    else:
        mode = NAV_MODE_DESIGNED
        # Composer de domínio (fluxo textual/entidades) — não um CRUD fixo de 4 telas.
        archetypes = _archetypes_present(f"{bc}\n{nav}".lower())
        screens = [_screen_from_archetype(a, entity, persona_id) for a in archetypes]

    _link_next(screens)
    happy = [s["id"] for s in screens]
    paths = compose_paths(screens, personas, entity)
    user_flow = [{"happy_path": happy},
                 {"alternates": [p["steps"] for p in paths if p["type"] in ("alternate", "exception")]}]
    graph = navigation_graph or _navigation_graph(screens, happy, mode)

    return {
        "navigation_mode": mode,
        "personas": personas,
        "entities": ents,
        "primary_entity": _slug(entity),
        "screens": screens,
        "paths": paths,
        "user_flow": user_flow,
        "navigation_graph": graph,
        # ADR-005 C6 — origem por elemento (para o modo hybrid e a confirmação humana).
        "element_origins": {s["id"]: s.get("origin", NAV_ORIGIN_NEWLY_DESIGNED) for s in screens},
    }


def _augment_with_archetypes(nav_screens: list[dict], bc: str, nav: str,
                             entity: str, persona_id: str) -> list[dict]:
    """Modo hybrid: preserva as telas fornecidas e completa com arquétipos de domínio
    (marcados como `newly_designed`) até um fluxo navegável (≥3 telas)."""
    have = {s["id"] for s in nav_screens}
    out = list(nav_screens)
    for arch in _archetypes_present(f"{bc}\n{nav}".lower()):
        sc = _screen_from_archetype(arch, entity, persona_id)
        if sc["id"] not in have:
            have.add(sc["id"])
            out.append(sc)
        if len(out) >= 3 and arch == "track":
            break
    return out


def journey_confidence(submission: dict[str, Any],
                       entities: list[str] | None = None) -> dict[str, Any]:
    """Confiança do domínio/jornada e se exige confirmação humana (ADR-005 C6).

    Baixa confiança quando não há entidade com evidência forte (data_spec/original/confirmação)
    ou quando a navegação é parcial (hybrid) — nesses casos o pipeline deve parar para confirmar.
    """
    cands = entity_candidates(submission)
    strong = [c for c in cands
              if c["confidence"] >= CONFIRMATION_CONFIDENCE_THRESHOLD and c["source"] != "default"]
    domain_conf = max((c["confidence"] for c in strong), default=0.0)
    personas = extract_personas(str(submission.get("business_case") or ""))
    nav_mode = infer_navigation_mode(submission.get("navigation_spec", ""), detect_hybrid=True)
    nav_partial = nav_mode == NAV_MODE_HYBRID

    reasons: list[str] = []
    if not strong:
        reasons.append("entidades sem evidência forte (data_spec, BC original ou confirmação)")
    if all(p.get("provisional") for p in personas):
        reasons.append("personas apenas provisórias")
    if nav_partial:
        reasons.append("navegação parcial (hybrid) — parte precisa ser desenhada")
    needs = (not strong) or nav_partial
    return {
        "confidence": round(min(domain_conf, 1.0), 3),
        "needs_confirmation": needs,
        "reasons": reasons,
        "nav_mode": nav_mode,
    }


def build_confirmation_payload(submission: dict[str, Any],
                               entities: list[str] | None = None) -> dict[str, Any]:
    """Payload de confirmação humana: entidades e happy path sugeridos para o usuário aprovar."""
    cands = entity_candidates(submission)
    journey = build_ux_journey(submission, entities)
    happy = next((p["steps"] for p in journey.get("paths", []) if p.get("type") == "happy"), [])
    conf = journey_confidence(submission, entities)
    use = [c for c in cands if c["source"] != "default"] or cands
    suggested_entities = [
        {"name": c["name"], "confidence": c["confidence"], "source": c["source"]} for c in use]
    return {
        "confidence": conf["confidence"],
        "reasons": conf["reasons"],
        "nav_mode": conf["nav_mode"],
        "suggested_entities": suggested_entities,
        "suggested_happy_path": happy,
        "personas": [p["name"] for p in journey.get("personas", [])],
    }


# --------------------------------------------------------------------------- #
# Estágio C — gates G-UX 1..6                                                  #
# --------------------------------------------------------------------------- #
def evaluate_ux_gates(journey: dict[str, Any]) -> dict[str, Any]:
    """Valida a jornada contra os gates G-UX 1..6 (ADR-005 C3). Falha → gaps acionáveis."""
    personas = journey.get("personas") or []
    screens = journey.get("screens") or []
    paths = journey.get("paths") or []
    by_type: dict[str, list] = {}
    for p in paths:
        by_type.setdefault(p.get("type"), []).append(p)

    gaps: list[str] = []
    gates: dict[str, bool] = {}

    gates["G-UX-1"] = len(personas) >= 1
    if not gates["G-UX-1"]:
        gaps.append("G-UX-1: nenhuma persona — informe ≥1 persona/ator (mesmo provisória).")

    happy = by_type.get("happy") or []
    gates["G-UX-2"] = any(len(p.get("steps") or []) >= 3 for p in happy)
    if not gates["G-UX-2"]:
        gaps.append("G-UX-2: sem happy path com ≥3 passos.")

    happy_steps = happy[0].get("steps") if happy else []
    alt = [p for p in paths if p.get("type") in ("alternate", "exception")
           and (p.get("steps") or []) != happy_steps]
    gates["G-UX-3"] = len(alt) >= 1
    if not gates["G-UX-3"]:
        gaps.append("G-UX-3: sem caminho alternativo/exceção distinto do happy path.")

    gates["G-UX-4"] = len(by_type.get("recovery") or []) >= 1
    if not gates["G-UX-4"]:
        gaps.append("G-UX-4: sem caminho de recuperação de erro (recovery).")

    step_ids = {sid for p in paths for sid in (p.get("steps") or [])}
    orphans = [s.get("id") for s in screens if s.get("id") not in step_ids]
    entry_ok = bool(screens) and (screens[0].get("id") in (happy_steps or []))
    gates["G-UX-5"] = not orphans and entry_ok
    if orphans:
        gaps.append(f"G-UX-5: telas órfãs (fora de qualquer caminho): {orphans}.")
    elif not entry_ok:
        gaps.append("G-UX-5: a tela de entrada não inicia o happy path.")

    incomplete = [s.get("id") for s in screens
                  if not (s.get("purpose") and s.get("primary_actions") and s.get("error_states"))]
    gates["G-UX-6"] = not incomplete
    if incomplete:
        gaps.append(f"G-UX-6: telas sem purpose/primary_actions/error_states: {incomplete}.")

    return {"passed": all(gates.values()), "gates": gates, "gaps": gaps}


# --------------------------------------------------------------------------- #
# Estágio B ONLINE (agentic) — o modelo PROPÕE a jornada; os gates decidem     #
# (ADR-005 D8). Sem rede no CI: recebe um `router` (mockável). O modelo nunca   #
# escreve código FE/BE — só o documento de jornada.                            #
# --------------------------------------------------------------------------- #
_AGENTIC_SYSTEM = (
    "Você é o agente 03 (UX/UI) de uma fábrica de software. Projete a jornada do usuário "
    "FIEL ao domínio do business case. Responda SOMENTE com um objeto JSON válido (sem texto "
    "fora do JSON e sem markdown), com as chaves: personas (lista de {id,name,jobs}), screens "
    "(lista de {id,name,kind,purpose,primary_actions,error_states}) e paths (lista de "
    "{type,steps}; type ∈ happy|alternate|exception|recovery; happy com ≥3 passos; inclua ≥1 "
    "alternate/exception e ≥1 recovery; steps referenciam ids de screens). NÃO escreva código."
)


def _agentic_prompt(submission: dict[str, Any], entities: list[str],
                    personas: list[dict], strict: bool = False) -> str:
    bc = str(submission.get("business_case") or "")[:2000]
    nav = str(submission.get("navigation_spec") or "")[:800]
    hint = ("\n\nATENÇÃO: responda APENAS com JSON válido, sem blocos de código, sem comentários."
            if strict else "")
    return (
        f"BUSINESS CASE:\n{bc}\n\nNAVEGAÇÃO (se houver):\n{nav}\n\n"
        f"Entidades de domínio: {', '.join(entities) or '—'}\n"
        f"Personas candidatas: {', '.join(p['name'] for p in personas) or '—'}\n\n"
        "Projete personas, telas (cada uma com purpose, primary_actions e error_states) e paths "
        "(happy ≥3 passos, alternate|exception e recovery), fiéis ao domínio." + hint
    )


def _extract_json(text: str) -> Any:
    """Extrai o primeiro objeto JSON balanceado do texto do modelo (tolera texto ao redor)."""
    if not text:
        return None
    start = text.find("{")
    if start < 0:
        return None
    depth = 0
    for i in range(start, len(text)):
        ch = text[i]
        if ch == "{":
            depth += 1
        elif ch == "}":
            depth -= 1
            if depth == 0:
                try:
                    return json.loads(text[start:i + 1])
                except Exception:  # noqa: BLE001
                    return None
    return None


def _coerce_screen(sc: Any, i: int, persona_id: str, entity: str) -> dict[str, Any] | None:
    if isinstance(sc, str):
        sc = {"name": sc}
    if not isinstance(sc, dict):
        return None
    name = str(sc.get("name") or sc.get("id") or "").strip()
    if not name:
        return None
    sid = _slug(sc.get("id") or name)
    return {
        "id": sid, "name": name,
        "kind": sc.get("kind") or ("auth" if i == 0 else "list"),
        "route": "/" if i == 0 else f"/{sid}",
        # purpose/primary_actions/error_states AS GIVEN — o gate G-UX-6 julga a completude.
        "purpose": str(sc.get("purpose") or "").strip(),
        "primary_actions": list(sc.get("primary_actions") or []),
        "forms": sc.get("forms") or [],
        "api_calls": sc.get("api_calls") or [],
        "empty_state": sc.get("empty_state") or "",
        "error_states": list(sc.get("error_states") or []),
        "next_screens": [],
        "origin": NAV_ORIGIN_NEWLY_DESIGNED,
        "traceability": {"persona": persona_id, "entity": _slug(entity),
                         "evidence": "jornada proposta pelo modelo (03 agentic)"},
    }


def _normalize_agentic_doc(doc: Any, submission: dict[str, Any],
                           entities: list[str], personas_fallback: list[dict]) -> dict | None:
    """Coage o JSON do modelo ao schema (sem fabricar conteúdo relevante ao gate)."""
    if not isinstance(doc, dict):
        return None
    entity = _primary_entity(entities, personas_fallback)
    personas: list[dict] = []
    for p in (doc.get("personas") or []):
        if isinstance(p, dict) and (p.get("name") or p.get("id")):
            nm = p.get("name") or p.get("id")
            personas.append({"id": _slug(p.get("id") or nm), "name": nm,
                             "jobs": p.get("jobs") or [], "provisional": bool(p.get("provisional"))})
        elif isinstance(p, str) and p.strip():
            personas.append({"id": _slug(p), "name": p, "jobs": [], "provisional": False})
    persona_id = personas[0]["id"] if personas else "usuario"

    screens: list[dict] = []
    for i, sc in enumerate(doc.get("screens") or []):
        coerced = _coerce_screen(sc, i, persona_id, entity)
        if coerced:
            screens.append(coerced)
    if not screens:
        return None
    _link_next(screens)

    paths: list[dict] = []
    for p in (doc.get("paths") or []):
        if isinstance(p, dict) and p.get("type"):
            steps = [_slug(x) for x in (p.get("steps") or []) if str(x).strip()]
            paths.append({"type": p["type"], "persona": persona_id, "steps": steps})

    happy = next((p["steps"] for p in paths if p["type"] == "happy"), [])
    fallback_happy = happy or [s["id"] for s in screens]
    graph = _navigation_graph(screens, fallback_happy, NAV_MODE_DESIGNED)
    user_flow = [{"happy_path": fallback_happy},
                 {"alternates": [p["steps"] for p in paths if p["type"] in ("alternate", "exception")]}]
    return {
        "navigation_mode": NAV_MODE_DESIGNED,
        "personas": personas or personas_fallback,
        "entities": list(entities),
        "primary_entity": _slug(entity),
        "screens": screens,
        "paths": paths,
        "user_flow": user_flow,
        "navigation_graph": graph,
        "element_origins": {s["id"]: s["origin"] for s in screens},
    }


def agentic_journey(submission: dict[str, Any], entities: list[str] | None = None, *,
                    router: Any, project_id: str = "", max_retries: int = 1) -> dict[str, Any]:
    """Estágio B: o modelo propõe a jornada; validada pelos MESMOS gates G-UX (sem enfraquecê-los).

    Retry 1x se o schema/gate falhar; se ainda falhar, `journey=None` → o chamador usa o composer
    offline (Fase 3) e a entrega vira `delivered_demo`. Devolve `{journey, source, gates, attempts}`.
    """
    ents = list(entities) if entities is not None else infer_entities(submission)
    personas_fallback = extract_personas(str(submission.get("business_case") or ""))
    last_gates: dict | None = None
    for attempt in range(max_retries + 1):
        prompt = _agentic_prompt(submission, ents, personas_fallback, strict=attempt > 0)
        try:
            route = router.route(agent_id="03-uiux", project_id=project_id,
                                 system=_AGENTIC_SYSTEM, prompt=prompt, max_tokens=1600)
            text = getattr(route, "text", "") or ""
        except Exception:  # noqa: BLE001 — falha do provedor → tenta novamente / fallback
            text = ""
        doc = _normalize_agentic_doc(_extract_json(text), submission, ents, personas_fallback)
        if doc:
            gates = evaluate_ux_gates(doc)
            last_gates = gates
            if gates["passed"]:
                return {"journey": doc, "source": "agentic", "gates": gates,
                        "attempts": attempt + 1}
    return {"journey": None, "source": "offline_fallback", "gates": last_gates,
            "attempts": max_retries + 1}
