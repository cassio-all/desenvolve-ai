"""Fase 0 (golden, RED até as Fases 1/3) — Fidelidade da jornada (journey fidelity).

Dois contratos alvo (ADR-005):

1. Composição da jornada (Fase 3): `factory.orchestration.ux_journey`
     build_ux_journey(submission, entities=None, navigation_graph=None) -> dict
     evaluate_ux_gates(journey) -> {"passed": bool, "gaps": [str], "gates": {id: bool}}
   O documento `03-ux-journey.json` alvo é um superconjunto do atual:
     personas[]  (≥1) · screens[] (purpose+primary_actions+error_states) ·
     paths[]     (happy ≥3 passos; ≥1 alternate|exception; ≥1 recovery) ·
     traceability por tela (persona/entidade/evidência) · navigation_graph.

2. Gate de natureza (Fase 1): um texto tipo CEIBS/POOK é notícia/PR e NÃO gera jornada de
   produto — ele para no Intake (`classify_submission` != product_bc).

Falham HOJE (módulos ausentes) via `pytest.fail` explícito — coleção OK, sem ImportError.
São testes de unidade (sem rodar o pipeline em disco), determinísticos e offline.
"""

from __future__ import annotations

from pathlib import Path

import pytest

FIXTURES = Path(__file__).resolve().parent / "fixtures" / "journey_fidelity"
NAV_MARKER = "<!-- navigation_spec -->"

PATH_TYPES_HAPPY = "happy"
PATH_TYPES_ALT = {"alternate", "exception"}
PATH_TYPES_RECOVERY = "recovery"


def _read(name: str) -> str:
    return (FIXTURES / name).read_text(encoding="utf-8")


def _split_bc_nav(text: str) -> tuple[str, str]:
    if NAV_MARKER in text:
        bc, nav = text.split(NAV_MARKER, 1)
        return bc.strip(), nav.strip()
    return text.strip(), ""


def _ux_journey():
    """Módulo público da jornada (Fase 3). Ausente na Fase 0 → RED com razão clara."""
    try:
        from factory.orchestration import ux_journey
    except ImportError as exc:
        pytest.fail(
            "[Fase 3 pendente] factory.orchestration.ux_journey não existe — "
            f"build_ux_journey / evaluate_ux_gates não implementados ({exc}).",
            pytrace=False,
        )
    for fn in ("build_ux_journey", "evaluate_ux_gates"):
        if not hasattr(ux_journey, fn):
            pytest.fail(f"[Fase 3 pendente] factory.orchestration.ux_journey.{fn} ausente.",
                        pytrace=False)
    return ux_journey


def _classify(submission: dict) -> dict:
    try:
        from factory.intake.classifier import classify_submission
    except ImportError as exc:
        pytest.fail(
            "[Fase 1 pendente] factory.intake.classifier.classify_submission não existe "
            f"({exc}).",
            pytrace=False,
        )
    return classify_submission(submission)


def _paths_by_type(journey: dict) -> dict:
    out: dict[str, list] = {}
    for p in journey.get("paths", []):
        out.setdefault(p.get("type"), []).append(p)
    return out


# --------------------------------------------------------------------------- #
# 1) Jornada fiel a partir de um BC de produto com fluxo                       #
# --------------------------------------------------------------------------- #
def test_product_journey_has_personas_and_full_paths():
    ux = _ux_journey()
    journey = ux.build_ux_journey({"business_case": _read("product_bc_with_flow.md")})

    assert isinstance(journey.get("personas"), list) and journey["personas"], journey
    by_type = _paths_by_type(journey)

    happy = by_type.get(PATH_TYPES_HAPPY) or []
    assert happy, "jornada precisa de ao menos um happy path"
    assert len(happy[0].get("steps", [])) >= 3, "happy path precisa de ≥3 passos"

    assert any(t in by_type for t in PATH_TYPES_ALT), "precisa de ≥1 alternate|exception path"
    assert by_type.get(PATH_TYPES_RECOVERY), "precisa de ≥1 recovery path"


def test_product_journey_screens_are_fully_specified():
    ux = _ux_journey()
    journey = ux.build_ux_journey({"business_case": _read("product_bc_with_flow.md")})
    screens = journey.get("screens") or []
    assert screens, "jornada precisa de telas"
    for sc in screens:
        assert sc.get("purpose"), f"tela sem purpose: {sc.get('id')}"
        assert sc.get("primary_actions"), f"tela sem primary_actions: {sc.get('id')}"
        assert sc.get("error_states"), f"tela sem error_states: {sc.get('id')}"


def test_product_journey_gate_passes():
    ux = _ux_journey()
    journey = ux.build_ux_journey({"business_case": _read("product_bc_with_flow.md")})
    verdict = ux.evaluate_ux_gates(journey)
    assert verdict.get("passed") is True, verdict.get("gaps")


def test_navigation_provided_journey_is_faithful():
    """Com navegação fornecida (user_provided), a jornada respeita as telas informadas."""
    ux = _ux_journey()
    bc, nav = _split_bc_nav(_read("product_bc_with_nav.md"))
    journey = ux.build_ux_journey({"business_case": bc, "navigation_spec": nav})
    verdict = ux.evaluate_ux_gates(journey)
    assert verdict.get("passed") is True, verdict.get("gaps")


# --------------------------------------------------------------------------- #
# 2) Anti-contaminação: jornada reflete o domínio real (não CRUD genérico)     #
# --------------------------------------------------------------------------- #
def test_clinic_journey_is_not_generic_collaborator_crud():
    """A jornada da clínica deve refletir o domínio (paciente/agenda) e NÃO o CRUD genérico
    'colaborador' que hoje contamina o golden CEIBS."""
    ux = _ux_journey()
    journey = ux.build_ux_journey({"business_case": _read("product_bc_with_flow.md")})
    import json
    blob = json.dumps(journey, ensure_ascii=False).lower()
    assert "colaborador" not in blob, "jornada da clínica não deve conter 'colaborador' genérico"
    assert any(term in blob for term in ("paciente", "consulta", "agend")), \
        "jornada deve referenciar termos do domínio da clínica"


def test_ux_gate_detects_missing_paths():
    """O gate G-UX deve reprovar uma jornada incompleta com gaps explícitos (não só 'inválido')."""
    ux = _ux_journey()
    incomplete = {
        "personas": [],  # G-UX-1: sem persona
        "screens": [{"id": "home", "purpose": "", "primary_actions": [], "error_states": []}],
        "paths": [{"type": "happy", "steps": ["home"]}],  # <3 passos, sem alternate/recovery
    }
    verdict = ux.evaluate_ux_gates(incomplete)
    assert verdict.get("passed") is False
    assert verdict.get("gaps"), "gate deve listar gaps acionáveis"


# --------------------------------------------------------------------------- #
# 3) CEIBS/POOK não vira jornada de produto — para no Intake                   #
# --------------------------------------------------------------------------- #
def test_ceibs_article_does_not_become_a_product_journey():
    result = _classify({"business_case": _read("ceibs_pook_article.md")})
    assert result["classification"] != "product_bc", (
        "artigo de PR/acadêmico não pode ser tratado como produto e gerar jornada"
    )
