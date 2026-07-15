"""Backend gerado por projeto (FastAPI) — CRUD do domínio sobre o seed.

Implementa o contrato: list/create/get/update/delete por entidade, com validação das
regras de negócio (obrigatórios, valor > 0) e erros em application/problem+json.
"""
from __future__ import annotations

import json
from pathlib import Path

from fastapi import FastAPI, Response
from fastapi.responses import JSONResponse

app = FastAPI(title='Portal de Reembolsos corporativos. Problema: colaboradores g')

_SEED_EMBEDDED = json.loads(r'''{"reembolso": [{"id": 1, "codigo": "REE-5932", "nome": "Ana Reembolso", "status": "ativo", "valor": 59.32, "descricao": "Registro sintético de reembolso #1 (fábrica)", "origem": "synthetic", "projeto_id": "prj-f26a0f16a1"}, {"id": 2, "codigo": "REE-8475", "nome": "Bruno Reembolso", "status": "cancelado", "valor": 214.75, "descricao": "Registro sintético de reembolso #2 (fábrica)", "origem": "synthetic", "projeto_id": "prj-f26a0f16a1"}, {"id": 3, "codigo": "REE-7883", "nome": "Carla Reembolso", "status": "cancelado", "valor": 478.83, "descricao": "Registro sintético de reembolso #3 (fábrica)", "origem": "synthetic", "projeto_id": "prj-f26a0f16a1"}, {"id": 4, "codigo": "REE-6219", "nome": "Diego Reembolso", "status": "cancelado", "valor": 82.19, "descricao": "Registro sintético de reembolso #4 (fábrica)", "origem": "synthetic", "projeto_id": "prj-f26a0f16a1"}, {"id": 5, "codigo": "REE-9272", "nome": "Elena Reembolso", "status": "ativo", "valor": 302.72, "descricao": "Registro sintético de reembolso #5 (fábrica)", "origem": "synthetic", "projeto_id": "prj-f26a0f16a1"}, {"id": 6, "codigo": "REE-3216", "nome": "Fábio Reembolso", "status": "ativo", "valor": 502.16, "descricao": "Registro sintético de reembolso #6 (fábrica)", "origem": "synthetic", "projeto_id": "prj-f26a0f16a1"}, {"id": 7, "codigo": "REE-5214", "nome": "Gisele Reembolso", "status": "concluido", "valor": 392.14, "descricao": "Registro sintético de reembolso #7 (fábrica)", "origem": "synthetic", "projeto_id": "prj-f26a0f16a1"}, {"id": 8, "codigo": "REE-8678", "nome": "Hugo Reembolso", "status": "concluido", "valor": 46.78, "descricao": "Registro sintético de reembolso #8 (fábrica)", "origem": "synthetic", "projeto_id": "prj-f26a0f16a1"}], "despesa": [{"id": 1, "codigo": "DES-6146", "nome": "Ana Despesa", "status": "concluido", "valor": 41.46, "descricao": "Registro sintético de despesa #1 (fábrica)", "origem": "synthetic", "projeto_id": "prj-f26a0f16a1"}, {"id": 2, "codigo": "DES-8812", "nome": "Bruno Despesa", "status": "ativo", "valor": 208.12, "descricao": "Registro sintético de despesa #2 (fábrica)", "origem": "synthetic", "projeto_id": "prj-f26a0f16a1"}, {"id": 3, "codigo": "DES-9218", "nome": "Carla Despesa", "status": "concluido", "valor": 112.18, "descricao": "Registro sintético de despesa #3 (fábrica)", "origem": "synthetic", "projeto_id": "prj-f26a0f16a1"}, {"id": 4, "codigo": "DES-4051", "nome": "Diego Despesa", "status": "cancelado", "valor": 270.51, "descricao": "Registro sintético de despesa #4 (fábrica)", "origem": "synthetic", "projeto_id": "prj-f26a0f16a1"}, {"id": 5, "codigo": "DES-3081", "nome": "Elena Despesa", "status": "pendente", "valor": 460.81, "descricao": "Registro sintético de despesa #5 (fábrica)", "origem": "synthetic", "projeto_id": "prj-f26a0f16a1"}, {"id": 6, "codigo": "DES-4325", "nome": "Fábio Despesa", "status": "pendente", "valor": 453.25, "descricao": "Registro sintético de despesa #6 (fábrica)", "origem": "synthetic", "projeto_id": "prj-f26a0f16a1"}, {"id": 7, "codigo": "DES-2681", "nome": "Gisele Despesa", "status": "pendente", "valor": 176.81, "descricao": "Registro sintético de despesa #7 (fábrica)", "origem": "synthetic", "projeto_id": "prj-f26a0f16a1"}, {"id": 8, "codigo": "DES-1398", "nome": "Hugo Despesa", "status": "concluido", "valor": 503.98, "descricao": "Registro sintético de despesa #8 (fábrica)", "origem": "synthetic", "projeto_id": "prj-f26a0f16a1"}], "colaborador": [{"id": 1, "codigo": "COL-3491", "nome": "Ana Colaborador", "status": "cancelado", "valor": 444.91, "descricao": "Registro sintético de colaborador #1 (fábrica)", "origem": "synthetic", "projeto_id": "prj-f26a0f16a1", "email": "ana.colaborador1@exemplo.local", "papel": "usuario"}, {"id": 2, "codigo": "COL-4072", "nome": "Bruno Colaborador", "status": "ativo", "valor": 440.72, "descricao": "Registro sintético de colaborador #2 (fábrica)", "origem": "synthetic", "projeto_id": "prj-f26a0f16a1", "email": "bruno.colaborador2@exemplo.local", "papel": "admin"}, {"id": 3, "codigo": "COL-3876", "nome": "Carla Colaborador", "status": "ativo", "valor": 98.76, "descricao": "Registro sintético de colaborador #3 (fábrica)", "origem": "synthetic", "projeto_id": "prj-f26a0f16a1", "email": "carla.colaborador3@exemplo.local", "papel": "admin"}, {"id": 4, "codigo": "COL-2121", "nome": "Diego Colaborador", "status": "pendente", "valor": 411.21, "descricao": "Registro sintético de colaborador #4 (fábrica)", "origem": "synthetic", "projeto_id": "prj-f26a0f16a1", "email": "diego.colaborador4@exemplo.local", "papel": "operador"}, {"id": 5, "codigo": "COL-8717", "nome": "Elena Colaborador", "status": "pendente", "valor": 97.17, "descricao": "Registro sintético de colaborador #5 (fábrica)", "origem": "synthetic", "projeto_id": "prj-f26a0f16a1", "email": "elena.colaborador5@exemplo.local", "papel": "operador"}, {"id": 6, "codigo": "COL-3183", "nome": "Fábio Colaborador", "status": "cancelado", "valor": 361.83, "descricao": "Registro sintético de colaborador #6 (fábrica)", "origem": "synthetic", "projeto_id": "prj-f26a0f16a1", "email": "fábio.colaborador6@exemplo.local", "papel": "usuario"}, {"id": 7, "codigo": "COL-4941", "nome": "Gisele Colaborador", "status": "pendente", "valor": 359.41, "descricao": "Registro sintético de colaborador #7 (fábrica)", "origem": "synthetic", "projeto_id": "prj-f26a0f16a1", "email": "gisele.colaborador7@exemplo.local", "papel": "operador"}, {"id": 8, "codigo": "COL-9615", "nome": "Hugo Colaborador", "status": "cancelado", "valor": 136.15, "descricao": "Registro sintético de colaborador #8 (fábrica)", "origem": "synthetic", "projeto_id": "prj-f26a0f16a1", "email": "hugo.colaborador8@exemplo.local", "papel": "usuario"}], "centro": [{"id": 1, "codigo": "CEN-7096", "nome": "Ana Centro", "status": "ativo", "valor": 350.96, "descricao": "Registro sintético de centro #1 (fábrica)", "origem": "synthetic", "projeto_id": "prj-f26a0f16a1"}, {"id": 2, "codigo": "CEN-5497", "nome": "Bruno Centro", "status": "pendente", "valor": 494.97, "descricao": "Registro sintético de centro #2 (fábrica)", "origem": "synthetic", "projeto_id": "prj-f26a0f16a1"}, {"id": 3, "codigo": "CEN-8149", "nome": "Carla Centro", "status": "pendente", "valor": 221.49, "descricao": "Registro sintético de centro #3 (fábrica)", "origem": "synthetic", "projeto_id": "prj-f26a0f16a1"}, {"id": 4, "codigo": "CEN-5788", "nome": "Diego Centro", "status": "ativo", "valor": 87.88, "descricao": "Registro sintético de centro #4 (fábrica)", "origem": "synthetic", "projeto_id": "prj-f26a0f16a1"}, {"id": 5, "codigo": "CEN-8141", "nome": "Elena Centro", "status": "pendente", "valor": 51.41, "descricao": "Registro sintético de centro #5 (fábrica)", "origem": "synthetic", "projeto_id": "prj-f26a0f16a1"}, {"id": 6, "codigo": "CEN-6654", "nome": "Fábio Centro", "status": "concluido", "valor": 446.54, "descricao": "Registro sintético de centro #6 (fábrica)", "origem": "synthetic", "projeto_id": "prj-f26a0f16a1"}, {"id": 7, "codigo": "CEN-3437", "nome": "Gisele Centro", "status": "pendente", "valor": 384.37, "descricao": "Registro sintético de centro #7 (fábrica)", "origem": "synthetic", "projeto_id": "prj-f26a0f16a1"}, {"id": 8, "codigo": "CEN-4014", "nome": "Hugo Centro", "status": "concluido", "valor": 490.14, "descricao": "Registro sintético de centro #8 (fábrica)", "origem": "synthetic", "projeto_id": "prj-f26a0f16a1"}]}''')
_VALIDATION = json.loads(r'''{"reembolso": {"required": ["nome", "valor"], "positive": ["valor"]}, "despesa": {"required": ["nome", "valor"], "positive": ["valor"]}, "colaborador": {"required": ["nome", "valor", "email"], "positive": ["valor"]}, "centro": {"required": ["nome", "valor"], "positive": ["valor"]}}''')
ENTITY_SLUGS = json.loads(r'''[["reembolso", "reembolso"], ["despesa", "despesa"], ["colaborador", "colaborador"], ["centro", "centro"]]''')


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
