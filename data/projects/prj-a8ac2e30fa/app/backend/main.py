"""Backend gerado por projeto (FastAPI) — CRUD do domínio sobre o seed.

Implementa o contrato: list/create/get/update/delete por entidade, com validação das
regras de negócio (obrigatórios, valor > 0) e erros em application/problem+json.
"""
from __future__ import annotations

import json
from pathlib import Path

from fastapi import FastAPI, Response
from fastapi.responses import JSONResponse

app = FastAPI(title='Problema, dor, impacto e urgencia no reembolso')

_SEED_EMBEDDED = json.loads(r'''{"reembolso": [{"id": 1, "codigo": "REE-8273", "nome": "Ana Reembolso", "status": "pendente", "valor": 352.73, "descricao": "Registro sintético de reembolso #1 (fábrica)", "origem": "synthetic", "projeto_id": "prj-a8ac2e30fa"}, {"id": 2, "codigo": "REE-5809", "nome": "Bruno Reembolso", "status": "pendente", "valor": 418.09, "descricao": "Registro sintético de reembolso #2 (fábrica)", "origem": "synthetic", "projeto_id": "prj-a8ac2e30fa"}, {"id": 3, "codigo": "REE-2014", "nome": "Carla Reembolso", "status": "concluido", "valor": 170.14, "descricao": "Registro sintético de reembolso #3 (fábrica)", "origem": "synthetic", "projeto_id": "prj-a8ac2e30fa"}, {"id": 4, "codigo": "REE-3320", "nome": "Diego Reembolso", "status": "ativo", "valor": 463.2, "descricao": "Registro sintético de reembolso #4 (fábrica)", "origem": "synthetic", "projeto_id": "prj-a8ac2e30fa"}, {"id": 5, "codigo": "REE-9397", "nome": "Elena Reembolso", "status": "pendente", "valor": 303.97, "descricao": "Registro sintético de reembolso #5 (fábrica)", "origem": "synthetic", "projeto_id": "prj-a8ac2e30fa"}, {"id": 6, "codigo": "REE-8323", "nome": "Fábio Reembolso", "status": "cancelado", "valor": 393.23, "descricao": "Registro sintético de reembolso #6 (fábrica)", "origem": "synthetic", "projeto_id": "prj-a8ac2e30fa"}, {"id": 7, "codigo": "REE-5998", "nome": "Gisele Reembolso", "status": "concluido", "valor": 309.98, "descricao": "Registro sintético de reembolso #7 (fábrica)", "origem": "synthetic", "projeto_id": "prj-a8ac2e30fa"}, {"id": 8, "codigo": "REE-7920", "nome": "Hugo Reembolso", "status": "ativo", "valor": 59.2, "descricao": "Registro sintético de reembolso #8 (fábrica)", "origem": "synthetic", "projeto_id": "prj-a8ac2e30fa"}], "despesa": [{"id": 1, "codigo": "DES-8074", "nome": "Ana Despesa", "status": "concluido", "valor": 120.74, "descricao": "Registro sintético de despesa #1 (fábrica)", "origem": "synthetic", "projeto_id": "prj-a8ac2e30fa"}, {"id": 2, "codigo": "DES-9996", "nome": "Bruno Despesa", "status": "ativo", "valor": 249.96, "descricao": "Registro sintético de despesa #2 (fábrica)", "origem": "synthetic", "projeto_id": "prj-a8ac2e30fa"}, {"id": 3, "codigo": "DES-8856", "nome": "Carla Despesa", "status": "ativo", "valor": 168.56, "descricao": "Registro sintético de despesa #3 (fábrica)", "origem": "synthetic", "projeto_id": "prj-a8ac2e30fa"}, {"id": 4, "codigo": "DES-1226", "nome": "Diego Despesa", "status": "concluido", "valor": 472.26, "descricao": "Registro sintético de despesa #4 (fábrica)", "origem": "synthetic", "projeto_id": "prj-a8ac2e30fa"}, {"id": 5, "codigo": "DES-9215", "nome": "Elena Despesa", "status": "cancelado", "valor": 262.15, "descricao": "Registro sintético de despesa #5 (fábrica)", "origem": "synthetic", "projeto_id": "prj-a8ac2e30fa"}, {"id": 6, "codigo": "DES-9954", "nome": "Fábio Despesa", "status": "concluido", "valor": 19.54, "descricao": "Registro sintético de despesa #6 (fábrica)", "origem": "synthetic", "projeto_id": "prj-a8ac2e30fa"}, {"id": 7, "codigo": "DES-5224", "nome": "Gisele Despesa", "status": "ativo", "valor": 82.24, "descricao": "Registro sintético de despesa #7 (fábrica)", "origem": "synthetic", "projeto_id": "prj-a8ac2e30fa"}, {"id": 8, "codigo": "DES-3248", "nome": "Hugo Despesa", "status": "ativo", "valor": 12.48, "descricao": "Registro sintético de despesa #8 (fábrica)", "origem": "synthetic", "projeto_id": "prj-a8ac2e30fa"}], "colaborador": [{"id": 1, "codigo": "COL-7355", "nome": "Ana Colaborador", "status": "cancelado", "valor": 253.55, "descricao": "Registro sintético de colaborador #1 (fábrica)", "origem": "synthetic", "projeto_id": "prj-a8ac2e30fa", "email": "ana.colaborador1@exemplo.local", "papel": "usuario"}, {"id": 2, "codigo": "COL-4078", "nome": "Bruno Colaborador", "status": "concluido", "valor": 310.78, "descricao": "Registro sintético de colaborador #2 (fábrica)", "origem": "synthetic", "projeto_id": "prj-a8ac2e30fa", "email": "bruno.colaborador2@exemplo.local", "papel": "gestor"}, {"id": 3, "codigo": "COL-7820", "nome": "Carla Colaborador", "status": "ativo", "valor": 258.2, "descricao": "Registro sintético de colaborador #3 (fábrica)", "origem": "synthetic", "projeto_id": "prj-a8ac2e30fa", "email": "carla.colaborador3@exemplo.local", "papel": "admin"}, {"id": 4, "codigo": "COL-3351", "nome": "Diego Colaborador", "status": "cancelado", "valor": 43.51, "descricao": "Registro sintético de colaborador #4 (fábrica)", "origem": "synthetic", "projeto_id": "prj-a8ac2e30fa", "email": "diego.colaborador4@exemplo.local", "papel": "usuario"}, {"id": 5, "codigo": "COL-6508", "nome": "Elena Colaborador", "status": "ativo", "valor": 205.08, "descricao": "Registro sintético de colaborador #5 (fábrica)", "origem": "synthetic", "projeto_id": "prj-a8ac2e30fa", "email": "elena.colaborador5@exemplo.local", "papel": "admin"}, {"id": 6, "codigo": "COL-6606", "nome": "Fábio Colaborador", "status": "concluido", "valor": 16.06, "descricao": "Registro sintético de colaborador #6 (fábrica)", "origem": "synthetic", "projeto_id": "prj-a8ac2e30fa", "email": "fábio.colaborador6@exemplo.local", "papel": "gestor"}, {"id": 7, "codigo": "COL-7063", "nome": "Gisele Colaborador", "status": "cancelado", "valor": 220.63, "descricao": "Registro sintético de colaborador #7 (fábrica)", "origem": "synthetic", "projeto_id": "prj-a8ac2e30fa", "email": "gisele.colaborador7@exemplo.local", "papel": "usuario"}, {"id": 8, "codigo": "COL-5054", "nome": "Hugo Colaborador", "status": "concluido", "valor": 260.54, "descricao": "Registro sintético de colaborador #8 (fábrica)", "origem": "synthetic", "projeto_id": "prj-a8ac2e30fa", "email": "hugo.colaborador8@exemplo.local", "papel": "gestor"}]}''')
_VALIDATION = json.loads(r'''{"reembolso": {"required": ["nome", "valor"], "positive": ["valor"]}, "despesa": {"required": ["nome", "valor"], "positive": ["valor"]}, "colaborador": {"required": ["nome", "valor", "email"], "positive": ["valor"]}}''')
ENTITY_SLUGS = json.loads(r'''[["reembolso", "reembolso"], ["despesa", "despesa"], ["colaborador", "colaborador"]]''')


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
