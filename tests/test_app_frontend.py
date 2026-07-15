"""Testes do gerador de front-end por projeto, dirigido pelo contrato (FASE 2.2 + navegação)."""

from __future__ import annotations

import re

from factory.codegen.app_frontend import render_frontend
from factory.codegen.contract import build_app_contract
from factory.orchestration.agents.registry import _frontend_builder, _uiux_builder

REEMBOLSO = {
    "business_case": "Portal de Reembolsos. Problema: planilhas manuais geram retrabalho.",
    "navigation_spec": "- Login\n- Solicitar reembolso\n- Acompanhar status",
    "data_spec": "reembolso, colaborador",
}
AGENDAMENTO = {
    "business_case": "Agendamento de clínicas. Problema: faltas por falta de visibilidade.",
    "navigation_spec": "- Entrar\n- Buscar especialidade\n- Escolher horário\n- Confirmar consulta",
    "data_spec": "consulta, paciente, medico",
}
_DM = {"entities": [{"name": "reembolso", "fields": [
    {"name": "id", "type": "integer", "required": False},
    {"name": "valor", "type": "number", "required": True},
    {"name": "nome", "type": "string", "required": True}]}]}

_FACTORY_BRANDING = ("Fábrica de Software", "gerado pela fábrica", "Magic UI", "shadcn",
                     "Aplicação gerada automaticamente")


def _screens(sub: dict) -> list[dict]:
    return _uiux_builder({"project_id": "p", "submission": sub, "artifacts": []})[1]["screens"]


def _render(name: str, sub: dict, entity: str) -> str:
    contract = build_app_contract("p", _screens(sub), _DM, entity)
    return render_frontend(name, contract, entity)


def _accent(html: str) -> str:
    return re.search(r"--accent:(hsl[^;]+)", html).group(1)


def test_frontend_distinct_between_projects():
    a = _render("Reembolso de Despesas", REEMBOLSO, "reembolso")
    b = _render("Agendamento de Clínicas", AGENDAMENTO, "consulta")
    assert a != b
    assert _accent(a) != _accent(b)
    assert "Solicitar reembolso" in a
    assert "Confirmar consulta" in b
    assert "Confirmar consulta" not in a


def test_frontend_consumes_real_api_without_factory_branding():
    html = _render("Reembolso", REEMBOLSO, "reembolso")
    assert "fetch(API_BASE" in html
    assert "location.pathname" in html and "'/api'" in html
    for bad in _FACTORY_BRANDING:
        assert bad not in html


def test_frontend_has_form_with_post_bind_and_confirm_error():
    html = _render("Reembolso", REEMBOLSO, "reembolso")
    assert "<form" in html
    # o contrato embute a submissão POST com success/error
    assert '"method": "POST"' in html
    assert '"success_to": "confirm"' in html and '"error_to": "error"' in html
    # telas dedicadas de confirmação e erro existem no contrato embutido
    assert '"type": "confirm"' in html and '"type": "error"' in html


def test_frontend_theme_is_deterministic():
    a1 = _render("Projeto X", REEMBOLSO, "reembolso")
    a2 = _render("Projeto X", REEMBOLSO, "reembolso")
    assert a1 == a2


def test_frontend_builder_marks_non_faithful_demo_offline():
    # conftest roda com FACTORY_OFFLINE=true → geração determinística, não-fiel.
    state = {"project_id": "p", "submission": REEMBOLSO, "artifacts": [
        {"kind": "ux-design", "content": {"screens": _screens(REEMBOLSO)}},
        {"kind": "data-architecture", "content": {"entities": ["reembolso"], "domain_model": _DM}}]}
    _, content, files, _ = _frontend_builder(state)
    assert content["generation_mode"] == "scaffold"
    assert content["non_faithful_demo"] is True
    assert content["faithful"] is False
    assert content["entry_screen"]                 # o front tem entry definido
    page = files["app/frontend/index.html"]
    assert not any(b in page for b in _FACTORY_BRANDING)
    # o form do front foi alinhado ao domain-model (via contrato): valor obrigatório presente
    assert '"name": "valor"' in page
