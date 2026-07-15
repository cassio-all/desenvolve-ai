"""Testes dos artefatos estruturados 03 (ux-journey) e 04 (ba-rules) e do vocab."""

from __future__ import annotations

import json

from factory.domain import vocab
from factory.orchestration.agents.registry import _ba_builder, _uiux_builder


def _state(submission: dict, artifacts: list[dict] | None = None) -> dict:
    return {"project_id": "prj-test", "submission": submission,
            "artifacts": artifacts or []}


REEMBOLSO = {
    "business_case": ("Portal de Reembolsos. Problema: colaboradores perdem horas com "
                      "planilhas manuais e o gestor não tem visibilidade. Quero aprovar "
                      "reembolsos em minutos. Meta: reduzir o ciclo de 10 para 2 dias."),
    "navigation_spec": "- Login\n- Solicitar reembolso\n- Aprovar despesa\n- Acompanhar status",
    "data_spec": "reembolso, despesa, colaborador",
    "constraints": {"lgpd": "mascarar CPF"},
}
AGENDAMENTO = {
    "business_case": ("Agendamento de clínicas. Problema: a recepção não vê as agendas dos "
                      "médicos e há faltas. O paciente quer agendar a consulta online."),
    "navigation_spec": "- Entrar\n- Buscar especialidade\n- Escolher horário\n- Confirmar consulta",
    "data_spec": "consulta, paciente, medico",
}


def test_ux_journey_artifact_structure():
    _, content, files, _ = _uiux_builder(_state(REEMBOLSO))
    assert "artifacts/03-ux-journey.json" in files
    doc = json.loads(files["artifacts/03-ux-journey.json"])
    assert doc["screens"] and doc["user_flow"]

    # Telas seguem o navigation_spec (nomes reais, não genéricos).
    names = [s["name"] for s in doc["screens"]]
    assert "Solicitar reembolso" in names
    assert "Acompanhar status" in names

    # Cada tela tem os campos do schema §4.1.
    for s in doc["screens"]:
        assert {"id", "name", "route", "purpose", "primary_actions", "forms",
                "api_calls", "next_screens", "error_states"} <= set(s)

    # Regra do contrato: toda tela NÃO-estática (não auth) mapeia >= 1 operação de API.
    for s in doc["screens"]:
        if s["kind"] != "auth":
            assert s["api_calls"], f"tela {s['id']} sem api_call"

    # A tela de criação tem formulário com campos do domínio.
    create = next(s for s in doc["screens"] if s["kind"] == "create")
    assert create["forms"] and create["forms"][0]["fields"]

    # happy_path cobre todas as telas.
    happy = doc["user_flow"][0]["happy_path"]
    assert happy == [s["id"] for s in doc["screens"]]


def test_ux_journey_distinct_between_projects():
    _, _, fa, _ = _uiux_builder(_state(REEMBOLSO))
    _, _, fb, _ = _uiux_builder(_state(AGENDAMENTO))
    a = json.loads(fa["artifacts/03-ux-journey.json"])
    b = json.loads(fb["artifacts/03-ux-journey.json"])
    assert [s["name"] for s in a["screens"]] != [s["name"] for s in b["screens"]]
    # As operações de API referenciam entidades diferentes.
    paths_a = {c["path"] for s in a["screens"] for c in s["api_calls"]}
    paths_b = {c["path"] for s in b["screens"] for c in s["api_calls"]}
    assert paths_a != paths_b


def test_ba_rules_artifact_derived_and_testable():
    ux_content = _uiux_builder(_state(REEMBOLSO))[1]
    state = _state(REEMBOLSO, [{"kind": "ux-design", "content": ux_content}])
    _, content, files, _ = _ba_builder(state)

    assert "artifacts/04-ba-rules.json" in files
    doc = json.loads(files["artifacts/04-ba-rules.json"])
    assert set(doc) >= {"actors", "jobs_to_be_done", "pain_points", "kpis", "business_rules"}

    # Atores derivados do texto (gestor/colaborador aparecem no BC).
    assert any(a in doc["actors"] for a in ("gestor", "colaborador"))

    # Regras testáveis no formato quando→então, com id e entidade.
    assert doc["business_rules"]
    for r in doc["business_rules"]:
        assert {"id", "when", "then", "entity", "testable"} <= set(r)
    assert any(r["testable"] for r in doc["business_rules"])
    # Domínio financeiro → regra de valor > 0.
    assert any("maior que zero" in r["then"] for r in doc["business_rules"])
    # Restrição LGPD vira regra (não-testável automaticamente).
    assert any("lgpd" in r["then"].lower() for r in doc["business_rules"])

    # KPIs estruturados {name, target}; compat: content.kpis é list[str].
    assert all({"name", "target"} <= set(k) for k in doc["kpis"])
    assert all(isinstance(k, str) for k in content["kpis"])


def test_vocab_primitives():
    assert vocab.screen_kind("Solicitar reembolso") == "create"
    assert vocab.screen_kind("Login") == "auth"
    assert vocab.screen_kind("Acompanhar status") == "list"
    assert "colaborador" in vocab.actors_from_text("o colaborador e o gestor usam o sistema")
    assert vocab.entity_fields("reembolso") == ["valor", "status", "data", "solicitante"]
