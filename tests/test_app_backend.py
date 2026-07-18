"""Testes do gerador de back-end por projeto (FASE 2.3) — CRUD real + regras."""

from __future__ import annotations

import importlib.util

from fastapi.testclient import TestClient

from factory.codegen.app_backend import build_validation, render_backend

SEED = {"reembolso": [
    {"id": 1, "valor": 100, "nome": "Ana", "email": "ana@x"},
    {"id": 2, "valor": 50, "nome": "Bruno", "email": "bruno@x"},
]}
VALIDATION = {"reembolso": {"required": ["valor", "nome", "email"], "positive": ["valor"]}}
SLUGS = [("reembolso", "reembolso")]


def _load_client(tmp_path, slugs=SLUGS, seed=SEED, validation=VALIDATION) -> TestClient:
    src = render_backend(slugs, seed, validation, title="App de Teste")
    f = tmp_path / "main.py"
    f.write_text(src, encoding="utf-8")
    spec = importlib.util.spec_from_file_location("gen_backend_main", f)
    mod = importlib.util.module_from_spec(spec)
    spec.loader.exec_module(mod)
    return TestClient(mod.app)


def _auth(c: TestClient) -> dict:
    """Registra o 1º usuário (admin) e devolve o header Bearer — escritas exigem sessão."""
    r = c.post("/v1/auth/register", json={"email": "t@x.com", "password": "Teste123"})
    assert r.status_code == 201, r.text
    return {"Authorization": "Bearer " + r.json()["token"]}


def test_backend_lists_seed_and_health(tmp_path):
    c = _load_client(tmp_path)
    h = c.get("/health")
    assert h.status_code == 200
    assert h.json()["records"] == 2
    lst = c.get("/v1/reembolsos")
    assert lst.status_code == 200
    assert lst.json()["total"] == 2


def test_backend_create_persists_and_returns_location(tmp_path):
    c = _load_client(tmp_path)
    h = _auth(c)
    r = c.post("/v1/reembolsos", json={"valor": 30, "nome": "Célia", "email": "c@x"}, headers=h)
    assert r.status_code == 201, r.text
    assert r.headers.get("location", "").startswith("/v1/reembolsos/")
    # A criação aparece na listagem seguinte (STORE mutável).
    assert c.get("/v1/reembolsos").json()["total"] == 3


def test_backend_writes_require_auth(tmp_path):
    """Escritas de entidade exigem sessão (auth enforçada); leituras seguem abertas."""
    c = _load_client(tmp_path)
    assert c.post("/v1/reembolsos", json={"valor": 30, "nome": "C", "email": "c@x"}).status_code == 401
    assert c.patch("/v1/reembolsos/1", json={"status": "x"}).status_code == 401
    assert c.delete("/v1/reembolsos/1").status_code == 401
    assert c.get("/v1/reembolsos").status_code == 200          # leitura aberta
    assert c.get("/v1/reembolsos/1").status_code == 200


def test_backend_enforces_business_rules(tmp_path):
    c = _load_client(tmp_path)
    h = _auth(c)
    # Campos obrigatórios faltando → 422 problem+json (com sessão, a validação é alcançada).
    bad = c.post("/v1/reembolsos", json={"nome": "X"}, headers=h)
    assert bad.status_code == 422
    assert bad.headers["content-type"].startswith("application/problem+json")
    fields = {e["field"] for e in bad.json()["errors"]}
    assert {"valor", "email"} <= fields
    # Regra valor > 0.
    zero = c.post("/v1/reembolsos", json={"valor": 0, "nome": "Y", "email": "y@x"}, headers=h)
    assert zero.status_code == 422
    assert any(e["field"] == "valor" for e in zero.json()["errors"])


def test_backend_get_update_delete(tmp_path):
    c = _load_client(tmp_path)
    h = _auth(c)
    assert c.get("/v1/reembolsos/1").status_code == 200
    nf = c.get("/v1/reembolsos/999")
    assert nf.status_code == 404
    assert nf.headers["content-type"].startswith("application/problem+json")
    upd = c.patch("/v1/reembolsos/1", json={"status": "aprovado"}, headers=h)
    assert upd.status_code == 200 and upd.json()["status"] == "aprovado"
    assert c.delete("/v1/reembolsos/2", headers=h).status_code == 204
    assert c.get("/v1/reembolsos/2").status_code == 404


def test_backend_has_no_generic_stub(tmp_path):
    src = render_backend(SLUGS, SEED, VALIDATION)
    assert '"hint"' not in src            # sem os stubs {"ok": true, "hint": ...}
    assert "@app.post(col" in src         # CRUD real (create)
    assert "@app.delete(item" in src


def test_build_validation_from_domain_model():
    dm = {"entities": [{"name": "reembolso", "fields": [
        {"name": "id", "type": "integer", "required": False},
        {"name": "valor", "type": "number", "required": True},
        {"name": "nome", "type": "string", "required": True}]}]}
    v = build_validation(dm)
    assert v["reembolso"]["required"] == ["valor", "nome"]
    assert v["reembolso"]["positive"] == ["valor"]
