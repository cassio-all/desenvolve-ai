"""Testes da aplicação: contrato da API + regras de negócio (happy path e erros)."""
from fastapi.testclient import TestClient

from backend.main import app

client = TestClient(app)


def test_health():
    assert client.get("/health").status_code == 200


def test_list_solicitante():
    assert client.get("/v1/solicitantes").status_code == 200


def test_get_solicitante_inexistente_404():
    assert client.get("/v1/solicitantes/999999").status_code == 404


def test_create_solicitante_valido():
    r = client.post("/v1/solicitantes", json={'nome': 'exemplo', 'valor': 10, 'email': 'exemplo'})
    assert r.status_code == 201


def test_create_solicitante_sem_obrigatorios_422():
    assert client.post("/v1/solicitantes", json={}).status_code == 422


def test_create_solicitante_valor_positivo_422():
    assert client.post("/v1/solicitantes", json={'nome': 'exemplo', 'valor': 0, 'email': 'exemplo'}).status_code == 422


def test_list_ticket():
    assert client.get("/v1/tickets").status_code == 200


def test_get_ticket_inexistente_404():
    assert client.get("/v1/tickets/999999").status_code == 404


def test_create_ticket_valido():
    r = client.post("/v1/tickets", json={'nome': 'exemplo', 'valor': 10})
    assert r.status_code == 201


def test_create_ticket_sem_obrigatorios_422():
    assert client.post("/v1/tickets", json={}).status_code == 422


def test_create_ticket_valor_positivo_422():
    assert client.post("/v1/tickets", json={'nome': 'exemplo', 'valor': 0}).status_code == 422


def test_list_comentario():
    assert client.get("/v1/comentarios").status_code == 200


def test_get_comentario_inexistente_404():
    assert client.get("/v1/comentarios/999999").status_code == 404


def test_create_comentario_valido():
    r = client.post("/v1/comentarios", json={'nome': 'exemplo', 'valor': 10})
    assert r.status_code == 201


def test_create_comentario_sem_obrigatorios_422():
    assert client.post("/v1/comentarios", json={}).status_code == 422


def test_create_comentario_valor_positivo_422():
    assert client.post("/v1/comentarios", json={'nome': 'exemplo', 'valor': 0}).status_code == 422


def test_list_sla():
    assert client.get("/v1/slas").status_code == 200


def test_get_sla_inexistente_404():
    assert client.get("/v1/slas/999999").status_code == 404


def test_create_sla_valido():
    r = client.post("/v1/slas", json={'nome': 'exemplo', 'valor': 10})
    assert r.status_code == 201


def test_create_sla_sem_obrigatorios_422():
    assert client.post("/v1/slas", json={}).status_code == 422


def test_create_sla_valor_positivo_422():
    assert client.post("/v1/slas", json={'nome': 'exemplo', 'valor': 0}).status_code == 422
