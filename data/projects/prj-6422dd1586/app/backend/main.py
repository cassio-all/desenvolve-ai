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

_SEED_EMBEDDED = json.loads(r'''{"reembolso": [{"id": 1, "codigo": "REE-7820", "nome": "Ana Reembolso", "status": "ativo", "valor": 388.2, "descricao": "Registro sintético de reembolso #1 (fábrica)", "origem": "synthetic", "projeto_id": "prj-6422dd1586"}, {"id": 2, "codigo": "REE-6057", "nome": "Bruno Reembolso", "status": "pendente", "valor": 90.57, "descricao": "Registro sintético de reembolso #2 (fábrica)", "origem": "synthetic", "projeto_id": "prj-6422dd1586"}, {"id": 3, "codigo": "REE-2709", "nome": "Carla Reembolso", "status": "pendente", "valor": 167.09, "descricao": "Registro sintético de reembolso #3 (fábrica)", "origem": "synthetic", "projeto_id": "prj-6422dd1586"}, {"id": 4, "codigo": "REE-5145", "nome": "Diego Reembolso", "status": "pendente", "valor": 341.45, "descricao": "Registro sintético de reembolso #4 (fábrica)", "origem": "synthetic", "projeto_id": "prj-6422dd1586"}, {"id": 5, "codigo": "REE-9917", "nome": "Elena Reembolso", "status": "pendente", "valor": 229.17, "descricao": "Registro sintético de reembolso #5 (fábrica)", "origem": "synthetic", "projeto_id": "prj-6422dd1586"}, {"id": 6, "codigo": "REE-8145", "nome": "Fábio Reembolso", "status": "pendente", "valor": 51.45, "descricao": "Registro sintético de reembolso #6 (fábrica)", "origem": "synthetic", "projeto_id": "prj-6422dd1586"}, {"id": 7, "codigo": "REE-8945", "nome": "Gisele Reembolso", "status": "pendente", "valor": 159.45, "descricao": "Registro sintético de reembolso #7 (fábrica)", "origem": "synthetic", "projeto_id": "prj-6422dd1586"}, {"id": 8, "codigo": "REE-4503", "nome": "Hugo Reembolso", "status": "cancelado", "valor": 15.03, "descricao": "Registro sintético de reembolso #8 (fábrica)", "origem": "synthetic", "projeto_id": "prj-6422dd1586"}], "despesa": [{"id": 1, "codigo": "DES-2570", "nome": "Ana Despesa", "status": "concluido", "valor": 455.7, "descricao": "Registro sintético de despesa #1 (fábrica)", "origem": "synthetic", "projeto_id": "prj-6422dd1586"}, {"id": 2, "codigo": "DES-7820", "nome": "Bruno Despesa", "status": "ativo", "valor": 478.2, "descricao": "Registro sintético de despesa #2 (fábrica)", "origem": "synthetic", "projeto_id": "prj-6422dd1586"}, {"id": 3, "codigo": "DES-4407", "nome": "Carla Despesa", "status": "cancelado", "valor": 394.07, "descricao": "Registro sintético de despesa #3 (fábrica)", "origem": "synthetic", "projeto_id": "prj-6422dd1586"}, {"id": 4, "codigo": "DES-6303", "nome": "Diego Despesa", "status": "cancelado", "valor": 353.03, "descricao": "Registro sintético de despesa #4 (fábrica)", "origem": "synthetic", "projeto_id": "prj-6422dd1586"}, {"id": 5, "codigo": "DES-8000", "nome": "Elena Despesa", "status": "ativo", "valor": 410.0, "descricao": "Registro sintético de despesa #5 (fábrica)", "origem": "synthetic", "projeto_id": "prj-6422dd1586"}, {"id": 6, "codigo": "DES-8614", "nome": "Fábio Despesa", "status": "concluido", "valor": 386.14, "descricao": "Registro sintético de despesa #6 (fábrica)", "origem": "synthetic", "projeto_id": "prj-6422dd1586"}, {"id": 7, "codigo": "DES-4697", "nome": "Gisele Despesa", "status": "pendente", "valor": 346.97, "descricao": "Registro sintético de despesa #7 (fábrica)", "origem": "synthetic", "projeto_id": "prj-6422dd1586"}, {"id": 8, "codigo": "DES-4528", "nome": "Hugo Despesa", "status": "ativo", "valor": 425.28, "descricao": "Registro sintético de despesa #8 (fábrica)", "origem": "synthetic", "projeto_id": "prj-6422dd1586"}], "colaborador": [{"id": 1, "codigo": "COL-2956", "nome": "Ana Colaborador", "status": "ativo", "valor": 489.56, "descricao": "Registro sintético de colaborador #1 (fábrica)", "origem": "synthetic", "projeto_id": "prj-6422dd1586", "email": "ana.colaborador1@exemplo.local", "papel": "admin"}, {"id": 2, "codigo": "COL-9718", "nome": "Bruno Colaborador", "status": "concluido", "valor": 497.18, "descricao": "Registro sintético de colaborador #2 (fábrica)", "origem": "synthetic", "projeto_id": "prj-6422dd1586", "email": "bruno.colaborador2@exemplo.local", "papel": "gestor"}, {"id": 3, "codigo": "COL-5935", "nome": "Carla Colaborador", "status": "cancelado", "valor": 389.35, "descricao": "Registro sintético de colaborador #3 (fábrica)", "origem": "synthetic", "projeto_id": "prj-6422dd1586", "email": "carla.colaborador3@exemplo.local", "papel": "usuario"}, {"id": 4, "codigo": "COL-8292", "nome": "Diego Colaborador", "status": "ativo", "valor": 342.92, "descricao": "Registro sintético de colaborador #4 (fábrica)", "origem": "synthetic", "projeto_id": "prj-6422dd1586", "email": "diego.colaborador4@exemplo.local", "papel": "admin"}, {"id": 5, "codigo": "COL-5340", "nome": "Elena Colaborador", "status": "ativo", "valor": 453.4, "descricao": "Registro sintético de colaborador #5 (fábrica)", "origem": "synthetic", "projeto_id": "prj-6422dd1586", "email": "elena.colaborador5@exemplo.local", "papel": "admin"}, {"id": 6, "codigo": "COL-1011", "nome": "Fábio Colaborador", "status": "cancelado", "valor": 160.11, "descricao": "Registro sintético de colaborador #6 (fábrica)", "origem": "synthetic", "projeto_id": "prj-6422dd1586", "email": "fábio.colaborador6@exemplo.local", "papel": "usuario"}, {"id": 7, "codigo": "COL-9788", "nome": "Gisele Colaborador", "status": "ativo", "valor": 167.88, "descricao": "Registro sintético de colaborador #7 (fábrica)", "origem": "synthetic", "projeto_id": "prj-6422dd1586", "email": "gisele.colaborador7@exemplo.local", "papel": "admin"}, {"id": 8, "codigo": "COL-7050", "nome": "Hugo Colaborador", "status": "concluido", "valor": 310.5, "descricao": "Registro sintético de colaborador #8 (fábrica)", "origem": "synthetic", "projeto_id": "prj-6422dd1586", "email": "hugo.colaborador8@exemplo.local", "papel": "gestor"}], "centro": [{"id": 1, "codigo": "CEN-1632", "nome": "Ana Centro", "status": "ativo", "valor": 316.32, "descricao": "Registro sintético de centro #1 (fábrica)", "origem": "synthetic", "projeto_id": "prj-6422dd1586"}, {"id": 2, "codigo": "CEN-8371", "nome": "Bruno Centro", "status": "cancelado", "valor": 43.71, "descricao": "Registro sintético de centro #2 (fábrica)", "origem": "synthetic", "projeto_id": "prj-6422dd1586"}, {"id": 3, "codigo": "CEN-8688", "nome": "Carla Centro", "status": "ativo", "valor": 456.88, "descricao": "Registro sintético de centro #3 (fábrica)", "origem": "synthetic", "projeto_id": "prj-6422dd1586"}, {"id": 4, "codigo": "CEN-3106", "nome": "Diego Centro", "status": "concluido", "valor": 201.06, "descricao": "Registro sintético de centro #4 (fábrica)", "origem": "synthetic", "projeto_id": "prj-6422dd1586"}, {"id": 5, "codigo": "CEN-3452", "nome": "Elena Centro", "status": "ativo", "valor": 184.52, "descricao": "Registro sintético de centro #5 (fábrica)", "origem": "synthetic", "projeto_id": "prj-6422dd1586"}, {"id": 6, "codigo": "CEN-7161", "nome": "Fábio Centro", "status": "pendente", "valor": 61.61, "descricao": "Registro sintético de centro #6 (fábrica)", "origem": "synthetic", "projeto_id": "prj-6422dd1586"}, {"id": 7, "codigo": "CEN-8590", "nome": "Gisele Centro", "status": "concluido", "valor": 145.9, "descricao": "Registro sintético de centro #7 (fábrica)", "origem": "synthetic", "projeto_id": "prj-6422dd1586"}, {"id": 8, "codigo": "CEN-6732", "nome": "Hugo Centro", "status": "ativo", "valor": 337.32, "descricao": "Registro sintético de centro #8 (fábrica)", "origem": "synthetic", "projeto_id": "prj-6422dd1586"}]}''')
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
