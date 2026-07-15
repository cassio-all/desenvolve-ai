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

_SEED_EMBEDDED = json.loads(r'''{"nota": [{"id": 1, "codigo": "NOT-3648", "nome": "Ana Nota", "status": "ativo", "valor": 156.48, "descricao": "Registro sintético de nota #1 (fábrica)", "origem": "synthetic", "projeto_id": "prj-0b373a49a4"}, {"id": 2, "codigo": "NOT-1919", "nome": "Bruno Nota", "status": "cancelado", "valor": 419.19, "descricao": "Registro sintético de nota #2 (fábrica)", "origem": "synthetic", "projeto_id": "prj-0b373a49a4"}, {"id": 3, "codigo": "NOT-9276", "nome": "Carla Nota", "status": "ativo", "valor": 152.76, "descricao": "Registro sintético de nota #3 (fábrica)", "origem": "synthetic", "projeto_id": "prj-0b373a49a4"}, {"id": 4, "codigo": "NOT-8645", "nome": "Diego Nota", "status": "pendente", "valor": 406.45, "descricao": "Registro sintético de nota #4 (fábrica)", "origem": "synthetic", "projeto_id": "prj-0b373a49a4"}, {"id": 5, "codigo": "NOT-2245", "nome": "Elena Nota", "status": "pendente", "valor": 82.45, "descricao": "Registro sintético de nota #5 (fábrica)", "origem": "synthetic", "projeto_id": "prj-0b373a49a4"}, {"id": 6, "codigo": "NOT-2428", "nome": "Fábio Nota", "status": "ativo", "valor": 94.28, "descricao": "Registro sintético de nota #6 (fábrica)", "origem": "synthetic", "projeto_id": "prj-0b373a49a4"}, {"id": 7, "codigo": "NOT-5004", "nome": "Gisele Nota", "status": "ativo", "valor": 100.04, "descricao": "Registro sintético de nota #7 (fábrica)", "origem": "synthetic", "projeto_id": "prj-0b373a49a4"}, {"id": 8, "codigo": "NOT-2915", "nome": "Hugo Nota", "status": "cancelado", "valor": 89.15, "descricao": "Registro sintético de nota #8 (fábrica)", "origem": "synthetic", "projeto_id": "prj-0b373a49a4"}], "colaborador": [{"id": 1, "codigo": "COL-8406", "nome": "Ana Colaborador", "status": "concluido", "valor": 314.06, "descricao": "Registro sintético de colaborador #1 (fábrica)", "origem": "synthetic", "projeto_id": "prj-0b373a49a4", "email": "ana.colaborador1@exemplo.local", "papel": "gestor"}, {"id": 2, "codigo": "COL-8723", "nome": "Bruno Colaborador", "status": "cancelado", "valor": 277.23, "descricao": "Registro sintético de colaborador #2 (fábrica)", "origem": "synthetic", "projeto_id": "prj-0b373a49a4", "email": "bruno.colaborador2@exemplo.local", "papel": "usuario"}, {"id": 3, "codigo": "COL-2794", "nome": "Carla Colaborador", "status": "concluido", "valor": 237.94, "descricao": "Registro sintético de colaborador #3 (fábrica)", "origem": "synthetic", "projeto_id": "prj-0b373a49a4", "email": "carla.colaborador3@exemplo.local", "papel": "gestor"}, {"id": 4, "codigo": "COL-5302", "nome": "Diego Colaborador", "status": "concluido", "valor": 183.02, "descricao": "Registro sintético de colaborador #4 (fábrica)", "origem": "synthetic", "projeto_id": "prj-0b373a49a4", "email": "diego.colaborador4@exemplo.local", "papel": "gestor"}, {"id": 5, "codigo": "COL-4361", "nome": "Elena Colaborador", "status": "pendente", "valor": 43.61, "descricao": "Registro sintético de colaborador #5 (fábrica)", "origem": "synthetic", "projeto_id": "prj-0b373a49a4", "email": "elena.colaborador5@exemplo.local", "papel": "operador"}, {"id": 6, "codigo": "COL-9435", "nome": "Fábio Colaborador", "status": "cancelado", "valor": 264.35, "descricao": "Registro sintético de colaborador #6 (fábrica)", "origem": "synthetic", "projeto_id": "prj-0b373a49a4", "email": "fábio.colaborador6@exemplo.local", "papel": "usuario"}, {"id": 7, "codigo": "COL-3821", "nome": "Gisele Colaborador", "status": "pendente", "valor": 458.21, "descricao": "Registro sintético de colaborador #7 (fábrica)", "origem": "synthetic", "projeto_id": "prj-0b373a49a4", "email": "gisele.colaborador7@exemplo.local", "papel": "operador"}, {"id": 8, "codigo": "COL-4354", "nome": "Hugo Colaborador", "status": "concluido", "valor": 223.54, "descricao": "Registro sintético de colaborador #8 (fábrica)", "origem": "synthetic", "projeto_id": "prj-0b373a49a4", "email": "hugo.colaborador8@exemplo.local", "papel": "gestor"}], "valor": [{"id": 1, "codigo": "VAL-4576", "nome": "Ana Valor", "status": "ativo", "valor": 65.76, "descricao": "Registro sintético de valor #1 (fábrica)", "origem": "synthetic", "projeto_id": "prj-0b373a49a4"}, {"id": 2, "codigo": "VAL-3929", "nome": "Bruno Valor", "status": "pendente", "valor": 239.29, "descricao": "Registro sintético de valor #2 (fábrica)", "origem": "synthetic", "projeto_id": "prj-0b373a49a4"}, {"id": 3, "codigo": "VAL-4300", "nome": "Carla Valor", "status": "ativo", "valor": 393.0, "descricao": "Registro sintético de valor #3 (fábrica)", "origem": "synthetic", "projeto_id": "prj-0b373a49a4"}, {"id": 4, "codigo": "VAL-9512", "nome": "Diego Valor", "status": "ativo", "valor": 195.12, "descricao": "Registro sintético de valor #4 (fábrica)", "origem": "synthetic", "projeto_id": "prj-0b373a49a4"}, {"id": 5, "codigo": "VAL-8681", "nome": "Elena Valor", "status": "pendente", "valor": 306.81, "descricao": "Registro sintético de valor #5 (fábrica)", "origem": "synthetic", "projeto_id": "prj-0b373a49a4"}, {"id": 6, "codigo": "VAL-2889", "nome": "Fábio Valor", "status": "pendente", "valor": 448.89, "descricao": "Registro sintético de valor #6 (fábrica)", "origem": "synthetic", "projeto_id": "prj-0b373a49a4"}, {"id": 7, "codigo": "VAL-5371", "nome": "Gisele Valor", "status": "cancelado", "valor": 233.71, "descricao": "Registro sintético de valor #7 (fábrica)", "origem": "synthetic", "projeto_id": "prj-0b373a49a4"}, {"id": 8, "codigo": "VAL-1965", "nome": "Hugo Valor", "status": "pendente", "valor": 259.65, "descricao": "Registro sintético de valor #8 (fábrica)", "origem": "synthetic", "projeto_id": "prj-0b373a49a4"}], "centro": [{"id": 1, "codigo": "CEN-5842", "nome": "Ana Centro", "status": "concluido", "valor": 388.42, "descricao": "Registro sintético de centro #1 (fábrica)", "origem": "synthetic", "projeto_id": "prj-0b373a49a4"}, {"id": 2, "codigo": "CEN-2211", "nome": "Bruno Centro", "status": "cancelado", "valor": 382.11, "descricao": "Registro sintético de centro #2 (fábrica)", "origem": "synthetic", "projeto_id": "prj-0b373a49a4"}, {"id": 3, "codigo": "CEN-2085", "nome": "Carla Centro", "status": "pendente", "valor": 400.85, "descricao": "Registro sintético de centro #3 (fábrica)", "origem": "synthetic", "projeto_id": "prj-0b373a49a4"}, {"id": 4, "codigo": "CEN-2236", "nome": "Diego Centro", "status": "ativo", "valor": 482.36, "descricao": "Registro sintético de centro #4 (fábrica)", "origem": "synthetic", "projeto_id": "prj-0b373a49a4"}, {"id": 5, "codigo": "CEN-4291", "nome": "Elena Centro", "status": "cancelado", "valor": 82.91, "descricao": "Registro sintético de centro #5 (fábrica)", "origem": "synthetic", "projeto_id": "prj-0b373a49a4"}, {"id": 6, "codigo": "CEN-9298", "nome": "Fábio Centro", "status": "concluido", "valor": 202.98, "descricao": "Registro sintético de centro #6 (fábrica)", "origem": "synthetic", "projeto_id": "prj-0b373a49a4"}, {"id": 7, "codigo": "CEN-6202", "nome": "Gisele Centro", "status": "concluido", "valor": 402.02, "descricao": "Registro sintético de centro #7 (fábrica)", "origem": "synthetic", "projeto_id": "prj-0b373a49a4"}, {"id": 8, "codigo": "CEN-6112", "nome": "Hugo Centro", "status": "ativo", "valor": 41.12, "descricao": "Registro sintético de centro #8 (fábrica)", "origem": "synthetic", "projeto_id": "prj-0b373a49a4"}]}''')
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
