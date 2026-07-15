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

_SEED_EMBEDDED = json.loads(r'''{"nome": [{"id": 1, "codigo": "NOM-8203", "nome": "Ana Nome", "status": "cancelado", "valor": 442.03, "descricao": "Registro sintético de nome #1 (fábrica)", "origem": "synthetic", "projeto_id": "prj-3e96967a1a"}, {"id": 2, "codigo": "NOM-6030", "nome": "Bruno Nome", "status": "concluido", "valor": 280.3, "descricao": "Registro sintético de nome #2 (fábrica)", "origem": "synthetic", "projeto_id": "prj-3e96967a1a"}, {"id": 3, "codigo": "NOM-5669", "nome": "Carla Nome", "status": "pendente", "valor": 236.69, "descricao": "Registro sintético de nome #3 (fábrica)", "origem": "synthetic", "projeto_id": "prj-3e96967a1a"}, {"id": 4, "codigo": "NOM-9685", "nome": "Diego Nome", "status": "pendente", "valor": 226.85, "descricao": "Registro sintético de nome #4 (fábrica)", "origem": "synthetic", "projeto_id": "prj-3e96967a1a"}, {"id": 5, "codigo": "NOM-1491", "nome": "Elena Nome", "status": "cancelado", "valor": 294.91, "descricao": "Registro sintético de nome #5 (fábrica)", "origem": "synthetic", "projeto_id": "prj-3e96967a1a"}, {"id": 6, "codigo": "NOM-7141", "nome": "Fábio Nome", "status": "pendente", "valor": 261.41, "descricao": "Registro sintético de nome #6 (fábrica)", "origem": "synthetic", "projeto_id": "prj-3e96967a1a"}, {"id": 7, "codigo": "NOM-8149", "nome": "Gisele Nome", "status": "pendente", "valor": 251.49, "descricao": "Registro sintético de nome #7 (fábrica)", "origem": "synthetic", "projeto_id": "prj-3e96967a1a"}, {"id": 8, "codigo": "NOM-7186", "nome": "Hugo Nome", "status": "concluido", "valor": 411.86, "descricao": "Registro sintético de nome #8 (fábrica)", "origem": "synthetic", "projeto_id": "prj-3e96967a1a"}], "statu": [{"id": 1, "codigo": "STA-8825", "nome": "Ana Statu", "status": "pendente", "valor": 178.25, "descricao": "Registro sintético de statu #1 (fábrica)", "origem": "synthetic", "projeto_id": "prj-3e96967a1a"}, {"id": 2, "codigo": "STA-2954", "nome": "Bruno Statu", "status": "concluido", "valor": 419.54, "descricao": "Registro sintético de statu #2 (fábrica)", "origem": "synthetic", "projeto_id": "prj-3e96967a1a"}, {"id": 3, "codigo": "STA-9721", "nome": "Carla Statu", "status": "pendente", "valor": 487.21, "descricao": "Registro sintético de statu #3 (fábrica)", "origem": "synthetic", "projeto_id": "prj-3e96967a1a"}, {"id": 4, "codigo": "STA-7897", "nome": "Diego Statu", "status": "pendente", "valor": 428.97, "descricao": "Registro sintético de statu #4 (fábrica)", "origem": "synthetic", "projeto_id": "prj-3e96967a1a"}, {"id": 5, "codigo": "STA-1741", "nome": "Elena Statu", "status": "pendente", "valor": 167.41, "descricao": "Registro sintético de statu #5 (fábrica)", "origem": "synthetic", "projeto_id": "prj-3e96967a1a"}, {"id": 6, "codigo": "STA-2406", "nome": "Fábio Statu", "status": "concluido", "valor": 114.06, "descricao": "Registro sintético de statu #6 (fábrica)", "origem": "synthetic", "projeto_id": "prj-3e96967a1a"}, {"id": 7, "codigo": "STA-5730", "nome": "Gisele Statu", "status": "concluido", "valor": 157.3, "descricao": "Registro sintético de statu #7 (fábrica)", "origem": "synthetic", "projeto_id": "prj-3e96967a1a"}, {"id": 8, "codigo": "STA-7642", "nome": "Hugo Statu", "status": "concluido", "valor": 86.42, "descricao": "Registro sintético de statu #8 (fábrica)", "origem": "synthetic", "projeto_id": "prj-3e96967a1a"}]}''')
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
