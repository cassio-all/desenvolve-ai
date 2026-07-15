"""Testes de isolamento (sem vazar a UI da fábrica) e dissimilaridade entre projetos (2.4)."""

from __future__ import annotations

from pathlib import Path

from factory.codegen.app_backend import render_backend
from factory.codegen.app_frontend import render_frontend
from factory.codegen.verify import (
    PORTAL_MARKERS,
    check_isolation,
    divergence,
)
from factory.orchestration.agents.registry import _uiux_builder

RE = {"business_case": "Portal de Reembolsos. Problema: planilhas.",
      "navigation_spec": "- Login\n- Solicitar reembolso\n- Acompanhar status",
      "data_spec": "reembolso, colaborador"}
AG = {"business_case": "Agendamento de clínicas.",
      "navigation_spec": "- Entrar\n- Buscar especialidade\n- Escolher horário\n- Confirmar consulta",
      "data_spec": "consulta, paciente, medico"}


def _screens(sub: dict) -> list[dict]:
    return _uiux_builder({"project_id": "p", "submission": sub, "artifacts": []})[1]["screens"]


def test_generated_app_is_isolated_from_factory_portal():
    front = render_frontend("Reembolso", _screens(RE), "reembolso")
    back = render_backend([("reembolso", "reembolso")], {"reembolso": [{"id": 1}]},
                          {"reembolso": {"required": [], "positive": []}})
    res = check_isolation({"app/frontend/index.html": front, "app/backend/main.py": back})
    assert res["ok"], res["findings"]


def test_isolation_flags_portal_leak():
    leaked = "<html><footer>gerado pela Fábrica de Software</footer></html>"
    res = check_isolation({"app/frontend/index.html": leaked})
    assert not res["ok"]
    assert res["findings"]


def test_portal_markers_are_not_vacuous():
    # Sanidade: os marcadores realmente identificam o portal real da fábrica.
    portal = (Path(__file__).resolve().parents[1] / "frontend" / "app.js").read_text("utf-8")
    assert any(m in portal for m in PORTAL_MARKERS)


def test_two_projects_are_distinct_products():
    fa = render_frontend("Reembolso de Despesas", _screens(RE), "reembolso")
    fb = render_frontend("Agendamento de Clínicas", _screens(AG), "consulta")
    ba = render_backend([("reembolso", "reembolso")], {"reembolso": [{"id": 1}]},
                        {"reembolso": {"required": [], "positive": []}})
    bb = render_backend([("consulta", "consulta")], {"consulta": [{"id": 1}]},
                        {"consulta": {"required": [], "positive": []}})
    d = divergence(fa, fb, ba, bb)
    assert d["distinct"] is True
    assert d["accent_differs"] is True
    assert d["screen_jaccard"] < 0.5
    assert d["entity_jaccard"] < 0.5
    assert d["shared_entities"] == []


def test_same_project_is_not_distinct():
    fa = render_frontend("Reembolso", _screens(RE), "reembolso")
    d = divergence(fa, fa)
    assert d["distinct"] is False
    assert d["frontend_file_ratio"] == 1.0
