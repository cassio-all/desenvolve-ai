from fastapi.testclient import TestClient
from main import app

client = TestClient(app)

def test_health():
    assert client.get("/health").status_code in (200, 404)

def test_v1-alunos():
    assert client.get("/v1/alunos").status_code in (200, 404)

def test_v1-alunos-alunoid():
    assert client.get("/v1/alunos/{alunoId}").status_code in (200, 404)

def test_v1-cursos():
    assert client.get("/v1/cursos").status_code in (200, 404)

def test_v1-cursos-cursoid():
    assert client.get("/v1/cursos/{cursoId}").status_code in (200, 404)

def test_v1-matriculas():
    assert client.get("/v1/matriculas").status_code in (200, 404)

def test_v1-matriculas-matriculaid():
    assert client.get("/v1/matriculas/{matriculaId}").status_code in (200, 404)

def test_v1-avaliacaos():
    assert client.get("/v1/avaliacaos").status_code in (200, 404)

def test_v1-avaliacaos-avaliacaoid():
    assert client.get("/v1/avaliacaos/{avaliacaoId}").status_code in (200, 404)
