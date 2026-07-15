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

_SEED_EMBEDDED = json.loads(r'''{"reembolso": [{"id": 1, "codigo": "REE-8266", "nome": "Ana Reembolso", "status": "concluido", "valor": 312.66, "descricao": "Registro sintético de reembolso #1 (fábrica)", "origem": "synthetic", "projeto_id": "prj-94f01f8b44"}, {"id": 2, "codigo": "REE-9284", "nome": "Bruno Reembolso", "status": "ativo", "valor": 262.84, "descricao": "Registro sintético de reembolso #2 (fábrica)", "origem": "synthetic", "projeto_id": "prj-94f01f8b44"}, {"id": 3, "codigo": "REE-2918", "nome": "Carla Reembolso", "status": "concluido", "valor": 99.18, "descricao": "Registro sintético de reembolso #3 (fábrica)", "origem": "synthetic", "projeto_id": "prj-94f01f8b44"}, {"id": 4, "codigo": "REE-5603", "nome": "Diego Reembolso", "status": "cancelado", "valor": 226.03, "descricao": "Registro sintético de reembolso #4 (fábrica)", "origem": "synthetic", "projeto_id": "prj-94f01f8b44"}, {"id": 5, "codigo": "REE-6725", "nome": "Elena Reembolso", "status": "pendente", "valor": 197.25, "descricao": "Registro sintético de reembolso #5 (fábrica)", "origem": "synthetic", "projeto_id": "prj-94f01f8b44"}, {"id": 6, "codigo": "REE-3460", "nome": "Fábio Reembolso", "status": "ativo", "valor": 394.6, "descricao": "Registro sintético de reembolso #6 (fábrica)", "origem": "synthetic", "projeto_id": "prj-94f01f8b44"}, {"id": 7, "codigo": "REE-1739", "nome": "Gisele Reembolso", "status": "cancelado", "valor": 267.39, "descricao": "Registro sintético de reembolso #7 (fábrica)", "origem": "synthetic", "projeto_id": "prj-94f01f8b44"}, {"id": 8, "codigo": "REE-7386", "nome": "Hugo Reembolso", "status": "concluido", "valor": 193.86, "descricao": "Registro sintético de reembolso #8 (fábrica)", "origem": "synthetic", "projeto_id": "prj-94f01f8b44"}], "despesa": [{"id": 1, "codigo": "DES-3874", "nome": "Ana Despesa", "status": "concluido", "valor": 278.74, "descricao": "Registro sintético de despesa #1 (fábrica)", "origem": "synthetic", "projeto_id": "prj-94f01f8b44"}, {"id": 2, "codigo": "DES-7962", "nome": "Bruno Despesa", "status": "concluido", "valor": 339.62, "descricao": "Registro sintético de despesa #2 (fábrica)", "origem": "synthetic", "projeto_id": "prj-94f01f8b44"}, {"id": 3, "codigo": "DES-4638", "nome": "Carla Despesa", "status": "concluido", "valor": 346.38, "descricao": "Registro sintético de despesa #3 (fábrica)", "origem": "synthetic", "projeto_id": "prj-94f01f8b44"}, {"id": 4, "codigo": "DES-4001", "nome": "Diego Despesa", "status": "pendente", "valor": 400.01, "descricao": "Registro sintético de despesa #4 (fábrica)", "origem": "synthetic", "projeto_id": "prj-94f01f8b44"}, {"id": 5, "codigo": "DES-2989", "nome": "Elena Despesa", "status": "pendente", "valor": 109.89, "descricao": "Registro sintético de despesa #5 (fábrica)", "origem": "synthetic", "projeto_id": "prj-94f01f8b44"}, {"id": 6, "codigo": "DES-9640", "nome": "Fábio Despesa", "status": "ativo", "valor": 66.4, "descricao": "Registro sintético de despesa #6 (fábrica)", "origem": "synthetic", "projeto_id": "prj-94f01f8b44"}, {"id": 7, "codigo": "DES-1815", "nome": "Gisele Despesa", "status": "cancelado", "valor": 308.15, "descricao": "Registro sintético de despesa #7 (fábrica)", "origem": "synthetic", "projeto_id": "prj-94f01f8b44"}, {"id": 8, "codigo": "DES-7990", "nome": "Hugo Despesa", "status": "concluido", "valor": 329.9, "descricao": "Registro sintético de despesa #8 (fábrica)", "origem": "synthetic", "projeto_id": "prj-94f01f8b44"}], "colaborador": [{"id": 1, "codigo": "COL-3252", "nome": "Ana Colaborador", "status": "ativo", "valor": 212.52, "descricao": "Registro sintético de colaborador #1 (fábrica)", "origem": "synthetic", "projeto_id": "prj-94f01f8b44", "email": "ana.colaborador1@exemplo.local", "papel": "admin"}, {"id": 2, "codigo": "COL-6146", "nome": "Bruno Colaborador", "status": "concluido", "valor": 231.46, "descricao": "Registro sintético de colaborador #2 (fábrica)", "origem": "synthetic", "projeto_id": "prj-94f01f8b44", "email": "bruno.colaborador2@exemplo.local", "papel": "gestor"}, {"id": 3, "codigo": "COL-9850", "nome": "Carla Colaborador", "status": "concluido", "valor": 28.5, "descricao": "Registro sintético de colaborador #3 (fábrica)", "origem": "synthetic", "projeto_id": "prj-94f01f8b44", "email": "carla.colaborador3@exemplo.local", "papel": "gestor"}, {"id": 4, "codigo": "COL-6209", "nome": "Diego Colaborador", "status": "pendente", "valor": 332.09, "descricao": "Registro sintético de colaborador #4 (fábrica)", "origem": "synthetic", "projeto_id": "prj-94f01f8b44", "email": "diego.colaborador4@exemplo.local", "papel": "operador"}, {"id": 5, "codigo": "COL-2427", "nome": "Elena Colaborador", "status": "cancelado", "valor": 384.27, "descricao": "Registro sintético de colaborador #5 (fábrica)", "origem": "synthetic", "projeto_id": "prj-94f01f8b44", "email": "elena.colaborador5@exemplo.local", "papel": "usuario"}, {"id": 6, "codigo": "COL-4691", "nome": "Fábio Colaborador", "status": "cancelado", "valor": 26.91, "descricao": "Registro sintético de colaborador #6 (fábrica)", "origem": "synthetic", "projeto_id": "prj-94f01f8b44", "email": "fábio.colaborador6@exemplo.local", "papel": "usuario"}, {"id": 7, "codigo": "COL-8184", "nome": "Gisele Colaborador", "status": "ativo", "valor": 251.84, "descricao": "Registro sintético de colaborador #7 (fábrica)", "origem": "synthetic", "projeto_id": "prj-94f01f8b44", "email": "gisele.colaborador7@exemplo.local", "papel": "admin"}, {"id": 8, "codigo": "COL-5777", "nome": "Hugo Colaborador", "status": "pendente", "valor": 337.77, "descricao": "Registro sintético de colaborador #8 (fábrica)", "origem": "synthetic", "projeto_id": "prj-94f01f8b44", "email": "hugo.colaborador8@exemplo.local", "papel": "operador"}], "centro": [{"id": 1, "codigo": "CEN-8953", "nome": "Ana Centro", "status": "pendente", "valor": 129.53, "descricao": "Registro sintético de centro #1 (fábrica)", "origem": "synthetic", "projeto_id": "prj-94f01f8b44"}, {"id": 2, "codigo": "CEN-5502", "nome": "Bruno Centro", "status": "concluido", "valor": 275.02, "descricao": "Registro sintético de centro #2 (fábrica)", "origem": "synthetic", "projeto_id": "prj-94f01f8b44"}, {"id": 3, "codigo": "CEN-6190", "nome": "Carla Centro", "status": "concluido", "valor": 351.9, "descricao": "Registro sintético de centro #3 (fábrica)", "origem": "synthetic", "projeto_id": "prj-94f01f8b44"}, {"id": 4, "codigo": "CEN-8074", "nome": "Diego Centro", "status": "concluido", "valor": 240.74, "descricao": "Registro sintético de centro #4 (fábrica)", "origem": "synthetic", "projeto_id": "prj-94f01f8b44"}, {"id": 5, "codigo": "CEN-2932", "nome": "Elena Centro", "status": "ativo", "valor": 69.32, "descricao": "Registro sintético de centro #5 (fábrica)", "origem": "synthetic", "projeto_id": "prj-94f01f8b44"}, {"id": 6, "codigo": "CEN-7284", "nome": "Fábio Centro", "status": "ativo", "valor": 72.84, "descricao": "Registro sintético de centro #6 (fábrica)", "origem": "synthetic", "projeto_id": "prj-94f01f8b44"}, {"id": 7, "codigo": "CEN-2464", "nome": "Gisele Centro", "status": "ativo", "valor": 134.64, "descricao": "Registro sintético de centro #7 (fábrica)", "origem": "synthetic", "projeto_id": "prj-94f01f8b44"}, {"id": 8, "codigo": "CEN-2144", "nome": "Hugo Centro", "status": "ativo", "valor": 241.44, "descricao": "Registro sintético de centro #8 (fábrica)", "origem": "synthetic", "projeto_id": "prj-94f01f8b44"}]}''')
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
