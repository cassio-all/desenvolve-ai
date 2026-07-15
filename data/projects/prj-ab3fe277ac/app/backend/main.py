"""Backend gerado por projeto (FastAPI) — CRUD do domínio sobre o seed.

Implementa o contrato: list/create/get/update/delete por entidade, com validação das
regras de negócio (obrigatórios, valor > 0) e erros em application/problem+json.
"""
from __future__ import annotations

import json
from pathlib import Path

from fastapi import FastAPI, Response
from fastapi.responses import JSONResponse

app = FastAPI(title='Portal de Reembolsos corporativos. Problema: colaboradores g')

_SEED_EMBEDDED = json.loads(r'''{"reembolso": [{"id": 1, "codigo": "REE-8306", "nome": "Ana Reembolso", "status": "concluido", "valor": 153.06, "descricao": "Registro sintético de reembolso #1 (fábrica)", "origem": "synthetic", "projeto_id": "prj-ab3fe277ac"}, {"id": 2, "codigo": "REE-9856", "nome": "Bruno Reembolso", "status": "ativo", "valor": 268.56, "descricao": "Registro sintético de reembolso #2 (fábrica)", "origem": "synthetic", "projeto_id": "prj-ab3fe277ac"}, {"id": 3, "codigo": "REE-5091", "nome": "Carla Reembolso", "status": "cancelado", "valor": 390.91, "descricao": "Registro sintético de reembolso #3 (fábrica)", "origem": "synthetic", "projeto_id": "prj-ab3fe277ac"}, {"id": 4, "codigo": "REE-6504", "nome": "Diego Reembolso", "status": "ativo", "valor": 365.04, "descricao": "Registro sintético de reembolso #4 (fábrica)", "origem": "synthetic", "projeto_id": "prj-ab3fe277ac"}, {"id": 5, "codigo": "REE-3877", "nome": "Elena Reembolso", "status": "pendente", "valor": 38.77, "descricao": "Registro sintético de reembolso #5 (fábrica)", "origem": "synthetic", "projeto_id": "prj-ab3fe277ac"}, {"id": 6, "codigo": "REE-1531", "nome": "Fábio Reembolso", "status": "cancelado", "valor": 455.31, "descricao": "Registro sintético de reembolso #6 (fábrica)", "origem": "synthetic", "projeto_id": "prj-ab3fe277ac"}, {"id": 7, "codigo": "REE-7173", "nome": "Gisele Reembolso", "status": "pendente", "valor": 411.73, "descricao": "Registro sintético de reembolso #7 (fábrica)", "origem": "synthetic", "projeto_id": "prj-ab3fe277ac"}, {"id": 8, "codigo": "REE-3707", "nome": "Hugo Reembolso", "status": "cancelado", "valor": 37.07, "descricao": "Registro sintético de reembolso #8 (fábrica)", "origem": "synthetic", "projeto_id": "prj-ab3fe277ac"}], "despesa": [{"id": 1, "codigo": "DES-6651", "nome": "Ana Despesa", "status": "cancelado", "valor": 416.51, "descricao": "Registro sintético de despesa #1 (fábrica)", "origem": "synthetic", "projeto_id": "prj-ab3fe277ac"}, {"id": 2, "codigo": "DES-3185", "nome": "Bruno Despesa", "status": "pendente", "valor": 261.85, "descricao": "Registro sintético de despesa #2 (fábrica)", "origem": "synthetic", "projeto_id": "prj-ab3fe277ac"}, {"id": 3, "codigo": "DES-4609", "nome": "Carla Despesa", "status": "pendente", "valor": 326.09, "descricao": "Registro sintético de despesa #3 (fábrica)", "origem": "synthetic", "projeto_id": "prj-ab3fe277ac"}, {"id": 4, "codigo": "DES-1039", "nome": "Diego Despesa", "status": "cancelado", "valor": 460.39, "descricao": "Registro sintético de despesa #4 (fábrica)", "origem": "synthetic", "projeto_id": "prj-ab3fe277ac"}, {"id": 5, "codigo": "DES-5332", "nome": "Elena Despesa", "status": "ativo", "valor": 303.32, "descricao": "Registro sintético de despesa #5 (fábrica)", "origem": "synthetic", "projeto_id": "prj-ab3fe277ac"}, {"id": 6, "codigo": "DES-5294", "nome": "Fábio Despesa", "status": "concluido", "valor": 472.94, "descricao": "Registro sintético de despesa #6 (fábrica)", "origem": "synthetic", "projeto_id": "prj-ab3fe277ac"}, {"id": 7, "codigo": "DES-3485", "nome": "Gisele Despesa", "status": "pendente", "valor": 464.85, "descricao": "Registro sintético de despesa #7 (fábrica)", "origem": "synthetic", "projeto_id": "prj-ab3fe277ac"}, {"id": 8, "codigo": "DES-7023", "nome": "Hugo Despesa", "status": "cancelado", "valor": 400.23, "descricao": "Registro sintético de despesa #8 (fábrica)", "origem": "synthetic", "projeto_id": "prj-ab3fe277ac"}], "colaborador": [{"id": 1, "codigo": "COL-6699", "nome": "Ana Colaborador", "status": "cancelado", "valor": 416.99, "descricao": "Registro sintético de colaborador #1 (fábrica)", "origem": "synthetic", "projeto_id": "prj-ab3fe277ac", "email": "ana.colaborador1@exemplo.local", "papel": "usuario"}, {"id": 2, "codigo": "COL-9665", "nome": "Bruno Colaborador", "status": "pendente", "valor": 276.65, "descricao": "Registro sintético de colaborador #2 (fábrica)", "origem": "synthetic", "projeto_id": "prj-ab3fe277ac", "email": "bruno.colaborador2@exemplo.local", "papel": "operador"}, {"id": 3, "codigo": "COL-8819", "nome": "Carla Colaborador", "status": "cancelado", "valor": 128.19, "descricao": "Registro sintético de colaborador #3 (fábrica)", "origem": "synthetic", "projeto_id": "prj-ab3fe277ac", "email": "carla.colaborador3@exemplo.local", "papel": "usuario"}, {"id": 4, "codigo": "COL-9371", "nome": "Diego Colaborador", "status": "cancelado", "valor": 33.71, "descricao": "Registro sintético de colaborador #4 (fábrica)", "origem": "synthetic", "projeto_id": "prj-ab3fe277ac", "email": "diego.colaborador4@exemplo.local", "papel": "usuario"}, {"id": 5, "codigo": "COL-6118", "nome": "Elena Colaborador", "status": "concluido", "valor": 171.18, "descricao": "Registro sintético de colaborador #5 (fábrica)", "origem": "synthetic", "projeto_id": "prj-ab3fe277ac", "email": "elena.colaborador5@exemplo.local", "papel": "gestor"}, {"id": 6, "codigo": "COL-5431", "nome": "Fábio Colaborador", "status": "cancelado", "valor": 444.31, "descricao": "Registro sintético de colaborador #6 (fábrica)", "origem": "synthetic", "projeto_id": "prj-ab3fe277ac", "email": "fábio.colaborador6@exemplo.local", "papel": "usuario"}, {"id": 7, "codigo": "COL-7241", "nome": "Gisele Colaborador", "status": "pendente", "valor": 342.41, "descricao": "Registro sintético de colaborador #7 (fábrica)", "origem": "synthetic", "projeto_id": "prj-ab3fe277ac", "email": "gisele.colaborador7@exemplo.local", "papel": "operador"}, {"id": 8, "codigo": "COL-2185", "nome": "Hugo Colaborador", "status": "pendente", "valor": 11.85, "descricao": "Registro sintético de colaborador #8 (fábrica)", "origem": "synthetic", "projeto_id": "prj-ab3fe277ac", "email": "hugo.colaborador8@exemplo.local", "papel": "operador"}], "centro": [{"id": 1, "codigo": "CEN-3742", "nome": "Ana Centro", "status": "concluido", "valor": 177.42, "descricao": "Registro sintético de centro #1 (fábrica)", "origem": "synthetic", "projeto_id": "prj-ab3fe277ac"}, {"id": 2, "codigo": "CEN-4811", "nome": "Bruno Centro", "status": "cancelado", "valor": 58.11, "descricao": "Registro sintético de centro #2 (fábrica)", "origem": "synthetic", "projeto_id": "prj-ab3fe277ac"}, {"id": 3, "codigo": "CEN-5869", "nome": "Carla Centro", "status": "pendente", "valor": 38.69, "descricao": "Registro sintético de centro #3 (fábrica)", "origem": "synthetic", "projeto_id": "prj-ab3fe277ac"}, {"id": 4, "codigo": "CEN-6388", "nome": "Diego Centro", "status": "ativo", "valor": 353.88, "descricao": "Registro sintético de centro #4 (fábrica)", "origem": "synthetic", "projeto_id": "prj-ab3fe277ac"}, {"id": 5, "codigo": "CEN-1887", "nome": "Elena Centro", "status": "cancelado", "valor": 158.87, "descricao": "Registro sintético de centro #5 (fábrica)", "origem": "synthetic", "projeto_id": "prj-ab3fe277ac"}, {"id": 6, "codigo": "CEN-8034", "nome": "Fábio Centro", "status": "concluido", "valor": 460.34, "descricao": "Registro sintético de centro #6 (fábrica)", "origem": "synthetic", "projeto_id": "prj-ab3fe277ac"}, {"id": 7, "codigo": "CEN-2468", "nome": "Gisele Centro", "status": "ativo", "valor": 484.68, "descricao": "Registro sintético de centro #7 (fábrica)", "origem": "synthetic", "projeto_id": "prj-ab3fe277ac"}, {"id": 8, "codigo": "CEN-4902", "nome": "Hugo Centro", "status": "concluido", "valor": 239.02, "descricao": "Registro sintético de centro #8 (fábrica)", "origem": "synthetic", "projeto_id": "prj-ab3fe277ac"}]}''')
_VALIDATION = json.loads(r'''{"reembolso": {"required": ["nome", "valor"], "positive": ["valor"]}, "despesa": {"required": ["nome", "valor"], "positive": ["valor"]}, "colaborador": {"required": ["nome", "valor", "email"], "positive": ["valor"]}, "centro": {"required": ["nome", "valor"], "positive": ["valor"]}}''')
ENTITY_SLUGS = json.loads(r'''[["reembolso", "reembolso"], ["despesa", "despesa"], ["colaborador", "colaborador"], ["centro", "centro"]]''')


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
