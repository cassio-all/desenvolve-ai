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

_SEED_EMBEDDED = json.loads(r'''{"nota": [{"id": 1, "codigo": "NOT-3362", "nome": "Ana Nota", "status": "concluido", "valor": 103.62, "descricao": "Registro sintético de nota #1 (fábrica)", "origem": "synthetic", "projeto_id": "prj-b1fc612f4e"}, {"id": 2, "codigo": "NOT-2143", "nome": "Bruno Nota", "status": "cancelado", "valor": 271.43, "descricao": "Registro sintético de nota #2 (fábrica)", "origem": "synthetic", "projeto_id": "prj-b1fc612f4e"}, {"id": 3, "codigo": "NOT-3450", "nome": "Carla Nota", "status": "concluido", "valor": 424.5, "descricao": "Registro sintético de nota #3 (fábrica)", "origem": "synthetic", "projeto_id": "prj-b1fc612f4e"}, {"id": 4, "codigo": "NOT-7004", "nome": "Diego Nota", "status": "ativo", "valor": 370.04, "descricao": "Registro sintético de nota #4 (fábrica)", "origem": "synthetic", "projeto_id": "prj-b1fc612f4e"}, {"id": 5, "codigo": "NOT-2362", "nome": "Elena Nota", "status": "concluido", "valor": 413.62, "descricao": "Registro sintético de nota #5 (fábrica)", "origem": "synthetic", "projeto_id": "prj-b1fc612f4e"}, {"id": 6, "codigo": "NOT-2775", "nome": "Fábio Nota", "status": "cancelado", "valor": 297.75, "descricao": "Registro sintético de nota #6 (fábrica)", "origem": "synthetic", "projeto_id": "prj-b1fc612f4e"}, {"id": 7, "codigo": "NOT-3318", "nome": "Gisele Nota", "status": "concluido", "valor": 393.18, "descricao": "Registro sintético de nota #7 (fábrica)", "origem": "synthetic", "projeto_id": "prj-b1fc612f4e"}, {"id": 8, "codigo": "NOT-3073", "nome": "Hugo Nota", "status": "pendente", "valor": 440.73, "descricao": "Registro sintético de nota #8 (fábrica)", "origem": "synthetic", "projeto_id": "prj-b1fc612f4e"}], "colaborador": [{"id": 1, "codigo": "COL-3239", "nome": "Ana Colaborador", "status": "cancelado", "valor": 112.39, "descricao": "Registro sintético de colaborador #1 (fábrica)", "origem": "synthetic", "projeto_id": "prj-b1fc612f4e", "email": "ana.colaborador1@exemplo.local", "papel": "usuario"}, {"id": 2, "codigo": "COL-5853", "nome": "Bruno Colaborador", "status": "pendente", "valor": 158.53, "descricao": "Registro sintético de colaborador #2 (fábrica)", "origem": "synthetic", "projeto_id": "prj-b1fc612f4e", "email": "bruno.colaborador2@exemplo.local", "papel": "operador"}, {"id": 3, "codigo": "COL-5959", "nome": "Carla Colaborador", "status": "cancelado", "valor": 99.59, "descricao": "Registro sintético de colaborador #3 (fábrica)", "origem": "synthetic", "projeto_id": "prj-b1fc612f4e", "email": "carla.colaborador3@exemplo.local", "papel": "usuario"}, {"id": 4, "codigo": "COL-7769", "nome": "Diego Colaborador", "status": "pendente", "valor": 317.69, "descricao": "Registro sintético de colaborador #4 (fábrica)", "origem": "synthetic", "projeto_id": "prj-b1fc612f4e", "email": "diego.colaborador4@exemplo.local", "papel": "operador"}, {"id": 5, "codigo": "COL-7173", "nome": "Elena Colaborador", "status": "pendente", "valor": 161.73, "descricao": "Registro sintético de colaborador #5 (fábrica)", "origem": "synthetic", "projeto_id": "prj-b1fc612f4e", "email": "elena.colaborador5@exemplo.local", "papel": "operador"}, {"id": 6, "codigo": "COL-9227", "nome": "Fábio Colaborador", "status": "cancelado", "valor": 222.27, "descricao": "Registro sintético de colaborador #6 (fábrica)", "origem": "synthetic", "projeto_id": "prj-b1fc612f4e", "email": "fábio.colaborador6@exemplo.local", "papel": "usuario"}, {"id": 7, "codigo": "COL-4113", "nome": "Gisele Colaborador", "status": "pendente", "valor": 291.13, "descricao": "Registro sintético de colaborador #7 (fábrica)", "origem": "synthetic", "projeto_id": "prj-b1fc612f4e", "email": "gisele.colaborador7@exemplo.local", "papel": "operador"}, {"id": 8, "codigo": "COL-1488", "nome": "Hugo Colaborador", "status": "ativo", "valor": 354.88, "descricao": "Registro sintético de colaborador #8 (fábrica)", "origem": "synthetic", "projeto_id": "prj-b1fc612f4e", "email": "hugo.colaborador8@exemplo.local", "papel": "admin"}], "valor": [{"id": 1, "codigo": "VAL-1551", "nome": "Ana Valor", "status": "cancelado", "valor": 195.51, "descricao": "Registro sintético de valor #1 (fábrica)", "origem": "synthetic", "projeto_id": "prj-b1fc612f4e"}, {"id": 2, "codigo": "VAL-8255", "nome": "Bruno Valor", "status": "cancelado", "valor": 462.55, "descricao": "Registro sintético de valor #2 (fábrica)", "origem": "synthetic", "projeto_id": "prj-b1fc612f4e"}, {"id": 3, "codigo": "VAL-6180", "nome": "Carla Valor", "status": "ativo", "valor": 251.8, "descricao": "Registro sintético de valor #3 (fábrica)", "origem": "synthetic", "projeto_id": "prj-b1fc612f4e"}, {"id": 4, "codigo": "VAL-1577", "nome": "Diego Valor", "status": "pendente", "valor": 225.77, "descricao": "Registro sintético de valor #4 (fábrica)", "origem": "synthetic", "projeto_id": "prj-b1fc612f4e"}, {"id": 5, "codigo": "VAL-7122", "nome": "Elena Valor", "status": "concluido", "valor": 341.22, "descricao": "Registro sintético de valor #5 (fábrica)", "origem": "synthetic", "projeto_id": "prj-b1fc612f4e"}, {"id": 6, "codigo": "VAL-5710", "nome": "Fábio Valor", "status": "concluido", "valor": 117.1, "descricao": "Registro sintético de valor #6 (fábrica)", "origem": "synthetic", "projeto_id": "prj-b1fc612f4e"}, {"id": 7, "codigo": "VAL-6053", "nome": "Gisele Valor", "status": "pendente", "valor": 420.53, "descricao": "Registro sintético de valor #7 (fábrica)", "origem": "synthetic", "projeto_id": "prj-b1fc612f4e"}, {"id": 8, "codigo": "VAL-6318", "nome": "Hugo Valor", "status": "concluido", "valor": 403.18, "descricao": "Registro sintético de valor #8 (fábrica)", "origem": "synthetic", "projeto_id": "prj-b1fc612f4e"}], "centro": [{"id": 1, "codigo": "CEN-5126", "nome": "Ana Centro", "status": "concluido", "valor": 391.26, "descricao": "Registro sintético de centro #1 (fábrica)", "origem": "synthetic", "projeto_id": "prj-b1fc612f4e"}, {"id": 2, "codigo": "CEN-7206", "nome": "Bruno Centro", "status": "concluido", "valor": 462.06, "descricao": "Registro sintético de centro #2 (fábrica)", "origem": "synthetic", "projeto_id": "prj-b1fc612f4e"}, {"id": 3, "codigo": "CEN-9204", "nome": "Carla Centro", "status": "ativo", "valor": 332.04, "descricao": "Registro sintético de centro #3 (fábrica)", "origem": "synthetic", "projeto_id": "prj-b1fc612f4e"}, {"id": 4, "codigo": "CEN-1789", "nome": "Diego Centro", "status": "pendente", "valor": 207.89, "descricao": "Registro sintético de centro #4 (fábrica)", "origem": "synthetic", "projeto_id": "prj-b1fc612f4e"}, {"id": 5, "codigo": "CEN-3077", "nome": "Elena Centro", "status": "pendente", "valor": 140.77, "descricao": "Registro sintético de centro #5 (fábrica)", "origem": "synthetic", "projeto_id": "prj-b1fc612f4e"}, {"id": 6, "codigo": "CEN-6807", "nome": "Fábio Centro", "status": "cancelado", "valor": 478.07, "descricao": "Registro sintético de centro #6 (fábrica)", "origem": "synthetic", "projeto_id": "prj-b1fc612f4e"}, {"id": 7, "codigo": "CEN-6601", "nome": "Gisele Centro", "status": "pendente", "valor": 56.01, "descricao": "Registro sintético de centro #7 (fábrica)", "origem": "synthetic", "projeto_id": "prj-b1fc612f4e"}, {"id": 8, "codigo": "CEN-1315", "nome": "Hugo Centro", "status": "cancelado", "valor": 253.15, "descricao": "Registro sintético de centro #8 (fábrica)", "origem": "synthetic", "projeto_id": "prj-b1fc612f4e"}]}''')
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
