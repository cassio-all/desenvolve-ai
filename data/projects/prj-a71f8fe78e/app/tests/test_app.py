"""Testes da aplicação: contrato da API + regras de negócio (happy path e erros)."""
from fastapi.testclient import TestClient

from backend.main import app

client = TestClient(app)


def test_health():
    assert client.get("/health").status_code == 200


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


def test_list_solicitacao():
    assert client.get("/v1/solicitacaos").status_code == 200


def test_get_solicitacao_inexistente_404():
    assert client.get("/v1/solicitacaos/999999").status_code == 404


def test_create_solicitacao_valido():
    r = client.post("/v1/solicitacaos", json={'nome': 'exemplo', 'valor': 10})
    assert r.status_code == 201


def test_create_solicitacao_sem_obrigatorios_422():
    assert client.post("/v1/solicitacaos", json={}).status_code == 422


def test_create_solicitacao_valor_positivo_422():
    assert client.post("/v1/solicitacaos", json={'nome': 'exemplo', 'valor': 0}).status_code == 422


def test_list_aprovacao():
    assert client.get("/v1/aprovacaos").status_code == 200


def test_get_aprovacao_inexistente_404():
    assert client.get("/v1/aprovacaos/999999").status_code == 404


def test_create_aprovacao_valido():
    r = client.post("/v1/aprovacaos", json={'nome': 'exemplo', 'valor': 10})
    assert r.status_code == 201


def test_create_aprovacao_sem_obrigatorios_422():
    assert client.post("/v1/aprovacaos", json={}).status_code == 422


def test_create_aprovacao_valor_positivo_422():
    assert client.post("/v1/aprovacaos", json={'nome': 'exemplo', 'valor': 0}).status_code == 422


def test_list_anexo():
    assert client.get("/v1/anexos").status_code == 200


def test_get_anexo_inexistente_404():
    assert client.get("/v1/anexos/999999").status_code == 404


def test_create_anexo_valido():
    r = client.post("/v1/anexos", json={'nome': 'exemplo', 'valor': 10})
    assert r.status_code == 201


def test_create_anexo_sem_obrigatorios_422():
    assert client.post("/v1/anexos", json={}).status_code == 422


def test_create_anexo_valor_positivo_422():
    assert client.post("/v1/anexos", json={'nome': 'exemplo', 'valor': 0}).status_code == 422
