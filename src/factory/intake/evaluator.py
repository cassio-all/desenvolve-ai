"""Motor de avaliação do Intake: pontua os dois scorecards, explica cada critério e
ancora a explicação numa referência recuperada via RAG (ChromaDB).

As explicações são **persistidas por fingerprint do conteúdo** — se o mesmo business
case/jornada for reavaliado numa resubmissão, a explicação e a referência do mesmo
critério são reaproveitadas (não regeneradas).
"""

from __future__ import annotations

import hashlib
from typing import Any

from factory.intake.scorecards import (
    BUSINESS_CASE_CRITERIA,
    COLLECTION_BC,
    COLLECTION_UX,
    CUTOFF,
    NAVIGABILITY_CRITERIA,
    Criterion,
    classify_business_case,
    classify_navigability,
)
from factory.memory.agent_memory import AgentMemory
from factory.memory.store import get_store
from factory.models.schemas import NAV_MODE_DESIGNED, infer_navigation_mode

_EVAL_SCOPE = "_evaluations"      # namespace de persistência independente de projeto


def _deferred_navigability() -> dict[str, Any]:
    """Navegabilidade quando a navegação foi omitida (modo designed): NÃO avaliada e NÃO
    usada como falha — o fluxo será desenhado pelo agente 03. `approved=True` serve apenas
    para não bloquear o Intake; `total=None` documenta que não há nota (não entra no corte)."""
    return {
        "total": None,
        "classification": "Adiada para o Design (agente 03)",
        "approved": True,
        "deferred": True,
        "status": "deferred_to_design",
        "criteria": [],
        "note": "Navegação não informada — o fluxo será desenhado pelo agente 03 (Design).",
    }


def _fingerprint(submission: dict[str, Any]) -> str:
    base = (submission.get("business_case", "") + "|" +
            submission.get("navigation_spec", "")).strip().lower()
    return "bc-" + hashlib.sha256(base.encode("utf-8")).hexdigest()[:16]


def _corpus_business_case(sub: dict[str, Any]) -> str:
    return sub.get("business_case", "").lower()


def _corpus_navigability(sub: dict[str, Any]) -> str:
    parts = [sub.get("navigation_spec", ""), sub.get("business_case", ""),
             sub.get("data_spec", "")]
    tokens: list[str] = []
    if sub.get("navigation_spec", "").strip():
        tokens.append("tem_navegacao")
    if sub.get("ui_sketches"):
        tokens.append("tem_esbocos")
    if sub.get("data_spec") or sub.get("constraints"):
        tokens.append("tem_dados")
    return (" ".join(parts) + " " + " ".join(tokens)).lower()


def _rag_reference(mem: AgentMemory, collection: str, query: str) -> dict[str, Any]:
    """Recupera a melhor referência da base de conhecimento (arquivo, autor, página)."""
    hits = mem.kb_search(collection, query, k=1)
    if not hits:
        return {"source": "(sem referência no RAG — semeie a base de conhecimento)",
                "author": "", "locator": "", "collection": collection,
                "doc_id": "", "snippet": ""}
    h = hits[0]
    m = h.get("meta") or {}
    source = (m.get("document_title") or m.get("source_title")
              or m.get("source_file") or m.get("source") or "(fonte)")
    author = m.get("authors") or m.get("author_or_org") or ""
    if m.get("page_start"):
        page_end = m.get("page_end", m["page_start"])
        locator = f"p. {m['page_start']}–{page_end}"
        section = m.get("subsection") or m.get("section")
        if section:
            locator += f" · {section}"
    elif m.get("url"):
        locator = str(m["url"])
    elif m.get("section_hint"):
        locator = str(m["section_hint"])
    else:
        locator = str(m.get("section", ""))
    return {"source": source, "author": author, "locator": locator,
            "collection": collection, "doc_id": h.get("id", ""),
            "snippet": (h.get("text", "") or "")[:180]}


def _reason(score: int, found: list[str], missing: list[str], ref: dict) -> str:
    fp = ", ".join(found) if found else "nenhum"
    mp = ", ".join(missing) if missing else "nenhum"
    ref_txt = f" Referência: {ref.get('source', '')}"
    if ref.get("author"):
        ref_txt += f" ({ref['author']})"
    if ref.get("locator"):
        ref_txt += f", {ref['locator']}"
    return (f"Pontuação {score}/100. Sinais presentes: {fp}. "
            f"Ausentes: {mp}.{ref_txt}.")


def _score_criterion(c: Criterion, corpus: str, mem: AgentMemory, collection: str,
                     prior: dict | None) -> dict[str, Any]:
    found, missing = [], []
    for group in c.groups:
        (found if any(kw in corpus for kw in group) else missing).append(group[0])
    # 0/1/2/3 grupos (de 3) -> 40/60/80/100. Assim, cobrir 2 de 3 dimensões de sinal por
    # critério atinge o corte de 80% ("Bom"), e 1 de 3 fica em 60% ("Frágil").
    score = round(40 + 60 * len(found) / len(c.groups)) if c.groups else 50

    # Persistência: reaproveita explicação + referência de uma avaliação anterior.
    prev = (prior or {}).get(c.id)
    if prev and prev.get("reason") and prev.get("reference"):
        reason, reference, persisted = prev["reason"], prev["reference"], True
    else:
        reference = _rag_reference(mem, collection, c.query)
        reason = _reason(score, found, missing, reference)
        persisted = False

    return {
        "id": c.id, "name": c.name, "weight": c.weight, "what": c.what,
        "score": score, "weighted": round(score * c.weight / 100, 2),
        "signals_found": found, "signals_missing": missing,
        "reason": reason, "reference": reference, "persisted": persisted,
    }


def _score_card(criteria, corpus: str, mem: AgentMemory, collection: str,
                prior: dict | None) -> tuple[float, list[dict]]:
    items = [_score_criterion(c, corpus, mem, collection, prior) for c in criteria]
    total = round(sum(i["weighted"] for i in items), 1)
    return total, items


def recommend_complement(criterion_result: dict[str, Any]) -> str:
    """Gera a recomendação ótima de complemento para um critério, a partir dos sinais
    ausentes e do trecho recuperado via RAG que fundamentou a nota."""
    name = criterion_result.get("name", "")
    what = criterion_result.get("what", "")
    missing = criterion_result.get("signals_missing") or []
    ref = criterion_result.get("reference") or {}

    focus = ", ".join(missing) if missing else "mais evidências objetivas"
    parts = [f'Para elevar a nota de "{name}", aborde: {focus}. {what}']

    snippet = (ref.get("snippet") or "").strip()
    if snippet:
        cite = ref.get("source", "")
        if ref.get("author"):
            cite += f" ({ref['author']})"
        if ref.get("locator"):
            cite += f", {ref['locator']}"
        parts.append(f'Inspire-se em: "{snippet}" — {cite}.')
    return " ".join(parts)


def evaluate_submission(submission: dict[str, Any], mem: AgentMemory) -> dict[str, Any]:
    """Avalia os dois pontos do Intake e devolve o resultado estruturado."""
    store = get_store()
    fingerprint = _fingerprint(submission)
    prior = store.memory_get("01-intake", _EVAL_SCOPE, fingerprint) or {}
    navigation_mode = infer_navigation_mode(submission.get("navigation_spec", ""))

    bc_total, bc_items = _score_card(
        BUSINESS_CASE_CRITERIA, _corpus_business_case(submission), mem,
        COLLECTION_BC, prior.get("business_case"))

    # Modo designed (nav omitida): navegabilidade é ADIADA ao 03 — não pontua nem bloqueia.
    if navigation_mode == NAV_MODE_DESIGNED:
        navigability = _deferred_navigability()
        ux_items = []
    else:
        ux_total, ux_items = _score_card(
            NAVIGABILITY_CRITERIA, _corpus_navigability(submission), mem,
            COLLECTION_UX, prior.get("navigability"))
        navigability = {
            "total": ux_total, "classification": classify_navigability(ux_total),
            "approved": ux_total >= CUTOFF, "criteria": ux_items,
        }

    # Persiste as explicações (motivo + referência) por fingerprint do conteúdo.
    store.memory_put("01-intake", _EVAL_SCOPE, fingerprint, {
        "fingerprint": fingerprint,
        "business_case": {i["id"]: {"reason": i["reason"], "reference": i["reference"]}
                          for i in bc_items},
        "navigability": {i["id"]: {"reason": i["reason"], "reference": i["reference"]}
                         for i in ux_items},
    })

    return {
        "fingerprint": fingerprint,
        "cutoff": CUTOFF,
        "navigation_mode": navigation_mode,
        "business_case": {
            "total": bc_total, "classification": classify_business_case(bc_total),
            "approved": bc_total >= CUTOFF, "criteria": bc_items,
        },
        "navigability": navigability,
    }
