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

_SEED_EMBEDDED = json.loads(r'''{"nota": [{"id": 1, "codigo": "NOT-8671", "nome": "Ana Nota", "status": "cancelado", "valor": 336.71, "descricao": "Registro sintético de nota #1 (fábrica)", "origem": "synthetic", "projeto_id": "prj-7f11ff3ae6"}, {"id": 2, "codigo": "NOT-4710", "nome": "Bruno Nota", "status": "concluido", "valor": 17.1, "descricao": "Registro sintético de nota #2 (fábrica)", "origem": "synthetic", "projeto_id": "prj-7f11ff3ae6"}, {"id": 3, "codigo": "NOT-5569", "nome": "Carla Nota", "status": "pendente", "valor": 35.69, "descricao": "Registro sintético de nota #3 (fábrica)", "origem": "synthetic", "projeto_id": "prj-7f11ff3ae6"}, {"id": 4, "codigo": "NOT-4236", "nome": "Diego Nota", "status": "ativo", "valor": 442.36, "descricao": "Registro sintético de nota #4 (fábrica)", "origem": "synthetic", "projeto_id": "prj-7f11ff3ae6"}, {"id": 5, "codigo": "NOT-1501", "nome": "Elena Nota", "status": "pendente", "valor": 275.01, "descricao": "Registro sintético de nota #5 (fábrica)", "origem": "synthetic", "projeto_id": "prj-7f11ff3ae6"}, {"id": 6, "codigo": "NOT-9301", "nome": "Fábio Nota", "status": "pendente", "valor": 393.01, "descricao": "Registro sintético de nota #6 (fábrica)", "origem": "synthetic", "projeto_id": "prj-7f11ff3ae6"}, {"id": 7, "codigo": "NOT-4429", "nome": "Gisele Nota", "status": "pendente", "valor": 214.29, "descricao": "Registro sintético de nota #7 (fábrica)", "origem": "synthetic", "projeto_id": "prj-7f11ff3ae6"}, {"id": 8, "codigo": "NOT-4369", "nome": "Hugo Nota", "status": "pendente", "valor": 483.69, "descricao": "Registro sintético de nota #8 (fábrica)", "origem": "synthetic", "projeto_id": "prj-7f11ff3ae6"}], "colaborador": [{"id": 1, "codigo": "COL-2362", "nome": "Ana Colaborador", "status": "concluido", "valor": 483.62, "descricao": "Registro sintético de colaborador #1 (fábrica)", "origem": "synthetic", "projeto_id": "prj-7f11ff3ae6", "email": "ana.colaborador1@exemplo.local", "papel": "gestor"}, {"id": 2, "codigo": "COL-4921", "nome": "Bruno Colaborador", "status": "pendente", "valor": 49.21, "descricao": "Registro sintético de colaborador #2 (fábrica)", "origem": "synthetic", "projeto_id": "prj-7f11ff3ae6", "email": "bruno.colaborador2@exemplo.local", "papel": "operador"}, {"id": 3, "codigo": "COL-5860", "nome": "Carla Colaborador", "status": "ativo", "valor": 188.6, "descricao": "Registro sintético de colaborador #3 (fábrica)", "origem": "synthetic", "projeto_id": "prj-7f11ff3ae6", "email": "carla.colaborador3@exemplo.local", "papel": "admin"}, {"id": 4, "codigo": "COL-4019", "nome": "Diego Colaborador", "status": "cancelado", "valor": 410.19, "descricao": "Registro sintético de colaborador #4 (fábrica)", "origem": "synthetic", "projeto_id": "prj-7f11ff3ae6", "email": "diego.colaborador4@exemplo.local", "papel": "usuario"}, {"id": 5, "codigo": "COL-6424", "nome": "Elena Colaborador", "status": "ativo", "valor": 54.24, "descricao": "Registro sintético de colaborador #5 (fábrica)", "origem": "synthetic", "projeto_id": "prj-7f11ff3ae6", "email": "elena.colaborador5@exemplo.local", "papel": "admin"}, {"id": 6, "codigo": "COL-4924", "nome": "Fábio Colaborador", "status": "ativo", "valor": 409.24, "descricao": "Registro sintético de colaborador #6 (fábrica)", "origem": "synthetic", "projeto_id": "prj-7f11ff3ae6", "email": "fábio.colaborador6@exemplo.local", "papel": "admin"}, {"id": 7, "codigo": "COL-4820", "nome": "Gisele Colaborador", "status": "ativo", "valor": 148.2, "descricao": "Registro sintético de colaborador #7 (fábrica)", "origem": "synthetic", "projeto_id": "prj-7f11ff3ae6", "email": "gisele.colaborador7@exemplo.local", "papel": "admin"}, {"id": 8, "codigo": "COL-5382", "nome": "Hugo Colaborador", "status": "concluido", "valor": 383.82, "descricao": "Registro sintético de colaborador #8 (fábrica)", "origem": "synthetic", "projeto_id": "prj-7f11ff3ae6", "email": "hugo.colaborador8@exemplo.local", "papel": "gestor"}], "valor": [{"id": 1, "codigo": "VAL-1389", "nome": "Ana Valor", "status": "pendente", "valor": 133.89, "descricao": "Registro sintético de valor #1 (fábrica)", "origem": "synthetic", "projeto_id": "prj-7f11ff3ae6"}, {"id": 2, "codigo": "VAL-8357", "nome": "Bruno Valor", "status": "pendente", "valor": 233.57, "descricao": "Registro sintético de valor #2 (fábrica)", "origem": "synthetic", "projeto_id": "prj-7f11ff3ae6"}, {"id": 3, "codigo": "VAL-1754", "nome": "Carla Valor", "status": "concluido", "valor": 257.54, "descricao": "Registro sintético de valor #3 (fábrica)", "origem": "synthetic", "projeto_id": "prj-7f11ff3ae6"}, {"id": 4, "codigo": "VAL-4642", "nome": "Diego Valor", "status": "concluido", "valor": 146.42, "descricao": "Registro sintético de valor #4 (fábrica)", "origem": "synthetic", "projeto_id": "prj-7f11ff3ae6"}, {"id": 5, "codigo": "VAL-5712", "nome": "Elena Valor", "status": "ativo", "valor": 87.12, "descricao": "Registro sintético de valor #5 (fábrica)", "origem": "synthetic", "projeto_id": "prj-7f11ff3ae6"}, {"id": 6, "codigo": "VAL-6923", "nome": "Fábio Valor", "status": "cancelado", "valor": 469.23, "descricao": "Registro sintético de valor #6 (fábrica)", "origem": "synthetic", "projeto_id": "prj-7f11ff3ae6"}, {"id": 7, "codigo": "VAL-4851", "nome": "Gisele Valor", "status": "cancelado", "valor": 448.51, "descricao": "Registro sintético de valor #7 (fábrica)", "origem": "synthetic", "projeto_id": "prj-7f11ff3ae6"}, {"id": 8, "codigo": "VAL-2498", "nome": "Hugo Valor", "status": "concluido", "valor": 424.98, "descricao": "Registro sintético de valor #8 (fábrica)", "origem": "synthetic", "projeto_id": "prj-7f11ff3ae6"}], "centro": [{"id": 1, "codigo": "CEN-5768", "nome": "Ana Centro", "status": "ativo", "valor": 237.68, "descricao": "Registro sintético de centro #1 (fábrica)", "origem": "synthetic", "projeto_id": "prj-7f11ff3ae6"}, {"id": 2, "codigo": "CEN-4686", "nome": "Bruno Centro", "status": "concluido", "valor": 246.86, "descricao": "Registro sintético de centro #2 (fábrica)", "origem": "synthetic", "projeto_id": "prj-7f11ff3ae6"}, {"id": 3, "codigo": "CEN-3853", "nome": "Carla Centro", "status": "pendente", "valor": 358.53, "descricao": "Registro sintético de centro #3 (fábrica)", "origem": "synthetic", "projeto_id": "prj-7f11ff3ae6"}, {"id": 4, "codigo": "CEN-3186", "nome": "Diego Centro", "status": "concluido", "valor": 411.86, "descricao": "Registro sintético de centro #4 (fábrica)", "origem": "synthetic", "projeto_id": "prj-7f11ff3ae6"}, {"id": 5, "codigo": "CEN-9913", "nome": "Elena Centro", "status": "pendente", "valor": 279.13, "descricao": "Registro sintético de centro #5 (fábrica)", "origem": "synthetic", "projeto_id": "prj-7f11ff3ae6"}, {"id": 6, "codigo": "CEN-7838", "nome": "Fábio Centro", "status": "concluido", "valor": 288.38, "descricao": "Registro sintético de centro #6 (fábrica)", "origem": "synthetic", "projeto_id": "prj-7f11ff3ae6"}, {"id": 7, "codigo": "CEN-7220", "nome": "Gisele Centro", "status": "ativo", "valor": 432.2, "descricao": "Registro sintético de centro #7 (fábrica)", "origem": "synthetic", "projeto_id": "prj-7f11ff3ae6"}, {"id": 8, "codigo": "CEN-1006", "nome": "Hugo Centro", "status": "concluido", "valor": 300.06, "descricao": "Registro sintético de centro #8 (fábrica)", "origem": "synthetic", "projeto_id": "prj-7f11ff3ae6"}]}''')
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
