"""Fase 7 — Suíte golden final de journey fidelity (ADR-005).

Três submissões canônicas atravessam Intake e Design, com asserts sobre os ARTEFATOS:
1. Artigo/PR acadêmico (CEIBS) → para no Intake, sem virar jornada de produto.
2. Produto com fluxo textual (sem nav) → product_bc, jornada fiel (personas + paths dos 4 tipos
   + G-UX ok + traceability), sem CRUD 'colaborador' genérico.
3. Produto com navegação explícita → product_bc, jornada fiel em modo user_provided.
"""

from __future__ import annotations

import json
from pathlib import Path

from factory.orchestration.agents.registry import (
    _intake_builder,
    _intake_gate,
    _uiux_builder,
)

FIXTURES = Path(__file__).resolve().parent / "fixtures" / "journey_fidelity"
NAV_MARKER = "<!-- navigation_spec -->"


def _read(name: str) -> str:
    return (FIXTURES / name).read_text(encoding="utf-8")


def _split_bc_nav(text: str) -> tuple[str, str]:
    if NAV_MARKER in text:
        bc, nav = text.split(NAV_MARKER, 1)
        return bc.strip(), nav.strip()
    return text.strip(), ""


def _state(sub: dict) -> dict:
    return {"project_id": "prj-golden", "submission": sub, "artifacts": []}


def _path_types(doc: dict) -> set[str]:
    return {p.get("type") for p in doc.get("paths", [])}


# --------------------------------------------------------------------------- #
# 1. Artigo acadêmico/PR → para no Intake                                     #
# --------------------------------------------------------------------------- #
def test_golden_academic_article_stops_at_intake():
    sub = {"business_case": _read("ceibs_pook_article.md"), "auto_cutoff": True}
    _, content, files, _ = _intake_builder(_state(sub))

    assert content["classification"] in {"news_pr", "academic_case"}
    assert content["decision"] == "needs_more_info"
    assert content["blocked_status"] == "blocked"
    assert any("NATUREZA" in g for g in content["gaps"])

    doc = json.loads(files["artifacts/intake-classification.json"])
    assert doc["classification"] == content["classification"]

    blocked, reason = _intake_gate(_state(sub), content)
    assert blocked is True and content["classification"] in reason


# --------------------------------------------------------------------------- #
# 2. Produto com fluxo textual (designed) → jornada fiel                       #
# --------------------------------------------------------------------------- #
def test_golden_product_with_flow_designed():
    sub = {"business_case": _read("product_bc_with_flow.md"),
           "navigation_spec": "", "auto_cutoff": True}
    _, ic, _, _ = _intake_builder(_state(sub))
    assert ic["classification"] == "product_bc"
    assert ic["decision"] == "approved"

    _, uc, files, _ = _uiux_builder(_state(sub))
    assert uc["ux_gates"]["passed"] is True

    doc = json.loads(files["artifacts/03-ux-journey.json"])
    assert doc["personas"]
    types = _path_types(doc)
    assert "happy" in types
    assert "exception" in types or "alternate" in types
    assert "recovery" in types

    # Rastreabilidade em toda tela + sem CRUD 'colaborador' genérico (domínio é clínica).
    assert all(sc.get("traceability") for sc in uc["screens"])
    blob = json.dumps(doc, ensure_ascii=False).lower()
    assert "colaborador" not in blob
    assert any(term in blob for term in ("paciente", "consulta", "agend"))


# --------------------------------------------------------------------------- #
# 3. Produto com navegação explícita (user_provided) → jornada fiel           #
# --------------------------------------------------------------------------- #
def test_golden_product_with_navigation():
    bc, nav = _split_bc_nav(_read("product_bc_with_nav.md"))
    sub = {"business_case": bc, "navigation_spec": nav, "auto_cutoff": True}

    _, ic, _, _ = _intake_builder(_state(sub))
    assert ic["classification"] == "product_bc"
    assert not any("NATUREZA" in g for g in ic["gaps"])

    _, uc, files, _ = _uiux_builder(_state(sub))
    assert uc["navigation_mode"] == "user_provided"
    assert uc["ux_gates"]["passed"] is True

    doc = json.loads(files["artifacts/03-ux-journey.json"])
    assert _path_types(doc) >= {"happy", "recovery"}
    # Respeita a intenção: alguma tela do fluxo informado aparece.
    names = " ".join(sc["name"].lower() for sc in uc["screens"])
    assert any(term in names for term in ("solicit", "aprova", "acompanh", "login"))
