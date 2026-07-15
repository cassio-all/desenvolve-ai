"""Testes do advisor de Business Case (status 'precisa de info')."""

from __future__ import annotations

from fastapi.testclient import TestClient

from factory.api.main import app
from factory.config import get_settings
from factory.intake.business_case_advisor import (
    apply_advice_and_prepare_resubmit,
    build_business_case_advice,
)
from factory.intake.scorecards import BUSINESS_CASE_CRITERIA, CUTOFF, NAVIGABILITY_CRITERIA
from factory.memory.store import get_store
from factory.orchestration.service import create_project

client = TestClient(app)


def _h() -> dict:
    return {"X-API-Key": get_settings().factory_api_key}


def _weak_intake_content() -> dict:
    """Scorecards artificiais abaixo do corte (sem depender do pipeline completo)."""
    def _card(criteria, total=40.0):
        items = []
        for c in criteria:
            items.append({
                "id": c.id, "name": c.name, "weight": c.weight, "what": c.what,
                "score": 20, "weighted": round(20 * c.weight / 100, 2),
                "signals_missing": [g[0] for g in c.groups[:2]],
                "reason": f"Abaixo do corte em {c.name}",
                "reference": {"source": "fixture", "snippet": "benchmark de mercado"},
            })
        return {
            "total": total, "classification": "Insuficiente",
            "approved": False, "criteria": items,
        }

    return {
        "decision": "needs_more_info",
        "cutoff": CUTOFF,
        "suggested_name": "Ideia vaga",
        "business_case_evaluation": _card(BUSINESS_CASE_CRITERIA, 40.0),
        "navigability_evaluation": _card(NAVIGABILITY_CRITERIA, 35.0),
        "gaps": ["clareza", "jornada"],
    }


def _project_needs_info() -> str:
    # Cenário user_provided: o usuário FORNECEU navegação, mas ela ficou abaixo do corte
    # (navigability_evaluation fraca) — o advisor deve reescrever BC E navegação.
    pid = create_project({
        "name": "Ideia vaga",
        "business_case": "Fazer um app de reembolso simples.",
        "navigation_spec": "- Login\n- Lista\n- Detalhe",
        "navigation_mode": "user_provided",
        "ui_sketches": [],
    })
    store = get_store()
    store.update_project(pid, status="blocked")
    store.add_artifact({
        "project_id": pid, "agent_id": "01-intake", "kind": "intake-assessment",
        "path": f"data/projects/{pid}/artifacts/01-intake.json",
        "content": _weak_intake_content(),
    })
    return pid


def test_build_advice_schema_and_refs_outside_text():
    pid = _project_needs_info()
    advice = build_business_case_advice(pid, persist=True)

    assert advice.get("ready_for_submission") is True
    adapted = advice["adapted_business_case"]
    assert "Business Case" in adapted or "problema" in adapted.lower()
    assert "adequação sugerida pela fábrica" not in adapted.lower()
    assert "criterion_suggestions" not in adapted
    assert any(k in adapted.lower() for k in ("roi", "payback", "mvp", "lgpd", "%", "r$"))

    assert advice["criterion_suggestions"]
    for s in advice["criterion_suggestions"]:
        assert s["scorecard"] in ("business_case", "navigability")
        assert s["proposed_complement"]
        assert s["references"]
        for ref in s["references"]:
            assert "source" in ref
            assert "collection" in ref

    nav = advice["adapted_navigation_spec"]
    assert "login" in nav.lower() or "jornada" in nav.lower() or "formulário" in nav.lower()


def test_apply_advice_prepares_submission_ready_texts():
    pid = _project_needs_info()
    prepared = apply_advice_and_prepare_resubmit(pid)
    assert len(prepared["business_case"]) > 200
    sub = get_store().memory_get("_system", pid, "submission")
    assert sub.get("advice_applied") is True
    assert sub["business_case"] == prepared["business_case"]
    assert "login" in sub["navigation_spec"].lower() or "jornada" in sub["navigation_spec"].lower()


def test_advice_endpoint_for_blocked_project():
    pid = _project_needs_info()
    r = client.get(f"/api/projects/{pid}/business-case-advice", headers=_h())
    assert r.status_code == 200
    body = r.json()
    assert body["ready_for_submission"] is True
    assert body["adapted_business_case"]
    assert body["adapted_navigation_spec"]
    assert body["criterion_suggestions"][0]["references"]


def test_apply_advice_endpoint_starts_pipeline(monkeypatch):
    pid = _project_needs_info()
    called = {}

    def _fake_run(project_id: str):
        called["id"] = project_id
        get_store().update_project(project_id, status="running")
        return {"project_id": project_id}

    monkeypatch.setattr("factory.api.routes.run", _fake_run)
    r = client.post(f"/api/projects/{pid}/apply-advice", headers=_h())
    assert r.status_code == 200
    assert r.json()["status"] == "running"
    assert called.get("id") == pid
    assert get_store().memory_get("_system", pid, "submission").get("advice_applied") is True


def test_recommendations_enriched_with_advisor_complements():
    pid = _project_needs_info()
    r = client.get(f"/api/projects/{pid}/recommendations", headers=_h())
    assert r.status_code == 200
    body = r.json()
    assert "business_case" in body
    assert "references_by_criterion" in body
