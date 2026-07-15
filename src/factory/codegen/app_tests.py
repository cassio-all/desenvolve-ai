"""Gerador do arquivo de testes da app (`app/tests/test_app.py`).

Emite um teste pytest **real** (contrato + regras de negócio) que sobe o backend gerado
via TestClient. Roda com `cd app && pytest tests`.
"""

from __future__ import annotations

from typing import Any

from factory.codegen.smoke import _sample_value  # mesma amostragem por tipo do runner de QA

_HEAD = '''\
"""Testes da aplicação: contrato da API + regras de negócio (happy path e erros)."""
from fastapi.testclient import TestClient

from backend.main import app

client = TestClient(app)


def test_health():
    assert client.get("/health").status_code == 200
'''


def render_app_tests(entity_slugs: list[tuple[str, str]], domain_model: dict[str, Any]) -> str:
    req_by_name = {
        e["name"]: [(f["name"], f.get("type", "string"))
                    for f in e.get("fields", []) if f.get("required")]
        for e in (domain_model or {}).get("entities", [])
    }
    parts = [_HEAD]
    for name, slug in entity_slugs:
        req = req_by_name.get(name, [])
        valid = {n: _sample_value(t) for n, t in req}
        parts.append(f'''

def test_list_{slug}():
    assert client.get("/v1/{slug}s").status_code == 200


def test_get_{slug}_inexistente_404():
    assert client.get("/v1/{slug}s/999999").status_code == 404


def test_create_{slug}_valido():
    r = client.post("/v1/{slug}s", json={valid!r})
    assert r.status_code == 201
''')
        if req:
            parts.append(f'''

def test_create_{slug}_sem_obrigatorios_422():
    assert client.post("/v1/{slug}s", json={{}}).status_code == 422
''')
        if any(n == "valor" for n, _ in req):
            bad = {**valid, "valor": 0}
            parts.append(f'''

def test_create_{slug}_valor_positivo_422():
    assert client.post("/v1/{slug}s", json={bad!r}).status_code == 422
''')
    return "".join(parts)
