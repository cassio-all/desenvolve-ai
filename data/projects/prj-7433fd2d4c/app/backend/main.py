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

_SEED_EMBEDDED = json.loads(r'''{"nota": [{"id": 1, "codigo": "NOT-7254", "nome": "Ana Nota", "status": "concluido", "valor": 42.54, "descricao": "Registro sintético de nota #1 (fábrica)", "origem": "synthetic", "projeto_id": "prj-7433fd2d4c"}, {"id": 2, "codigo": "NOT-5908", "nome": "Bruno Nota", "status": "ativo", "valor": 99.08, "descricao": "Registro sintético de nota #2 (fábrica)", "origem": "synthetic", "projeto_id": "prj-7433fd2d4c"}, {"id": 3, "codigo": "NOT-9313", "nome": "Carla Nota", "status": "pendente", "valor": 333.13, "descricao": "Registro sintético de nota #3 (fábrica)", "origem": "synthetic", "projeto_id": "prj-7433fd2d4c"}, {"id": 4, "codigo": "NOT-4070", "nome": "Diego Nota", "status": "concluido", "valor": 440.7, "descricao": "Registro sintético de nota #4 (fábrica)", "origem": "synthetic", "projeto_id": "prj-7433fd2d4c"}, {"id": 5, "codigo": "NOT-5854", "nome": "Elena Nota", "status": "concluido", "valor": 128.54, "descricao": "Registro sintético de nota #5 (fábrica)", "origem": "synthetic", "projeto_id": "prj-7433fd2d4c"}, {"id": 6, "codigo": "NOT-1722", "nome": "Fábio Nota", "status": "concluido", "valor": 387.22, "descricao": "Registro sintético de nota #6 (fábrica)", "origem": "synthetic", "projeto_id": "prj-7433fd2d4c"}, {"id": 7, "codigo": "NOT-8223", "nome": "Gisele Nota", "status": "cancelado", "valor": 392.23, "descricao": "Registro sintético de nota #7 (fábrica)", "origem": "synthetic", "projeto_id": "prj-7433fd2d4c"}, {"id": 8, "codigo": "NOT-1762", "nome": "Hugo Nota", "status": "concluido", "valor": 487.62, "descricao": "Registro sintético de nota #8 (fábrica)", "origem": "synthetic", "projeto_id": "prj-7433fd2d4c"}], "colaborador": [{"id": 1, "codigo": "COL-4437", "nome": "Ana Colaborador", "status": "pendente", "valor": 274.37, "descricao": "Registro sintético de colaborador #1 (fábrica)", "origem": "synthetic", "projeto_id": "prj-7433fd2d4c", "email": "ana.colaborador1@exemplo.local", "papel": "operador"}, {"id": 2, "codigo": "COL-2327", "nome": "Bruno Colaborador", "status": "cancelado", "valor": 433.27, "descricao": "Registro sintético de colaborador #2 (fábrica)", "origem": "synthetic", "projeto_id": "prj-7433fd2d4c", "email": "bruno.colaborador2@exemplo.local", "papel": "usuario"}, {"id": 3, "codigo": "COL-3252", "nome": "Carla Colaborador", "status": "ativo", "valor": 302.52, "descricao": "Registro sintético de colaborador #3 (fábrica)", "origem": "synthetic", "projeto_id": "prj-7433fd2d4c", "email": "carla.colaborador3@exemplo.local", "papel": "admin"}, {"id": 4, "codigo": "COL-7663", "nome": "Diego Colaborador", "status": "cancelado", "valor": 476.63, "descricao": "Registro sintético de colaborador #4 (fábrica)", "origem": "synthetic", "projeto_id": "prj-7433fd2d4c", "email": "diego.colaborador4@exemplo.local", "papel": "usuario"}, {"id": 5, "codigo": "COL-9199", "nome": "Elena Colaborador", "status": "cancelado", "valor": 501.99, "descricao": "Registro sintético de colaborador #5 (fábrica)", "origem": "synthetic", "projeto_id": "prj-7433fd2d4c", "email": "elena.colaborador5@exemplo.local", "papel": "usuario"}, {"id": 6, "codigo": "COL-8166", "nome": "Fábio Colaborador", "status": "concluido", "valor": 131.66, "descricao": "Registro sintético de colaborador #6 (fábrica)", "origem": "synthetic", "projeto_id": "prj-7433fd2d4c", "email": "fábio.colaborador6@exemplo.local", "papel": "gestor"}, {"id": 7, "codigo": "COL-2868", "nome": "Gisele Colaborador", "status": "ativo", "valor": 38.68, "descricao": "Registro sintético de colaborador #7 (fábrica)", "origem": "synthetic", "projeto_id": "prj-7433fd2d4c", "email": "gisele.colaborador7@exemplo.local", "papel": "admin"}, {"id": 8, "codigo": "COL-6952", "nome": "Hugo Colaborador", "status": "ativo", "valor": 409.52, "descricao": "Registro sintético de colaborador #8 (fábrica)", "origem": "synthetic", "projeto_id": "prj-7433fd2d4c", "email": "hugo.colaborador8@exemplo.local", "papel": "admin"}], "valor": [{"id": 1, "codigo": "VAL-1212", "nome": "Ana Valor", "status": "ativo", "valor": 482.12, "descricao": "Registro sintético de valor #1 (fábrica)", "origem": "synthetic", "projeto_id": "prj-7433fd2d4c"}, {"id": 2, "codigo": "VAL-4315", "nome": "Bruno Valor", "status": "cancelado", "valor": 263.15, "descricao": "Registro sintético de valor #2 (fábrica)", "origem": "synthetic", "projeto_id": "prj-7433fd2d4c"}, {"id": 3, "codigo": "VAL-1650", "nome": "Carla Valor", "status": "concluido", "valor": 236.5, "descricao": "Registro sintético de valor #3 (fábrica)", "origem": "synthetic", "projeto_id": "prj-7433fd2d4c"}, {"id": 4, "codigo": "VAL-4421", "nome": "Diego Valor", "status": "pendente", "valor": 334.21, "descricao": "Registro sintético de valor #4 (fábrica)", "origem": "synthetic", "projeto_id": "prj-7433fd2d4c"}, {"id": 5, "codigo": "VAL-3011", "nome": "Elena Valor", "status": "cancelado", "valor": 130.11, "descricao": "Registro sintético de valor #5 (fábrica)", "origem": "synthetic", "projeto_id": "prj-7433fd2d4c"}, {"id": 6, "codigo": "VAL-1397", "nome": "Fábio Valor", "status": "pendente", "valor": 483.97, "descricao": "Registro sintético de valor #6 (fábrica)", "origem": "synthetic", "projeto_id": "prj-7433fd2d4c"}, {"id": 7, "codigo": "VAL-2380", "nome": "Gisele Valor", "status": "ativo", "valor": 43.8, "descricao": "Registro sintético de valor #7 (fábrica)", "origem": "synthetic", "projeto_id": "prj-7433fd2d4c"}, {"id": 8, "codigo": "VAL-8193", "nome": "Hugo Valor", "status": "pendente", "valor": 471.93, "descricao": "Registro sintético de valor #8 (fábrica)", "origem": "synthetic", "projeto_id": "prj-7433fd2d4c"}], "centro": [{"id": 1, "codigo": "CEN-6725", "nome": "Ana Centro", "status": "pendente", "valor": 167.25, "descricao": "Registro sintético de centro #1 (fábrica)", "origem": "synthetic", "projeto_id": "prj-7433fd2d4c"}, {"id": 2, "codigo": "CEN-5970", "nome": "Bruno Centro", "status": "concluido", "valor": 159.7, "descricao": "Registro sintético de centro #2 (fábrica)", "origem": "synthetic", "projeto_id": "prj-7433fd2d4c"}, {"id": 3, "codigo": "CEN-5665", "nome": "Carla Centro", "status": "pendente", "valor": 86.65, "descricao": "Registro sintético de centro #3 (fábrica)", "origem": "synthetic", "projeto_id": "prj-7433fd2d4c"}, {"id": 4, "codigo": "CEN-5632", "nome": "Diego Centro", "status": "ativo", "valor": 136.32, "descricao": "Registro sintético de centro #4 (fábrica)", "origem": "synthetic", "projeto_id": "prj-7433fd2d4c"}, {"id": 5, "codigo": "CEN-4219", "nome": "Elena Centro", "status": "cancelado", "valor": 252.19, "descricao": "Registro sintético de centro #5 (fábrica)", "origem": "synthetic", "projeto_id": "prj-7433fd2d4c"}, {"id": 6, "codigo": "CEN-8518", "nome": "Fábio Centro", "status": "concluido", "valor": 295.18, "descricao": "Registro sintético de centro #6 (fábrica)", "origem": "synthetic", "projeto_id": "prj-7433fd2d4c"}, {"id": 7, "codigo": "CEN-4912", "nome": "Gisele Centro", "status": "ativo", "valor": 69.12, "descricao": "Registro sintético de centro #7 (fábrica)", "origem": "synthetic", "projeto_id": "prj-7433fd2d4c"}, {"id": 8, "codigo": "CEN-6091", "nome": "Hugo Centro", "status": "cancelado", "valor": 180.91, "descricao": "Registro sintético de centro #8 (fábrica)", "origem": "synthetic", "projeto_id": "prj-7433fd2d4c"}]}''')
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
