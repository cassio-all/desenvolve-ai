"""Testes do download ZIP do código-fonte (`<nome-do-projeto>.zip`)."""

from __future__ import annotations

import io
import zipfile
from pathlib import Path

from fastapi.testclient import TestClient

from factory.api.main import app
from factory.config import get_settings
from factory.memory.store import get_store
from factory.orchestration.service import create_project
from factory.packaging.source_zip import is_secret_path, iter_source_files

client = TestClient(app)


def _h() -> dict:
    return {"X-API-Key": get_settings().factory_api_key}


def test_is_secret_path_detects_env_and_keys():
    assert is_secret_path(".env") is True
    assert is_secret_path(".env.local") is True
    assert is_secret_path("app/backend/.env") is True
    assert is_secret_path("secrets/prod.json") is True
    assert is_secret_path("my_api_key.txt") is True
    assert is_secret_path("app/backend/main.py") is False


def test_source_zip_nome_e_conteudo_sem_artifacts_nem_secrets():
    pid = create_project({
        "name": "Portal de Reembolsos",
        "business_case": "Reembolsos corporativos.",
    })
    get_store().update_project(pid, status="delivered", name="Portal de Reembolsos")
    ws = Path("data") / "projects" / pid
    (ws / "app" / "frontend").mkdir(parents=True, exist_ok=True)
    (ws / "app" / "backend").mkdir(parents=True, exist_ok=True)
    (ws / "app" / "docs" / "technical").mkdir(parents=True, exist_ok=True)
    (ws / "specs").mkdir(parents=True, exist_ok=True)
    (ws / "artifacts").mkdir(parents=True, exist_ok=True)
    (ws / "app" / "frontend" / "index.html").write_text("<html></html>", encoding="utf-8")
    (ws / "app" / "backend" / "main.py").write_text("# backend", encoding="utf-8")
    (ws / "app" / "backend" / ".env").write_text("SECRET=leak\n", encoding="utf-8")
    (ws / "app" / "docs" / "technical" / "00-overview.md").write_text("# overview\n", encoding="utf-8")
    (ws / "specs" / "business-case.md").write_text("# bc\n", encoding="utf-8")
    (ws / "artifacts" / "01-intake.json").write_text('{"kind":"intake"}\n', encoding="utf-8")

    # Allowlist não deve ver artifacts nem .env
    rels = [str(p.relative_to(ws.resolve())) for p in iter_source_files(ws)]
    assert any(r.endswith("main.py") for r in rels)
    assert not any(r.startswith("artifacts") for r in rels)
    assert not any(".env" in r for r in rels)

    r = client.get(f"/api/projects/{pid}/source.zip", headers=_h())
    assert r.status_code == 200
    assert r.headers["content-type"].startswith("application/zip")
    cd = r.headers.get("content-disposition", "")
    assert 'filename="Portal-de-Reembolsos.zip"' in cd

    with zipfile.ZipFile(io.BytesIO(r.content)) as zf:
        names = zf.namelist()
        readme = zf.read(next(n for n in names if n.endswith("README.md"))).decode("utf-8")
        assert "artifacts" not in readme.lower() or "sem artefatos" in readme.lower()
        assert "12 agentes" not in readme.lower()
        assert any("app/frontend/index.html" in n for n in names)
        assert any("app/backend/main.py" in n for n in names)
        assert any("app/docs/technical/00-overview.md" in n for n in names)
        assert any("specs/business-case.md" in n for n in names)
        assert not any("/artifacts/" in n or n.endswith("01-intake.json") for n in names)
        assert not any(".env" in n for n in names)
        assert not any("/input/" in n for n in names)


def test_source_zip_requer_auth():
    assert client.get("/api/projects/x/source.zip").status_code == 401


def test_source_zip_sem_app_404():
    pid = create_project({"name": "Vazio", "business_case": "x"})
    r = client.get(f"/api/projects/{pid}/source.zip", headers=_h())
    assert r.status_code == 404
