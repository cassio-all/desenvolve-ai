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

_SEED_EMBEDDED = json.loads(r'''{"nota": [{"id": 1, "codigo": "NOT-6882", "nome": "Ana Nota", "status": "concluido", "valor": 198.82, "descricao": "Registro sintético de nota #1 (fábrica)", "origem": "synthetic", "projeto_id": "prj-6a12a079d8"}, {"id": 2, "codigo": "NOT-2088", "nome": "Bruno Nota", "status": "ativo", "valor": 270.88, "descricao": "Registro sintético de nota #2 (fábrica)", "origem": "synthetic", "projeto_id": "prj-6a12a079d8"}, {"id": 3, "codigo": "NOT-2594", "nome": "Carla Nota", "status": "concluido", "valor": 425.94, "descricao": "Registro sintético de nota #3 (fábrica)", "origem": "synthetic", "projeto_id": "prj-6a12a079d8"}, {"id": 4, "codigo": "NOT-3576", "nome": "Diego Nota", "status": "ativo", "valor": 365.76, "descricao": "Registro sintético de nota #4 (fábrica)", "origem": "synthetic", "projeto_id": "prj-6a12a079d8"}, {"id": 5, "codigo": "NOT-3928", "nome": "Elena Nota", "status": "ativo", "valor": 449.28, "descricao": "Registro sintético de nota #5 (fábrica)", "origem": "synthetic", "projeto_id": "prj-6a12a079d8"}, {"id": 6, "codigo": "NOT-6880", "nome": "Fábio Nota", "status": "ativo", "valor": 258.8, "descricao": "Registro sintético de nota #6 (fábrica)", "origem": "synthetic", "projeto_id": "prj-6a12a079d8"}, {"id": 7, "codigo": "NOT-5114", "nome": "Gisele Nota", "status": "concluido", "valor": 121.14, "descricao": "Registro sintético de nota #7 (fábrica)", "origem": "synthetic", "projeto_id": "prj-6a12a079d8"}, {"id": 8, "codigo": "NOT-6801", "nome": "Hugo Nota", "status": "pendente", "valor": 18.01, "descricao": "Registro sintético de nota #8 (fábrica)", "origem": "synthetic", "projeto_id": "prj-6a12a079d8"}], "colaborador": [{"id": 1, "codigo": "COL-1713", "nome": "Ana Colaborador", "status": "pendente", "valor": 447.13, "descricao": "Registro sintético de colaborador #1 (fábrica)", "origem": "synthetic", "projeto_id": "prj-6a12a079d8", "email": "ana.colaborador1@exemplo.local", "papel": "operador"}, {"id": 2, "codigo": "COL-1752", "nome": "Bruno Colaborador", "status": "ativo", "valor": 497.52, "descricao": "Registro sintético de colaborador #2 (fábrica)", "origem": "synthetic", "projeto_id": "prj-6a12a079d8", "email": "bruno.colaborador2@exemplo.local", "papel": "admin"}, {"id": 3, "codigo": "COL-8203", "nome": "Carla Colaborador", "status": "cancelado", "valor": 292.03, "descricao": "Registro sintético de colaborador #3 (fábrica)", "origem": "synthetic", "projeto_id": "prj-6a12a079d8", "email": "carla.colaborador3@exemplo.local", "papel": "usuario"}, {"id": 4, "codigo": "COL-9549", "nome": "Diego Colaborador", "status": "pendente", "valor": 435.49, "descricao": "Registro sintético de colaborador #4 (fábrica)", "origem": "synthetic", "projeto_id": "prj-6a12a079d8", "email": "diego.colaborador4@exemplo.local", "papel": "operador"}, {"id": 5, "codigo": "COL-2886", "nome": "Elena Colaborador", "status": "concluido", "valor": 338.86, "descricao": "Registro sintético de colaborador #5 (fábrica)", "origem": "synthetic", "projeto_id": "prj-6a12a079d8", "email": "elena.colaborador5@exemplo.local", "papel": "gestor"}, {"id": 6, "codigo": "COL-8996", "nome": "Fábio Colaborador", "status": "ativo", "valor": 99.96, "descricao": "Registro sintético de colaborador #6 (fábrica)", "origem": "synthetic", "projeto_id": "prj-6a12a079d8", "email": "fábio.colaborador6@exemplo.local", "papel": "admin"}, {"id": 7, "codigo": "COL-2077", "nome": "Gisele Colaborador", "status": "pendente", "valor": 440.77, "descricao": "Registro sintético de colaborador #7 (fábrica)", "origem": "synthetic", "projeto_id": "prj-6a12a079d8", "email": "gisele.colaborador7@exemplo.local", "papel": "operador"}, {"id": 8, "codigo": "COL-6536", "nome": "Hugo Colaborador", "status": "ativo", "valor": 475.36, "descricao": "Registro sintético de colaborador #8 (fábrica)", "origem": "synthetic", "projeto_id": "prj-6a12a079d8", "email": "hugo.colaborador8@exemplo.local", "papel": "admin"}], "valor": [{"id": 1, "codigo": "VAL-4736", "nome": "Ana Valor", "status": "ativo", "valor": 367.36, "descricao": "Registro sintético de valor #1 (fábrica)", "origem": "synthetic", "projeto_id": "prj-6a12a079d8"}, {"id": 2, "codigo": "VAL-1096", "nome": "Bruno Valor", "status": "ativo", "valor": 460.96, "descricao": "Registro sintético de valor #2 (fábrica)", "origem": "synthetic", "projeto_id": "prj-6a12a079d8"}, {"id": 3, "codigo": "VAL-1069", "nome": "Carla Valor", "status": "pendente", "valor": 470.69, "descricao": "Registro sintético de valor #3 (fábrica)", "origem": "synthetic", "projeto_id": "prj-6a12a079d8"}, {"id": 4, "codigo": "VAL-5179", "nome": "Diego Valor", "status": "cancelado", "valor": 131.79, "descricao": "Registro sintético de valor #4 (fábrica)", "origem": "synthetic", "projeto_id": "prj-6a12a079d8"}, {"id": 5, "codigo": "VAL-7956", "nome": "Elena Valor", "status": "ativo", "valor": 49.56, "descricao": "Registro sintético de valor #5 (fábrica)", "origem": "synthetic", "projeto_id": "prj-6a12a079d8"}, {"id": 6, "codigo": "VAL-9653", "nome": "Fábio Valor", "status": "pendente", "valor": 366.53, "descricao": "Registro sintético de valor #6 (fábrica)", "origem": "synthetic", "projeto_id": "prj-6a12a079d8"}, {"id": 7, "codigo": "VAL-3289", "nome": "Gisele Valor", "status": "pendente", "valor": 442.89, "descricao": "Registro sintético de valor #7 (fábrica)", "origem": "synthetic", "projeto_id": "prj-6a12a079d8"}, {"id": 8, "codigo": "VAL-9015", "nome": "Hugo Valor", "status": "cancelado", "valor": 20.15, "descricao": "Registro sintético de valor #8 (fábrica)", "origem": "synthetic", "projeto_id": "prj-6a12a079d8"}], "centro": [{"id": 1, "codigo": "CEN-1384", "nome": "Ana Centro", "status": "ativo", "valor": 13.84, "descricao": "Registro sintético de centro #1 (fábrica)", "origem": "synthetic", "projeto_id": "prj-6a12a079d8"}, {"id": 2, "codigo": "CEN-8503", "nome": "Bruno Centro", "status": "cancelado", "valor": 115.03, "descricao": "Registro sintético de centro #2 (fábrica)", "origem": "synthetic", "projeto_id": "prj-6a12a079d8"}, {"id": 3, "codigo": "CEN-1873", "nome": "Carla Centro", "status": "pendente", "valor": 498.73, "descricao": "Registro sintético de centro #3 (fábrica)", "origem": "synthetic", "projeto_id": "prj-6a12a079d8"}, {"id": 4, "codigo": "CEN-7261", "nome": "Diego Centro", "status": "pendente", "valor": 52.61, "descricao": "Registro sintético de centro #4 (fábrica)", "origem": "synthetic", "projeto_id": "prj-6a12a079d8"}, {"id": 5, "codigo": "CEN-3801", "nome": "Elena Centro", "status": "pendente", "valor": 228.01, "descricao": "Registro sintético de centro #5 (fábrica)", "origem": "synthetic", "projeto_id": "prj-6a12a079d8"}, {"id": 6, "codigo": "CEN-9302", "nome": "Fábio Centro", "status": "concluido", "valor": 133.02, "descricao": "Registro sintético de centro #6 (fábrica)", "origem": "synthetic", "projeto_id": "prj-6a12a079d8"}, {"id": 7, "codigo": "CEN-3646", "nome": "Gisele Centro", "status": "concluido", "valor": 196.46, "descricao": "Registro sintético de centro #7 (fábrica)", "origem": "synthetic", "projeto_id": "prj-6a12a079d8"}, {"id": 8, "codigo": "CEN-1127", "nome": "Hugo Centro", "status": "cancelado", "valor": 421.27, "descricao": "Registro sintético de centro #8 (fábrica)", "origem": "synthetic", "projeto_id": "prj-6a12a079d8"}]}''')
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
