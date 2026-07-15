"""Testes da aplicação: contrato da API + regras de negócio (happy path e erros)."""
from fastapi.testclient import TestClient

from backend.main import app

client = TestClient(app)


def test_health():
    assert client.get("/health").status_code == 200


def test_list_usuario():
    assert client.get("/v1/usuarios").status_code == 200


def test_get_usuario_inexistente_404():
    assert client.get("/v1/usuarios/999999").status_code == 404


def test_create_usuario_valido():
    r = client.post("/v1/usuarios", json={'nome': 'exemplo', 'valor': 10, 'email': 'exemplo'})
    assert r.status_code == 201


def test_create_usuario_sem_obrigatorios_422():
    assert client.post("/v1/usuarios", json={}).status_code == 422


def test_create_usuario_valor_positivo_422():
    assert client.post("/v1/usuarios", json={'nome': 'exemplo', 'valor': 0, 'email': 'exemplo'}).status_code == 422


def test_list_item():
    assert client.get("/v1/items").status_code == 200


def test_get_item_inexistente_404():
    assert client.get("/v1/items/999999").status_code == 404


def test_create_item_valido():
    r = client.post("/v1/items", json={'nome': 'exemplo', 'valor': 10})
    assert r.status_code == 201


def test_create_item_sem_obrigatorios_422():
    assert client.post("/v1/items", json={}).status_code == 422


def test_create_item_valor_positivo_422():
    assert client.post("/v1/items", json={'nome': 'exemplo', 'valor': 0}).status_code == 422


def test_list_transacao():
    assert client.get("/v1/transacaos").status_code == 200


def test_get_transacao_inexistente_404():
    assert client.get("/v1/transacaos/999999").status_code == 404


def test_create_transacao_valido():
    r = client.post("/v1/transacaos", json={'nome': 'exemplo', 'valor': 10})
    assert r.status_code == 201


def test_create_transacao_sem_obrigatorios_422():
    assert client.post("/v1/transacaos", json={}).status_code == 422


def test_create_transacao_valor_positivo_422():
    assert client.post("/v1/transacaos", json={'nome': 'exemplo', 'valor': 0}).status_code == 422
