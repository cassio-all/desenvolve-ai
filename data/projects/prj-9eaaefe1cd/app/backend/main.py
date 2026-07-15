"""Backend gerado por projeto (FastAPI) — CRUD do domínio sobre o seed.

Implementa o contrato: list/create/get/update/delete por entidade, com validação das
regras de negócio (obrigatórios, valor > 0) e erros em application/problem+json.
"""
from __future__ import annotations

import json
from pathlib import Path

from fastapi import FastAPI, Response
from fastapi.responses import JSONResponse

app = FastAPI(title='Problema, dor, impacto e urgencia no reembolso')

_SEED_EMBEDDED = json.loads(r'''{"reembolso": [{"id": 1, "codigo": "REE-5745", "nome": "Ana Reembolso", "status": "pendente", "valor": 97.45, "descricao": "Registro sintético de reembolso #1 (fábrica)", "origem": "synthetic", "projeto_id": "prj-9eaaefe1cd"}, {"id": 2, "codigo": "REE-4255", "nome": "Bruno Reembolso", "status": "cancelado", "valor": 502.55, "descricao": "Registro sintético de reembolso #2 (fábrica)", "origem": "synthetic", "projeto_id": "prj-9eaaefe1cd"}, {"id": 3, "codigo": "REE-5219", "nome": "Carla Reembolso", "status": "cancelado", "valor": 112.19, "descricao": "Registro sintético de reembolso #3 (fábrica)", "origem": "synthetic", "projeto_id": "prj-9eaaefe1cd"}, {"id": 4, "codigo": "REE-2311", "nome": "Diego Reembolso", "status": "cancelado", "valor": 243.11, "descricao": "Registro sintético de reembolso #4 (fábrica)", "origem": "synthetic", "projeto_id": "prj-9eaaefe1cd"}, {"id": 5, "codigo": "REE-9764", "nome": "Elena Reembolso", "status": "ativo", "valor": 137.64, "descricao": "Registro sintético de reembolso #5 (fábrica)", "origem": "synthetic", "projeto_id": "prj-9eaaefe1cd"}, {"id": 6, "codigo": "REE-1420", "nome": "Fábio Reembolso", "status": "ativo", "valor": 304.2, "descricao": "Registro sintético de reembolso #6 (fábrica)", "origem": "synthetic", "projeto_id": "prj-9eaaefe1cd"}, {"id": 7, "codigo": "REE-4022", "nome": "Gisele Reembolso", "status": "concluido", "valor": 180.22, "descricao": "Registro sintético de reembolso #7 (fábrica)", "origem": "synthetic", "projeto_id": "prj-9eaaefe1cd"}, {"id": 8, "codigo": "REE-1532", "nome": "Hugo Reembolso", "status": "ativo", "valor": 435.32, "descricao": "Registro sintético de reembolso #8 (fábrica)", "origem": "synthetic", "projeto_id": "prj-9eaaefe1cd"}], "despesa": [{"id": 1, "codigo": "DES-3785", "nome": "Ana Despesa", "status": "pendente", "valor": 77.85, "descricao": "Registro sintético de despesa #1 (fábrica)", "origem": "synthetic", "projeto_id": "prj-9eaaefe1cd"}, {"id": 2, "codigo": "DES-3022", "nome": "Bruno Despesa", "status": "concluido", "valor": 400.22, "descricao": "Registro sintético de despesa #2 (fábrica)", "origem": "synthetic", "projeto_id": "prj-9eaaefe1cd"}, {"id": 3, "codigo": "DES-3169", "nome": "Carla Despesa", "status": "pendente", "valor": 111.69, "descricao": "Registro sintético de despesa #3 (fábrica)", "origem": "synthetic", "projeto_id": "prj-9eaaefe1cd"}, {"id": 4, "codigo": "DES-6837", "nome": "Diego Despesa", "status": "pendente", "valor": 68.37, "descricao": "Registro sintético de despesa #4 (fábrica)", "origem": "synthetic", "projeto_id": "prj-9eaaefe1cd"}, {"id": 5, "codigo": "DES-1193", "nome": "Elena Despesa", "status": "pendente", "valor": 311.93, "descricao": "Registro sintético de despesa #5 (fábrica)", "origem": "synthetic", "projeto_id": "prj-9eaaefe1cd"}, {"id": 6, "codigo": "DES-2459", "nome": "Fábio Despesa", "status": "cancelado", "valor": 364.59, "descricao": "Registro sintético de despesa #6 (fábrica)", "origem": "synthetic", "projeto_id": "prj-9eaaefe1cd"}, {"id": 7, "codigo": "DES-7449", "nome": "Gisele Despesa", "status": "pendente", "valor": 114.49, "descricao": "Registro sintético de despesa #7 (fábrica)", "origem": "synthetic", "projeto_id": "prj-9eaaefe1cd"}, {"id": 8, "codigo": "DES-8695", "nome": "Hugo Despesa", "status": "cancelado", "valor": 266.95, "descricao": "Registro sintético de despesa #8 (fábrica)", "origem": "synthetic", "projeto_id": "prj-9eaaefe1cd"}], "colaborador": [{"id": 1, "codigo": "COL-2053", "nome": "Ana Colaborador", "status": "pendente", "valor": 70.53, "descricao": "Registro sintético de colaborador #1 (fábrica)", "origem": "synthetic", "projeto_id": "prj-9eaaefe1cd", "email": "ana.colaborador1@exemplo.local", "papel": "operador"}, {"id": 2, "codigo": "COL-1799", "nome": "Bruno Colaborador", "status": "cancelado", "valor": 177.99, "descricao": "Registro sintético de colaborador #2 (fábrica)", "origem": "synthetic", "projeto_id": "prj-9eaaefe1cd", "email": "bruno.colaborador2@exemplo.local", "papel": "usuario"}, {"id": 3, "codigo": "COL-9900", "nome": "Carla Colaborador", "status": "ativo", "valor": 99.0, "descricao": "Registro sintético de colaborador #3 (fábrica)", "origem": "synthetic", "projeto_id": "prj-9eaaefe1cd", "email": "carla.colaborador3@exemplo.local", "papel": "admin"}, {"id": 4, "codigo": "COL-6474", "nome": "Diego Colaborador", "status": "concluido", "valor": 154.74, "descricao": "Registro sintético de colaborador #4 (fábrica)", "origem": "synthetic", "projeto_id": "prj-9eaaefe1cd", "email": "diego.colaborador4@exemplo.local", "papel": "gestor"}, {"id": 5, "codigo": "COL-1623", "nome": "Elena Colaborador", "status": "cancelado", "valor": 316.23, "descricao": "Registro sintético de colaborador #5 (fábrica)", "origem": "synthetic", "projeto_id": "prj-9eaaefe1cd", "email": "elena.colaborador5@exemplo.local", "papel": "usuario"}, {"id": 6, "codigo": "COL-9806", "nome": "Fábio Colaborador", "status": "concluido", "valor": 138.06, "descricao": "Registro sintético de colaborador #6 (fábrica)", "origem": "synthetic", "projeto_id": "prj-9eaaefe1cd", "email": "fábio.colaborador6@exemplo.local", "papel": "gestor"}, {"id": 7, "codigo": "COL-2214", "nome": "Gisele Colaborador", "status": "concluido", "valor": 322.14, "descricao": "Registro sintético de colaborador #7 (fábrica)", "origem": "synthetic", "projeto_id": "prj-9eaaefe1cd", "email": "gisele.colaborador7@exemplo.local", "papel": "gestor"}, {"id": 8, "codigo": "COL-8727", "nome": "Hugo Colaborador", "status": "cancelado", "valor": 207.27, "descricao": "Registro sintético de colaborador #8 (fábrica)", "origem": "synthetic", "projeto_id": "prj-9eaaefe1cd", "email": "hugo.colaborador8@exemplo.local", "papel": "usuario"}]}''')
_VALIDATION = json.loads(r'''{"reembolso": {"required": ["nome", "valor"], "positive": ["valor"]}, "despesa": {"required": ["nome", "valor"], "positive": ["valor"]}, "colaborador": {"required": ["nome", "valor", "email"], "positive": ["valor"]}}''')
ENTITY_SLUGS = json.loads(r'''[["reembolso", "reembolso"], ["despesa", "despesa"], ["colaborador", "colaborador"]]''')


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
