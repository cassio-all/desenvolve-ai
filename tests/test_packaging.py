"""Teste de empacotamento (FASE 4): source.zip = app do produto, sem código da fábrica."""

from __future__ import annotations

import io
import zipfile
from pathlib import Path

from factory.codegen.verify import check_isolation
from factory.memory.store import get_store
from factory.orchestration.service import create_project, run
from factory.packaging.source_zip import build_source_zip
from tests.test_pipeline import GOOD


def test_source_zip_is_runnable_product_without_factory_code():
    pid = create_project(GOOD)
    run(pid)
    ws = Path("data") / "projects" / pid
    name = get_store().get_project(pid)["name"]
    data = build_source_zip(ws, "produto", name, pid)

    zf = zipfile.ZipFile(io.BytesIO(data))
    names = zf.namelist()

    # ---- Estrutura do produto ----
    assert any(n.endswith("/README.md") for n in names)
    assert any(n.endswith("app/frontend/index.html") for n in names)
    assert any(n.endswith("app/backend/main.py") for n in names)
    assert any(n.endswith("app/serve.py") for n in names)
    assert any("/app/docs/" in n for n in names)
    assert any("/specs/" in n for n in names)

    # ---- NÃO inclui código/artefatos da fábrica ----
    assert not any("src/factory" in n for n in names)
    assert not any("/.claude/" in n for n in names)
    assert not any("/artifacts/" in n for n in names)   # 03-ux-journey, etc. ficam fora
    assert not any("/input/" in n for n in names)
    # o portal da fábrica (frontend/app.js na raiz do monorepo) não entra
    assert not any(n.endswith("/frontend/app.js") for n in names)
    # sem artefatos de build (bytecode/caches)
    assert not any("__pycache__" in n or n.endswith(".pyc") for n in names)

    # ---- Isolamento: nenhum marcador do portal no código da app ----
    code = {n: zf.read(n).decode("utf-8") for n in names
            if n.endswith((".html", ".js", ".py"))}
    assert check_isolation(code)["ok"], check_isolation(code)["findings"]

    # ---- Identificadores do domínio do BC presentes no código ----
    joined = "\n".join(zf.read(n).decode("utf-8") for n in names
                       if n.endswith((".md", ".py", ".json", ".html"))).lower()
    assert "colaborador" in joined          # entidade inferida do domínio (reembolsos)
    back = next(zf.read(n).decode("utf-8") for n in names if n.endswith("app/backend/main.py"))
    assert "/v1/" in back                    # rotas do domínio

    # ---- README com comando real de execução ----
    readme = next(zf.read(n).decode("utf-8") for n in names if n.endswith("/README.md"))
    assert "uvicorn serve:app" in readme

    # ---- serve.py é Python válido ----
    serve = next(zf.read(n).decode("utf-8") for n in names if n.endswith("app/serve.py"))
    compile(serve, "serve.py", "exec")
