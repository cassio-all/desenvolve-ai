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

_SEED_EMBEDDED = json.loads(r'''{"reembolso": [{"id": 1, "codigo": "REE-1818", "nome": "Ana Reembolso", "status": "concluido", "valor": 338.18, "descricao": "Registro sintético de reembolso #1 (fábrica)", "origem": "synthetic", "projeto_id": "prj-b4a659af1d"}, {"id": 2, "codigo": "REE-4824", "nome": "Bruno Reembolso", "status": "ativo", "valor": 388.24, "descricao": "Registro sintético de reembolso #2 (fábrica)", "origem": "synthetic", "projeto_id": "prj-b4a659af1d"}, {"id": 3, "codigo": "REE-8498", "nome": "Carla Reembolso", "status": "concluido", "valor": 284.98, "descricao": "Registro sintético de reembolso #3 (fábrica)", "origem": "synthetic", "projeto_id": "prj-b4a659af1d"}, {"id": 4, "codigo": "REE-1272", "nome": "Diego Reembolso", "status": "ativo", "valor": 252.72, "descricao": "Registro sintético de reembolso #4 (fábrica)", "origem": "synthetic", "projeto_id": "prj-b4a659af1d"}, {"id": 5, "codigo": "REE-6189", "nome": "Elena Reembolso", "status": "pendente", "valor": 381.89, "descricao": "Registro sintético de reembolso #5 (fábrica)", "origem": "synthetic", "projeto_id": "prj-b4a659af1d"}, {"id": 6, "codigo": "REE-1050", "nome": "Fábio Reembolso", "status": "concluido", "valor": 250.5, "descricao": "Registro sintético de reembolso #6 (fábrica)", "origem": "synthetic", "projeto_id": "prj-b4a659af1d"}, {"id": 7, "codigo": "REE-9270", "nome": "Gisele Reembolso", "status": "concluido", "valor": 242.7, "descricao": "Registro sintético de reembolso #7 (fábrica)", "origem": "synthetic", "projeto_id": "prj-b4a659af1d"}, {"id": 8, "codigo": "REE-1880", "nome": "Hugo Reembolso", "status": "ativo", "valor": 408.8, "descricao": "Registro sintético de reembolso #8 (fábrica)", "origem": "synthetic", "projeto_id": "prj-b4a659af1d"}], "despesa": [{"id": 1, "codigo": "DES-4498", "nome": "Ana Despesa", "status": "concluido", "valor": 444.98, "descricao": "Registro sintético de despesa #1 (fábrica)", "origem": "synthetic", "projeto_id": "prj-b4a659af1d"}, {"id": 2, "codigo": "DES-5577", "nome": "Bruno Despesa", "status": "pendente", "valor": 295.77, "descricao": "Registro sintético de despesa #2 (fábrica)", "origem": "synthetic", "projeto_id": "prj-b4a659af1d"}, {"id": 3, "codigo": "DES-8468", "nome": "Carla Despesa", "status": "ativo", "valor": 84.68, "descricao": "Registro sintético de despesa #3 (fábrica)", "origem": "synthetic", "projeto_id": "prj-b4a659af1d"}, {"id": 4, "codigo": "DES-8841", "nome": "Diego Despesa", "status": "pendente", "valor": 328.41, "descricao": "Registro sintético de despesa #4 (fábrica)", "origem": "synthetic", "projeto_id": "prj-b4a659af1d"}, {"id": 5, "codigo": "DES-8696", "nome": "Elena Despesa", "status": "ativo", "valor": 326.96, "descricao": "Registro sintético de despesa #5 (fábrica)", "origem": "synthetic", "projeto_id": "prj-b4a659af1d"}, {"id": 6, "codigo": "DES-5544", "nome": "Fábio Despesa", "status": "ativo", "valor": 365.44, "descricao": "Registro sintético de despesa #6 (fábrica)", "origem": "synthetic", "projeto_id": "prj-b4a659af1d"}, {"id": 7, "codigo": "DES-4589", "nome": "Gisele Despesa", "status": "pendente", "valor": 455.89, "descricao": "Registro sintético de despesa #7 (fábrica)", "origem": "synthetic", "projeto_id": "prj-b4a659af1d"}, {"id": 8, "codigo": "DES-5026", "nome": "Hugo Despesa", "status": "concluido", "valor": 350.26, "descricao": "Registro sintético de despesa #8 (fábrica)", "origem": "synthetic", "projeto_id": "prj-b4a659af1d"}], "colaborador": [{"id": 1, "codigo": "COL-9220", "nome": "Ana Colaborador", "status": "ativo", "valor": 212.2, "descricao": "Registro sintético de colaborador #1 (fábrica)", "origem": "synthetic", "projeto_id": "prj-b4a659af1d", "email": "ana.colaborador1@exemplo.local", "papel": "admin"}, {"id": 2, "codigo": "COL-9199", "nome": "Bruno Colaborador", "status": "cancelado", "valor": 451.99, "descricao": "Registro sintético de colaborador #2 (fábrica)", "origem": "synthetic", "projeto_id": "prj-b4a659af1d", "email": "bruno.colaborador2@exemplo.local", "papel": "usuario"}, {"id": 3, "codigo": "COL-8828", "nome": "Carla Colaborador", "status": "ativo", "valor": 178.28, "descricao": "Registro sintético de colaborador #3 (fábrica)", "origem": "synthetic", "projeto_id": "prj-b4a659af1d", "email": "carla.colaborador3@exemplo.local", "papel": "admin"}, {"id": 4, "codigo": "COL-4630", "nome": "Diego Colaborador", "status": "concluido", "valor": 136.3, "descricao": "Registro sintético de colaborador #4 (fábrica)", "origem": "synthetic", "projeto_id": "prj-b4a659af1d", "email": "diego.colaborador4@exemplo.local", "papel": "gestor"}, {"id": 5, "codigo": "COL-7519", "nome": "Elena Colaborador", "status": "cancelado", "valor": 395.19, "descricao": "Registro sintético de colaborador #5 (fábrica)", "origem": "synthetic", "projeto_id": "prj-b4a659af1d", "email": "elena.colaborador5@exemplo.local", "papel": "usuario"}, {"id": 6, "codigo": "COL-5097", "nome": "Fábio Colaborador", "status": "pendente", "valor": 410.97, "descricao": "Registro sintético de colaborador #6 (fábrica)", "origem": "synthetic", "projeto_id": "prj-b4a659af1d", "email": "fábio.colaborador6@exemplo.local", "papel": "operador"}, {"id": 7, "codigo": "COL-1473", "nome": "Gisele Colaborador", "status": "pendente", "valor": 134.73, "descricao": "Registro sintético de colaborador #7 (fábrica)", "origem": "synthetic", "projeto_id": "prj-b4a659af1d", "email": "gisele.colaborador7@exemplo.local", "papel": "operador"}, {"id": 8, "codigo": "COL-8301", "nome": "Hugo Colaborador", "status": "pendente", "valor": 93.01, "descricao": "Registro sintético de colaborador #8 (fábrica)", "origem": "synthetic", "projeto_id": "prj-b4a659af1d", "email": "hugo.colaborador8@exemplo.local", "papel": "operador"}], "centro": [{"id": 1, "codigo": "CEN-3931", "nome": "Ana Centro", "status": "cancelado", "valor": 309.31, "descricao": "Registro sintético de centro #1 (fábrica)", "origem": "synthetic", "projeto_id": "prj-b4a659af1d"}, {"id": 2, "codigo": "CEN-4440", "nome": "Bruno Centro", "status": "ativo", "valor": 434.4, "descricao": "Registro sintético de centro #2 (fábrica)", "origem": "synthetic", "projeto_id": "prj-b4a659af1d"}, {"id": 3, "codigo": "CEN-5800", "nome": "Carla Centro", "status": "ativo", "valor": 128.0, "descricao": "Registro sintético de centro #3 (fábrica)", "origem": "synthetic", "projeto_id": "prj-b4a659af1d"}, {"id": 4, "codigo": "CEN-6663", "nome": "Diego Centro", "status": "cancelado", "valor": 486.63, "descricao": "Registro sintético de centro #4 (fábrica)", "origem": "synthetic", "projeto_id": "prj-b4a659af1d"}, {"id": 5, "codigo": "CEN-4953", "nome": "Elena Centro", "status": "pendente", "valor": 309.53, "descricao": "Registro sintético de centro #5 (fábrica)", "origem": "synthetic", "projeto_id": "prj-b4a659af1d"}, {"id": 6, "codigo": "CEN-8345", "nome": "Fábio Centro", "status": "pendente", "valor": 73.45, "descricao": "Registro sintético de centro #6 (fábrica)", "origem": "synthetic", "projeto_id": "prj-b4a659af1d"}, {"id": 7, "codigo": "CEN-5981", "nome": "Gisele Centro", "status": "pendente", "valor": 439.81, "descricao": "Registro sintético de centro #7 (fábrica)", "origem": "synthetic", "projeto_id": "prj-b4a659af1d"}, {"id": 8, "codigo": "CEN-9166", "nome": "Hugo Centro", "status": "concluido", "valor": 471.66, "descricao": "Registro sintético de centro #8 (fábrica)", "origem": "synthetic", "projeto_id": "prj-b4a659af1d"}]}''')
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
