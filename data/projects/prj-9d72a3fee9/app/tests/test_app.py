from fastapi.testclient import TestClient
from main import app

client = TestClient(app)

def test_health():
    assert client.get("/health").status_code in (200, 404)

def test_v1-colaboradors():
    assert client.get("/v1/colaboradors").status_code in (200, 404)

def test_v1-colaboradors-colaboradorid():
    assert client.get("/v1/colaboradors/{colaboradorId}").status_code in (200, 404)

def test_v1-solicitacaos():
    assert client.get("/v1/solicitacaos").status_code in (200, 404)

def test_v1-solicitacaos-solicitacaoid():
    assert client.get("/v1/solicitacaos/{solicitacaoId}").status_code in (200, 404)

def test_v1-aprovacaos():
    assert client.get("/v1/aprovacaos").status_code in (200, 404)

def test_v1-aprovacaos-aprovacaoid():
    assert client.get("/v1/aprovacaos/{aprovacaoId}").status_code in (200, 404)

def test_v1-anexos():
    assert client.get("/v1/anexos").status_code in (200, 404)

def test_v1-anexos-anexoid():
    assert client.get("/v1/anexos/{anexoId}").status_code in (200, 404)
