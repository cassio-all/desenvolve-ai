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

_SEED_EMBEDDED = json.loads(r'''{"nota": [{"id": 1, "codigo": "NOT-3243", "nome": "Ana Nota", "status": "cancelado", "valor": 332.43, "descricao": "Registro sintético de nota #1 (fábrica)", "origem": "synthetic", "projeto_id": "prj-960b31eaa3"}, {"id": 2, "codigo": "NOT-4397", "nome": "Bruno Nota", "status": "pendente", "valor": 233.97, "descricao": "Registro sintético de nota #2 (fábrica)", "origem": "synthetic", "projeto_id": "prj-960b31eaa3"}, {"id": 3, "codigo": "NOT-5369", "nome": "Carla Nota", "status": "pendente", "valor": 273.69, "descricao": "Registro sintético de nota #3 (fábrica)", "origem": "synthetic", "projeto_id": "prj-960b31eaa3"}, {"id": 4, "codigo": "NOT-2850", "nome": "Diego Nota", "status": "concluido", "valor": 298.5, "descricao": "Registro sintético de nota #4 (fábrica)", "origem": "synthetic", "projeto_id": "prj-960b31eaa3"}, {"id": 5, "codigo": "NOT-6487", "nome": "Elena Nota", "status": "cancelado", "valor": 374.87, "descricao": "Registro sintético de nota #5 (fábrica)", "origem": "synthetic", "projeto_id": "prj-960b31eaa3"}, {"id": 6, "codigo": "NOT-3000", "nome": "Fábio Nota", "status": "ativo", "valor": 220.0, "descricao": "Registro sintético de nota #6 (fábrica)", "origem": "synthetic", "projeto_id": "prj-960b31eaa3"}, {"id": 7, "codigo": "NOT-2213", "nome": "Gisele Nota", "status": "pendente", "valor": 222.13, "descricao": "Registro sintético de nota #7 (fábrica)", "origem": "synthetic", "projeto_id": "prj-960b31eaa3"}, {"id": 8, "codigo": "NOT-1106", "nome": "Hugo Nota", "status": "concluido", "valor": 201.06, "descricao": "Registro sintético de nota #8 (fábrica)", "origem": "synthetic", "projeto_id": "prj-960b31eaa3"}], "colaborador": [{"id": 1, "codigo": "COL-7999", "nome": "Ana Colaborador", "status": "cancelado", "valor": 359.99, "descricao": "Registro sintético de colaborador #1 (fábrica)", "origem": "synthetic", "projeto_id": "prj-960b31eaa3", "email": "ana.colaborador1@exemplo.local", "papel": "usuario"}, {"id": 2, "codigo": "COL-4844", "nome": "Bruno Colaborador", "status": "ativo", "valor": 118.44, "descricao": "Registro sintético de colaborador #2 (fábrica)", "origem": "synthetic", "projeto_id": "prj-960b31eaa3", "email": "bruno.colaborador2@exemplo.local", "papel": "admin"}, {"id": 3, "codigo": "COL-3049", "nome": "Carla Colaborador", "status": "pendente", "valor": 360.49, "descricao": "Registro sintético de colaborador #3 (fábrica)", "origem": "synthetic", "projeto_id": "prj-960b31eaa3", "email": "carla.colaborador3@exemplo.local", "papel": "operador"}, {"id": 4, "codigo": "COL-1605", "nome": "Diego Colaborador", "status": "pendente", "valor": 456.05, "descricao": "Registro sintético de colaborador #4 (fábrica)", "origem": "synthetic", "projeto_id": "prj-960b31eaa3", "email": "diego.colaborador4@exemplo.local", "papel": "operador"}, {"id": 5, "codigo": "COL-1335", "nome": "Elena Colaborador", "status": "cancelado", "valor": 133.35, "descricao": "Registro sintético de colaborador #5 (fábrica)", "origem": "synthetic", "projeto_id": "prj-960b31eaa3", "email": "elena.colaborador5@exemplo.local", "papel": "usuario"}, {"id": 6, "codigo": "COL-5686", "nome": "Fábio Colaborador", "status": "concluido", "valor": 166.86, "descricao": "Registro sintético de colaborador #6 (fábrica)", "origem": "synthetic", "projeto_id": "prj-960b31eaa3", "email": "fábio.colaborador6@exemplo.local", "papel": "gestor"}, {"id": 7, "codigo": "COL-6949", "nome": "Gisele Colaborador", "status": "pendente", "valor": 289.49, "descricao": "Registro sintético de colaborador #7 (fábrica)", "origem": "synthetic", "projeto_id": "prj-960b31eaa3", "email": "gisele.colaborador7@exemplo.local", "papel": "operador"}, {"id": 8, "codigo": "COL-3106", "nome": "Hugo Colaborador", "status": "concluido", "valor": 291.06, "descricao": "Registro sintético de colaborador #8 (fábrica)", "origem": "synthetic", "projeto_id": "prj-960b31eaa3", "email": "hugo.colaborador8@exemplo.local", "papel": "gestor"}], "valor": [{"id": 1, "codigo": "VAL-4366", "nome": "Ana Valor", "status": "concluido", "valor": 113.66, "descricao": "Registro sintético de valor #1 (fábrica)", "origem": "synthetic", "projeto_id": "prj-960b31eaa3"}, {"id": 2, "codigo": "VAL-5860", "nome": "Bruno Valor", "status": "ativo", "valor": 448.6, "descricao": "Registro sintético de valor #2 (fábrica)", "origem": "synthetic", "projeto_id": "prj-960b31eaa3"}, {"id": 3, "codigo": "VAL-9858", "nome": "Carla Valor", "status": "concluido", "valor": 168.58, "descricao": "Registro sintético de valor #3 (fábrica)", "origem": "synthetic", "projeto_id": "prj-960b31eaa3"}, {"id": 4, "codigo": "VAL-7338", "nome": "Diego Valor", "status": "concluido", "valor": 193.38, "descricao": "Registro sintético de valor #4 (fábrica)", "origem": "synthetic", "projeto_id": "prj-960b31eaa3"}, {"id": 5, "codigo": "VAL-1454", "nome": "Elena Valor", "status": "concluido", "valor": 34.54, "descricao": "Registro sintético de valor #5 (fábrica)", "origem": "synthetic", "projeto_id": "prj-960b31eaa3"}, {"id": 6, "codigo": "VAL-8317", "nome": "Fábio Valor", "status": "pendente", "valor": 223.17, "descricao": "Registro sintético de valor #6 (fábrica)", "origem": "synthetic", "projeto_id": "prj-960b31eaa3"}, {"id": 7, "codigo": "VAL-3464", "nome": "Gisele Valor", "status": "ativo", "valor": 114.64, "descricao": "Registro sintético de valor #7 (fábrica)", "origem": "synthetic", "projeto_id": "prj-960b31eaa3"}, {"id": 8, "codigo": "VAL-3901", "nome": "Hugo Valor", "status": "pendente", "valor": 269.01, "descricao": "Registro sintético de valor #8 (fábrica)", "origem": "synthetic", "projeto_id": "prj-960b31eaa3"}], "centro": [{"id": 1, "codigo": "CEN-4401", "nome": "Ana Centro", "status": "pendente", "valor": 494.01, "descricao": "Registro sintético de centro #1 (fábrica)", "origem": "synthetic", "projeto_id": "prj-960b31eaa3"}, {"id": 2, "codigo": "CEN-1274", "nome": "Bruno Centro", "status": "concluido", "valor": 472.74, "descricao": "Registro sintético de centro #2 (fábrica)", "origem": "synthetic", "projeto_id": "prj-960b31eaa3"}, {"id": 3, "codigo": "CEN-9353", "nome": "Carla Centro", "status": "pendente", "valor": 433.53, "descricao": "Registro sintético de centro #3 (fábrica)", "origem": "synthetic", "projeto_id": "prj-960b31eaa3"}, {"id": 4, "codigo": "CEN-2277", "nome": "Diego Centro", "status": "pendente", "valor": 212.77, "descricao": "Registro sintético de centro #4 (fábrica)", "origem": "synthetic", "projeto_id": "prj-960b31eaa3"}, {"id": 5, "codigo": "CEN-7339", "nome": "Elena Centro", "status": "cancelado", "valor": 453.39, "descricao": "Registro sintético de centro #5 (fábrica)", "origem": "synthetic", "projeto_id": "prj-960b31eaa3"}, {"id": 6, "codigo": "CEN-8447", "nome": "Fábio Centro", "status": "cancelado", "valor": 234.47, "descricao": "Registro sintético de centro #6 (fábrica)", "origem": "synthetic", "projeto_id": "prj-960b31eaa3"}, {"id": 7, "codigo": "CEN-6274", "nome": "Gisele Centro", "status": "concluido", "valor": 202.74, "descricao": "Registro sintético de centro #7 (fábrica)", "origem": "synthetic", "projeto_id": "prj-960b31eaa3"}, {"id": 8, "codigo": "CEN-5853", "nome": "Hugo Centro", "status": "pendente", "valor": 268.53, "descricao": "Registro sintético de centro #8 (fábrica)", "origem": "synthetic", "projeto_id": "prj-960b31eaa3"}]}''')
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
