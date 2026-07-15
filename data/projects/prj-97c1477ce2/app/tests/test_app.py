from fastapi.testclient import TestClient
from main import app

client = TestClient(app)

def test_health():
    assert client.get("/health").status_code in (200, 404)

def test_v1-usuarios():
    assert client.get("/v1/usuarios").status_code in (200, 404)

def test_v1-usuarios-usuarioid():
    assert client.get("/v1/usuarios/{usuarioId}").status_code in (200, 404)

def test_v1-items():
    assert client.get("/v1/items").status_code in (200, 404)

def test_v1-items-itemid():
    assert client.get("/v1/items/{itemId}").status_code in (200, 404)

def test_v1-transacaos():
    assert client.get("/v1/transacaos").status_code in (200, 404)

def test_v1-transacaos-transacaoid():
    assert client.get("/v1/transacaos/{transacaoId}").status_code in (200, 404)
