"""Testes da aplicação: contrato da API + regras de negócio (happy path e erros)."""
from fastapi.testclient import TestClient

from backend.main import app

client = TestClient(app)


def test_health():
    assert client.get("/health").status_code == 200


def test_list_reembolso():
    assert client.get("/v1/reembolsos").status_code == 200


def test_get_reembolso_inexistente_404():
    assert client.get("/v1/reembolsos/999999").status_code == 404


def test_create_reembolso_valido():
    r = client.post("/v1/reembolsos", json={'nome': 'exemplo', 'valor': 10})
    assert r.status_code == 201


def test_create_reembolso_sem_obrigatorios_422():
    assert client.post("/v1/reembolsos", json={}).status_code == 422


def test_create_reembolso_valor_positivo_422():
    assert client.post("/v1/reembolsos", json={'nome': 'exemplo', 'valor': 0}).status_code == 422


def test_list_despesa():
    assert client.get("/v1/despesas").status_code == 200


def test_get_despesa_inexistente_404():
    assert client.get("/v1/despesas/999999").status_code == 404


def test_create_despesa_valido():
    r = client.post("/v1/despesas", json={'nome': 'exemplo', 'valor': 10})
    assert r.status_code == 201


def test_create_despesa_sem_obrigatorios_422():
    assert client.post("/v1/despesas", json={}).status_code == 422


def test_create_despesa_valor_positivo_422():
    assert client.post("/v1/despesas", json={'nome': 'exemplo', 'valor': 0}).status_code == 422


def test_list_colaborador():
    assert client.get("/v1/colaboradors").status_code == 200


def test_get_colaborador_inexistente_404():
    assert client.get("/v1/colaboradors/999999").status_code == 404


def test_create_colaborador_valido():
    r = client.post("/v1/colaboradors", json={'nome': 'exemplo', 'valor': 10, 'email': 'exemplo'})
    assert r.status_code == 201


def test_create_colaborador_sem_obrigatorios_422():
    assert client.post("/v1/colaboradors", json={}).status_code == 422


def test_create_colaborador_valor_positivo_422():
    assert client.post("/v1/colaboradors", json={'nome': 'exemplo', 'valor': 0, 'email': 'exemplo'}).status_code == 422


def test_list_centro():
    assert client.get("/v1/centros").status_code == 200


def test_get_centro_inexistente_404():
    assert client.get("/v1/centros/999999").status_code == 404


def test_create_centro_valido():
    r = client.post("/v1/centros", json={'nome': 'exemplo', 'valor': 10})
    assert r.status_code == 201


def test_create_centro_sem_obrigatorios_422():
    assert client.post("/v1/centros", json={}).status_code == 422


def test_create_centro_valor_positivo_422():
    assert client.post("/v1/centros", json={'nome': 'exemplo', 'valor': 0}).status_code == 422
