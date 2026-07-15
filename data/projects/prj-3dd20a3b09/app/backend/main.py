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

_SEED_EMBEDDED = json.loads(r'''{"usuario": [{"id": 1, "codigo": "USU-8576", "nome": "Ana Usuario", "status": "ativo", "valor": 335.76, "descricao": "Registro sintético de usuario #1 (fábrica)", "origem": "synthetic", "projeto_id": "prj-3dd20a3b09", "email": "ana.usuario1@exemplo.local", "papel": "admin"}, {"id": 2, "codigo": "USU-7870", "nome": "Bruno Usuario", "status": "concluido", "valor": 498.7, "descricao": "Registro sintético de usuario #2 (fábrica)", "origem": "synthetic", "projeto_id": "prj-3dd20a3b09", "email": "bruno.usuario2@exemplo.local", "papel": "gestor"}, {"id": 3, "codigo": "USU-2770", "nome": "Carla Usuario", "status": "concluido", "valor": 137.7, "descricao": "Registro sintético de usuario #3 (fábrica)", "origem": "synthetic", "projeto_id": "prj-3dd20a3b09", "email": "carla.usuario3@exemplo.local", "papel": "gestor"}, {"id": 4, "codigo": "USU-1526", "nome": "Diego Usuario", "status": "concluido", "valor": 505.26, "descricao": "Registro sintético de usuario #4 (fábrica)", "origem": "synthetic", "projeto_id": "prj-3dd20a3b09", "email": "diego.usuario4@exemplo.local", "papel": "gestor"}, {"id": 5, "codigo": "USU-4272", "nome": "Elena Usuario", "status": "ativo", "valor": 422.72, "descricao": "Registro sintético de usuario #5 (fábrica)", "origem": "synthetic", "projeto_id": "prj-3dd20a3b09", "email": "elena.usuario5@exemplo.local", "papel": "admin"}, {"id": 6, "codigo": "USU-2728", "nome": "Fábio Usuario", "status": "ativo", "valor": 487.28, "descricao": "Registro sintético de usuario #6 (fábrica)", "origem": "synthetic", "projeto_id": "prj-3dd20a3b09", "email": "fábio.usuario6@exemplo.local", "papel": "admin"}, {"id": 7, "codigo": "USU-4046", "nome": "Gisele Usuario", "status": "concluido", "valor": 150.46, "descricao": "Registro sintético de usuario #7 (fábrica)", "origem": "synthetic", "projeto_id": "prj-3dd20a3b09", "email": "gisele.usuario7@exemplo.local", "papel": "gestor"}, {"id": 8, "codigo": "USU-7001", "nome": "Hugo Usuario", "status": "pendente", "valor": 250.01, "descricao": "Registro sintético de usuario #8 (fábrica)", "origem": "synthetic", "projeto_id": "prj-3dd20a3b09", "email": "hugo.usuario8@exemplo.local", "papel": "operador"}], "item": [{"id": 1, "codigo": "ITE-9294", "nome": "Ana Item", "status": "concluido", "valor": 212.94, "descricao": "Registro sintético de item #1 (fábrica)", "origem": "synthetic", "projeto_id": "prj-3dd20a3b09"}, {"id": 2, "codigo": "ITE-8616", "nome": "Bruno Item", "status": "ativo", "valor": 466.16, "descricao": "Registro sintético de item #2 (fábrica)", "origem": "synthetic", "projeto_id": "prj-3dd20a3b09"}, {"id": 3, "codigo": "ITE-3974", "nome": "Carla Item", "status": "concluido", "valor": 459.74, "descricao": "Registro sintético de item #3 (fábrica)", "origem": "synthetic", "projeto_id": "prj-3dd20a3b09"}, {"id": 4, "codigo": "ITE-7504", "nome": "Diego Item", "status": "ativo", "valor": 415.04, "descricao": "Registro sintético de item #4 (fábrica)", "origem": "synthetic", "projeto_id": "prj-3dd20a3b09"}, {"id": 5, "codigo": "ITE-7693", "nome": "Elena Item", "status": "pendente", "valor": 266.93, "descricao": "Registro sintético de item #5 (fábrica)", "origem": "synthetic", "projeto_id": "prj-3dd20a3b09"}, {"id": 6, "codigo": "ITE-5750", "nome": "Fábio Item", "status": "concluido", "valor": 427.5, "descricao": "Registro sintético de item #6 (fábrica)", "origem": "synthetic", "projeto_id": "prj-3dd20a3b09"}, {"id": 7, "codigo": "ITE-9375", "nome": "Gisele Item", "status": "cancelado", "valor": 343.75, "descricao": "Registro sintético de item #7 (fábrica)", "origem": "synthetic", "projeto_id": "prj-3dd20a3b09"}, {"id": 8, "codigo": "ITE-1145", "nome": "Hugo Item", "status": "pendente", "valor": 291.45, "descricao": "Registro sintético de item #8 (fábrica)", "origem": "synthetic", "projeto_id": "prj-3dd20a3b09"}], "transacao": [{"id": 1, "codigo": "TRA-9134", "nome": "Ana Transacao", "status": "concluido", "valor": 181.34, "descricao": "Registro sintético de transacao #1 (fábrica)", "origem": "synthetic", "projeto_id": "prj-3dd20a3b09", "referencia": "REF-17134", "prioridade": "media"}, {"id": 2, "codigo": "TRA-5482", "nome": "Bruno Transacao", "status": "concluido", "valor": 374.82, "descricao": "Registro sintético de transacao #2 (fábrica)", "origem": "synthetic", "projeto_id": "prj-3dd20a3b09", "referencia": "REF-36482", "prioridade": "baixa"}, {"id": 3, "codigo": "TRA-7050", "nome": "Carla Transacao", "status": "concluido", "valor": 470.5, "descricao": "Registro sintético de transacao #3 (fábrica)", "origem": "synthetic", "projeto_id": "prj-3dd20a3b09", "referencia": "REF-96050", "prioridade": "alta"}, {"id": 4, "codigo": "TRA-1424", "nome": "Diego Transacao", "status": "ativo", "valor": 264.24, "descricao": "Registro sintético de transacao #4 (fábrica)", "origem": "synthetic", "projeto_id": "prj-3dd20a3b09", "referencia": "REF-25424", "prioridade": "media"}, {"id": 5, "codigo": "TRA-6226", "nome": "Elena Transacao", "status": "concluido", "valor": 42.26, "descricao": "Registro sintético de transacao #5 (fábrica)", "origem": "synthetic", "projeto_id": "prj-3dd20a3b09", "referencia": "REF-53226", "prioridade": "baixa"}, {"id": 6, "codigo": "TRA-1676", "nome": "Fábio Transacao", "status": "ativo", "valor": 76.76, "descricao": "Registro sintético de transacao #6 (fábrica)", "origem": "synthetic", "projeto_id": "prj-3dd20a3b09", "referencia": "REF-56676", "prioridade": "media"}, {"id": 7, "codigo": "TRA-1407", "nome": "Gisele Transacao", "status": "cancelado", "valor": 244.07, "descricao": "Registro sintético de transacao #7 (fábrica)", "origem": "synthetic", "projeto_id": "prj-3dd20a3b09", "referencia": "REF-23407", "prioridade": "alta"}, {"id": 8, "codigo": "TRA-3287", "nome": "Hugo Transacao", "status": "cancelado", "valor": 262.87, "descricao": "Registro sintético de transacao #8 (fábrica)", "origem": "synthetic", "projeto_id": "prj-3dd20a3b09", "referencia": "REF-75287", "prioridade": "media"}]}''')
_VALIDATION = json.loads(r'''{"usuario": {"required": ["nome", "valor", "email"], "positive": ["valor"]}, "item": {"required": ["nome", "valor"], "positive": ["valor"]}, "transacao": {"required": ["nome", "valor"], "positive": ["valor"]}}''')
ENTITY_SLUGS = json.loads(r'''[["usuario", "usuario"], ["item", "item"], ["transacao", "transacao"]]''')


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
