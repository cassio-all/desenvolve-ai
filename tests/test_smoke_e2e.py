"""Testes do smoke E2E (3.3) e do alinhamento form↔domain-model (3.2)."""

from __future__ import annotations

import json
from pathlib import Path

from factory.codegen.app_backend import build_validation, render_backend
from factory.codegen.smoke import smoke_e2e
from factory.orchestration.agents.registry import _frontend_builder

DOMAIN_MODEL = {"entities": [{"name": "reembolso", "label": "Reembolso", "fields": [
    {"name": "id", "type": "integer", "required": False},
    {"name": "valor", "type": "number", "required": True},
    {"name": "nome", "type": "string", "required": True},
    {"name": "email", "type": "email", "required": True},
]}]}

JOURNEY = {"screens": [
    {"id": "listar", "name": "Listar", "kind": "list", "forms": [],
     "api_calls": [{"operationId": "listReembolsos", "method": "GET", "path": "/v1/reembolsos"}]},
    {"id": "criar", "name": "Solicitar", "kind": "create", "forms": [],
     "api_calls": [{"operationId": "createReembolso", "method": "POST", "path": "/v1/reembolsos"}]},
    {"id": "detalhe", "name": "Detalhe", "kind": "detail", "forms": [],
     "api_calls": [{"operationId": "getReembolso", "method": "GET",
                    "path": "/v1/reembolsos/{reembolsoId}"}]},
]}


def _materialize(ws: Path, seed_id: int = 1) -> None:
    (ws / "app" / "frontend").mkdir(parents=True, exist_ok=True)
    (ws / "app" / "backend").mkdir(parents=True, exist_ok=True)
    (ws / "specs").mkdir(parents=True, exist_ok=True)
    (ws / "artifacts").mkdir(parents=True, exist_ok=True)
    (ws / "app" / "frontend" / "index.html").write_text("<!doctype html><title>x</title>ok", "utf-8")
    seed = {"reembolso": [{"id": seed_id, "valor": 50, "nome": "Ana", "email": "a@x"}]}
    main = render_backend([("reembolso", "reembolso")], seed, build_validation(DOMAIN_MODEL))
    (ws / "app" / "backend" / "main.py").write_text(main, "utf-8")
    (ws / "specs" / "domain-model.json").write_text(json.dumps(DOMAIN_MODEL), "utf-8")
    (ws / "artifacts" / "03-ux-journey.json").write_text(json.dumps(JOURNEY), "utf-8")


def test_smoke_passes_for_healthy_app(tmp_path):
    _materialize(tmp_path, seed_id=1)
    res = smoke_e2e(tmp_path)
    assert res["ok"], res["failures"]
    calls = {c["call"].split(" [")[0] for c in res["checks"]}
    assert "GET /health" in calls
    assert any(c["call"].startswith("POST /v1/reembolsos") and c["status"] == 201
               for c in res["checks"])       # create funciona (form↔backend alinhados)
    assert any(c["call"].startswith("GET /v1/reembolsos/{") and c["ok"] for c in res["checks"])


def test_smoke_fails_when_detail_id_missing(tmp_path):
    # Seed sem id=1 → o detalhe do happy path responde 404 → smoke reprova.
    _materialize(tmp_path, seed_id=99)
    res = smoke_e2e(tmp_path)
    assert res["ok"] is False
    assert any("detalhe" in f and "404" in f for f in res["failures"])


def test_smoke_fails_when_backend_missing(tmp_path):
    (tmp_path / "app" / "frontend").mkdir(parents=True)
    (tmp_path / "app" / "frontend" / "index.html").write_text("x", "utf-8")
    res = smoke_e2e(tmp_path)
    assert res["ok"] is False
    assert any("main.py" in f for f in res["failures"])


def test_frontend_form_aligned_to_domain_model():
    ux = {"screens": [{"id": "criar", "name": "Solicitar", "kind": "create",
                       "primary_actions": ["solicitar"], "purpose": "criar",
                       "api_calls": [{"method": "POST", "path": "/v1/reembolsos"}],
                       "forms": [{"name": "f", "entity": "reembolso",
                                  "fields": [{"name": "documento", "type": "text",
                                              "required": False}]}]}]}
    state = {"project_id": "p", "submission": {"business_case": "Reembolsos"},
             "artifacts": [
                 {"kind": "ux-design", "content": ux},
                 {"kind": "data-architecture",
                  "content": {"entities": ["reembolso"], "domain_model": DOMAIN_MODEL}}]}
    _, _content, files, _ = _frontend_builder(state)
    page = files["app/frontend/index.html"]
    # O form passou a coletar os campos obrigatórios do domínio (valor/nome), não "documento".
    assert '"name": "valor"' in page
    assert '"name": "nome"' in page
    assert '"documento"' not in page
