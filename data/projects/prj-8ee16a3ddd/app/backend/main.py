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

_SEED_EMBEDDED = json.loads(r'''{"nota": [{"id": 1, "codigo": "NOT-8764", "nome": "Ana Nota", "status": "ativo", "valor": 157.64, "descricao": "Registro sintético de nota #1 (fábrica)", "origem": "synthetic", "projeto_id": "prj-8ee16a3ddd"}, {"id": 2, "codigo": "NOT-1992", "nome": "Bruno Nota", "status": "ativo", "valor": 179.92, "descricao": "Registro sintético de nota #2 (fábrica)", "origem": "synthetic", "projeto_id": "prj-8ee16a3ddd"}, {"id": 3, "codigo": "NOT-1258", "nome": "Carla Nota", "status": "concluido", "valor": 142.58, "descricao": "Registro sintético de nota #3 (fábrica)", "origem": "synthetic", "projeto_id": "prj-8ee16a3ddd"}, {"id": 4, "codigo": "NOT-9134", "nome": "Diego Nota", "status": "concluido", "valor": 251.34, "descricao": "Registro sintético de nota #4 (fábrica)", "origem": "synthetic", "projeto_id": "prj-8ee16a3ddd"}, {"id": 5, "codigo": "NOT-2667", "nome": "Elena Nota", "status": "cancelado", "valor": 246.67, "descricao": "Registro sintético de nota #5 (fábrica)", "origem": "synthetic", "projeto_id": "prj-8ee16a3ddd"}, {"id": 6, "codigo": "NOT-5163", "nome": "Fábio Nota", "status": "cancelado", "valor": 11.63, "descricao": "Registro sintético de nota #6 (fábrica)", "origem": "synthetic", "projeto_id": "prj-8ee16a3ddd"}, {"id": 7, "codigo": "NOT-2619", "nome": "Gisele Nota", "status": "cancelado", "valor": 306.19, "descricao": "Registro sintético de nota #7 (fábrica)", "origem": "synthetic", "projeto_id": "prj-8ee16a3ddd"}, {"id": 8, "codigo": "NOT-3228", "nome": "Hugo Nota", "status": "ativo", "valor": 72.28, "descricao": "Registro sintético de nota #8 (fábrica)", "origem": "synthetic", "projeto_id": "prj-8ee16a3ddd"}], "colaborador": [{"id": 1, "codigo": "COL-6185", "nome": "Ana Colaborador", "status": "pendente", "valor": 81.85, "descricao": "Registro sintético de colaborador #1 (fábrica)", "origem": "synthetic", "projeto_id": "prj-8ee16a3ddd", "email": "ana.colaborador1@exemplo.local", "papel": "operador"}, {"id": 2, "codigo": "COL-3003", "nome": "Bruno Colaborador", "status": "cancelado", "valor": 120.03, "descricao": "Registro sintético de colaborador #2 (fábrica)", "origem": "synthetic", "projeto_id": "prj-8ee16a3ddd", "email": "bruno.colaborador2@exemplo.local", "papel": "usuario"}, {"id": 3, "codigo": "COL-8031", "nome": "Carla Colaborador", "status": "cancelado", "valor": 150.31, "descricao": "Registro sintético de colaborador #3 (fábrica)", "origem": "synthetic", "projeto_id": "prj-8ee16a3ddd", "email": "carla.colaborador3@exemplo.local", "papel": "usuario"}, {"id": 4, "codigo": "COL-8354", "nome": "Diego Colaborador", "status": "concluido", "valor": 393.54, "descricao": "Registro sintético de colaborador #4 (fábrica)", "origem": "synthetic", "projeto_id": "prj-8ee16a3ddd", "email": "diego.colaborador4@exemplo.local", "papel": "gestor"}, {"id": 5, "codigo": "COL-7986", "nome": "Elena Colaborador", "status": "concluido", "valor": 289.86, "descricao": "Registro sintético de colaborador #5 (fábrica)", "origem": "synthetic", "projeto_id": "prj-8ee16a3ddd", "email": "elena.colaborador5@exemplo.local", "papel": "gestor"}, {"id": 6, "codigo": "COL-5969", "nome": "Fábio Colaborador", "status": "pendente", "valor": 199.69, "descricao": "Registro sintético de colaborador #6 (fábrica)", "origem": "synthetic", "projeto_id": "prj-8ee16a3ddd", "email": "fábio.colaborador6@exemplo.local", "papel": "operador"}, {"id": 7, "codigo": "COL-4766", "nome": "Gisele Colaborador", "status": "concluido", "valor": 167.66, "descricao": "Registro sintético de colaborador #7 (fábrica)", "origem": "synthetic", "projeto_id": "prj-8ee16a3ddd", "email": "gisele.colaborador7@exemplo.local", "papel": "gestor"}, {"id": 8, "codigo": "COL-4571", "nome": "Hugo Colaborador", "status": "cancelado", "valor": 275.71, "descricao": "Registro sintético de colaborador #8 (fábrica)", "origem": "synthetic", "projeto_id": "prj-8ee16a3ddd", "email": "hugo.colaborador8@exemplo.local", "papel": "usuario"}], "valor": [{"id": 1, "codigo": "VAL-7245", "nome": "Ana Valor", "status": "pendente", "valor": 32.45, "descricao": "Registro sintético de valor #1 (fábrica)", "origem": "synthetic", "projeto_id": "prj-8ee16a3ddd"}, {"id": 2, "codigo": "VAL-4803", "nome": "Bruno Valor", "status": "cancelado", "valor": 348.03, "descricao": "Registro sintético de valor #2 (fábrica)", "origem": "synthetic", "projeto_id": "prj-8ee16a3ddd"}, {"id": 3, "codigo": "VAL-6429", "nome": "Carla Valor", "status": "pendente", "valor": 54.29, "descricao": "Registro sintético de valor #3 (fábrica)", "origem": "synthetic", "projeto_id": "prj-8ee16a3ddd"}, {"id": 4, "codigo": "VAL-8511", "nome": "Diego Valor", "status": "cancelado", "valor": 385.11, "descricao": "Registro sintético de valor #4 (fábrica)", "origem": "synthetic", "projeto_id": "prj-8ee16a3ddd"}, {"id": 5, "codigo": "VAL-1975", "nome": "Elena Valor", "status": "cancelado", "valor": 99.75, "descricao": "Registro sintético de valor #5 (fábrica)", "origem": "synthetic", "projeto_id": "prj-8ee16a3ddd"}, {"id": 6, "codigo": "VAL-2018", "nome": "Fábio Valor", "status": "concluido", "valor": 60.18, "descricao": "Registro sintético de valor #6 (fábrica)", "origem": "synthetic", "projeto_id": "prj-8ee16a3ddd"}, {"id": 7, "codigo": "VAL-1804", "nome": "Gisele Valor", "status": "ativo", "valor": 28.04, "descricao": "Registro sintético de valor #7 (fábrica)", "origem": "synthetic", "projeto_id": "prj-8ee16a3ddd"}, {"id": 8, "codigo": "VAL-4897", "nome": "Hugo Valor", "status": "pendente", "valor": 278.97, "descricao": "Registro sintético de valor #8 (fábrica)", "origem": "synthetic", "projeto_id": "prj-8ee16a3ddd"}], "centro": [{"id": 1, "codigo": "CEN-3009", "nome": "Ana Centro", "status": "pendente", "valor": 500.09, "descricao": "Registro sintético de centro #1 (fábrica)", "origem": "synthetic", "projeto_id": "prj-8ee16a3ddd"}, {"id": 2, "codigo": "CEN-1827", "nome": "Bruno Centro", "status": "cancelado", "valor": 138.27, "descricao": "Registro sintético de centro #2 (fábrica)", "origem": "synthetic", "projeto_id": "prj-8ee16a3ddd"}, {"id": 3, "codigo": "CEN-6432", "nome": "Carla Centro", "status": "ativo", "valor": 294.32, "descricao": "Registro sintético de centro #3 (fábrica)", "origem": "synthetic", "projeto_id": "prj-8ee16a3ddd"}, {"id": 4, "codigo": "CEN-2401", "nome": "Diego Centro", "status": "pendente", "valor": 254.01, "descricao": "Registro sintético de centro #4 (fábrica)", "origem": "synthetic", "projeto_id": "prj-8ee16a3ddd"}, {"id": 5, "codigo": "CEN-2486", "nome": "Elena Centro", "status": "concluido", "valor": 154.86, "descricao": "Registro sintético de centro #5 (fábrica)", "origem": "synthetic", "projeto_id": "prj-8ee16a3ddd"}, {"id": 6, "codigo": "CEN-3645", "nome": "Fábio Centro", "status": "pendente", "valor": 446.45, "descricao": "Registro sintético de centro #6 (fábrica)", "origem": "synthetic", "projeto_id": "prj-8ee16a3ddd"}, {"id": 7, "codigo": "CEN-7415", "nome": "Gisele Centro", "status": "cancelado", "valor": 414.15, "descricao": "Registro sintético de centro #7 (fábrica)", "origem": "synthetic", "projeto_id": "prj-8ee16a3ddd"}, {"id": 8, "codigo": "CEN-8467", "nome": "Hugo Centro", "status": "cancelado", "valor": 454.67, "descricao": "Registro sintético de centro #8 (fábrica)", "origem": "synthetic", "projeto_id": "prj-8ee16a3ddd"}]}''')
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
