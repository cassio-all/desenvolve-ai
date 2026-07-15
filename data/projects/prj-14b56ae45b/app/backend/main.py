"""Backend gerado por projeto (FastAPI) — CRUD do domínio sobre o seed.

Implementa o contrato: list/create/get/update/delete por entidade, com validação das
regras de negócio (obrigatórios, valor > 0) e erros em application/problem+json.
"""
from __future__ import annotations

import json
from pathlib import Path

from fastapi import FastAPI, Response
from fastapi.responses import JSONResponse

app = FastAPI(title='Portal de Reembolsos corporativos. Problema: hoje os')

_SEED_EMBEDDED = json.loads(r'''{"reembolso": [{"id": 1, "codigo": "REE-1029", "nome": "Ana Reembolso", "status": "pendente", "valor": 100.29, "descricao": "Registro sintético de reembolso #1 (fábrica)", "origem": "synthetic", "projeto_id": "prj-14b56ae45b"}, {"id": 2, "codigo": "REE-7652", "nome": "Bruno Reembolso", "status": "ativo", "valor": 376.52, "descricao": "Registro sintético de reembolso #2 (fábrica)", "origem": "synthetic", "projeto_id": "prj-14b56ae45b"}, {"id": 3, "codigo": "REE-1443", "nome": "Carla Reembolso", "status": "cancelado", "valor": 64.43, "descricao": "Registro sintético de reembolso #3 (fábrica)", "origem": "synthetic", "projeto_id": "prj-14b56ae45b"}, {"id": 4, "codigo": "REE-9728", "nome": "Diego Reembolso", "status": "ativo", "valor": 507.28, "descricao": "Registro sintético de reembolso #4 (fábrica)", "origem": "synthetic", "projeto_id": "prj-14b56ae45b"}, {"id": 5, "codigo": "REE-6545", "nome": "Elena Reembolso", "status": "pendente", "valor": 395.45, "descricao": "Registro sintético de reembolso #5 (fábrica)", "origem": "synthetic", "projeto_id": "prj-14b56ae45b"}, {"id": 6, "codigo": "REE-3407", "nome": "Fábio Reembolso", "status": "cancelado", "valor": 284.07, "descricao": "Registro sintético de reembolso #6 (fábrica)", "origem": "synthetic", "projeto_id": "prj-14b56ae45b"}, {"id": 7, "codigo": "REE-6623", "nome": "Gisele Reembolso", "status": "cancelado", "valor": 176.23, "descricao": "Registro sintético de reembolso #7 (fábrica)", "origem": "synthetic", "projeto_id": "prj-14b56ae45b"}, {"id": 8, "codigo": "REE-3961", "nome": "Hugo Reembolso", "status": "pendente", "valor": 119.61, "descricao": "Registro sintético de reembolso #8 (fábrica)", "origem": "synthetic", "projeto_id": "prj-14b56ae45b"}], "despesa": [{"id": 1, "codigo": "DES-2289", "nome": "Ana Despesa", "status": "pendente", "valor": 52.89, "descricao": "Registro sintético de despesa #1 (fábrica)", "origem": "synthetic", "projeto_id": "prj-14b56ae45b"}, {"id": 2, "codigo": "DES-3056", "nome": "Bruno Despesa", "status": "ativo", "valor": 470.56, "descricao": "Registro sintético de despesa #2 (fábrica)", "origem": "synthetic", "projeto_id": "prj-14b56ae45b"}, {"id": 3, "codigo": "DES-6886", "nome": "Carla Despesa", "status": "concluido", "valor": 398.86, "descricao": "Registro sintético de despesa #3 (fábrica)", "origem": "synthetic", "projeto_id": "prj-14b56ae45b"}, {"id": 4, "codigo": "DES-5297", "nome": "Diego Despesa", "status": "pendente", "valor": 192.97, "descricao": "Registro sintético de despesa #4 (fábrica)", "origem": "synthetic", "projeto_id": "prj-14b56ae45b"}, {"id": 5, "codigo": "DES-6809", "nome": "Elena Despesa", "status": "pendente", "valor": 108.09, "descricao": "Registro sintético de despesa #5 (fábrica)", "origem": "synthetic", "projeto_id": "prj-14b56ae45b"}, {"id": 6, "codigo": "DES-6593", "nome": "Fábio Despesa", "status": "pendente", "valor": 345.93, "descricao": "Registro sintético de despesa #6 (fábrica)", "origem": "synthetic", "projeto_id": "prj-14b56ae45b"}, {"id": 7, "codigo": "DES-7748", "nome": "Gisele Despesa", "status": "ativo", "valor": 337.48, "descricao": "Registro sintético de despesa #7 (fábrica)", "origem": "synthetic", "projeto_id": "prj-14b56ae45b"}, {"id": 8, "codigo": "DES-3876", "nome": "Hugo Despesa", "status": "ativo", "valor": 218.76, "descricao": "Registro sintético de despesa #8 (fábrica)", "origem": "synthetic", "projeto_id": "prj-14b56ae45b"}], "colaborador": [{"id": 1, "codigo": "COL-7590", "nome": "Ana Colaborador", "status": "concluido", "valor": 215.9, "descricao": "Registro sintético de colaborador #1 (fábrica)", "origem": "synthetic", "projeto_id": "prj-14b56ae45b", "email": "ana.colaborador1@exemplo.local", "papel": "gestor"}, {"id": 2, "codigo": "COL-9482", "nome": "Bruno Colaborador", "status": "concluido", "valor": 414.82, "descricao": "Registro sintético de colaborador #2 (fábrica)", "origem": "synthetic", "projeto_id": "prj-14b56ae45b", "email": "bruno.colaborador2@exemplo.local", "papel": "gestor"}, {"id": 3, "codigo": "COL-3053", "nome": "Carla Colaborador", "status": "pendente", "valor": 200.53, "descricao": "Registro sintético de colaborador #3 (fábrica)", "origem": "synthetic", "projeto_id": "prj-14b56ae45b", "email": "carla.colaborador3@exemplo.local", "papel": "operador"}, {"id": 4, "codigo": "COL-1002", "nome": "Diego Colaborador", "status": "concluido", "valor": 400.02, "descricao": "Registro sintético de colaborador #4 (fábrica)", "origem": "synthetic", "projeto_id": "prj-14b56ae45b", "email": "diego.colaborador4@exemplo.local", "papel": "gestor"}, {"id": 5, "codigo": "COL-2317", "nome": "Elena Colaborador", "status": "pendente", "valor": 363.17, "descricao": "Registro sintético de colaborador #5 (fábrica)", "origem": "synthetic", "projeto_id": "prj-14b56ae45b", "email": "elena.colaborador5@exemplo.local", "papel": "operador"}, {"id": 6, "codigo": "COL-5560", "nome": "Fábio Colaborador", "status": "ativo", "valor": 415.6, "descricao": "Registro sintético de colaborador #6 (fábrica)", "origem": "synthetic", "projeto_id": "prj-14b56ae45b", "email": "fábio.colaborador6@exemplo.local", "papel": "admin"}, {"id": 7, "codigo": "COL-2904", "nome": "Gisele Colaborador", "status": "ativo", "valor": 319.04, "descricao": "Registro sintético de colaborador #7 (fábrica)", "origem": "synthetic", "projeto_id": "prj-14b56ae45b", "email": "gisele.colaborador7@exemplo.local", "papel": "admin"}, {"id": 8, "codigo": "COL-2348", "nome": "Hugo Colaborador", "status": "ativo", "valor": 503.48, "descricao": "Registro sintético de colaborador #8 (fábrica)", "origem": "synthetic", "projeto_id": "prj-14b56ae45b", "email": "hugo.colaborador8@exemplo.local", "papel": "admin"}], "centro": [{"id": 1, "codigo": "CEN-7996", "nome": "Ana Centro", "status": "ativo", "valor": 469.96, "descricao": "Registro sintético de centro #1 (fábrica)", "origem": "synthetic", "projeto_id": "prj-14b56ae45b"}, {"id": 2, "codigo": "CEN-6867", "nome": "Bruno Centro", "status": "cancelado", "valor": 58.67, "descricao": "Registro sintético de centro #2 (fábrica)", "origem": "synthetic", "projeto_id": "prj-14b56ae45b"}, {"id": 3, "codigo": "CEN-2423", "nome": "Carla Centro", "status": "cancelado", "valor": 344.23, "descricao": "Registro sintético de centro #3 (fábrica)", "origem": "synthetic", "projeto_id": "prj-14b56ae45b"}, {"id": 4, "codigo": "CEN-3543", "nome": "Diego Centro", "status": "cancelado", "valor": 155.43, "descricao": "Registro sintético de centro #4 (fábrica)", "origem": "synthetic", "projeto_id": "prj-14b56ae45b"}, {"id": 5, "codigo": "CEN-8233", "nome": "Elena Centro", "status": "pendente", "valor": 232.33, "descricao": "Registro sintético de centro #5 (fábrica)", "origem": "synthetic", "projeto_id": "prj-14b56ae45b"}, {"id": 6, "codigo": "CEN-4298", "nome": "Fábio Centro", "status": "concluido", "valor": 432.98, "descricao": "Registro sintético de centro #6 (fábrica)", "origem": "synthetic", "projeto_id": "prj-14b56ae45b"}, {"id": 7, "codigo": "CEN-5120", "nome": "Gisele Centro", "status": "ativo", "valor": 321.2, "descricao": "Registro sintético de centro #7 (fábrica)", "origem": "synthetic", "projeto_id": "prj-14b56ae45b"}, {"id": 8, "codigo": "CEN-3408", "nome": "Hugo Centro", "status": "ativo", "valor": 44.08, "descricao": "Registro sintético de centro #8 (fábrica)", "origem": "synthetic", "projeto_id": "prj-14b56ae45b"}]}''')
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
