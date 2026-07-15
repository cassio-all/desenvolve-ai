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

_SEED_EMBEDDED = json.loads(r'''{"nota": [{"id": 1, "codigo": "NOT-7565", "nome": "Ana Nota", "status": "pendente", "valor": 185.65, "descricao": "Registro sintético de nota #1 (fábrica)", "origem": "synthetic", "projeto_id": "prj-a0c05ca9ee"}, {"id": 2, "codigo": "NOT-2121", "nome": "Bruno Nota", "status": "pendente", "valor": 141.21, "descricao": "Registro sintético de nota #2 (fábrica)", "origem": "synthetic", "projeto_id": "prj-a0c05ca9ee"}, {"id": 3, "codigo": "NOT-8741", "nome": "Carla Nota", "status": "pendente", "valor": 197.41, "descricao": "Registro sintético de nota #3 (fábrica)", "origem": "synthetic", "projeto_id": "prj-a0c05ca9ee"}, {"id": 4, "codigo": "NOT-1822", "nome": "Diego Nota", "status": "concluido", "valor": 128.22, "descricao": "Registro sintético de nota #4 (fábrica)", "origem": "synthetic", "projeto_id": "prj-a0c05ca9ee"}, {"id": 5, "codigo": "NOT-4694", "nome": "Elena Nota", "status": "concluido", "valor": 46.94, "descricao": "Registro sintético de nota #5 (fábrica)", "origem": "synthetic", "projeto_id": "prj-a0c05ca9ee"}, {"id": 6, "codigo": "NOT-5680", "nome": "Fábio Nota", "status": "ativo", "valor": 296.8, "descricao": "Registro sintético de nota #6 (fábrica)", "origem": "synthetic", "projeto_id": "prj-a0c05ca9ee"}, {"id": 7, "codigo": "NOT-1556", "nome": "Gisele Nota", "status": "ativo", "valor": 415.56, "descricao": "Registro sintético de nota #7 (fábrica)", "origem": "synthetic", "projeto_id": "prj-a0c05ca9ee"}, {"id": 8, "codigo": "NOT-3501", "nome": "Hugo Nota", "status": "pendente", "valor": 45.01, "descricao": "Registro sintético de nota #8 (fábrica)", "origem": "synthetic", "projeto_id": "prj-a0c05ca9ee"}], "colaborador": [{"id": 1, "codigo": "COL-9547", "nome": "Ana Colaborador", "status": "cancelado", "valor": 415.47, "descricao": "Registro sintético de colaborador #1 (fábrica)", "origem": "synthetic", "projeto_id": "prj-a0c05ca9ee", "email": "ana.colaborador1@exemplo.local", "papel": "usuario"}, {"id": 2, "codigo": "COL-5410", "nome": "Bruno Colaborador", "status": "concluido", "valor": 124.1, "descricao": "Registro sintético de colaborador #2 (fábrica)", "origem": "synthetic", "projeto_id": "prj-a0c05ca9ee", "email": "bruno.colaborador2@exemplo.local", "papel": "gestor"}, {"id": 3, "codigo": "COL-5096", "nome": "Carla Colaborador", "status": "ativo", "valor": 210.96, "descricao": "Registro sintético de colaborador #3 (fábrica)", "origem": "synthetic", "projeto_id": "prj-a0c05ca9ee", "email": "carla.colaborador3@exemplo.local", "papel": "admin"}, {"id": 4, "codigo": "COL-7119", "nome": "Diego Colaborador", "status": "cancelado", "valor": 361.19, "descricao": "Registro sintético de colaborador #4 (fábrica)", "origem": "synthetic", "projeto_id": "prj-a0c05ca9ee", "email": "diego.colaborador4@exemplo.local", "papel": "usuario"}, {"id": 5, "codigo": "COL-7027", "nome": "Elena Colaborador", "status": "cancelado", "valor": 450.27, "descricao": "Registro sintético de colaborador #5 (fábrica)", "origem": "synthetic", "projeto_id": "prj-a0c05ca9ee", "email": "elena.colaborador5@exemplo.local", "papel": "usuario"}, {"id": 6, "codigo": "COL-1582", "nome": "Fábio Colaborador", "status": "concluido", "valor": 235.82, "descricao": "Registro sintético de colaborador #6 (fábrica)", "origem": "synthetic", "projeto_id": "prj-a0c05ca9ee", "email": "fábio.colaborador6@exemplo.local", "papel": "gestor"}, {"id": 7, "codigo": "COL-2639", "nome": "Gisele Colaborador", "status": "cancelado", "valor": 56.39, "descricao": "Registro sintético de colaborador #7 (fábrica)", "origem": "synthetic", "projeto_id": "prj-a0c05ca9ee", "email": "gisele.colaborador7@exemplo.local", "papel": "usuario"}, {"id": 8, "codigo": "COL-8778", "nome": "Hugo Colaborador", "status": "concluido", "valor": 417.78, "descricao": "Registro sintético de colaborador #8 (fábrica)", "origem": "synthetic", "projeto_id": "prj-a0c05ca9ee", "email": "hugo.colaborador8@exemplo.local", "papel": "gestor"}], "valor": [{"id": 1, "codigo": "VAL-1495", "nome": "Ana Valor", "status": "cancelado", "valor": 124.95, "descricao": "Registro sintético de valor #1 (fábrica)", "origem": "synthetic", "projeto_id": "prj-a0c05ca9ee"}, {"id": 2, "codigo": "VAL-8958", "nome": "Bruno Valor", "status": "concluido", "valor": 219.58, "descricao": "Registro sintético de valor #2 (fábrica)", "origem": "synthetic", "projeto_id": "prj-a0c05ca9ee"}, {"id": 3, "codigo": "VAL-2209", "nome": "Carla Valor", "status": "pendente", "valor": 192.09, "descricao": "Registro sintético de valor #3 (fábrica)", "origem": "synthetic", "projeto_id": "prj-a0c05ca9ee"}, {"id": 4, "codigo": "VAL-2869", "nome": "Diego Valor", "status": "pendente", "valor": 118.69, "descricao": "Registro sintético de valor #4 (fábrica)", "origem": "synthetic", "projeto_id": "prj-a0c05ca9ee"}, {"id": 5, "codigo": "VAL-9110", "nome": "Elena Valor", "status": "concluido", "valor": 81.1, "descricao": "Registro sintético de valor #5 (fábrica)", "origem": "synthetic", "projeto_id": "prj-a0c05ca9ee"}, {"id": 6, "codigo": "VAL-2091", "nome": "Fábio Valor", "status": "cancelado", "valor": 190.91, "descricao": "Registro sintético de valor #6 (fábrica)", "origem": "synthetic", "projeto_id": "prj-a0c05ca9ee"}, {"id": 7, "codigo": "VAL-7537", "nome": "Gisele Valor", "status": "pendente", "valor": 315.37, "descricao": "Registro sintético de valor #7 (fábrica)", "origem": "synthetic", "projeto_id": "prj-a0c05ca9ee"}, {"id": 8, "codigo": "VAL-1074", "nome": "Hugo Valor", "status": "concluido", "valor": 500.74, "descricao": "Registro sintético de valor #8 (fábrica)", "origem": "synthetic", "projeto_id": "prj-a0c05ca9ee"}], "centro": [{"id": 1, "codigo": "CEN-7215", "nome": "Ana Centro", "status": "cancelado", "valor": 402.15, "descricao": "Registro sintético de centro #1 (fábrica)", "origem": "synthetic", "projeto_id": "prj-a0c05ca9ee"}, {"id": 2, "codigo": "CEN-6448", "nome": "Bruno Centro", "status": "ativo", "valor": 64.48, "descricao": "Registro sintético de centro #2 (fábrica)", "origem": "synthetic", "projeto_id": "prj-a0c05ca9ee"}, {"id": 3, "codigo": "CEN-7615", "nome": "Carla Centro", "status": "cancelado", "valor": 146.15, "descricao": "Registro sintético de centro #3 (fábrica)", "origem": "synthetic", "projeto_id": "prj-a0c05ca9ee"}, {"id": 4, "codigo": "CEN-1759", "nome": "Diego Centro", "status": "cancelado", "valor": 187.59, "descricao": "Registro sintético de centro #4 (fábrica)", "origem": "synthetic", "projeto_id": "prj-a0c05ca9ee"}, {"id": 5, "codigo": "CEN-7766", "nome": "Elena Centro", "status": "concluido", "valor": 177.66, "descricao": "Registro sintético de centro #5 (fábrica)", "origem": "synthetic", "projeto_id": "prj-a0c05ca9ee"}, {"id": 6, "codigo": "CEN-3428", "nome": "Fábio Centro", "status": "ativo", "valor": 124.28, "descricao": "Registro sintético de centro #6 (fábrica)", "origem": "synthetic", "projeto_id": "prj-a0c05ca9ee"}, {"id": 7, "codigo": "CEN-3702", "nome": "Gisele Centro", "status": "concluido", "valor": 477.02, "descricao": "Registro sintético de centro #7 (fábrica)", "origem": "synthetic", "projeto_id": "prj-a0c05ca9ee"}, {"id": 8, "codigo": "CEN-9141", "nome": "Hugo Centro", "status": "pendente", "valor": 411.41, "descricao": "Registro sintético de centro #8 (fábrica)", "origem": "synthetic", "projeto_id": "prj-a0c05ca9ee"}]}''')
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
