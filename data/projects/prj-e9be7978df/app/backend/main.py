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

_SEED_EMBEDDED = json.loads(r'''{"nota": [{"id": 1, "codigo": "NOT-3283", "nome": "Ana Nota", "status": "cancelado", "valor": 282.83, "descricao": "Registro sintético de nota #1 (fábrica)", "origem": "synthetic", "projeto_id": "prj-e9be7978df"}, {"id": 2, "codigo": "NOT-2483", "nome": "Bruno Nota", "status": "cancelado", "valor": 304.83, "descricao": "Registro sintético de nota #2 (fábrica)", "origem": "synthetic", "projeto_id": "prj-e9be7978df"}, {"id": 3, "codigo": "NOT-2404", "nome": "Carla Nota", "status": "ativo", "valor": 334.04, "descricao": "Registro sintético de nota #3 (fábrica)", "origem": "synthetic", "projeto_id": "prj-e9be7978df"}, {"id": 4, "codigo": "NOT-1478", "nome": "Diego Nota", "status": "concluido", "valor": 44.78, "descricao": "Registro sintético de nota #4 (fábrica)", "origem": "synthetic", "projeto_id": "prj-e9be7978df"}, {"id": 5, "codigo": "NOT-2833", "nome": "Elena Nota", "status": "pendente", "valor": 358.33, "descricao": "Registro sintético de nota #5 (fábrica)", "origem": "synthetic", "projeto_id": "prj-e9be7978df"}, {"id": 6, "codigo": "NOT-4767", "nome": "Fábio Nota", "status": "cancelado", "valor": 437.67, "descricao": "Registro sintético de nota #6 (fábrica)", "origem": "synthetic", "projeto_id": "prj-e9be7978df"}, {"id": 7, "codigo": "NOT-4548", "nome": "Gisele Nota", "status": "ativo", "valor": 415.48, "descricao": "Registro sintético de nota #7 (fábrica)", "origem": "synthetic", "projeto_id": "prj-e9be7978df"}, {"id": 8, "codigo": "NOT-4389", "nome": "Hugo Nota", "status": "pendente", "valor": 233.89, "descricao": "Registro sintético de nota #8 (fábrica)", "origem": "synthetic", "projeto_id": "prj-e9be7978df"}], "colaborador": [{"id": 1, "codigo": "COL-5533", "nome": "Ana Colaborador", "status": "pendente", "valor": 345.33, "descricao": "Registro sintético de colaborador #1 (fábrica)", "origem": "synthetic", "projeto_id": "prj-e9be7978df", "email": "ana.colaborador1@exemplo.local", "papel": "operador"}, {"id": 2, "codigo": "COL-4406", "nome": "Bruno Colaborador", "status": "concluido", "valor": 444.06, "descricao": "Registro sintético de colaborador #2 (fábrica)", "origem": "synthetic", "projeto_id": "prj-e9be7978df", "email": "bruno.colaborador2@exemplo.local", "papel": "gestor"}, {"id": 3, "codigo": "COL-1704", "nome": "Carla Colaborador", "status": "ativo", "valor": 217.04, "descricao": "Registro sintético de colaborador #3 (fábrica)", "origem": "synthetic", "projeto_id": "prj-e9be7978df", "email": "carla.colaborador3@exemplo.local", "papel": "admin"}, {"id": 4, "codigo": "COL-1041", "nome": "Diego Colaborador", "status": "pendente", "valor": 100.41, "descricao": "Registro sintético de colaborador #4 (fábrica)", "origem": "synthetic", "projeto_id": "prj-e9be7978df", "email": "diego.colaborador4@exemplo.local", "papel": "operador"}, {"id": 5, "codigo": "COL-2680", "nome": "Elena Colaborador", "status": "ativo", "valor": 376.8, "descricao": "Registro sintético de colaborador #5 (fábrica)", "origem": "synthetic", "projeto_id": "prj-e9be7978df", "email": "elena.colaborador5@exemplo.local", "papel": "admin"}, {"id": 6, "codigo": "COL-5651", "nome": "Fábio Colaborador", "status": "cancelado", "valor": 236.51, "descricao": "Registro sintético de colaborador #6 (fábrica)", "origem": "synthetic", "projeto_id": "prj-e9be7978df", "email": "fábio.colaborador6@exemplo.local", "papel": "usuario"}, {"id": 7, "codigo": "COL-2898", "nome": "Gisele Colaborador", "status": "concluido", "valor": 498.98, "descricao": "Registro sintético de colaborador #7 (fábrica)", "origem": "synthetic", "projeto_id": "prj-e9be7978df", "email": "gisele.colaborador7@exemplo.local", "papel": "gestor"}, {"id": 8, "codigo": "COL-8994", "nome": "Hugo Colaborador", "status": "concluido", "valor": 309.94, "descricao": "Registro sintético de colaborador #8 (fábrica)", "origem": "synthetic", "projeto_id": "prj-e9be7978df", "email": "hugo.colaborador8@exemplo.local", "papel": "gestor"}], "valor": [{"id": 1, "codigo": "VAL-4410", "nome": "Ana Valor", "status": "concluido", "valor": 64.1, "descricao": "Registro sintético de valor #1 (fábrica)", "origem": "synthetic", "projeto_id": "prj-e9be7978df"}, {"id": 2, "codigo": "VAL-3871", "nome": "Bruno Valor", "status": "cancelado", "valor": 168.71, "descricao": "Registro sintético de valor #2 (fábrica)", "origem": "synthetic", "projeto_id": "prj-e9be7978df"}, {"id": 3, "codigo": "VAL-4450", "nome": "Carla Valor", "status": "concluido", "valor": 284.5, "descricao": "Registro sintético de valor #3 (fábrica)", "origem": "synthetic", "projeto_id": "prj-e9be7978df"}, {"id": 4, "codigo": "VAL-5513", "nome": "Diego Valor", "status": "pendente", "valor": 325.13, "descricao": "Registro sintético de valor #4 (fábrica)", "origem": "synthetic", "projeto_id": "prj-e9be7978df"}, {"id": 5, "codigo": "VAL-7621", "nome": "Elena Valor", "status": "pendente", "valor": 356.21, "descricao": "Registro sintético de valor #5 (fábrica)", "origem": "synthetic", "projeto_id": "prj-e9be7978df"}, {"id": 6, "codigo": "VAL-6532", "nome": "Fábio Valor", "status": "ativo", "valor": 65.32, "descricao": "Registro sintético de valor #6 (fábrica)", "origem": "synthetic", "projeto_id": "prj-e9be7978df"}, {"id": 7, "codigo": "VAL-7095", "nome": "Gisele Valor", "status": "cancelado", "valor": 330.95, "descricao": "Registro sintético de valor #7 (fábrica)", "origem": "synthetic", "projeto_id": "prj-e9be7978df"}, {"id": 8, "codigo": "VAL-9450", "nome": "Hugo Valor", "status": "concluido", "valor": 244.5, "descricao": "Registro sintético de valor #8 (fábrica)", "origem": "synthetic", "projeto_id": "prj-e9be7978df"}], "centro": [{"id": 1, "codigo": "CEN-4606", "nome": "Ana Centro", "status": "concluido", "valor": 506.06, "descricao": "Registro sintético de centro #1 (fábrica)", "origem": "synthetic", "projeto_id": "prj-e9be7978df"}, {"id": 2, "codigo": "CEN-8253", "nome": "Bruno Centro", "status": "pendente", "valor": 112.53, "descricao": "Registro sintético de centro #2 (fábrica)", "origem": "synthetic", "projeto_id": "prj-e9be7978df"}, {"id": 3, "codigo": "CEN-1047", "nome": "Carla Centro", "status": "cancelado", "valor": 200.47, "descricao": "Registro sintético de centro #3 (fábrica)", "origem": "synthetic", "projeto_id": "prj-e9be7978df"}, {"id": 4, "codigo": "CEN-6808", "nome": "Diego Centro", "status": "ativo", "valor": 188.08, "descricao": "Registro sintético de centro #4 (fábrica)", "origem": "synthetic", "projeto_id": "prj-e9be7978df"}, {"id": 5, "codigo": "CEN-2601", "nome": "Elena Centro", "status": "pendente", "valor": 146.01, "descricao": "Registro sintético de centro #5 (fábrica)", "origem": "synthetic", "projeto_id": "prj-e9be7978df"}, {"id": 6, "codigo": "CEN-2555", "nome": "Fábio Centro", "status": "cancelado", "valor": 125.55, "descricao": "Registro sintético de centro #6 (fábrica)", "origem": "synthetic", "projeto_id": "prj-e9be7978df"}, {"id": 7, "codigo": "CEN-3789", "nome": "Gisele Centro", "status": "pendente", "valor": 337.89, "descricao": "Registro sintético de centro #7 (fábrica)", "origem": "synthetic", "projeto_id": "prj-e9be7978df"}, {"id": 8, "codigo": "CEN-9749", "nome": "Hugo Centro", "status": "pendente", "valor": 507.49, "descricao": "Registro sintético de centro #8 (fábrica)", "origem": "synthetic", "projeto_id": "prj-e9be7978df"}]}''')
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
