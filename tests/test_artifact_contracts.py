"""Testes do contrato de dados por artefato (factory.contracts.artifacts).

Cobre a validação nos dois lados do seam: emissão (produtor) e leitura (consumidor).
Módulo puro — não depende de infra."""

from factory.contracts.artifacts import (
    ARTIFACT_CONTRACTS,
    PRODUCER_OF,
    check_inputs,
    validate_artifact,
)


def test_artefato_valido_passa():
    ok = {"entities": ["Paciente", "Consulta"]}
    assert validate_artifact("data-architecture", ok) == []


def test_campo_obrigatorio_ausente_e_vazio_falham():
    # 'entities' obrigatório e não-vazio.
    assert validate_artifact("data-architecture", {}) != []          # conteúdo vazio
    assert any("entities" in e for e in validate_artifact("data-architecture", {"foo": 1}))
    assert any("vazio" in e for e in validate_artifact("data-architecture", {"entities": []}))


def test_kind_sem_contrato_nao_gera_erro():
    # handoff-contract não é artefato de blackboard entre especialistas.
    assert validate_artifact("handoff-contract", {"qualquer": "coisa"}) == []


def test_check_inputs_separa_ausente_de_invalido():
    idx = {
        "ux-design": {"screens": [{"name": "Login"}], "user_journey": [{"step": 1}],
                      "navigation_graph": {"nodes": []},
                      "personas": [{"id": "usuario"}],
                      "paths": [{"type": "happy", "steps": ["a", "b", "c"]}]},
        "data-architecture": {"entities": []},                       # presente, mas inválido
    }
    # 04 depende de skills-plan (ausente) e ux-design (válido).
    r = check_inputs(idx, ["skills-plan", "ux-design"])
    assert r["missing"] == ["skills-plan"]
    assert r["invalid"] == {}
    # consumidor de data-architecture: presente mas inválido (entities vazio).
    r2 = check_inputs(idx, ["data-architecture"])
    assert r2["missing"] == []
    assert "data-architecture" in r2["invalid"]


def test_ux_design_exige_screens_e_jornada():
    incompleto = {"screens": [], "user_journey": [], "navigation_graph": {}}
    errs = validate_artifact("ux-design", incompleto)
    assert any("screens" in e for e in errs)
    assert any("user_journey" in e for e in errs)
    assert any("personas" in e for e in errs)     # ADR-005: jornada exige personas


def test_producer_of_cobre_todos_os_kinds_com_contrato():
    # Todo kind com contrato tem um produtor mapeado (para rotear a falha ao dono).
    assert set(ARTIFACT_CONTRACTS) <= set(PRODUCER_OF)
    assert PRODUCER_OF["data-architecture"] == "06-data-architect"
    assert PRODUCER_OF["api-contract"] == "07-api-designer"
