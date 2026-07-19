"""Testes dos contratos tipados de passagem entre agentes (factory.contracts.handoff).

Cobre: construção do handoff a partir da submissão (fato × inferência), validação de
recebimento pelo 02 (accepted/conditionally/blocked/returned), baseline provisória e
distribuição em work-package-contracts por agente. Módulo puro — não depende de infra.
"""

from factory.contracts.handoff import (
    Classification,
    HandoffContract,
    build_baseline,
    build_handoff_contract,
    build_work_packages,
    validate_handoff,
    work_package_prompt,
)

_SUB = {
    "business_case": (
        "Plataforma de agendamento para clínicas.\n"
        "- Reduzir faltas em 30% em 6 meses\n"
        "- Permitir remarcação self-service\n"
    ),
    "navigation_spec": "- Login\n- Agenda\n- Novo agendamento",
    "references": ["https://figma.com/x"],
}


def _handoff() -> HandoffContract:
    return build_handoff_contract(
        "proj-1", _SUB, decision="approved", suggested_name="AgendaClin",
        entities=["Paciente", "Consulta"], navigation_mode="user_provided")


def test_handoff_extrai_objetivos_kpis_e_marca_inferencias():
    hc = _handoff()
    assert hc.project_id == "proj-1"
    assert hc.objectives, "deveria extrair objetivos dos bullets do business case"
    assert hc.intake_package.kpis, "deveria detectar KPI com número/prazo (30% em 6 meses)"
    assert hc.intake_package.data_entities == ["Paciente", "Consulta"]
    # Nada fornecido pelo solicitante é tratado como fato — tudo derivado é inferência.
    assert all(d.classification is Classification.inferred
               for d in hc.intake_package.requirements)


def test_validate_handoff_estados():
    assert validate_handoff(_handoff()).result == "accepted"
    # Decisão negativa do intake bloqueia.
    assert validate_handoff({"project_id": "p", "decision": "needs_more_info"}).result == "blocked"
    # Campos mínimos ausentes → aceite condicional (com a lista do que falta).
    cond = validate_handoff({"project_id": "p", "decision": "approved", "objectives": ["x"]})
    assert cond.result == "conditionally_accepted"
    assert "stakeholders" in cond.missing
    # Payload sem project_id é inválido no schema → devolvido ao 01.
    assert validate_handoff({"decision": "approved"}).result == "returned"


def test_baseline_provisoria_converte_inferencia_em_premissa():
    bl = build_baseline(_handoff())
    assert bl.state.value == "provisional"
    assert bl.objectives  # herda os objetivos do handoff
    # Inferências do intake viram premissas explícitas — nunca fatos confirmados.
    assert bl.assumptions


def test_distribuicao_em_work_packages_por_agente():
    wps = build_work_packages(_handoff())
    assert set(wps) >= {"03-uiux", "04-business-analyst", "05-solution-architect",
                        "07-api-designer", "09-backend-dev", "10-qa-tester", "11-devsecops"}
    # Dependências e saídas coerentes com o pipeline real.
    assert wps["05-solution-architect"].dependencies == ["03-uiux", "04-business-analyst"]
    assert wps["07-api-designer"].expected_output == "api-contract"
    assert "business-analysis" in wps["05-solution-architect"].inputs
    # Cada WP referencia o mesmo projeto e traz critérios de aceite.
    assert all(wp.project_id == "proj-1" and wp.acceptance_criteria for wp in wps.values())


def test_work_package_prompt_renderiza_contrato():
    wps = build_work_packages(_handoff())
    txt = work_package_prompt(wps["03-uiux"].model_dump())
    assert "contrato de trabalho" in txt
    assert "ux-design" in txt  # saída esperada aparece no bloco
