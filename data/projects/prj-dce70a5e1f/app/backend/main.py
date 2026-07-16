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

_SEED_EMBEDDED = json.loads(r'''{"nota": [{"id": 1, "codigo": "NOT-4452", "nome": "Ana Nota", "status": "ativo", "valor": 184.52, "descricao": "Registro sintético de nota #1 (fábrica)", "origem": "synthetic", "projeto_id": "prj-dce70a5e1f"}, {"id": 2, "codigo": "NOT-1428", "nome": "Bruno Nota", "status": "ativo", "valor": 494.28, "descricao": "Registro sintético de nota #2 (fábrica)", "origem": "synthetic", "projeto_id": "prj-dce70a5e1f"}, {"id": 3, "codigo": "NOT-8493", "nome": "Carla Nota", "status": "pendente", "valor": 174.93, "descricao": "Registro sintético de nota #3 (fábrica)", "origem": "synthetic", "projeto_id": "prj-dce70a5e1f"}, {"id": 4, "codigo": "NOT-8751", "nome": "Diego Nota", "status": "cancelado", "valor": 287.51, "descricao": "Registro sintético de nota #4 (fábrica)", "origem": "synthetic", "projeto_id": "prj-dce70a5e1f"}, {"id": 5, "codigo": "NOT-2485", "nome": "Elena Nota", "status": "pendente", "valor": 94.85, "descricao": "Registro sintético de nota #5 (fábrica)", "origem": "synthetic", "projeto_id": "prj-dce70a5e1f"}, {"id": 6, "codigo": "NOT-1460", "nome": "Fábio Nota", "status": "ativo", "valor": 134.6, "descricao": "Registro sintético de nota #6 (fábrica)", "origem": "synthetic", "projeto_id": "prj-dce70a5e1f"}, {"id": 7, "codigo": "NOT-7325", "nome": "Gisele Nota", "status": "pendente", "valor": 353.25, "descricao": "Registro sintético de nota #7 (fábrica)", "origem": "synthetic", "projeto_id": "prj-dce70a5e1f"}, {"id": 8, "codigo": "NOT-9895", "nome": "Hugo Nota", "status": "cancelado", "valor": 498.95, "descricao": "Registro sintético de nota #8 (fábrica)", "origem": "synthetic", "projeto_id": "prj-dce70a5e1f"}], "colaborador": [{"id": 1, "codigo": "COL-4266", "nome": "Ana Colaborador", "status": "concluido", "valor": 182.66, "descricao": "Registro sintético de colaborador #1 (fábrica)", "origem": "synthetic", "projeto_id": "prj-dce70a5e1f", "email": "ana.colaborador1@exemplo.local", "papel": "gestor"}, {"id": 2, "codigo": "COL-5826", "nome": "Bruno Colaborador", "status": "concluido", "valor": 508.26, "descricao": "Registro sintético de colaborador #2 (fábrica)", "origem": "synthetic", "projeto_id": "prj-dce70a5e1f", "email": "bruno.colaborador2@exemplo.local", "papel": "gestor"}, {"id": 3, "codigo": "COL-4272", "nome": "Carla Colaborador", "status": "ativo", "valor": 352.72, "descricao": "Registro sintético de colaborador #3 (fábrica)", "origem": "synthetic", "projeto_id": "prj-dce70a5e1f", "email": "carla.colaborador3@exemplo.local", "papel": "admin"}, {"id": 4, "codigo": "COL-4699", "nome": "Diego Colaborador", "status": "cancelado", "valor": 276.99, "descricao": "Registro sintético de colaborador #4 (fábrica)", "origem": "synthetic", "projeto_id": "prj-dce70a5e1f", "email": "diego.colaborador4@exemplo.local", "papel": "usuario"}, {"id": 5, "codigo": "COL-3526", "nome": "Elena Colaborador", "status": "concluido", "valor": 225.26, "descricao": "Registro sintético de colaborador #5 (fábrica)", "origem": "synthetic", "projeto_id": "prj-dce70a5e1f", "email": "elena.colaborador5@exemplo.local", "papel": "gestor"}, {"id": 6, "codigo": "COL-4925", "nome": "Fábio Colaborador", "status": "pendente", "valor": 349.25, "descricao": "Registro sintético de colaborador #6 (fábrica)", "origem": "synthetic", "projeto_id": "prj-dce70a5e1f", "email": "fábio.colaborador6@exemplo.local", "papel": "operador"}, {"id": 7, "codigo": "COL-5903", "nome": "Gisele Colaborador", "status": "cancelado", "valor": 29.03, "descricao": "Registro sintético de colaborador #7 (fábrica)", "origem": "synthetic", "projeto_id": "prj-dce70a5e1f", "email": "gisele.colaborador7@exemplo.local", "papel": "usuario"}, {"id": 8, "codigo": "COL-6855", "nome": "Hugo Colaborador", "status": "cancelado", "valor": 438.55, "descricao": "Registro sintético de colaborador #8 (fábrica)", "origem": "synthetic", "projeto_id": "prj-dce70a5e1f", "email": "hugo.colaborador8@exemplo.local", "papel": "usuario"}], "valor": [{"id": 1, "codigo": "VAL-3585", "nome": "Ana Valor", "status": "pendente", "valor": 115.85, "descricao": "Registro sintético de valor #1 (fábrica)", "origem": "synthetic", "projeto_id": "prj-dce70a5e1f"}, {"id": 2, "codigo": "VAL-2831", "nome": "Bruno Valor", "status": "cancelado", "valor": 168.31, "descricao": "Registro sintético de valor #2 (fábrica)", "origem": "synthetic", "projeto_id": "prj-dce70a5e1f"}, {"id": 3, "codigo": "VAL-1028", "nome": "Carla Valor", "status": "ativo", "valor": 100.28, "descricao": "Registro sintético de valor #3 (fábrica)", "origem": "synthetic", "projeto_id": "prj-dce70a5e1f"}, {"id": 4, "codigo": "VAL-3949", "nome": "Diego Valor", "status": "pendente", "valor": 489.49, "descricao": "Registro sintético de valor #4 (fábrica)", "origem": "synthetic", "projeto_id": "prj-dce70a5e1f"}, {"id": 5, "codigo": "VAL-9817", "nome": "Elena Valor", "status": "pendente", "valor": 208.17, "descricao": "Registro sintético de valor #5 (fábrica)", "origem": "synthetic", "projeto_id": "prj-dce70a5e1f"}, {"id": 6, "codigo": "VAL-2541", "nome": "Fábio Valor", "status": "pendente", "valor": 225.41, "descricao": "Registro sintético de valor #6 (fábrica)", "origem": "synthetic", "projeto_id": "prj-dce70a5e1f"}, {"id": 7, "codigo": "VAL-5865", "nome": "Gisele Valor", "status": "pendente", "valor": 78.65, "descricao": "Registro sintético de valor #7 (fábrica)", "origem": "synthetic", "projeto_id": "prj-dce70a5e1f"}, {"id": 8, "codigo": "VAL-3256", "nome": "Hugo Valor", "status": "ativo", "valor": 32.56, "descricao": "Registro sintético de valor #8 (fábrica)", "origem": "synthetic", "projeto_id": "prj-dce70a5e1f"}], "centro": [{"id": 1, "codigo": "CEN-5257", "nome": "Ana Centro", "status": "pendente", "valor": 422.57, "descricao": "Registro sintético de centro #1 (fábrica)", "origem": "synthetic", "projeto_id": "prj-dce70a5e1f"}, {"id": 2, "codigo": "CEN-3030", "nome": "Bruno Centro", "status": "concluido", "valor": 400.3, "descricao": "Registro sintético de centro #2 (fábrica)", "origem": "synthetic", "projeto_id": "prj-dce70a5e1f"}, {"id": 3, "codigo": "CEN-6160", "nome": "Carla Centro", "status": "ativo", "valor": 351.6, "descricao": "Registro sintético de centro #3 (fábrica)", "origem": "synthetic", "projeto_id": "prj-dce70a5e1f"}, {"id": 4, "codigo": "CEN-2426", "nome": "Diego Centro", "status": "concluido", "valor": 164.26, "descricao": "Registro sintético de centro #4 (fábrica)", "origem": "synthetic", "projeto_id": "prj-dce70a5e1f"}, {"id": 5, "codigo": "CEN-4107", "nome": "Elena Centro", "status": "cancelado", "valor": 171.07, "descricao": "Registro sintético de centro #5 (fábrica)", "origem": "synthetic", "projeto_id": "prj-dce70a5e1f"}, {"id": 6, "codigo": "CEN-1440", "nome": "Fábio Centro", "status": "ativo", "valor": 264.4, "descricao": "Registro sintético de centro #6 (fábrica)", "origem": "synthetic", "projeto_id": "prj-dce70a5e1f"}, {"id": 7, "codigo": "CEN-9329", "nome": "Gisele Centro", "status": "pendente", "valor": 233.29, "descricao": "Registro sintético de centro #7 (fábrica)", "origem": "synthetic", "projeto_id": "prj-dce70a5e1f"}, {"id": 8, "codigo": "CEN-4094", "nome": "Hugo Centro", "status": "concluido", "valor": 350.94, "descricao": "Registro sintético de centro #8 (fábrica)", "origem": "synthetic", "projeto_id": "prj-dce70a5e1f"}]}''')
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
