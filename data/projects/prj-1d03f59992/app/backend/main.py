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

_SEED_EMBEDDED = json.loads(r'''{"nota": [{"id": 1, "codigo": "NOT-8518", "nome": "Ana Nota", "status": "concluido", "valor": 455.18, "descricao": "Registro sintético de nota #1 (fábrica)", "origem": "synthetic", "projeto_id": "prj-1d03f59992"}, {"id": 2, "codigo": "NOT-2946", "nome": "Bruno Nota", "status": "concluido", "valor": 349.46, "descricao": "Registro sintético de nota #2 (fábrica)", "origem": "synthetic", "projeto_id": "prj-1d03f59992"}, {"id": 3, "codigo": "NOT-9387", "nome": "Carla Nota", "status": "cancelado", "valor": 183.87, "descricao": "Registro sintético de nota #3 (fábrica)", "origem": "synthetic", "projeto_id": "prj-1d03f59992"}, {"id": 4, "codigo": "NOT-3310", "nome": "Diego Nota", "status": "concluido", "valor": 393.1, "descricao": "Registro sintético de nota #4 (fábrica)", "origem": "synthetic", "projeto_id": "prj-1d03f59992"}, {"id": 5, "codigo": "NOT-9531", "nome": "Elena Nota", "status": "cancelado", "valor": 475.31, "descricao": "Registro sintético de nota #5 (fábrica)", "origem": "synthetic", "projeto_id": "prj-1d03f59992"}, {"id": 6, "codigo": "NOT-2399", "nome": "Fábio Nota", "status": "cancelado", "valor": 473.99, "descricao": "Registro sintético de nota #6 (fábrica)", "origem": "synthetic", "projeto_id": "prj-1d03f59992"}, {"id": 7, "codigo": "NOT-1571", "nome": "Gisele Nota", "status": "cancelado", "valor": 465.71, "descricao": "Registro sintético de nota #7 (fábrica)", "origem": "synthetic", "projeto_id": "prj-1d03f59992"}, {"id": 8, "codigo": "NOT-7029", "nome": "Hugo Nota", "status": "pendente", "valor": 290.29, "descricao": "Registro sintético de nota #8 (fábrica)", "origem": "synthetic", "projeto_id": "prj-1d03f59992"}], "colaborador": [{"id": 1, "codigo": "COL-4136", "nome": "Ana Colaborador", "status": "ativo", "valor": 11.36, "descricao": "Registro sintético de colaborador #1 (fábrica)", "origem": "synthetic", "projeto_id": "prj-1d03f59992", "email": "ana.colaborador1@exemplo.local", "papel": "admin"}, {"id": 2, "codigo": "COL-2009", "nome": "Bruno Colaborador", "status": "pendente", "valor": 20.09, "descricao": "Registro sintético de colaborador #2 (fábrica)", "origem": "synthetic", "projeto_id": "prj-1d03f59992", "email": "bruno.colaborador2@exemplo.local", "papel": "operador"}, {"id": 3, "codigo": "COL-6480", "nome": "Carla Colaborador", "status": "ativo", "valor": 304.8, "descricao": "Registro sintético de colaborador #3 (fábrica)", "origem": "synthetic", "projeto_id": "prj-1d03f59992", "email": "carla.colaborador3@exemplo.local", "papel": "admin"}, {"id": 4, "codigo": "COL-1764", "nome": "Diego Colaborador", "status": "ativo", "valor": 357.64, "descricao": "Registro sintético de colaborador #4 (fábrica)", "origem": "synthetic", "projeto_id": "prj-1d03f59992", "email": "diego.colaborador4@exemplo.local", "papel": "admin"}, {"id": 5, "codigo": "COL-5928", "nome": "Elena Colaborador", "status": "ativo", "valor": 179.28, "descricao": "Registro sintético de colaborador #5 (fábrica)", "origem": "synthetic", "projeto_id": "prj-1d03f59992", "email": "elena.colaborador5@exemplo.local", "papel": "admin"}, {"id": 6, "codigo": "COL-9295", "nome": "Fábio Colaborador", "status": "cancelado", "valor": 382.95, "descricao": "Registro sintético de colaborador #6 (fábrica)", "origem": "synthetic", "projeto_id": "prj-1d03f59992", "email": "fábio.colaborador6@exemplo.local", "papel": "usuario"}, {"id": 7, "codigo": "COL-9203", "nome": "Gisele Colaborador", "status": "cancelado", "valor": 302.03, "descricao": "Registro sintético de colaborador #7 (fábrica)", "origem": "synthetic", "projeto_id": "prj-1d03f59992", "email": "gisele.colaborador7@exemplo.local", "papel": "usuario"}, {"id": 8, "codigo": "COL-2238", "nome": "Hugo Colaborador", "status": "concluido", "valor": 292.38, "descricao": "Registro sintético de colaborador #8 (fábrica)", "origem": "synthetic", "projeto_id": "prj-1d03f59992", "email": "hugo.colaborador8@exemplo.local", "papel": "gestor"}], "valor": [{"id": 1, "codigo": "VAL-4037", "nome": "Ana Valor", "status": "pendente", "valor": 40.37, "descricao": "Registro sintético de valor #1 (fábrica)", "origem": "synthetic", "projeto_id": "prj-1d03f59992"}, {"id": 2, "codigo": "VAL-7238", "nome": "Bruno Valor", "status": "concluido", "valor": 252.38, "descricao": "Registro sintético de valor #2 (fábrica)", "origem": "synthetic", "projeto_id": "prj-1d03f59992"}, {"id": 3, "codigo": "VAL-2556", "nome": "Carla Valor", "status": "ativo", "valor": 425.56, "descricao": "Registro sintético de valor #3 (fábrica)", "origem": "synthetic", "projeto_id": "prj-1d03f59992"}, {"id": 4, "codigo": "VAL-7679", "nome": "Diego Valor", "status": "cancelado", "valor": 106.79, "descricao": "Registro sintético de valor #4 (fábrica)", "origem": "synthetic", "projeto_id": "prj-1d03f59992"}, {"id": 5, "codigo": "VAL-3018", "nome": "Elena Valor", "status": "concluido", "valor": 450.18, "descricao": "Registro sintético de valor #5 (fábrica)", "origem": "synthetic", "projeto_id": "prj-1d03f59992"}, {"id": 6, "codigo": "VAL-9591", "nome": "Fábio Valor", "status": "cancelado", "valor": 35.91, "descricao": "Registro sintético de valor #6 (fábrica)", "origem": "synthetic", "projeto_id": "prj-1d03f59992"}, {"id": 7, "codigo": "VAL-8837", "nome": "Gisele Valor", "status": "pendente", "valor": 188.37, "descricao": "Registro sintético de valor #7 (fábrica)", "origem": "synthetic", "projeto_id": "prj-1d03f59992"}, {"id": 8, "codigo": "VAL-2748", "nome": "Hugo Valor", "status": "ativo", "valor": 57.48, "descricao": "Registro sintético de valor #8 (fábrica)", "origem": "synthetic", "projeto_id": "prj-1d03f59992"}], "centro": [{"id": 1, "codigo": "CEN-3812", "nome": "Ana Centro", "status": "ativo", "valor": 88.12, "descricao": "Registro sintético de centro #1 (fábrica)", "origem": "synthetic", "projeto_id": "prj-1d03f59992"}, {"id": 2, "codigo": "CEN-6953", "nome": "Bruno Centro", "status": "pendente", "valor": 329.53, "descricao": "Registro sintético de centro #2 (fábrica)", "origem": "synthetic", "projeto_id": "prj-1d03f59992"}, {"id": 3, "codigo": "CEN-7693", "nome": "Carla Centro", "status": "pendente", "valor": 276.93, "descricao": "Registro sintético de centro #3 (fábrica)", "origem": "synthetic", "projeto_id": "prj-1d03f59992"}, {"id": 4, "codigo": "CEN-9791", "nome": "Diego Centro", "status": "cancelado", "valor": 217.91, "descricao": "Registro sintético de centro #4 (fábrica)", "origem": "synthetic", "projeto_id": "prj-1d03f59992"}, {"id": 5, "codigo": "CEN-4202", "nome": "Elena Centro", "status": "concluido", "valor": 232.02, "descricao": "Registro sintético de centro #5 (fábrica)", "origem": "synthetic", "projeto_id": "prj-1d03f59992"}, {"id": 6, "codigo": "CEN-5241", "nome": "Fábio Centro", "status": "pendente", "valor": 182.41, "descricao": "Registro sintético de centro #6 (fábrica)", "origem": "synthetic", "projeto_id": "prj-1d03f59992"}, {"id": 7, "codigo": "CEN-1917", "nome": "Gisele Centro", "status": "pendente", "valor": 509.17, "descricao": "Registro sintético de centro #7 (fábrica)", "origem": "synthetic", "projeto_id": "prj-1d03f59992"}, {"id": 8, "codigo": "CEN-9343", "nome": "Hugo Centro", "status": "cancelado", "valor": 203.43, "descricao": "Registro sintético de centro #8 (fábrica)", "origem": "synthetic", "projeto_id": "prj-1d03f59992"}]}''')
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
