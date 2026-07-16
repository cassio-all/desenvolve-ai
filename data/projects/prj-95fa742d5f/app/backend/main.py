"""Backend gerado por projeto (FastAPI) — CRUD do domínio sobre o seed.

Implementa o contrato: list/create/get/update/delete por entidade, com validação das
regras de negócio (obrigatórios, valor > 0) e erros em application/problem+json.
"""
from __future__ import annotations

import json
from pathlib import Path

from fastapi import FastAPI, Response
from fastapi.responses import JSONResponse

app = FastAPI(title='Problema, dor, impacto e urgência. Estratégia, OKR')

_SEED_EMBEDDED = json.loads(r'''{"nome": [{"id": 1, "codigo": "NOM-6519", "nome": "Ana Nome", "status": "cancelado", "valor": 365.19, "descricao": "Registro sintético de nome #1 (fábrica)", "origem": "synthetic", "projeto_id": "prj-95fa742d5f"}, {"id": 2, "codigo": "NOM-1930", "nome": "Bruno Nome", "status": "concluido", "valor": 249.3, "descricao": "Registro sintético de nome #2 (fábrica)", "origem": "synthetic", "projeto_id": "prj-95fa742d5f"}, {"id": 3, "codigo": "NOM-7671", "nome": "Carla Nome", "status": "cancelado", "valor": 436.71, "descricao": "Registro sintético de nome #3 (fábrica)", "origem": "synthetic", "projeto_id": "prj-95fa742d5f"}, {"id": 4, "codigo": "NOM-4994", "nome": "Diego Nome", "status": "concluido", "valor": 119.94, "descricao": "Registro sintético de nome #4 (fábrica)", "origem": "synthetic", "projeto_id": "prj-95fa742d5f"}, {"id": 5, "codigo": "NOM-6909", "nome": "Elena Nome", "status": "pendente", "valor": 169.09, "descricao": "Registro sintético de nome #5 (fábrica)", "origem": "synthetic", "projeto_id": "prj-95fa742d5f"}, {"id": 6, "codigo": "NOM-5473", "nome": "Fábio Nome", "status": "pendente", "valor": 194.73, "descricao": "Registro sintético de nome #6 (fábrica)", "origem": "synthetic", "projeto_id": "prj-95fa742d5f"}, {"id": 7, "codigo": "NOM-3783", "nome": "Gisele Nome", "status": "cancelado", "valor": 97.83, "descricao": "Registro sintético de nome #7 (fábrica)", "origem": "synthetic", "projeto_id": "prj-95fa742d5f"}, {"id": 8, "codigo": "NOM-7501", "nome": "Hugo Nome", "status": "pendente", "valor": 105.01, "descricao": "Registro sintético de nome #8 (fábrica)", "origem": "synthetic", "projeto_id": "prj-95fa742d5f"}], "statu": [{"id": 1, "codigo": "STA-5073", "nome": "Ana Statu", "status": "pendente", "valor": 190.73, "descricao": "Registro sintético de statu #1 (fábrica)", "origem": "synthetic", "projeto_id": "prj-95fa742d5f"}, {"id": 2, "codigo": "STA-5705", "nome": "Bruno Statu", "status": "pendente", "valor": 367.05, "descricao": "Registro sintético de statu #2 (fábrica)", "origem": "synthetic", "projeto_id": "prj-95fa742d5f"}, {"id": 3, "codigo": "STA-4373", "nome": "Carla Statu", "status": "pendente", "valor": 453.73, "descricao": "Registro sintético de statu #3 (fábrica)", "origem": "synthetic", "projeto_id": "prj-95fa742d5f"}, {"id": 4, "codigo": "STA-5359", "nome": "Diego Statu", "status": "cancelado", "valor": 383.59, "descricao": "Registro sintético de statu #4 (fábrica)", "origem": "synthetic", "projeto_id": "prj-95fa742d5f"}, {"id": 5, "codigo": "STA-5030", "nome": "Elena Statu", "status": "concluido", "valor": 480.3, "descricao": "Registro sintético de statu #5 (fábrica)", "origem": "synthetic", "projeto_id": "prj-95fa742d5f"}, {"id": 6, "codigo": "STA-6031", "nome": "Fábio Statu", "status": "cancelado", "valor": 380.31, "descricao": "Registro sintético de statu #6 (fábrica)", "origem": "synthetic", "projeto_id": "prj-95fa742d5f"}, {"id": 7, "codigo": "STA-9184", "nome": "Gisele Statu", "status": "ativo", "valor": 161.84, "descricao": "Registro sintético de statu #7 (fábrica)", "origem": "synthetic", "projeto_id": "prj-95fa742d5f"}, {"id": 8, "codigo": "STA-1422", "nome": "Hugo Statu", "status": "concluido", "valor": 414.22, "descricao": "Registro sintético de statu #8 (fábrica)", "origem": "synthetic", "projeto_id": "prj-95fa742d5f"}]}''')
_VALIDATION = json.loads(r'''{"nome": {"required": ["nome", "valor"], "positive": ["valor"]}, "statu": {"required": ["nome", "valor"], "positive": ["valor"]}}''')
ENTITY_SLUGS = json.loads(r'''[["nome", "nome"], ["statu", "statu"]]''')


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
