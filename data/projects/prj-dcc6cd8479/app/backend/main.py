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

_SEED_EMBEDDED = json.loads(r'''{"nota": [{"id": 1, "codigo": "NOT-5534", "nome": "Ana Nota", "status": "concluido", "valor": 145.34, "descricao": "Registro sintético de nota #1 (fábrica)", "origem": "synthetic", "projeto_id": "prj-dcc6cd8479"}, {"id": 2, "codigo": "NOT-7741", "nome": "Bruno Nota", "status": "pendente", "valor": 47.41, "descricao": "Registro sintético de nota #2 (fábrica)", "origem": "synthetic", "projeto_id": "prj-dcc6cd8479"}, {"id": 3, "codigo": "NOT-3757", "nome": "Carla Nota", "status": "pendente", "valor": 237.57, "descricao": "Registro sintético de nota #3 (fábrica)", "origem": "synthetic", "projeto_id": "prj-dcc6cd8479"}, {"id": 4, "codigo": "NOT-7861", "nome": "Diego Nota", "status": "pendente", "valor": 318.61, "descricao": "Registro sintético de nota #4 (fábrica)", "origem": "synthetic", "projeto_id": "prj-dcc6cd8479"}, {"id": 5, "codigo": "NOT-3030", "nome": "Elena Nota", "status": "concluido", "valor": 120.3, "descricao": "Registro sintético de nota #5 (fábrica)", "origem": "synthetic", "projeto_id": "prj-dcc6cd8479"}, {"id": 6, "codigo": "NOT-9017", "nome": "Fábio Nota", "status": "pendente", "valor": 180.17, "descricao": "Registro sintético de nota #6 (fábrica)", "origem": "synthetic", "projeto_id": "prj-dcc6cd8479"}, {"id": 7, "codigo": "NOT-9601", "nome": "Gisele Nota", "status": "pendente", "valor": 76.01, "descricao": "Registro sintético de nota #7 (fábrica)", "origem": "synthetic", "projeto_id": "prj-dcc6cd8479"}, {"id": 8, "codigo": "NOT-1018", "nome": "Hugo Nota", "status": "concluido", "valor": 360.18, "descricao": "Registro sintético de nota #8 (fábrica)", "origem": "synthetic", "projeto_id": "prj-dcc6cd8479"}], "colaborador": [{"id": 1, "codigo": "COL-9446", "nome": "Ana Colaborador", "status": "concluido", "valor": 24.46, "descricao": "Registro sintético de colaborador #1 (fábrica)", "origem": "synthetic", "projeto_id": "prj-dcc6cd8479", "email": "ana.colaborador1@exemplo.local", "papel": "gestor"}, {"id": 2, "codigo": "COL-5816", "nome": "Bruno Colaborador", "status": "ativo", "valor": 68.16, "descricao": "Registro sintético de colaborador #2 (fábrica)", "origem": "synthetic", "projeto_id": "prj-dcc6cd8479", "email": "bruno.colaborador2@exemplo.local", "papel": "admin"}, {"id": 3, "codigo": "COL-7422", "nome": "Carla Colaborador", "status": "concluido", "valor": 364.22, "descricao": "Registro sintético de colaborador #3 (fábrica)", "origem": "synthetic", "projeto_id": "prj-dcc6cd8479", "email": "carla.colaborador3@exemplo.local", "papel": "gestor"}, {"id": 4, "codigo": "COL-6796", "nome": "Diego Colaborador", "status": "ativo", "valor": 87.96, "descricao": "Registro sintético de colaborador #4 (fábrica)", "origem": "synthetic", "projeto_id": "prj-dcc6cd8479", "email": "diego.colaborador4@exemplo.local", "papel": "admin"}, {"id": 5, "codigo": "COL-6477", "nome": "Elena Colaborador", "status": "pendente", "valor": 504.77, "descricao": "Registro sintético de colaborador #5 (fábrica)", "origem": "synthetic", "projeto_id": "prj-dcc6cd8479", "email": "elena.colaborador5@exemplo.local", "papel": "operador"}, {"id": 6, "codigo": "COL-6619", "nome": "Fábio Colaborador", "status": "cancelado", "valor": 156.19, "descricao": "Registro sintético de colaborador #6 (fábrica)", "origem": "synthetic", "projeto_id": "prj-dcc6cd8479", "email": "fábio.colaborador6@exemplo.local", "papel": "usuario"}, {"id": 7, "codigo": "COL-5227", "nome": "Gisele Colaborador", "status": "cancelado", "valor": 242.27, "descricao": "Registro sintético de colaborador #7 (fábrica)", "origem": "synthetic", "projeto_id": "prj-dcc6cd8479", "email": "gisele.colaborador7@exemplo.local", "papel": "usuario"}, {"id": 8, "codigo": "COL-1236", "nome": "Hugo Colaborador", "status": "ativo", "valor": 272.36, "descricao": "Registro sintético de colaborador #8 (fábrica)", "origem": "synthetic", "projeto_id": "prj-dcc6cd8479", "email": "hugo.colaborador8@exemplo.local", "papel": "admin"}], "valor": [{"id": 1, "codigo": "VAL-4226", "nome": "Ana Valor", "status": "concluido", "valor": 12.26, "descricao": "Registro sintético de valor #1 (fábrica)", "origem": "synthetic", "projeto_id": "prj-dcc6cd8479"}, {"id": 2, "codigo": "VAL-3533", "nome": "Bruno Valor", "status": "pendente", "valor": 465.33, "descricao": "Registro sintético de valor #2 (fábrica)", "origem": "synthetic", "projeto_id": "prj-dcc6cd8479"}, {"id": 3, "codigo": "VAL-9771", "nome": "Carla Valor", "status": "cancelado", "valor": 437.71, "descricao": "Registro sintético de valor #3 (fábrica)", "origem": "synthetic", "projeto_id": "prj-dcc6cd8479"}, {"id": 4, "codigo": "VAL-8941", "nome": "Diego Valor", "status": "pendente", "valor": 289.41, "descricao": "Registro sintético de valor #4 (fábrica)", "origem": "synthetic", "projeto_id": "prj-dcc6cd8479"}, {"id": 5, "codigo": "VAL-7047", "nome": "Elena Valor", "status": "cancelado", "valor": 70.47, "descricao": "Registro sintético de valor #5 (fábrica)", "origem": "synthetic", "projeto_id": "prj-dcc6cd8479"}, {"id": 6, "codigo": "VAL-9836", "nome": "Fábio Valor", "status": "ativo", "valor": 98.36, "descricao": "Registro sintético de valor #6 (fábrica)", "origem": "synthetic", "projeto_id": "prj-dcc6cd8479"}, {"id": 7, "codigo": "VAL-9973", "nome": "Gisele Valor", "status": "pendente", "valor": 219.73, "descricao": "Registro sintético de valor #7 (fábrica)", "origem": "synthetic", "projeto_id": "prj-dcc6cd8479"}, {"id": 8, "codigo": "VAL-4964", "nome": "Hugo Valor", "status": "ativo", "valor": 69.64, "descricao": "Registro sintético de valor #8 (fábrica)", "origem": "synthetic", "projeto_id": "prj-dcc6cd8479"}], "centro": [{"id": 1, "codigo": "CEN-8500", "nome": "Ana Centro", "status": "ativo", "valor": 115.0, "descricao": "Registro sintético de centro #1 (fábrica)", "origem": "synthetic", "projeto_id": "prj-dcc6cd8479"}, {"id": 2, "codigo": "CEN-3700", "nome": "Bruno Centro", "status": "ativo", "valor": 17.0, "descricao": "Registro sintético de centro #2 (fábrica)", "origem": "synthetic", "projeto_id": "prj-dcc6cd8479"}, {"id": 3, "codigo": "CEN-7110", "nome": "Carla Centro", "status": "concluido", "valor": 191.1, "descricao": "Registro sintético de centro #3 (fábrica)", "origem": "synthetic", "projeto_id": "prj-dcc6cd8479"}, {"id": 4, "codigo": "CEN-6898", "nome": "Diego Centro", "status": "concluido", "valor": 108.98, "descricao": "Registro sintético de centro #4 (fábrica)", "origem": "synthetic", "projeto_id": "prj-dcc6cd8479"}, {"id": 5, "codigo": "CEN-2650", "nome": "Elena Centro", "status": "concluido", "valor": 36.5, "descricao": "Registro sintético de centro #5 (fábrica)", "origem": "synthetic", "projeto_id": "prj-dcc6cd8479"}, {"id": 6, "codigo": "CEN-5629", "nome": "Fábio Centro", "status": "pendente", "valor": 206.29, "descricao": "Registro sintético de centro #6 (fábrica)", "origem": "synthetic", "projeto_id": "prj-dcc6cd8479"}, {"id": 7, "codigo": "CEN-7784", "nome": "Gisele Centro", "status": "ativo", "valor": 217.84, "descricao": "Registro sintético de centro #7 (fábrica)", "origem": "synthetic", "projeto_id": "prj-dcc6cd8479"}, {"id": 8, "codigo": "CEN-1893", "nome": "Hugo Centro", "status": "pendente", "valor": 58.93, "descricao": "Registro sintético de centro #8 (fábrica)", "origem": "synthetic", "projeto_id": "prj-dcc6cd8479"}]}''')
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
