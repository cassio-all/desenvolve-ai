"""Testes da aplicação: contrato da API + regras de negócio (happy path e erros)."""
from fastapi.testclient import TestClient

from backend.main import app

client = TestClient(app)


def test_health():
    assert client.get("/health").status_code == 200


def test_list_consulta():
    assert client.get("/v1/consultas").status_code == 200


def test_get_consulta_inexistente_404():
    assert client.get("/v1/consultas/999999").status_code == 404


def test_create_consulta_valido():
    r = client.post("/v1/consultas", json={'nome': 'exemplo', 'valor': 10})
    assert r.status_code == 201


def test_create_consulta_sem_obrigatorios_422():
    assert client.post("/v1/consultas", json={}).status_code == 422


def test_create_consulta_valor_positivo_422():
    assert client.post("/v1/consultas", json={'nome': 'exemplo', 'valor': 0}).status_code == 422


def test_list_paciente():
    assert client.get("/v1/pacientes").status_code == 200


def test_get_paciente_inexistente_404():
    assert client.get("/v1/pacientes/999999").status_code == 404


def test_create_paciente_valido():
    r = client.post("/v1/pacientes", json={'nome': 'exemplo', 'valor': 10, 'email': 'exemplo'})
    assert r.status_code == 201


def test_create_paciente_sem_obrigatorios_422():
    assert client.post("/v1/pacientes", json={}).status_code == 422


def test_create_paciente_valor_positivo_422():
    assert client.post("/v1/pacientes", json={'nome': 'exemplo', 'valor': 0, 'email': 'exemplo'}).status_code == 422


def test_list_medico():
    assert client.get("/v1/medicos").status_code == 200


def test_get_medico_inexistente_404():
    assert client.get("/v1/medicos/999999").status_code == 404


def test_create_medico_valido():
    r = client.post("/v1/medicos", json={'nome': 'exemplo', 'valor': 10})
    assert r.status_code == 201


def test_create_medico_sem_obrigatorios_422():
    assert client.post("/v1/medicos", json={}).status_code == 422


def test_create_medico_valor_positivo_422():
    assert client.post("/v1/medicos", json={'nome': 'exemplo', 'valor': 0}).status_code == 422


def test_list_horario():
    assert client.get("/v1/horarios").status_code == 200


def test_get_horario_inexistente_404():
    assert client.get("/v1/horarios/999999").status_code == 404


def test_create_horario_valido():
    r = client.post("/v1/horarios", json={'nome': 'exemplo', 'valor': 10})
    assert r.status_code == 201


def test_create_horario_sem_obrigatorios_422():
    assert client.post("/v1/horarios", json={}).status_code == 422


def test_create_horario_valor_positivo_422():
    assert client.post("/v1/horarios", json={'nome': 'exemplo', 'valor': 0}).status_code == 422


def test_list_especialidade():
    assert client.get("/v1/especialidades").status_code == 200


def test_get_especialidade_inexistente_404():
    assert client.get("/v1/especialidades/999999").status_code == 404


def test_create_especialidade_valido():
    r = client.post("/v1/especialidades", json={'nome': 'exemplo', 'valor': 10})
    assert r.status_code == 201


def test_create_especialidade_sem_obrigatorios_422():
    assert client.post("/v1/especialidades", json={}).status_code == 422


def test_create_especialidade_valor_positivo_422():
    assert client.post("/v1/especialidades", json={'nome': 'exemplo', 'valor': 0}).status_code == 422
