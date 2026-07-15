"""Gerador de back-end **por projeto** (FastAPI) — implementa o OpenAPI do domínio.

Produz o `main.py` da app: CRUD por entidade (list/create/get/update/delete) sobre o
seed, com **validação das regras de negócio** (campos obrigatórios, `valor > 0`) e erros
em `application/problem+json` (RFC 9457). Sem stubs `{"ok": true, "hint": ...}`.

Persistência em memória a partir do `seed.json` (ou do seed embutido) — escritas mutam o
STORE, então uma criação aparece na listagem seguinte.
"""

from __future__ import annotations

import json
from typing import Any

_HEAD = '''\
"""Backend gerado por projeto (FastAPI) — CRUD do domínio sobre o seed.

Implementa o contrato: list/create/get/update/delete por entidade, com validação das
regras de negócio (obrigatórios, valor > 0) e erros em application/problem+json.
"""
from __future__ import annotations

import json
from pathlib import Path

from fastapi import FastAPI, Response
from fastapi.responses import JSONResponse
'''

_RUNTIME = '''

def _load_store():
    """STORE em memória: prefere seed.json co-localizado; senão usa o seed embutido."""
    path = Path(__file__).with_name("seed.json")
    if path.is_file():
        try:
            payload = json.loads(path.read_text(encoding="utf-8"))
            data = payload.get("data") or payload
            if isinstance(data, dict):
                return {k: [dict(r) for r in v] for k, v in data.items()}
        except Exception:
            pass
    return {k: [dict(r) for r in v] for k, v in _SEED_EMBEDDED.items()}


STORE = _load_store()
_SEQ = {e: max([int(r.get("id", 0)) for r in STORE.get(e, [])] + [0]) for e, _ in ENTITY_SLUGS}


def _problem(status, title, detail=None, **extra):
    body = {"type": "about:blank", "title": title, "status": status}
    if detail:
        body["detail"] = detail
    body.update(extra)
    return JSONResponse(status_code=status, media_type="application/problem+json", content=body)


def _validate(entity, payload):
    """Aplica as regras de negócio da entidade (obrigatórios + valor > 0)."""
    rules = _VALIDATION.get(entity, {})
    errors = []
    for f in rules.get("required", []):
        if payload.get(f) in (None, ""):
            errors.append({"field": f, "reason": "obrigatório"})
    for f in rules.get("positive", []):
        v = payload.get(f)
        if v not in (None, ""):
            try:
                if float(v) <= 0:
                    errors.append({"field": f, "reason": "deve ser maior que zero"})
            except (TypeError, ValueError):
                errors.append({"field": f, "reason": "valor numérico inválido"})
    return errors


@app.exception_handler(Exception)
async def _oops(request, exc):
    return _problem(500, "Internal Server Error", instance=str(request.url.path))


@app.get("/health")
def health():
    return {"status": "ok", "entities": list(STORE.keys()),
            "records": sum(len(v) for v in STORE.values())}


@app.get("/v1/seed/catalog")
def seed_catalog():
    path = Path(__file__).with_name("data_catalog.json")
    if path.is_file():
        return json.loads(path.read_text(encoding="utf-8"))
    return {"synthetic": True, "entities": list(STORE.keys()),
            "total_records": sum(len(v) for v in STORE.values())}


def _register(entity, slug):
    col = "/v1/" + slug + "s"
    item = col + "/{item_id}"

    @app.get(col)
    def _list(limit: int = 50):
        rows = STORE.get(entity, [])
        return {"items": rows[: max(1, min(limit, 200))], "total": len(rows)}

    @app.post(col, status_code=201)
    def _create(payload: dict, response: Response):
        errors = _validate(entity, payload)
        if errors:
            return _problem(422, "Unprocessable Content", "validação falhou", errors=errors)
        _SEQ[entity] += 1
        row = {"id": _SEQ[entity]}
        row.update({k: v for k, v in payload.items() if k != "id"})
        STORE.setdefault(entity, []).append(row)
        response.headers["Location"] = col + "/" + str(row["id"])
        return row

    @app.get(item)
    def _get(item_id: int):
        for r in STORE.get(entity, []):
            if int(r.get("id", -1)) == item_id:
                return r
        return _problem(404, "Not Found", instance=col + "/" + str(item_id))

    @app.patch(item)
    def _update(item_id: int, payload: dict):
        for r in STORE.get(entity, []):
            if int(r.get("id", -1)) == item_id:
                r.update({k: v for k, v in payload.items() if k != "id"})
                return r
        return _problem(404, "Not Found", instance=col + "/" + str(item_id))

    @app.delete(item, status_code=204)
    def _delete(item_id: int):
        rows = STORE.get(entity, [])
        for i, r in enumerate(rows):
            if int(r.get("id", -1)) == item_id:
                rows.pop(i)
                return Response(status_code=204)
        return _problem(404, "Not Found", instance=col + "/" + str(item_id))


for _name, _slug in ENTITY_SLUGS:
    _register(_name, _slug)
'''


def _embed(obj: Any) -> str:
    """Serializa em JSON e embute como json.loads(r'''...''') — round-trip robusto."""
    return "json.loads(r'''" + json.dumps(obj, ensure_ascii=False) + "''')"


def build_validation(domain_model: dict[str, Any]) -> dict[str, dict]:
    """Regras por entidade (obrigatórios + campos > 0) a partir do domain-model."""
    out: dict[str, dict] = {}
    for ent in (domain_model or {}).get("entities", []):
        fields = ent.get("fields", [])
        required = [f["name"] for f in fields if f.get("required")]
        positive = [f["name"] for f in fields if f["name"] == "valor"]
        out[ent["name"]] = {"required": required, "positive": positive}
    return out


_SERVE = '''\
"""Sobe a aplicação inteira (backend + frontend) em uma única porta.

    cd app
    pip install -r backend/requirements.txt
    uvicorn serve:app --host 127.0.0.1 --port 8000
    # abra http://127.0.0.1:8000

Monta o backend em /api e serve o frontend estático em / (o front consome
`location.pathname + '/api'`, então tudo funciona sob a mesma origem).
"""
from __future__ import annotations

from pathlib import Path

from fastapi import FastAPI
from fastapi.staticfiles import StaticFiles

from backend.main import app as backend_app

app = FastAPI(title="Aplicação (backend + frontend)")
app.mount("/api", backend_app)
app.mount("/", StaticFiles(directory=str(Path(__file__).parent / "frontend"), html=True))
'''


def render_serve() -> str:
    """`serve.py` da app: compõe backend (/api) + frontend (/) para rodar standalone."""
    return _SERVE


def render_backend(entity_slugs: list[tuple[str, str]], seed_records: dict[str, list[dict]],
                   validation: dict[str, dict], title: str = "App gerada") -> str:
    """Código-fonte do `main.py` da app (FastAPI + CRUD do domínio)."""
    return (
        _HEAD
        + "\napp = FastAPI(title=" + repr(title) + ")\n\n"
        + "_SEED_EMBEDDED = " + _embed(seed_records) + "\n"
        + "_VALIDATION = " + _embed(validation) + "\n"
        + "ENTITY_SLUGS = " + _embed([list(t) for t in entity_slugs]) + "\n"
        + _RUNTIME
    )
