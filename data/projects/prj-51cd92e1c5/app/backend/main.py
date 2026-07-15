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

_SEED_EMBEDDED = json.loads(r'''{"nota": [{"id": 1, "codigo": "NOT-4147", "nome": "Ana Nota", "status": "cancelado", "valor": 121.47, "descricao": "Registro sintético de nota #1 (fábrica)", "origem": "synthetic", "projeto_id": "prj-51cd92e1c5"}, {"id": 2, "codigo": "NOT-3366", "nome": "Bruno Nota", "status": "concluido", "valor": 283.66, "descricao": "Registro sintético de nota #2 (fábrica)", "origem": "synthetic", "projeto_id": "prj-51cd92e1c5"}, {"id": 3, "codigo": "NOT-7332", "nome": "Carla Nota", "status": "ativo", "valor": 63.32, "descricao": "Registro sintético de nota #3 (fábrica)", "origem": "synthetic", "projeto_id": "prj-51cd92e1c5"}, {"id": 4, "codigo": "NOT-6584", "nome": "Diego Nota", "status": "ativo", "valor": 325.84, "descricao": "Registro sintético de nota #4 (fábrica)", "origem": "synthetic", "projeto_id": "prj-51cd92e1c5"}, {"id": 5, "codigo": "NOT-1196", "nome": "Elena Nota", "status": "ativo", "valor": 171.96, "descricao": "Registro sintético de nota #5 (fábrica)", "origem": "synthetic", "projeto_id": "prj-51cd92e1c5"}, {"id": 6, "codigo": "NOT-1593", "nome": "Fábio Nota", "status": "pendente", "valor": 35.93, "descricao": "Registro sintético de nota #6 (fábrica)", "origem": "synthetic", "projeto_id": "prj-51cd92e1c5"}, {"id": 7, "codigo": "NOT-6036", "nome": "Gisele Nota", "status": "ativo", "valor": 240.36, "descricao": "Registro sintético de nota #7 (fábrica)", "origem": "synthetic", "projeto_id": "prj-51cd92e1c5"}, {"id": 8, "codigo": "NOT-7582", "nome": "Hugo Nota", "status": "concluido", "valor": 485.82, "descricao": "Registro sintético de nota #8 (fábrica)", "origem": "synthetic", "projeto_id": "prj-51cd92e1c5"}], "colaborador": [{"id": 1, "codigo": "COL-8691", "nome": "Ana Colaborador", "status": "cancelado", "valor": 226.91, "descricao": "Registro sintético de colaborador #1 (fábrica)", "origem": "synthetic", "projeto_id": "prj-51cd92e1c5", "email": "ana.colaborador1@exemplo.local", "papel": "usuario"}, {"id": 2, "codigo": "COL-2359", "nome": "Bruno Colaborador", "status": "cancelado", "valor": 63.59, "descricao": "Registro sintético de colaborador #2 (fábrica)", "origem": "synthetic", "projeto_id": "prj-51cd92e1c5", "email": "bruno.colaborador2@exemplo.local", "papel": "usuario"}, {"id": 3, "codigo": "COL-4098", "nome": "Carla Colaborador", "status": "concluido", "valor": 380.98, "descricao": "Registro sintético de colaborador #3 (fábrica)", "origem": "synthetic", "projeto_id": "prj-51cd92e1c5", "email": "carla.colaborador3@exemplo.local", "papel": "gestor"}, {"id": 4, "codigo": "COL-2036", "nome": "Diego Colaborador", "status": "ativo", "valor": 190.36, "descricao": "Registro sintético de colaborador #4 (fábrica)", "origem": "synthetic", "projeto_id": "prj-51cd92e1c5", "email": "diego.colaborador4@exemplo.local", "papel": "admin"}, {"id": 5, "codigo": "COL-8173", "nome": "Elena Colaborador", "status": "pendente", "valor": 201.73, "descricao": "Registro sintético de colaborador #5 (fábrica)", "origem": "synthetic", "projeto_id": "prj-51cd92e1c5", "email": "elena.colaborador5@exemplo.local", "papel": "operador"}, {"id": 6, "codigo": "COL-7225", "nome": "Fábio Colaborador", "status": "pendente", "valor": 322.25, "descricao": "Registro sintético de colaborador #6 (fábrica)", "origem": "synthetic", "projeto_id": "prj-51cd92e1c5", "email": "fábio.colaborador6@exemplo.local", "papel": "operador"}, {"id": 7, "codigo": "COL-1863", "nome": "Gisele Colaborador", "status": "cancelado", "valor": 328.63, "descricao": "Registro sintético de colaborador #7 (fábrica)", "origem": "synthetic", "projeto_id": "prj-51cd92e1c5", "email": "gisele.colaborador7@exemplo.local", "papel": "usuario"}, {"id": 8, "codigo": "COL-4632", "nome": "Hugo Colaborador", "status": "ativo", "valor": 286.32, "descricao": "Registro sintético de colaborador #8 (fábrica)", "origem": "synthetic", "projeto_id": "prj-51cd92e1c5", "email": "hugo.colaborador8@exemplo.local", "papel": "admin"}], "valor": [{"id": 1, "codigo": "VAL-8084", "nome": "Ana Valor", "status": "ativo", "valor": 380.84, "descricao": "Registro sintético de valor #1 (fábrica)", "origem": "synthetic", "projeto_id": "prj-51cd92e1c5"}, {"id": 2, "codigo": "VAL-9493", "nome": "Bruno Valor", "status": "pendente", "valor": 24.93, "descricao": "Registro sintético de valor #2 (fábrica)", "origem": "synthetic", "projeto_id": "prj-51cd92e1c5"}, {"id": 3, "codigo": "VAL-5340", "nome": "Carla Valor", "status": "ativo", "valor": 123.4, "descricao": "Registro sintético de valor #3 (fábrica)", "origem": "synthetic", "projeto_id": "prj-51cd92e1c5"}, {"id": 4, "codigo": "VAL-8287", "nome": "Diego Valor", "status": "cancelado", "valor": 142.87, "descricao": "Registro sintético de valor #4 (fábrica)", "origem": "synthetic", "projeto_id": "prj-51cd92e1c5"}, {"id": 5, "codigo": "VAL-3508", "nome": "Elena Valor", "status": "ativo", "valor": 235.08, "descricao": "Registro sintético de valor #5 (fábrica)", "origem": "synthetic", "projeto_id": "prj-51cd92e1c5"}, {"id": 6, "codigo": "VAL-2667", "nome": "Fábio Valor", "status": "cancelado", "valor": 256.67, "descricao": "Registro sintético de valor #6 (fábrica)", "origem": "synthetic", "projeto_id": "prj-51cd92e1c5"}, {"id": 7, "codigo": "VAL-6118", "nome": "Gisele Valor", "status": "concluido", "valor": 91.18, "descricao": "Registro sintético de valor #7 (fábrica)", "origem": "synthetic", "projeto_id": "prj-51cd92e1c5"}, {"id": 8, "codigo": "VAL-6293", "nome": "Hugo Valor", "status": "pendente", "valor": 352.93, "descricao": "Registro sintético de valor #8 (fábrica)", "origem": "synthetic", "projeto_id": "prj-51cd92e1c5"}], "centro": [{"id": 1, "codigo": "CEN-7046", "nome": "Ana Centro", "status": "concluido", "valor": 270.46, "descricao": "Registro sintético de centro #1 (fábrica)", "origem": "synthetic", "projeto_id": "prj-51cd92e1c5"}, {"id": 2, "codigo": "CEN-2687", "nome": "Bruno Centro", "status": "cancelado", "valor": 26.87, "descricao": "Registro sintético de centro #2 (fábrica)", "origem": "synthetic", "projeto_id": "prj-51cd92e1c5"}, {"id": 3, "codigo": "CEN-9600", "nome": "Carla Centro", "status": "ativo", "valor": 326.0, "descricao": "Registro sintético de centro #3 (fábrica)", "origem": "synthetic", "projeto_id": "prj-51cd92e1c5"}, {"id": 4, "codigo": "CEN-9775", "nome": "Diego Centro", "status": "cancelado", "valor": 267.75, "descricao": "Registro sintético de centro #4 (fábrica)", "origem": "synthetic", "projeto_id": "prj-51cd92e1c5"}, {"id": 5, "codigo": "CEN-4784", "nome": "Elena Centro", "status": "ativo", "valor": 117.84, "descricao": "Registro sintético de centro #5 (fábrica)", "origem": "synthetic", "projeto_id": "prj-51cd92e1c5"}, {"id": 6, "codigo": "CEN-2430", "nome": "Fábio Centro", "status": "concluido", "valor": 344.3, "descricao": "Registro sintético de centro #6 (fábrica)", "origem": "synthetic", "projeto_id": "prj-51cd92e1c5"}, {"id": 7, "codigo": "CEN-5298", "nome": "Gisele Centro", "status": "concluido", "valor": 132.98, "descricao": "Registro sintético de centro #7 (fábrica)", "origem": "synthetic", "projeto_id": "prj-51cd92e1c5"}, {"id": 8, "codigo": "CEN-4437", "nome": "Hugo Centro", "status": "pendente", "valor": 64.37, "descricao": "Registro sintético de centro #8 (fábrica)", "origem": "synthetic", "projeto_id": "prj-51cd92e1c5"}]}''')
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
