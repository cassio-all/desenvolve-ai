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

_SEED_EMBEDDED = json.loads(r'''{"usuario": [{"id": 1, "codigo": "USU-5136", "nome": "Ana Usuario", "status": "ativo", "valor": 391.36, "descricao": "Registro sintético de usuario #1 (fábrica)", "origem": "synthetic", "projeto_id": "prj-0525802a74", "email": "ana.usuario1@exemplo.local", "papel": "admin"}, {"id": 2, "codigo": "USU-2575", "nome": "Bruno Usuario", "status": "cancelado", "valor": 85.75, "descricao": "Registro sintético de usuario #2 (fábrica)", "origem": "synthetic", "projeto_id": "prj-0525802a74", "email": "bruno.usuario2@exemplo.local", "papel": "usuario"}, {"id": 3, "codigo": "USU-4192", "nome": "Carla Usuario", "status": "ativo", "valor": 101.92, "descricao": "Registro sintético de usuario #3 (fábrica)", "origem": "synthetic", "projeto_id": "prj-0525802a74", "email": "carla.usuario3@exemplo.local", "papel": "admin"}, {"id": 4, "codigo": "USU-3125", "nome": "Diego Usuario", "status": "pendente", "valor": 341.25, "descricao": "Registro sintético de usuario #4 (fábrica)", "origem": "synthetic", "projeto_id": "prj-0525802a74", "email": "diego.usuario4@exemplo.local", "papel": "operador"}, {"id": 5, "codigo": "USU-9555", "nome": "Elena Usuario", "status": "cancelado", "valor": 475.55, "descricao": "Registro sintético de usuario #5 (fábrica)", "origem": "synthetic", "projeto_id": "prj-0525802a74", "email": "elena.usuario5@exemplo.local", "papel": "usuario"}, {"id": 6, "codigo": "USU-8665", "nome": "Fábio Usuario", "status": "pendente", "valor": 146.65, "descricao": "Registro sintético de usuario #6 (fábrica)", "origem": "synthetic", "projeto_id": "prj-0525802a74", "email": "fábio.usuario6@exemplo.local", "papel": "operador"}, {"id": 7, "codigo": "USU-3060", "nome": "Gisele Usuario", "status": "ativo", "valor": 490.6, "descricao": "Registro sintético de usuario #7 (fábrica)", "origem": "synthetic", "projeto_id": "prj-0525802a74", "email": "gisele.usuario7@exemplo.local", "papel": "admin"}, {"id": 8, "codigo": "USU-7862", "nome": "Hugo Usuario", "status": "concluido", "valor": 128.62, "descricao": "Registro sintético de usuario #8 (fábrica)", "origem": "synthetic", "projeto_id": "prj-0525802a74", "email": "hugo.usuario8@exemplo.local", "papel": "gestor"}], "item": [{"id": 1, "codigo": "ITE-9652", "nome": "Ana Item", "status": "ativo", "valor": 496.52, "descricao": "Registro sintético de item #1 (fábrica)", "origem": "synthetic", "projeto_id": "prj-0525802a74"}, {"id": 2, "codigo": "ITE-3710", "nome": "Bruno Item", "status": "concluido", "valor": 477.1, "descricao": "Registro sintético de item #2 (fábrica)", "origem": "synthetic", "projeto_id": "prj-0525802a74"}, {"id": 3, "codigo": "ITE-9321", "nome": "Carla Item", "status": "pendente", "valor": 383.21, "descricao": "Registro sintético de item #3 (fábrica)", "origem": "synthetic", "projeto_id": "prj-0525802a74"}, {"id": 4, "codigo": "ITE-4874", "nome": "Diego Item", "status": "concluido", "valor": 58.74, "descricao": "Registro sintético de item #4 (fábrica)", "origem": "synthetic", "projeto_id": "prj-0525802a74"}, {"id": 5, "codigo": "ITE-7004", "nome": "Elena Item", "status": "ativo", "valor": 120.04, "descricao": "Registro sintético de item #5 (fábrica)", "origem": "synthetic", "projeto_id": "prj-0525802a74"}, {"id": 6, "codigo": "ITE-5341", "nome": "Fábio Item", "status": "pendente", "valor": 243.41, "descricao": "Registro sintético de item #6 (fábrica)", "origem": "synthetic", "projeto_id": "prj-0525802a74"}, {"id": 7, "codigo": "ITE-6281", "nome": "Gisele Item", "status": "pendente", "valor": 152.81, "descricao": "Registro sintético de item #7 (fábrica)", "origem": "synthetic", "projeto_id": "prj-0525802a74"}, {"id": 8, "codigo": "ITE-7822", "nome": "Hugo Item", "status": "concluido", "valor": 318.22, "descricao": "Registro sintético de item #8 (fábrica)", "origem": "synthetic", "projeto_id": "prj-0525802a74"}], "transacao": [{"id": 1, "codigo": "TRA-9284", "nome": "Ana Transacao", "status": "ativo", "valor": 272.84, "descricao": "Registro sintético de transacao #1 (fábrica)", "origem": "synthetic", "projeto_id": "prj-0525802a74", "referencia": "REF-76284", "prioridade": "media"}, {"id": 2, "codigo": "TRA-7473", "nome": "Bruno Transacao", "status": "pendente", "valor": 224.73, "descricao": "Registro sintético de transacao #2 (fábrica)", "origem": "synthetic", "projeto_id": "prj-0525802a74", "referencia": "REF-21473", "prioridade": "alta"}, {"id": 3, "codigo": "TRA-6314", "nome": "Carla Transacao", "status": "concluido", "valor": 273.14, "descricao": "Registro sintético de transacao #3 (fábrica)", "origem": "synthetic", "projeto_id": "prj-0525802a74", "referencia": "REF-76314", "prioridade": "media"}, {"id": 4, "codigo": "TRA-6778", "nome": "Diego Transacao", "status": "concluido", "valor": 187.78, "descricao": "Registro sintético de transacao #4 (fábrica)", "origem": "synthetic", "projeto_id": "prj-0525802a74", "referencia": "REF-67778", "prioridade": "baixa"}, {"id": 5, "codigo": "TRA-5832", "nome": "Elena Transacao", "status": "ativo", "valor": 168.32, "descricao": "Registro sintético de transacao #5 (fábrica)", "origem": "synthetic", "projeto_id": "prj-0525802a74", "referencia": "REF-65832", "prioridade": "alta"}, {"id": 6, "codigo": "TRA-6794", "nome": "Fábio Transacao", "status": "concluido", "valor": 117.94, "descricao": "Registro sintético de transacao #6 (fábrica)", "origem": "synthetic", "projeto_id": "prj-0525802a74", "referencia": "REF-10794", "prioridade": "media"}, {"id": 7, "codigo": "TRA-4663", "nome": "Gisele Transacao", "status": "cancelado", "valor": 166.63, "descricao": "Registro sintético de transacao #7 (fábrica)", "origem": "synthetic", "projeto_id": "prj-0525802a74", "referencia": "REF-65663", "prioridade": "baixa"}, {"id": 8, "codigo": "TRA-4674", "nome": "Hugo Transacao", "status": "concluido", "valor": 106.74, "descricao": "Registro sintético de transacao #8 (fábrica)", "origem": "synthetic", "projeto_id": "prj-0525802a74", "referencia": "REF-59674", "prioridade": "alta"}]}''')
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
