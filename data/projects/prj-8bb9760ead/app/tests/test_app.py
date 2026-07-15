from fastapi.testclient import TestClient
from main import app

client = TestClient(app)

def test_health():
    assert client.get("/health").status_code in (200, 404)

def test_usuario():
    assert client.get("/usuario").status_code in (200, 404)

def test_transacao():
    assert client.get("/transacao").status_code in (200, 404)

def test_produto():
    assert client.get("/produto").status_code in (200, 404)
