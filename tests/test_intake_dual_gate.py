"""Fase 1 — Intake dual-gate (natureza + jornada) integrado ao nó 01.

Exercita `_intake_builder`/`_intake_gate` diretamente (sem rodar o pipeline em disco),
validando o comportamento do DoD da Fase 1 do plano journey-fidelity (ADR-005):
  - CEIBS/POOK (artigo/PR) → needs_more_info / blocked, com lacuna de NATUREZA;
  - BC de produto com fluxo textual (designed, sem nav) → pode aprovar o Intake;
  - BC vago → needs_more_info (ambíguo), sem reescrever como produto.
"""

from __future__ import annotations

from pathlib import Path

from factory.orchestration.agents.registry import _intake_builder, _intake_gate

FIXTURES = Path(__file__).resolve().parent / "fixtures" / "journey_fidelity"
NAV_MARKER = "<!-- navigation_spec -->"


def _read(name: str) -> str:
    return (FIXTURES / name).read_text(encoding="utf-8")


def _state(sub: dict) -> dict:
    return {"project_id": "prj-dual-gate", "submission": sub, "artifacts": []}


def test_ceibs_article_blocks_as_non_product():
    sub = {"business_case": _read("ceibs_pook_article.md"), "auto_cutoff": True}
    _, content, files, _ = _intake_builder(_state(sub))

    assert content["classification"] in {"news_pr", "academic_case"}
    assert content["decision"] == "needs_more_info"
    assert content["blocked_status"] == "blocked"
    assert "artifacts/intake-classification.json" in files
    assert any("NATUREZA" in g for g in content["gaps"])

    blocked, reason = _intake_gate(_state(sub), content)
    assert blocked is True
    assert content["classification"] in reason        # o motivo cita a natureza, não a nota


def test_product_bc_with_flow_designed_can_proceed():
    """Produto com personas + fluxo textual, sem nav (designed) → não bloqueia por natureza/jornada."""
    sub = {"business_case": _read("product_bc_with_flow.md"),
           "navigation_spec": "", "auto_cutoff": True}
    _, content, _, _ = _intake_builder(_state(sub))

    assert content["classification"] == "product_bc"
    assert content["journey_evidence"]["derivable"] is True
    # Não pode haver lacuna de natureza/jornada; um BC forte deste tipo é aprovável.
    assert not any(("NATUREZA" in g or "JORNADA" in g) for g in content["gaps"])
    assert content["decision"] == "approved"
    assert _intake_gate(_state(sub), content)[0] is False


def test_vague_bc_blocks_as_ambiguous():
    sub = {"business_case": _read("product_bc_vague.md"), "auto_cutoff": True}
    _, content, _, _ = _intake_builder(_state(sub))

    assert content["classification"] == "ambiguous"
    assert content["decision"] == "needs_more_info"
    assert content["blocked_status"] == "blocked"
    assert any("NATUREZA" in g for g in content["gaps"])


def test_navigation_provided_product_not_blocked_by_journey_gate():
    """user_provided (nav fornecida) continua avaliado como antes — jornada é derivável."""
    text = _read("product_bc_with_nav.md")
    bc, nav = text.split(NAV_MARKER, 1)
    sub = {"business_case": bc.strip(), "navigation_spec": nav.strip(), "auto_cutoff": True}
    _, content, _, _ = _intake_builder(_state(sub))

    assert content["classification"] == "product_bc"
    assert content["journey_evidence"]["nav_provided"] is True
    assert not any("JORNADA" in g for g in content["gaps"])
