"""Backend gerado por projeto (FastAPI) — CRUD do domínio sobre o seed.

Implementa o contrato: list/create/get/update/delete por entidade, com validação das
regras de negócio (obrigatórios, valor > 0) e erros em application/problem+json.
"""
from __future__ import annotations

import json
from pathlib import Path

from fastapi import FastAPI, Response
from fastapi.responses import JSONResponse

app = FastAPI(title='Portal de Reembolsos. Problema: colaboradores perdem horas')

_SEED_EMBEDDED = json.loads(r'''{"nota": [{"id": 1, "codigo": "NOT-4085", "nome": "Ana Nota", "status": "pendente", "valor": 430.85, "descricao": "Registro sintético de nota #1 (fábrica)", "origem": "synthetic", "projeto_id": "prj-dce0ea3ead"}, {"id": 2, "codigo": "NOT-7901", "nome": "Bruno Nota", "status": "pendente", "valor": 279.01, "descricao": "Registro sintético de nota #2 (fábrica)", "origem": "synthetic", "projeto_id": "prj-dce0ea3ead"}, {"id": 3, "codigo": "NOT-7607", "nome": "Carla Nota", "status": "cancelado", "valor": 406.07, "descricao": "Registro sintético de nota #3 (fábrica)", "origem": "synthetic", "projeto_id": "prj-dce0ea3ead"}, {"id": 4, "codigo": "NOT-5715", "nome": "Diego Nota", "status": "cancelado", "valor": 217.15, "descricao": "Registro sintético de nota #4 (fábrica)", "origem": "synthetic", "projeto_id": "prj-dce0ea3ead"}, {"id": 5, "codigo": "NOT-4350", "nome": "Elena Nota", "status": "concluido", "valor": 23.5, "descricao": "Registro sintético de nota #5 (fábrica)", "origem": "synthetic", "projeto_id": "prj-dce0ea3ead"}, {"id": 6, "codigo": "NOT-9025", "nome": "Fábio Nota", "status": "pendente", "valor": 110.25, "descricao": "Registro sintético de nota #6 (fábrica)", "origem": "synthetic", "projeto_id": "prj-dce0ea3ead"}, {"id": 7, "codigo": "NOT-7711", "nome": "Gisele Nota", "status": "cancelado", "valor": 207.11, "descricao": "Registro sintético de nota #7 (fábrica)", "origem": "synthetic", "projeto_id": "prj-dce0ea3ead"}, {"id": 8, "codigo": "NOT-3809", "nome": "Hugo Nota", "status": "pendente", "valor": 458.09, "descricao": "Registro sintético de nota #8 (fábrica)", "origem": "synthetic", "projeto_id": "prj-dce0ea3ead"}], "colaborador": [{"id": 1, "codigo": "COL-1651", "nome": "Ana Colaborador", "status": "cancelado", "valor": 246.51, "descricao": "Registro sintético de colaborador #1 (fábrica)", "origem": "synthetic", "projeto_id": "prj-dce0ea3ead", "email": "ana.colaborador1@exemplo.local", "papel": "usuario"}, {"id": 2, "codigo": "COL-7575", "nome": "Bruno Colaborador", "status": "cancelado", "valor": 155.75, "descricao": "Registro sintético de colaborador #2 (fábrica)", "origem": "synthetic", "projeto_id": "prj-dce0ea3ead", "email": "bruno.colaborador2@exemplo.local", "papel": "usuario"}, {"id": 3, "codigo": "COL-5337", "nome": "Carla Colaborador", "status": "pendente", "valor": 263.37, "descricao": "Registro sintético de colaborador #3 (fábrica)", "origem": "synthetic", "projeto_id": "prj-dce0ea3ead", "email": "carla.colaborador3@exemplo.local", "papel": "operador"}, {"id": 4, "codigo": "COL-1627", "nome": "Diego Colaborador", "status": "cancelado", "valor": 206.27, "descricao": "Registro sintético de colaborador #4 (fábrica)", "origem": "synthetic", "projeto_id": "prj-dce0ea3ead", "email": "diego.colaborador4@exemplo.local", "papel": "usuario"}, {"id": 5, "codigo": "COL-4624", "nome": "Elena Colaborador", "status": "ativo", "valor": 226.24, "descricao": "Registro sintético de colaborador #5 (fábrica)", "origem": "synthetic", "projeto_id": "prj-dce0ea3ead", "email": "elena.colaborador5@exemplo.local", "papel": "admin"}, {"id": 6, "codigo": "COL-3341", "nome": "Fábio Colaborador", "status": "pendente", "valor": 203.41, "descricao": "Registro sintético de colaborador #6 (fábrica)", "origem": "synthetic", "projeto_id": "prj-dce0ea3ead", "email": "fábio.colaborador6@exemplo.local", "papel": "operador"}, {"id": 7, "codigo": "COL-7246", "nome": "Gisele Colaborador", "status": "concluido", "valor": 102.46, "descricao": "Registro sintético de colaborador #7 (fábrica)", "origem": "synthetic", "projeto_id": "prj-dce0ea3ead", "email": "gisele.colaborador7@exemplo.local", "papel": "gestor"}, {"id": 8, "codigo": "COL-7991", "nome": "Hugo Colaborador", "status": "cancelado", "valor": 399.91, "descricao": "Registro sintético de colaborador #8 (fábrica)", "origem": "synthetic", "projeto_id": "prj-dce0ea3ead", "email": "hugo.colaborador8@exemplo.local", "papel": "usuario"}], "valor": [{"id": 1, "codigo": "VAL-7485", "nome": "Ana Valor", "status": "pendente", "valor": 304.85, "descricao": "Registro sintético de valor #1 (fábrica)", "origem": "synthetic", "projeto_id": "prj-dce0ea3ead"}, {"id": 2, "codigo": "VAL-1989", "nome": "Bruno Valor", "status": "pendente", "valor": 509.89, "descricao": "Registro sintético de valor #2 (fábrica)", "origem": "synthetic", "projeto_id": "prj-dce0ea3ead"}, {"id": 3, "codigo": "VAL-1483", "nome": "Carla Valor", "status": "cancelado", "valor": 34.83, "descricao": "Registro sintético de valor #3 (fábrica)", "origem": "synthetic", "projeto_id": "prj-dce0ea3ead"}, {"id": 4, "codigo": "VAL-1668", "nome": "Diego Valor", "status": "ativo", "valor": 386.68, "descricao": "Registro sintético de valor #4 (fábrica)", "origem": "synthetic", "projeto_id": "prj-dce0ea3ead"}, {"id": 5, "codigo": "VAL-5723", "nome": "Elena Valor", "status": "cancelado", "valor": 207.23, "descricao": "Registro sintético de valor #5 (fábrica)", "origem": "synthetic", "projeto_id": "prj-dce0ea3ead"}, {"id": 6, "codigo": "VAL-8206", "nome": "Fábio Valor", "status": "concluido", "valor": 462.06, "descricao": "Registro sintético de valor #6 (fábrica)", "origem": "synthetic", "projeto_id": "prj-dce0ea3ead"}, {"id": 7, "codigo": "VAL-7466", "nome": "Gisele Valor", "status": "concluido", "valor": 244.66, "descricao": "Registro sintético de valor #7 (fábrica)", "origem": "synthetic", "projeto_id": "prj-dce0ea3ead"}, {"id": 8, "codigo": "VAL-4771", "nome": "Hugo Valor", "status": "cancelado", "valor": 67.71, "descricao": "Registro sintético de valor #8 (fábrica)", "origem": "synthetic", "projeto_id": "prj-dce0ea3ead"}], "centro": [{"id": 1, "codigo": "CEN-8563", "nome": "Ana Centro", "status": "cancelado", "valor": 155.63, "descricao": "Registro sintético de centro #1 (fábrica)", "origem": "synthetic", "projeto_id": "prj-dce0ea3ead"}, {"id": 2, "codigo": "CEN-4429", "nome": "Bruno Centro", "status": "pendente", "valor": 314.29, "descricao": "Registro sintético de centro #2 (fábrica)", "origem": "synthetic", "projeto_id": "prj-dce0ea3ead"}, {"id": 3, "codigo": "CEN-6613", "nome": "Carla Centro", "status": "pendente", "valor": 46.13, "descricao": "Registro sintético de centro #3 (fábrica)", "origem": "synthetic", "projeto_id": "prj-dce0ea3ead"}, {"id": 4, "codigo": "CEN-1004", "nome": "Diego Centro", "status": "ativo", "valor": 130.04, "descricao": "Registro sintético de centro #4 (fábrica)", "origem": "synthetic", "projeto_id": "prj-dce0ea3ead"}, {"id": 5, "codigo": "CEN-2543", "nome": "Elena Centro", "status": "cancelado", "valor": 335.43, "descricao": "Registro sintético de centro #5 (fábrica)", "origem": "synthetic", "projeto_id": "prj-dce0ea3ead"}, {"id": 6, "codigo": "CEN-2539", "nome": "Fábio Centro", "status": "cancelado", "valor": 235.39, "descricao": "Registro sintético de centro #6 (fábrica)", "origem": "synthetic", "projeto_id": "prj-dce0ea3ead"}, {"id": 7, "codigo": "CEN-3083", "nome": "Gisele Centro", "status": "cancelado", "valor": 380.83, "descricao": "Registro sintético de centro #7 (fábrica)", "origem": "synthetic", "projeto_id": "prj-dce0ea3ead"}, {"id": 8, "codigo": "CEN-1584", "nome": "Hugo Centro", "status": "ativo", "valor": 295.84, "descricao": "Registro sintético de centro #8 (fábrica)", "origem": "synthetic", "projeto_id": "prj-dce0ea3ead"}]}''')
_VALIDATION = json.loads(r'''{"nota": {"required": ["nome", "valor"], "positive": ["valor"]}, "colaborador": {"required": ["nome", "valor", "email"], "positive": ["valor"]}, "valor": {"required": ["nome", "valor"], "positive": ["valor"]}, "centro": {"required": ["nome", "valor"], "positive": ["valor"]}}''')
ENTITY_SLUGS = json.loads(r'''[["nota", "nota"], ["colaborador", "colaborador"], ["valor", "valor"], ["centro", "centro"]]''')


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
