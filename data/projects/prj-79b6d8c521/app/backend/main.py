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

_SEED_EMBEDDED = json.loads(r'''{"nota": [{"id": 1, "codigo": "NOT-2899", "nome": "Ana Nota", "status": "cancelado", "valor": 398.99, "descricao": "Registro sintético de nota #1 (fábrica)", "origem": "synthetic", "projeto_id": "prj-79b6d8c521"}, {"id": 2, "codigo": "NOT-8689", "nome": "Bruno Nota", "status": "pendente", "valor": 396.89, "descricao": "Registro sintético de nota #2 (fábrica)", "origem": "synthetic", "projeto_id": "prj-79b6d8c521"}, {"id": 3, "codigo": "NOT-7019", "nome": "Carla Nota", "status": "cancelado", "valor": 420.19, "descricao": "Registro sintético de nota #3 (fábrica)", "origem": "synthetic", "projeto_id": "prj-79b6d8c521"}, {"id": 4, "codigo": "NOT-4450", "nome": "Diego Nota", "status": "concluido", "valor": 304.5, "descricao": "Registro sintético de nota #4 (fábrica)", "origem": "synthetic", "projeto_id": "prj-79b6d8c521"}, {"id": 5, "codigo": "NOT-9277", "nome": "Elena Nota", "status": "pendente", "valor": 332.77, "descricao": "Registro sintético de nota #5 (fábrica)", "origem": "synthetic", "projeto_id": "prj-79b6d8c521"}, {"id": 6, "codigo": "NOT-2349", "nome": "Fábio Nota", "status": "pendente", "valor": 483.49, "descricao": "Registro sintético de nota #6 (fábrica)", "origem": "synthetic", "projeto_id": "prj-79b6d8c521"}, {"id": 7, "codigo": "NOT-5557", "nome": "Gisele Nota", "status": "pendente", "valor": 285.57, "descricao": "Registro sintético de nota #7 (fábrica)", "origem": "synthetic", "projeto_id": "prj-79b6d8c521"}, {"id": 8, "codigo": "NOT-5728", "nome": "Hugo Nota", "status": "ativo", "valor": 127.28, "descricao": "Registro sintético de nota #8 (fábrica)", "origem": "synthetic", "projeto_id": "prj-79b6d8c521"}], "colaborador": [{"id": 1, "codigo": "COL-9694", "nome": "Ana Colaborador", "status": "concluido", "valor": 226.94, "descricao": "Registro sintético de colaborador #1 (fábrica)", "origem": "synthetic", "projeto_id": "prj-79b6d8c521", "email": "ana.colaborador1@exemplo.local", "papel": "gestor"}, {"id": 2, "codigo": "COL-7947", "nome": "Bruno Colaborador", "status": "cancelado", "valor": 159.47, "descricao": "Registro sintético de colaborador #2 (fábrica)", "origem": "synthetic", "projeto_id": "prj-79b6d8c521", "email": "bruno.colaborador2@exemplo.local", "papel": "usuario"}, {"id": 3, "codigo": "COL-3291", "nome": "Carla Colaborador", "status": "cancelado", "valor": 142.91, "descricao": "Registro sintético de colaborador #3 (fábrica)", "origem": "synthetic", "projeto_id": "prj-79b6d8c521", "email": "carla.colaborador3@exemplo.local", "papel": "usuario"}, {"id": 4, "codigo": "COL-1098", "nome": "Diego Colaborador", "status": "concluido", "valor": 90.98, "descricao": "Registro sintético de colaborador #4 (fábrica)", "origem": "synthetic", "projeto_id": "prj-79b6d8c521", "email": "diego.colaborador4@exemplo.local", "papel": "gestor"}, {"id": 5, "codigo": "COL-9687", "nome": "Elena Colaborador", "status": "cancelado", "valor": 176.87, "descricao": "Registro sintético de colaborador #5 (fábrica)", "origem": "synthetic", "projeto_id": "prj-79b6d8c521", "email": "elena.colaborador5@exemplo.local", "papel": "usuario"}, {"id": 6, "codigo": "COL-2893", "nome": "Fábio Colaborador", "status": "pendente", "valor": 438.93, "descricao": "Registro sintético de colaborador #6 (fábrica)", "origem": "synthetic", "projeto_id": "prj-79b6d8c521", "email": "fábio.colaborador6@exemplo.local", "papel": "operador"}, {"id": 7, "codigo": "COL-8468", "nome": "Gisele Colaborador", "status": "ativo", "valor": 374.68, "descricao": "Registro sintético de colaborador #7 (fábrica)", "origem": "synthetic", "projeto_id": "prj-79b6d8c521", "email": "gisele.colaborador7@exemplo.local", "papel": "admin"}, {"id": 8, "codigo": "COL-9682", "nome": "Hugo Colaborador", "status": "concluido", "valor": 486.82, "descricao": "Registro sintético de colaborador #8 (fábrica)", "origem": "synthetic", "projeto_id": "prj-79b6d8c521", "email": "hugo.colaborador8@exemplo.local", "papel": "gestor"}], "valor": [{"id": 1, "codigo": "VAL-5876", "nome": "Ana Valor", "status": "ativo", "valor": 88.76, "descricao": "Registro sintético de valor #1 (fábrica)", "origem": "synthetic", "projeto_id": "prj-79b6d8c521"}, {"id": 2, "codigo": "VAL-6371", "nome": "Bruno Valor", "status": "cancelado", "valor": 183.71, "descricao": "Registro sintético de valor #2 (fábrica)", "origem": "synthetic", "projeto_id": "prj-79b6d8c521"}, {"id": 3, "codigo": "VAL-4740", "nome": "Carla Valor", "status": "ativo", "valor": 447.4, "descricao": "Registro sintético de valor #3 (fábrica)", "origem": "synthetic", "projeto_id": "prj-79b6d8c521"}, {"id": 4, "codigo": "VAL-4687", "nome": "Diego Valor", "status": "cancelado", "valor": 136.87, "descricao": "Registro sintético de valor #4 (fábrica)", "origem": "synthetic", "projeto_id": "prj-79b6d8c521"}, {"id": 5, "codigo": "VAL-5559", "nome": "Elena Valor", "status": "cancelado", "valor": 235.59, "descricao": "Registro sintético de valor #5 (fábrica)", "origem": "synthetic", "projeto_id": "prj-79b6d8c521"}, {"id": 6, "codigo": "VAL-4126", "nome": "Fábio Valor", "status": "concluido", "valor": 401.26, "descricao": "Registro sintético de valor #6 (fábrica)", "origem": "synthetic", "projeto_id": "prj-79b6d8c521"}, {"id": 7, "codigo": "VAL-9640", "nome": "Gisele Valor", "status": "ativo", "valor": 316.4, "descricao": "Registro sintético de valor #7 (fábrica)", "origem": "synthetic", "projeto_id": "prj-79b6d8c521"}, {"id": 8, "codigo": "VAL-2606", "nome": "Hugo Valor", "status": "concluido", "valor": 36.06, "descricao": "Registro sintético de valor #8 (fábrica)", "origem": "synthetic", "projeto_id": "prj-79b6d8c521"}], "centro": [{"id": 1, "codigo": "CEN-5045", "nome": "Ana Centro", "status": "pendente", "valor": 410.45, "descricao": "Registro sintético de centro #1 (fábrica)", "origem": "synthetic", "projeto_id": "prj-79b6d8c521"}, {"id": 2, "codigo": "CEN-2031", "nome": "Bruno Centro", "status": "cancelado", "valor": 440.31, "descricao": "Registro sintético de centro #2 (fábrica)", "origem": "synthetic", "projeto_id": "prj-79b6d8c521"}, {"id": 3, "codigo": "CEN-3486", "nome": "Carla Centro", "status": "concluido", "valor": 354.86, "descricao": "Registro sintético de centro #3 (fábrica)", "origem": "synthetic", "projeto_id": "prj-79b6d8c521"}, {"id": 4, "codigo": "CEN-9722", "nome": "Diego Centro", "status": "concluido", "valor": 377.22, "descricao": "Registro sintético de centro #4 (fábrica)", "origem": "synthetic", "projeto_id": "prj-79b6d8c521"}, {"id": 5, "codigo": "CEN-5858", "nome": "Elena Centro", "status": "concluido", "valor": 238.58, "descricao": "Registro sintético de centro #5 (fábrica)", "origem": "synthetic", "projeto_id": "prj-79b6d8c521"}, {"id": 6, "codigo": "CEN-7045", "nome": "Fábio Centro", "status": "pendente", "valor": 450.45, "descricao": "Registro sintético de centro #6 (fábrica)", "origem": "synthetic", "projeto_id": "prj-79b6d8c521"}, {"id": 7, "codigo": "CEN-3380", "nome": "Gisele Centro", "status": "ativo", "valor": 403.8, "descricao": "Registro sintético de centro #7 (fábrica)", "origem": "synthetic", "projeto_id": "prj-79b6d8c521"}, {"id": 8, "codigo": "CEN-7731", "nome": "Hugo Centro", "status": "cancelado", "valor": 357.31, "descricao": "Registro sintético de centro #8 (fábrica)", "origem": "synthetic", "projeto_id": "prj-79b6d8c521"}]}''')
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
