"""Fase 5 — Navegação híbrida + confirmação humana de domínio (ADR-005 C6)."""

from __future__ import annotations

from fastapi.testclient import TestClient

from factory.api.main import app
from factory.config import get_settings
from factory.data.synthetic import infer_entities
from factory.memory.store import get_store
from factory.models.schemas import (
    NAV_MODE_DESIGNED,
    NAV_MODE_HYBRID,
    NAV_MODE_USER,
    infer_navigation_mode,
)
from factory.orchestration import ux_journey
from factory.orchestration.service import create_project

client = TestClient(app)


def _h() -> dict:
    return {"X-API-Key": get_settings().factory_api_key}


# --------------------------------------------------------------------------- #
# Modo híbrido                                                                 #
# --------------------------------------------------------------------------- #
def test_partial_navigation_infers_hybrid():
    assert infer_navigation_mode("", detect_hybrid=True) == NAV_MODE_DESIGNED
    assert infer_navigation_mode("- Login", detect_hybrid=True) == NAV_MODE_HYBRID
    assert infer_navigation_mode("- Login\n- Lista", detect_hybrid=True) == NAV_MODE_USER
    # Retrocompatível: sem detect_hybrid nunca devolve hybrid.
    assert infer_navigation_mode("- Login") == NAV_MODE_USER
    assert infer_navigation_mode("") == NAV_MODE_DESIGNED


def test_hybrid_journey_marks_element_origins():
    """Navegação parcial (1 tela) → hybrid, com telas fornecidas + desenhadas rastreadas."""
    journey = ux_journey.build_ux_journey(
        {"business_case": "Sistema de pedidos. O cliente faz login, cria e acompanha pedidos.",
         "navigation_spec": "- Login"})
    assert journey["navigation_mode"] == NAV_MODE_HYBRID
    origins = set(journey["element_origins"].values())
    assert "user_provided" in origins          # a tela informada
    assert "newly_designed" in origins         # o restante desenhado


# --------------------------------------------------------------------------- #
# Confirmação humana promove entidades a canônicas                            #
# --------------------------------------------------------------------------- #
def test_confirmed_entities_become_canonical():
    sub = {"business_case": "Ideia genérica sem domínio claro.",
           "confirmed_entities": ["Pedido", "Cliente"]}
    ents = infer_entities(sub)
    assert "pedido" in ents and "cliente" in ents
    rich = {c["name"]: c["source"] for c in infer_entities(sub, rich=True)}
    assert rich.get("pedido") == "user_confirmed"


def test_low_confidence_submission_needs_confirmation():
    conf = ux_journey.journey_confidence({"business_case": "Queremos um app moderno e bonito."})
    assert conf["needs_confirmation"] is True
    assert conf["reasons"]


# --------------------------------------------------------------------------- #
# Endpoint de confirmação de domínio                                          #
# --------------------------------------------------------------------------- #
def test_confirm_domain_endpoint_promotes_and_audits(monkeypatch):
    called: dict = {}

    def _fake_run(project_id: str):
        called["id"] = project_id
        get_store().update_project(project_id, status="running")
        return {"project_id": project_id}

    monkeypatch.setattr("factory.api.routes.run", _fake_run)
    pid = create_project({"business_case": "App genérico interno.", "navigation_spec": ""})
    get_store().update_project(pid, status="needs_input")

    r = client.post(f"/api/projects/{pid}/confirm-domain", headers=_h(),
                    json={"entities": ["Pedido", "Cliente"],
                          "happy_path": ["login", "novo-pedido", "acompanhar"]})
    assert r.status_code == 200
    body = r.json()
    assert body["status"] == "running"
    assert body["confirmed_entities"] == ["Pedido", "Cliente"]
    assert called.get("id") == pid

    sub = get_store().memory_get("_system", pid, "submission")
    assert sub["confirmed_entities"] == ["Pedido", "Cliente"]
    assert sub["confirmed_happy_path"] == ["login", "novo-pedido", "acompanhar"]
    # Entidades confirmadas viram canônicas na inferência.
    assert "pedido" in infer_entities(sub)
    # Evento de auditoria gravado.
    events = [e for e in get_store().list_audit(pid) if e.get("event") == "domain_confirmed_by_user"]
    assert events, "esperado evento de auditoria domain_confirmed_by_user"
    assert events[-1]["detail"]["entities"] == ["Pedido", "Cliente"]


def test_confirm_domain_requires_at_least_one_entity():
    pid = create_project({"business_case": "App.", "navigation_spec": ""})
    get_store().update_project(pid, status="needs_input")
    r = client.post(f"/api/projects/{pid}/confirm-domain", headers=_h(), json={"entities": []})
    assert r.status_code == 400


def test_confirm_domain_rejected_when_not_pending():
    pid = create_project({"business_case": "App.", "navigation_spec": ""})
    get_store().update_project(pid, status="running")
    r = client.post(f"/api/projects/{pid}/confirm-domain", headers=_h(),
                    json={"entities": ["Pedido"]})
    assert r.status_code == 409
