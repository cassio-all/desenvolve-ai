"""Fase 6 — Estágio B agentic do 03 quando online (ADR-005 D8).

O modelo PROPÕE a jornada; os MESMOS gates G-UX 1..6 decidem. Sem rede no CI: o router é
mockado. Schema inválido/gate reprovado → retry 1x → fallback ao composer offline (Fase 3).
"""

from __future__ import annotations

import json

from factory.orchestration import ux_journey
from factory.orchestration.agents.registry import _uiux_builder

VALID_JOURNEY = json.dumps({
    "personas": [{"id": "paciente", "name": "Paciente", "jobs": ["agendar consulta"]}],
    "screens": [
        {"id": "login", "name": "Acesso", "kind": "auth", "purpose": "Entrar no sistema.",
         "primary_actions": ["entrar"], "error_states": ["credenciais inválidas"]},
        {"id": "buscar", "name": "Buscar horário", "kind": "list",
         "purpose": "Buscar horários disponíveis.", "primary_actions": ["buscar", "filtrar"],
         "error_states": ["nada encontrado"]},
        {"id": "agendar", "name": "Agendar consulta", "kind": "create",
         "purpose": "Marcar a consulta.", "primary_actions": ["confirmar"],
         "error_states": ["horário indisponível"]},
        {"id": "acompanhar", "name": "Acompanhar", "kind": "detail",
         "purpose": "Ver o status da consulta.", "primary_actions": ["ver status"],
         "error_states": ["não encontrado"]},
    ],
    "paths": [
        {"type": "happy", "steps": ["login", "buscar", "agendar", "acompanhar"]},
        {"type": "exception", "steps": ["agendar", "indisponivel"]},
        {"type": "recovery", "steps": ["agendar", "corrigir", "agendar"]},
    ],
})

# Passa no schema mas REPROVA nos gates (1 tela, happy curto, sem recovery) → fallback.
GATE_FAIL_JOURNEY = json.dumps({
    "personas": [{"name": "Usuário"}],
    "screens": [{"name": "A", "purpose": "x", "primary_actions": ["a"], "error_states": ["e"]}],
    "paths": [{"type": "happy", "steps": ["a"]}],
})


class _FakeRoute:
    def __init__(self, text: str):
        self.text, self.model, self.status = text, "mock", "ok"


class _FakeRouter:
    """Router mockado: sempre devolve o mesmo texto (nenhuma chamada de rede)."""
    def __init__(self, text: str):
        self._text = text

    def route(self, **_kw):
        return _FakeRoute(self._text)


_SUB = {"business_case": "Agendamento de consultas: pacientes marcam consultas com "
                         "profissionais; a recepção organiza a agenda.", "navigation_spec": ""}


# --------------------------------------------------------------------------- #
# agentic_journey — o gate decide                                             #
# --------------------------------------------------------------------------- #
def test_agentic_valid_journey_passes_gates():
    res = ux_journey.agentic_journey(_SUB, router=_FakeRouter(VALID_JOURNEY))
    assert res["source"] == "agentic"
    assert res["journey"] is not None
    assert res["gates"]["passed"] is True
    types = {p["type"] for p in res["journey"]["paths"]}
    assert "recovery" in types and ("exception" in types or "alternate" in types)


def test_agentic_invalid_schema_falls_back():
    res = ux_journey.agentic_journey(_SUB, router=_FakeRouter("desculpe, não sei responder"))
    assert res["source"] == "offline_fallback"
    assert res["journey"] is None
    assert res["attempts"] == 2                     # tentou 1 + 1 retry


def test_agentic_gate_failure_is_not_weakened():
    """Uma jornada que reprova nos gates NÃO é 'consertada' para passar → fallback."""
    res = ux_journey.agentic_journey(_SUB, router=_FakeRouter(GATE_FAIL_JOURNEY))
    assert res["source"] == "offline_fallback"
    assert res["journey"] is None
    assert res["gates"] is not None and res["gates"]["passed"] is False


# --------------------------------------------------------------------------- #
# Integração no nó 03 — offline usa composer; online usa o modelo             #
# --------------------------------------------------------------------------- #
def _state(sub: dict) -> dict:
    return {"project_id": "prj-agentic", "submission": sub, "artifacts": []}


def test_node_offline_uses_deterministic_composer():
    # conftest força FACTORY_OFFLINE=true → estágio B não roda.
    _, content, _, _ = _uiux_builder(_state(_SUB))
    assert content["ux_source"] == "offline"
    assert content["ux_gates"]["passed"] is True


def test_node_online_uses_agentic_journey(monkeypatch):
    class _S:
        factory_offline = False
        factory_agentic_ux = True

    monkeypatch.setattr("factory.orchestration.agents.registry.get_settings", lambda: _S())
    monkeypatch.setattr("factory.orchestration.router.ModelRouter",
                        lambda: _FakeRouter(VALID_JOURNEY))
    _, content, files, _ = _uiux_builder(_state(_SUB))
    assert content["ux_source"] == "agentic"
    assert content["ux_gates"]["passed"] is True
    doc = json.loads(files["artifacts/03-ux-journey.json"])
    assert any(p["type"] == "recovery" for p in doc["paths"])          # doc do modelo
    # Downstream mantém telas de engenharia (com api_calls) a partir dos nomes propostos.
    assert content["screens"] and content["navigation_graph"]["entry"]


def test_node_online_falls_back_when_model_invalid(monkeypatch):
    class _S:
        factory_offline = False
        factory_agentic_ux = True

    monkeypatch.setattr("factory.orchestration.agents.registry.get_settings", lambda: _S())
    monkeypatch.setattr("factory.orchestration.router.ModelRouter",
                        lambda: _FakeRouter("sem json"))
    _, content, _, _ = _uiux_builder(_state(_SUB))
    assert content["ux_source"] == "offline_fallback"
    assert content["ux_gates"]["passed"] is True     # composer offline ainda passa os gates
