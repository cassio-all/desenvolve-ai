"""Testes da aplicação: contrato da API + regras de negócio (happy path e erros)."""
from fastapi.testclient import TestClient

from backend.main import app

client = TestClient(app)


def test_health():
    assert client.get("/health").status_code == 200


def test_list_nome():
    assert client.get("/v1/nomes").status_code == 200


def test_get_nome_inexistente_404():
    assert client.get("/v1/nomes/999999").status_code == 404


def test_create_nome_valido():
    r = client.post("/v1/nomes", json={'nome': 'exemplo', 'valor': 10})
    assert r.status_code == 201


def test_create_nome_sem_obrigatorios_422():
    assert client.post("/v1/nomes", json={}).status_code == 422


def test_create_nome_valor_positivo_422():
    assert client.post("/v1/nomes", json={'nome': 'exemplo', 'valor': 0}).status_code == 422


def test_list_statu():
    assert client.get("/v1/status").status_code == 200


def test_get_statu_inexistente_404():
    assert client.get("/v1/status/999999").status_code == 404


def test_create_statu_valido():
    r = client.post("/v1/status", json={'nome': 'exemplo', 'valor': 10})
    assert r.status_code == 201


def test_create_statu_sem_obrigatorios_422():
    assert client.post("/v1/status", json={}).status_code == 422


def test_create_statu_valor_positivo_422():
    assert client.post("/v1/status", json={'nome': 'exemplo', 'valor': 0}).status_code == 422
