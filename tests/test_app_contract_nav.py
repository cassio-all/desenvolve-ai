"""Testes do contrato de navegação (app-contract.json) — a máquina de navegação real."""

from __future__ import annotations

from factory.codegen.contract import build_app_contract, validate_contract
from factory.orchestration.agents.registry import _uiux_builder

REEMBOLSO = {
    "business_case": "Portal de Reembolsos.",
    "navigation_spec": "- Login\n- Solicitar reembolso\n- Acompanhar status",
    "data_spec": "reembolso, colaborador",
}
DM = {"entities": [{"name": "reembolso", "fields": [
    {"name": "id", "type": "integer", "required": False},
    {"name": "valor", "type": "number", "required": True},
    {"name": "nome", "type": "string", "required": True},
    {"name": "email", "type": "email", "required": True}]}]}


def _screens(sub: dict) -> list[dict]:
    return _uiux_builder({"project_id": "p", "submission": sub, "artifacts": []})[1]["screens"]


def _contract():
    return build_app_contract("prj-x", _screens(REEMBOLSO), DM, "reembolso")


def test_contract_shape_and_prefixes():
    c = _contract()
    assert c["base_path"] == "/apps/prj-x"
    assert c["api_prefix"] == "/apps/prj-x/api"
    ids = {s["id"] for s in c["screens"]}
    assert c["entry_screen"] in ids
    # binds sempre relativos ao api_prefix (começam com /)
    for s in c["screens"]:
        for b in s.get("binds", []):
            assert b["path"].startswith("/")


def test_contract_has_confirm_and_error_screens():
    c = _contract()
    types = {s["type"] for s in c["screens"]}
    assert "confirm" in types and "error" in types
    form = next(s for s in c["screens"] if s["type"] == "form")
    bind = next(b for b in form["binds"] if b["on"] == "submit")
    assert bind["method"] == "POST"
    assert bind["success_to"] == "confirm" and bind["error_to"] == "error"


def test_form_fields_aligned_to_domain_model():
    c = _contract()
    form = next(s for s in c["screens"] if s["type"] == "form")
    names = [f["name"] for f in form["fields"]]
    assert "valor" in names and "nome" in names and "email" in names
    # tipos de input mapeados
    assert next(f for f in form["fields"] if f["name"] == "valor")["type"] == "number"
    assert next(f for f in form["fields"] if f["name"] == "email")["type"] == "email"


def test_contract_transitions_close_the_loop():
    c = _contract()
    pairs = {(t["from"], t["to"]) for t in c["transitions"]}
    # confirm volta à lista; error volta ao form; brand (*) volta ao entry
    assert any(f == "confirm" for f, _ in pairs)
    assert any(f == "error" for f, _ in pairs)
    assert ("*", c["entry_screen"]) in pairs


def test_contract_validation_passes_and_catches_bad_targets():
    assert validate_contract(_contract()) == []
    bad = {"entry_screen": "home", "screens": [
        {"id": "home", "type": "hub", "binds": [
            {"on": "submit", "method": "POST", "path": "v1/x",  # path não-relativo
             "success_to": "fantasma", "error_to": "error"}]}],
        "transitions": [{"from": "home", "to": "fantasma", "trigger": "x"}]}
    problems = validate_contract(bad)
    assert any("fantasma" in p for p in problems)
    assert any("relativo" in p for p in problems)
