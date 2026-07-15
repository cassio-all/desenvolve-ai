"""Testes da aplicação: contrato da API + regras de negócio (happy path e erros)."""
from fastapi.testclient import TestClient

from backend.main import app

client = TestClient(app)


def test_health():
    assert client.get("/health").status_code == 200


def test_list_aluno():
    assert client.get("/v1/alunos").status_code == 200


def test_get_aluno_inexistente_404():
    assert client.get("/v1/alunos/999999").status_code == 404


def test_create_aluno_valido():
    r = client.post("/v1/alunos", json={'nome': 'exemplo', 'valor': 10, 'email': 'exemplo'})
    assert r.status_code == 201


def test_create_aluno_sem_obrigatorios_422():
    assert client.post("/v1/alunos", json={}).status_code == 422


def test_create_aluno_valor_positivo_422():
    assert client.post("/v1/alunos", json={'nome': 'exemplo', 'valor': 0, 'email': 'exemplo'}).status_code == 422


def test_list_curso():
    assert client.get("/v1/cursos").status_code == 200


def test_get_curso_inexistente_404():
    assert client.get("/v1/cursos/999999").status_code == 404


def test_create_curso_valido():
    r = client.post("/v1/cursos", json={'nome': 'exemplo', 'valor': 10})
    assert r.status_code == 201


def test_create_curso_sem_obrigatorios_422():
    assert client.post("/v1/cursos", json={}).status_code == 422


def test_create_curso_valor_positivo_422():
    assert client.post("/v1/cursos", json={'nome': 'exemplo', 'valor': 0}).status_code == 422


def test_list_matricula():
    assert client.get("/v1/matriculas").status_code == 200


def test_get_matricula_inexistente_404():
    assert client.get("/v1/matriculas/999999").status_code == 404


def test_create_matricula_valido():
    r = client.post("/v1/matriculas", json={'nome': 'exemplo', 'valor': 10})
    assert r.status_code == 201


def test_create_matricula_sem_obrigatorios_422():
    assert client.post("/v1/matriculas", json={}).status_code == 422


def test_create_matricula_valor_positivo_422():
    assert client.post("/v1/matriculas", json={'nome': 'exemplo', 'valor': 0}).status_code == 422


def test_list_avaliacao():
    assert client.get("/v1/avaliacaos").status_code == 200


def test_get_avaliacao_inexistente_404():
    assert client.get("/v1/avaliacaos/999999").status_code == 404


def test_create_avaliacao_valido():
    r = client.post("/v1/avaliacaos", json={'nome': 'exemplo', 'valor': 10})
    assert r.status_code == 201


def test_create_avaliacao_sem_obrigatorios_422():
    assert client.post("/v1/avaliacaos", json={}).status_code == 422


def test_create_avaliacao_valor_positivo_422():
    assert client.post("/v1/avaliacaos", json={'nome': 'exemplo', 'valor': 0}).status_code == 422
