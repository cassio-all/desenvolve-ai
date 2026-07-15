"""Testes do runtime manager das apps geradas (porta, start idempotente, incompleta)."""

from __future__ import annotations

from pathlib import Path

import httpx
import pytest
from fastapi.testclient import TestClient

from factory.api.main import app
from factory.config import get_settings
from factory.memory.store import get_store
from factory.orchestration.service import create_project
from factory.runtime import app_runtime

client = TestClient(app)


def _h() -> dict:
    return {"X-API-Key": get_settings().factory_api_key}


_MINIMAL_MAIN = '''\
from fastapi import FastAPI
app = FastAPI()

@app.get("/health")
def health():
    return {"ok": True, "entities": ["item"], "records": 3}
'''


def _materialize_app(pid: str) -> None:
    backend = Path("data") / "projects" / pid / "app" / "backend"
    backend.mkdir(parents=True, exist_ok=True)
    (backend / "main.py").write_text(_MINIMAL_MAIN, encoding="utf-8")
    (backend / "seed.json").write_text('{"data":{"item":[{"id":1}]}}', encoding="utf-8")
    fe = Path("data") / "projects" / pid / "app" / "frontend"
    fe.mkdir(parents=True, exist_ok=True)
    (fe / "index.html").write_text("<!doctype html><title>app</title>", encoding="utf-8")


@pytest.fixture
def delivered_app():
    pid = create_project({"name": "App Runtime Test", "business_case": "x"})
    get_store().update_project(pid, status="delivered",
                               app_url=f"/apps/{pid}/",
                               source_url=f"/api/projects/{pid}/source.zip",
                               docs_url=f"/api/projects/{pid}/docs")
    _materialize_app(pid)
    yield pid
    try:
        app_runtime.stop(pid)
    except Exception:  # noqa: BLE001
        pass


@pytest.fixture(autouse=True)
def _shutdown_runtimes():
    yield
    app_runtime.shutdown_all()


def test_preferred_port_estavel_por_projeto():
    a = app_runtime.preferred_port("prj-alpha")
    b = app_runtime.preferred_port("prj-alpha")
    c = app_runtime.preferred_port("prj-beta")
    assert a == b
    assert a != c
    base = get_settings().factory_app_port_base
    span = get_settings().factory_app_port_span
    assert base <= a < base + span


def test_start_idempotente_e_health(delivered_app):
    pid = delivered_app
    r1 = client.post(f"/api/projects/{pid}/runtime/start", headers=_h())
    assert r1.status_code == 200, r1.text
    info1 = r1.json()
    assert info1["status"] == "running"
    assert info1["port"]
    assert info1["app_url"] == f"/apps/{pid}/"

    r2 = client.post(f"/api/projects/{pid}/runtime/start", headers=_h())
    assert r2.status_code == 200
    info2 = r2.json()
    assert info2["port"] == info1["port"]  # reusa, não duplica

    health = httpx.get(f"http://127.0.0.1:{info1['port']}/health", timeout=2.0)
    assert health.status_code == 200
    body = health.json()
    assert body.get("ok") is True
    assert "entities" in body

    st = client.get(f"/api/projects/{pid}/runtime/status", headers=_h()).json()
    assert st["status"] == "running"
    assert st["port"] == info1["port"]

    stop = client.post(f"/api/projects/{pid}/runtime/stop", headers=_h())
    assert stop.status_code == 200
    assert stop.json()["status"] == "stopped"


def test_app_incompleta_falha():
    pid = create_project({"name": "Sem Backend", "business_case": "x"})
    get_store().update_project(pid, status="delivered")
    r = client.post(f"/api/projects/{pid}/runtime/start", headers=_h())
    assert r.status_code == 422


def test_nao_delivered_rejeitado():
    pid = create_project({"name": "Em andamento", "business_case": "x"})
    get_store().update_project(pid, status="running")
    _materialize_app(pid)
    r = client.post(f"/api/projects/{pid}/runtime/start", headers=_h())
    assert r.status_code == 409


def test_runtime_requer_auth():
    assert client.post("/api/projects/x/runtime/start").status_code == 401


def test_dois_projetos_portas_diferentes(delivered_app):
    pid2 = create_project({"name": "App Runtime Test 2", "business_case": "y"})
    get_store().update_project(pid2, status="delivered")
    _materialize_app(pid2)
    try:
        a = client.post(f"/api/projects/{delivered_app}/runtime/start", headers=_h()).json()
        b = client.post(f"/api/projects/{pid2}/runtime/start", headers=_h()).json()
        assert a["port"] != b["port"]
    finally:
        app_runtime.stop(pid2)
