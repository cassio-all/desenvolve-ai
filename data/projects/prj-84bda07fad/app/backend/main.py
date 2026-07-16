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

_SEED_EMBEDDED = json.loads(r'''{"nota": [{"id": 1, "codigo": "NOT-6664", "nome": "Ana Nota", "status": "ativo", "valor": 176.64, "descricao": "Registro sintético de nota #1 (fábrica)", "origem": "synthetic", "projeto_id": "prj-84bda07fad"}, {"id": 2, "codigo": "NOT-8877", "nome": "Bruno Nota", "status": "pendente", "valor": 58.77, "descricao": "Registro sintético de nota #2 (fábrica)", "origem": "synthetic", "projeto_id": "prj-84bda07fad"}, {"id": 3, "codigo": "NOT-7902", "nome": "Carla Nota", "status": "concluido", "valor": 369.02, "descricao": "Registro sintético de nota #3 (fábrica)", "origem": "synthetic", "projeto_id": "prj-84bda07fad"}, {"id": 4, "codigo": "NOT-6669", "nome": "Diego Nota", "status": "pendente", "valor": 436.69, "descricao": "Registro sintético de nota #4 (fábrica)", "origem": "synthetic", "projeto_id": "prj-84bda07fad"}, {"id": 5, "codigo": "NOT-7034", "nome": "Elena Nota", "status": "concluido", "valor": 190.34, "descricao": "Registro sintético de nota #5 (fábrica)", "origem": "synthetic", "projeto_id": "prj-84bda07fad"}, {"id": 6, "codigo": "NOT-7812", "nome": "Fábio Nota", "status": "ativo", "valor": 488.12, "descricao": "Registro sintético de nota #6 (fábrica)", "origem": "synthetic", "projeto_id": "prj-84bda07fad"}, {"id": 7, "codigo": "NOT-2606", "nome": "Gisele Nota", "status": "concluido", "valor": 226.06, "descricao": "Registro sintético de nota #7 (fábrica)", "origem": "synthetic", "projeto_id": "prj-84bda07fad"}, {"id": 8, "codigo": "NOT-5826", "nome": "Hugo Nota", "status": "concluido", "valor": 68.26, "descricao": "Registro sintético de nota #8 (fábrica)", "origem": "synthetic", "projeto_id": "prj-84bda07fad"}], "colaborador": [{"id": 1, "codigo": "COL-2989", "nome": "Ana Colaborador", "status": "pendente", "valor": 69.89, "descricao": "Registro sintético de colaborador #1 (fábrica)", "origem": "synthetic", "projeto_id": "prj-84bda07fad", "email": "ana.colaborador1@exemplo.local", "papel": "operador"}, {"id": 2, "codigo": "COL-9249", "nome": "Bruno Colaborador", "status": "pendente", "valor": 52.49, "descricao": "Registro sintético de colaborador #2 (fábrica)", "origem": "synthetic", "projeto_id": "prj-84bda07fad", "email": "bruno.colaborador2@exemplo.local", "papel": "operador"}, {"id": 3, "codigo": "COL-3727", "nome": "Carla Colaborador", "status": "cancelado", "valor": 417.27, "descricao": "Registro sintético de colaborador #3 (fábrica)", "origem": "synthetic", "projeto_id": "prj-84bda07fad", "email": "carla.colaborador3@exemplo.local", "papel": "usuario"}, {"id": 4, "codigo": "COL-9966", "nome": "Diego Colaborador", "status": "concluido", "valor": 179.66, "descricao": "Registro sintético de colaborador #4 (fábrica)", "origem": "synthetic", "projeto_id": "prj-84bda07fad", "email": "diego.colaborador4@exemplo.local", "papel": "gestor"}, {"id": 5, "codigo": "COL-5997", "nome": "Elena Colaborador", "status": "pendente", "valor": 429.97, "descricao": "Registro sintético de colaborador #5 (fábrica)", "origem": "synthetic", "projeto_id": "prj-84bda07fad", "email": "elena.colaborador5@exemplo.local", "papel": "operador"}, {"id": 6, "codigo": "COL-6747", "nome": "Fábio Colaborador", "status": "cancelado", "valor": 257.47, "descricao": "Registro sintético de colaborador #6 (fábrica)", "origem": "synthetic", "projeto_id": "prj-84bda07fad", "email": "fábio.colaborador6@exemplo.local", "papel": "usuario"}, {"id": 7, "codigo": "COL-2076", "nome": "Gisele Colaborador", "status": "ativo", "valor": 90.76, "descricao": "Registro sintético de colaborador #7 (fábrica)", "origem": "synthetic", "projeto_id": "prj-84bda07fad", "email": "gisele.colaborador7@exemplo.local", "papel": "admin"}, {"id": 8, "codigo": "COL-9548", "nome": "Hugo Colaborador", "status": "ativo", "valor": 45.48, "descricao": "Registro sintético de colaborador #8 (fábrica)", "origem": "synthetic", "projeto_id": "prj-84bda07fad", "email": "hugo.colaborador8@exemplo.local", "papel": "admin"}], "valor": [{"id": 1, "codigo": "VAL-8412", "nome": "Ana Valor", "status": "ativo", "valor": 474.12, "descricao": "Registro sintético de valor #1 (fábrica)", "origem": "synthetic", "projeto_id": "prj-84bda07fad"}, {"id": 2, "codigo": "VAL-1064", "nome": "Bruno Valor", "status": "ativo", "valor": 250.64, "descricao": "Registro sintético de valor #2 (fábrica)", "origem": "synthetic", "projeto_id": "prj-84bda07fad"}, {"id": 3, "codigo": "VAL-6466", "nome": "Carla Valor", "status": "concluido", "valor": 504.66, "descricao": "Registro sintético de valor #3 (fábrica)", "origem": "synthetic", "projeto_id": "prj-84bda07fad"}, {"id": 4, "codigo": "VAL-9504", "nome": "Diego Valor", "status": "ativo", "valor": 365.04, "descricao": "Registro sintético de valor #4 (fábrica)", "origem": "synthetic", "projeto_id": "prj-84bda07fad"}, {"id": 5, "codigo": "VAL-8996", "nome": "Elena Valor", "status": "ativo", "valor": 59.96, "descricao": "Registro sintético de valor #5 (fábrica)", "origem": "synthetic", "projeto_id": "prj-84bda07fad"}, {"id": 6, "codigo": "VAL-6214", "nome": "Fábio Valor", "status": "concluido", "valor": 382.14, "descricao": "Registro sintético de valor #6 (fábrica)", "origem": "synthetic", "projeto_id": "prj-84bda07fad"}, {"id": 7, "codigo": "VAL-8677", "nome": "Gisele Valor", "status": "pendente", "valor": 426.77, "descricao": "Registro sintético de valor #7 (fábrica)", "origem": "synthetic", "projeto_id": "prj-84bda07fad"}, {"id": 8, "codigo": "VAL-6427", "nome": "Hugo Valor", "status": "cancelado", "valor": 194.27, "descricao": "Registro sintético de valor #8 (fábrica)", "origem": "synthetic", "projeto_id": "prj-84bda07fad"}], "centro": [{"id": 1, "codigo": "CEN-1574", "nome": "Ana Centro", "status": "concluido", "valor": 195.74, "descricao": "Registro sintético de centro #1 (fábrica)", "origem": "synthetic", "projeto_id": "prj-84bda07fad"}, {"id": 2, "codigo": "CEN-6323", "nome": "Bruno Centro", "status": "cancelado", "valor": 93.23, "descricao": "Registro sintético de centro #2 (fábrica)", "origem": "synthetic", "projeto_id": "prj-84bda07fad"}, {"id": 3, "codigo": "CEN-6857", "nome": "Carla Centro", "status": "pendente", "valor": 208.57, "descricao": "Registro sintético de centro #3 (fábrica)", "origem": "synthetic", "projeto_id": "prj-84bda07fad"}, {"id": 4, "codigo": "CEN-4464", "nome": "Diego Centro", "status": "ativo", "valor": 384.64, "descricao": "Registro sintético de centro #4 (fábrica)", "origem": "synthetic", "projeto_id": "prj-84bda07fad"}, {"id": 5, "codigo": "CEN-1915", "nome": "Elena Centro", "status": "cancelado", "valor": 359.15, "descricao": "Registro sintético de centro #5 (fábrica)", "origem": "synthetic", "projeto_id": "prj-84bda07fad"}, {"id": 6, "codigo": "CEN-4792", "nome": "Fábio Centro", "status": "ativo", "valor": 437.92, "descricao": "Registro sintético de centro #6 (fábrica)", "origem": "synthetic", "projeto_id": "prj-84bda07fad"}, {"id": 7, "codigo": "CEN-4768", "nome": "Gisele Centro", "status": "ativo", "valor": 327.68, "descricao": "Registro sintético de centro #7 (fábrica)", "origem": "synthetic", "projeto_id": "prj-84bda07fad"}, {"id": 8, "codigo": "CEN-1029", "nome": "Hugo Centro", "status": "pendente", "valor": 360.29, "descricao": "Registro sintético de centro #8 (fábrica)", "origem": "synthetic", "projeto_id": "prj-84bda07fad"}]}''')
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
