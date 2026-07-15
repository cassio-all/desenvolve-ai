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

_SEED_EMBEDDED = json.loads(r'''{"nota": [{"id": 1, "codigo": "NOT-4539", "nome": "Ana Nota", "status": "cancelado", "valor": 325.39, "descricao": "Registro sintético de nota #1 (fábrica)", "origem": "synthetic", "projeto_id": "prj-ccac1c52ef"}, {"id": 2, "codigo": "NOT-2385", "nome": "Bruno Nota", "status": "pendente", "valor": 333.85, "descricao": "Registro sintético de nota #2 (fábrica)", "origem": "synthetic", "projeto_id": "prj-ccac1c52ef"}, {"id": 3, "codigo": "NOT-5925", "nome": "Carla Nota", "status": "pendente", "valor": 459.25, "descricao": "Registro sintético de nota #3 (fábrica)", "origem": "synthetic", "projeto_id": "prj-ccac1c52ef"}, {"id": 4, "codigo": "NOT-8529", "nome": "Diego Nota", "status": "pendente", "valor": 475.29, "descricao": "Registro sintético de nota #4 (fábrica)", "origem": "synthetic", "projeto_id": "prj-ccac1c52ef"}, {"id": 5, "codigo": "NOT-7781", "nome": "Elena Nota", "status": "pendente", "valor": 407.81, "descricao": "Registro sintético de nota #5 (fábrica)", "origem": "synthetic", "projeto_id": "prj-ccac1c52ef"}, {"id": 6, "codigo": "NOT-2813", "nome": "Fábio Nota", "status": "pendente", "valor": 368.13, "descricao": "Registro sintético de nota #6 (fábrica)", "origem": "synthetic", "projeto_id": "prj-ccac1c52ef"}, {"id": 7, "codigo": "NOT-3507", "nome": "Gisele Nota", "status": "cancelado", "valor": 65.07, "descricao": "Registro sintético de nota #7 (fábrica)", "origem": "synthetic", "projeto_id": "prj-ccac1c52ef"}, {"id": 8, "codigo": "NOT-9948", "nome": "Hugo Nota", "status": "ativo", "valor": 329.48, "descricao": "Registro sintético de nota #8 (fábrica)", "origem": "synthetic", "projeto_id": "prj-ccac1c52ef"}], "colaborador": [{"id": 1, "codigo": "COL-8059", "nome": "Ana Colaborador", "status": "cancelado", "valor": 180.59, "descricao": "Registro sintético de colaborador #1 (fábrica)", "origem": "synthetic", "projeto_id": "prj-ccac1c52ef", "email": "ana.colaborador1@exemplo.local", "papel": "usuario"}, {"id": 2, "codigo": "COL-7279", "nome": "Bruno Colaborador", "status": "cancelado", "valor": 242.79, "descricao": "Registro sintético de colaborador #2 (fábrica)", "origem": "synthetic", "projeto_id": "prj-ccac1c52ef", "email": "bruno.colaborador2@exemplo.local", "papel": "usuario"}, {"id": 3, "codigo": "COL-4326", "nome": "Carla Colaborador", "status": "concluido", "valor": 433.26, "descricao": "Registro sintético de colaborador #3 (fábrica)", "origem": "synthetic", "projeto_id": "prj-ccac1c52ef", "email": "carla.colaborador3@exemplo.local", "papel": "gestor"}, {"id": 4, "codigo": "COL-2917", "nome": "Diego Colaborador", "status": "pendente", "valor": 229.17, "descricao": "Registro sintético de colaborador #4 (fábrica)", "origem": "synthetic", "projeto_id": "prj-ccac1c52ef", "email": "diego.colaborador4@exemplo.local", "papel": "operador"}, {"id": 5, "codigo": "COL-3090", "nome": "Elena Colaborador", "status": "concluido", "valor": 110.9, "descricao": "Registro sintético de colaborador #5 (fábrica)", "origem": "synthetic", "projeto_id": "prj-ccac1c52ef", "email": "elena.colaborador5@exemplo.local", "papel": "gestor"}, {"id": 6, "codigo": "COL-2605", "nome": "Fábio Colaborador", "status": "pendente", "valor": 366.05, "descricao": "Registro sintético de colaborador #6 (fábrica)", "origem": "synthetic", "projeto_id": "prj-ccac1c52ef", "email": "fábio.colaborador6@exemplo.local", "papel": "operador"}, {"id": 7, "codigo": "COL-3641", "nome": "Gisele Colaborador", "status": "pendente", "valor": 226.41, "descricao": "Registro sintético de colaborador #7 (fábrica)", "origem": "synthetic", "projeto_id": "prj-ccac1c52ef", "email": "gisele.colaborador7@exemplo.local", "papel": "operador"}, {"id": 8, "codigo": "COL-7834", "nome": "Hugo Colaborador", "status": "concluido", "valor": 488.34, "descricao": "Registro sintético de colaborador #8 (fábrica)", "origem": "synthetic", "projeto_id": "prj-ccac1c52ef", "email": "hugo.colaborador8@exemplo.local", "papel": "gestor"}], "valor": [{"id": 1, "codigo": "VAL-2563", "nome": "Ana Valor", "status": "cancelado", "valor": 455.63, "descricao": "Registro sintético de valor #1 (fábrica)", "origem": "synthetic", "projeto_id": "prj-ccac1c52ef"}, {"id": 2, "codigo": "VAL-9945", "nome": "Bruno Valor", "status": "pendente", "valor": 479.45, "descricao": "Registro sintético de valor #2 (fábrica)", "origem": "synthetic", "projeto_id": "prj-ccac1c52ef"}, {"id": 3, "codigo": "VAL-5553", "nome": "Carla Valor", "status": "pendente", "valor": 405.53, "descricao": "Registro sintético de valor #3 (fábrica)", "origem": "synthetic", "projeto_id": "prj-ccac1c52ef"}, {"id": 4, "codigo": "VAL-2174", "nome": "Diego Valor", "status": "concluido", "valor": 111.74, "descricao": "Registro sintético de valor #4 (fábrica)", "origem": "synthetic", "projeto_id": "prj-ccac1c52ef"}, {"id": 5, "codigo": "VAL-7916", "nome": "Elena Valor", "status": "ativo", "valor": 269.16, "descricao": "Registro sintético de valor #5 (fábrica)", "origem": "synthetic", "projeto_id": "prj-ccac1c52ef"}, {"id": 6, "codigo": "VAL-3587", "nome": "Fábio Valor", "status": "cancelado", "valor": 345.87, "descricao": "Registro sintético de valor #6 (fábrica)", "origem": "synthetic", "projeto_id": "prj-ccac1c52ef"}, {"id": 7, "codigo": "VAL-5080", "nome": "Gisele Valor", "status": "ativo", "valor": 260.8, "descricao": "Registro sintético de valor #7 (fábrica)", "origem": "synthetic", "projeto_id": "prj-ccac1c52ef"}, {"id": 8, "codigo": "VAL-9222", "nome": "Hugo Valor", "status": "concluido", "valor": 12.22, "descricao": "Registro sintético de valor #8 (fábrica)", "origem": "synthetic", "projeto_id": "prj-ccac1c52ef"}], "centro": [{"id": 1, "codigo": "CEN-9681", "nome": "Ana Centro", "status": "pendente", "valor": 336.81, "descricao": "Registro sintético de centro #1 (fábrica)", "origem": "synthetic", "projeto_id": "prj-ccac1c52ef"}, {"id": 2, "codigo": "CEN-8689", "nome": "Bruno Centro", "status": "pendente", "valor": 456.89, "descricao": "Registro sintético de centro #2 (fábrica)", "origem": "synthetic", "projeto_id": "prj-ccac1c52ef"}, {"id": 3, "codigo": "CEN-9666", "nome": "Carla Centro", "status": "concluido", "valor": 456.66, "descricao": "Registro sintético de centro #3 (fábrica)", "origem": "synthetic", "projeto_id": "prj-ccac1c52ef"}, {"id": 4, "codigo": "CEN-9218", "nome": "Diego Centro", "status": "concluido", "valor": 192.18, "descricao": "Registro sintético de centro #4 (fábrica)", "origem": "synthetic", "projeto_id": "prj-ccac1c52ef"}, {"id": 5, "codigo": "CEN-8098", "nome": "Elena Centro", "status": "concluido", "valor": 10.98, "descricao": "Registro sintético de centro #5 (fábrica)", "origem": "synthetic", "projeto_id": "prj-ccac1c52ef"}, {"id": 6, "codigo": "CEN-1018", "nome": "Fábio Centro", "status": "concluido", "valor": 490.18, "descricao": "Registro sintético de centro #6 (fábrica)", "origem": "synthetic", "projeto_id": "prj-ccac1c52ef"}, {"id": 7, "codigo": "CEN-9020", "nome": "Gisele Centro", "status": "ativo", "valor": 360.2, "descricao": "Registro sintético de centro #7 (fábrica)", "origem": "synthetic", "projeto_id": "prj-ccac1c52ef"}, {"id": 8, "codigo": "CEN-9305", "nome": "Hugo Centro", "status": "pendente", "valor": 503.05, "descricao": "Registro sintético de centro #8 (fábrica)", "origem": "synthetic", "projeto_id": "prj-ccac1c52ef"}]}''')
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
