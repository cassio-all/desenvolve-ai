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

_SEED_EMBEDDED = json.loads(r'''{"nota": [{"id": 1, "codigo": "NOT-8020", "nome": "Ana Nota", "status": "ativo", "valor": 80.2, "descricao": "Registro sintético de nota #1 (fábrica)", "origem": "synthetic", "projeto_id": "prj-65df79f1ef"}, {"id": 2, "codigo": "NOT-8282", "nome": "Bruno Nota", "status": "concluido", "valor": 32.82, "descricao": "Registro sintético de nota #2 (fábrica)", "origem": "synthetic", "projeto_id": "prj-65df79f1ef"}, {"id": 3, "codigo": "NOT-4325", "nome": "Carla Nota", "status": "pendente", "valor": 473.25, "descricao": "Registro sintético de nota #3 (fábrica)", "origem": "synthetic", "projeto_id": "prj-65df79f1ef"}, {"id": 4, "codigo": "NOT-3430", "nome": "Diego Nota", "status": "concluido", "valor": 34.3, "descricao": "Registro sintético de nota #4 (fábrica)", "origem": "synthetic", "projeto_id": "prj-65df79f1ef"}, {"id": 5, "codigo": "NOT-6635", "nome": "Elena Nota", "status": "cancelado", "valor": 106.35, "descricao": "Registro sintético de nota #5 (fábrica)", "origem": "synthetic", "projeto_id": "prj-65df79f1ef"}, {"id": 6, "codigo": "NOT-8067", "nome": "Fábio Nota", "status": "cancelado", "valor": 220.67, "descricao": "Registro sintético de nota #6 (fábrica)", "origem": "synthetic", "projeto_id": "prj-65df79f1ef"}, {"id": 7, "codigo": "NOT-2195", "nome": "Gisele Nota", "status": "cancelado", "valor": 121.95, "descricao": "Registro sintético de nota #7 (fábrica)", "origem": "synthetic", "projeto_id": "prj-65df79f1ef"}, {"id": 8, "codigo": "NOT-2378", "nome": "Hugo Nota", "status": "concluido", "valor": 493.78, "descricao": "Registro sintético de nota #8 (fábrica)", "origem": "synthetic", "projeto_id": "prj-65df79f1ef"}], "colaborador": [{"id": 1, "codigo": "COL-2996", "nome": "Ana Colaborador", "status": "ativo", "valor": 129.96, "descricao": "Registro sintético de colaborador #1 (fábrica)", "origem": "synthetic", "projeto_id": "prj-65df79f1ef", "email": "ana.colaborador1@exemplo.local", "papel": "admin"}, {"id": 2, "codigo": "COL-6595", "nome": "Bruno Colaborador", "status": "cancelado", "valor": 45.95, "descricao": "Registro sintético de colaborador #2 (fábrica)", "origem": "synthetic", "projeto_id": "prj-65df79f1ef", "email": "bruno.colaborador2@exemplo.local", "papel": "usuario"}, {"id": 3, "codigo": "COL-4624", "nome": "Carla Colaborador", "status": "ativo", "valor": 116.24, "descricao": "Registro sintético de colaborador #3 (fábrica)", "origem": "synthetic", "projeto_id": "prj-65df79f1ef", "email": "carla.colaborador3@exemplo.local", "papel": "admin"}, {"id": 4, "codigo": "COL-6621", "nome": "Diego Colaborador", "status": "pendente", "valor": 406.21, "descricao": "Registro sintético de colaborador #4 (fábrica)", "origem": "synthetic", "projeto_id": "prj-65df79f1ef", "email": "diego.colaborador4@exemplo.local", "papel": "operador"}, {"id": 5, "codigo": "COL-8373", "nome": "Elena Colaborador", "status": "pendente", "valor": 123.73, "descricao": "Registro sintético de colaborador #5 (fábrica)", "origem": "synthetic", "projeto_id": "prj-65df79f1ef", "email": "elena.colaborador5@exemplo.local", "papel": "operador"}, {"id": 6, "codigo": "COL-4545", "nome": "Fábio Colaborador", "status": "pendente", "valor": 235.45, "descricao": "Registro sintético de colaborador #6 (fábrica)", "origem": "synthetic", "projeto_id": "prj-65df79f1ef", "email": "fábio.colaborador6@exemplo.local", "papel": "operador"}, {"id": 7, "codigo": "COL-4232", "nome": "Gisele Colaborador", "status": "ativo", "valor": 482.32, "descricao": "Registro sintético de colaborador #7 (fábrica)", "origem": "synthetic", "projeto_id": "prj-65df79f1ef", "email": "gisele.colaborador7@exemplo.local", "papel": "admin"}, {"id": 8, "codigo": "COL-3855", "nome": "Hugo Colaborador", "status": "cancelado", "valor": 488.55, "descricao": "Registro sintético de colaborador #8 (fábrica)", "origem": "synthetic", "projeto_id": "prj-65df79f1ef", "email": "hugo.colaborador8@exemplo.local", "papel": "usuario"}], "valor": [{"id": 1, "codigo": "VAL-9173", "nome": "Ana Valor", "status": "pendente", "valor": 451.73, "descricao": "Registro sintético de valor #1 (fábrica)", "origem": "synthetic", "projeto_id": "prj-65df79f1ef"}, {"id": 2, "codigo": "VAL-7603", "nome": "Bruno Valor", "status": "cancelado", "valor": 436.03, "descricao": "Registro sintético de valor #2 (fábrica)", "origem": "synthetic", "projeto_id": "prj-65df79f1ef"}, {"id": 3, "codigo": "VAL-6611", "nome": "Carla Valor", "status": "cancelado", "valor": 346.11, "descricao": "Registro sintético de valor #3 (fábrica)", "origem": "synthetic", "projeto_id": "prj-65df79f1ef"}, {"id": 4, "codigo": "VAL-5701", "nome": "Diego Valor", "status": "pendente", "valor": 247.01, "descricao": "Registro sintético de valor #4 (fábrica)", "origem": "synthetic", "projeto_id": "prj-65df79f1ef"}, {"id": 5, "codigo": "VAL-9511", "nome": "Elena Valor", "status": "cancelado", "valor": 335.11, "descricao": "Registro sintético de valor #5 (fábrica)", "origem": "synthetic", "projeto_id": "prj-65df79f1ef"}, {"id": 6, "codigo": "VAL-4950", "nome": "Fábio Valor", "status": "concluido", "valor": 459.5, "descricao": "Registro sintético de valor #6 (fábrica)", "origem": "synthetic", "projeto_id": "prj-65df79f1ef"}, {"id": 7, "codigo": "VAL-8599", "nome": "Gisele Valor", "status": "cancelado", "valor": 495.99, "descricao": "Registro sintético de valor #7 (fábrica)", "origem": "synthetic", "projeto_id": "prj-65df79f1ef"}, {"id": 8, "codigo": "VAL-8876", "nome": "Hugo Valor", "status": "ativo", "valor": 158.76, "descricao": "Registro sintético de valor #8 (fábrica)", "origem": "synthetic", "projeto_id": "prj-65df79f1ef"}], "centro": [{"id": 1, "codigo": "CEN-3290", "nome": "Ana Centro", "status": "concluido", "valor": 42.9, "descricao": "Registro sintético de centro #1 (fábrica)", "origem": "synthetic", "projeto_id": "prj-65df79f1ef"}, {"id": 2, "codigo": "CEN-9200", "nome": "Bruno Centro", "status": "ativo", "valor": 62.0, "descricao": "Registro sintético de centro #2 (fábrica)", "origem": "synthetic", "projeto_id": "prj-65df79f1ef"}, {"id": 3, "codigo": "CEN-1287", "nome": "Carla Centro", "status": "cancelado", "valor": 402.87, "descricao": "Registro sintético de centro #3 (fábrica)", "origem": "synthetic", "projeto_id": "prj-65df79f1ef"}, {"id": 4, "codigo": "CEN-4052", "nome": "Diego Centro", "status": "ativo", "valor": 170.52, "descricao": "Registro sintético de centro #4 (fábrica)", "origem": "synthetic", "projeto_id": "prj-65df79f1ef"}, {"id": 5, "codigo": "CEN-7629", "nome": "Elena Centro", "status": "pendente", "valor": 26.29, "descricao": "Registro sintético de centro #5 (fábrica)", "origem": "synthetic", "projeto_id": "prj-65df79f1ef"}, {"id": 6, "codigo": "CEN-5724", "nome": "Fábio Centro", "status": "ativo", "valor": 157.24, "descricao": "Registro sintético de centro #6 (fábrica)", "origem": "synthetic", "projeto_id": "prj-65df79f1ef"}, {"id": 7, "codigo": "CEN-8537", "nome": "Gisele Centro", "status": "pendente", "valor": 305.37, "descricao": "Registro sintético de centro #7 (fábrica)", "origem": "synthetic", "projeto_id": "prj-65df79f1ef"}, {"id": 8, "codigo": "CEN-8006", "nome": "Hugo Centro", "status": "concluido", "valor": 380.06, "descricao": "Registro sintético de centro #8 (fábrica)", "origem": "synthetic", "projeto_id": "prj-65df79f1ef"}]}''')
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
