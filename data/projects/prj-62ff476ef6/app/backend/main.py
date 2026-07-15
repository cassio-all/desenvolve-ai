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

_SEED_EMBEDDED = json.loads(r'''{"colaborador": [{"id": 1, "codigo": "COL-6423", "nome": "Ana Colaborador", "status": "cancelado", "valor": 294.23, "descricao": "Registro sintético de colaborador #1 (fábrica)", "origem": "synthetic", "projeto_id": "prj-62ff476ef6", "email": "ana.colaborador1@exemplo.local", "papel": "usuario"}, {"id": 2, "codigo": "COL-2414", "nome": "Bruno Colaborador", "status": "concluido", "valor": 214.14, "descricao": "Registro sintético de colaborador #2 (fábrica)", "origem": "synthetic", "projeto_id": "prj-62ff476ef6", "email": "bruno.colaborador2@exemplo.local", "papel": "gestor"}, {"id": 3, "codigo": "COL-8412", "nome": "Carla Colaborador", "status": "ativo", "valor": 124.12, "descricao": "Registro sintético de colaborador #3 (fábrica)", "origem": "synthetic", "projeto_id": "prj-62ff476ef6", "email": "carla.colaborador3@exemplo.local", "papel": "admin"}, {"id": 4, "codigo": "COL-2672", "nome": "Diego Colaborador", "status": "ativo", "valor": 376.72, "descricao": "Registro sintético de colaborador #4 (fábrica)", "origem": "synthetic", "projeto_id": "prj-62ff476ef6", "email": "diego.colaborador4@exemplo.local", "papel": "admin"}, {"id": 5, "codigo": "COL-4128", "nome": "Elena Colaborador", "status": "ativo", "valor": 371.28, "descricao": "Registro sintético de colaborador #5 (fábrica)", "origem": "synthetic", "projeto_id": "prj-62ff476ef6", "email": "elena.colaborador5@exemplo.local", "papel": "admin"}, {"id": 6, "codigo": "COL-5675", "nome": "Fábio Colaborador", "status": "cancelado", "valor": 136.75, "descricao": "Registro sintético de colaborador #6 (fábrica)", "origem": "synthetic", "projeto_id": "prj-62ff476ef6", "email": "fábio.colaborador6@exemplo.local", "papel": "usuario"}, {"id": 7, "codigo": "COL-6063", "nome": "Gisele Colaborador", "status": "cancelado", "valor": 90.63, "descricao": "Registro sintético de colaborador #7 (fábrica)", "origem": "synthetic", "projeto_id": "prj-62ff476ef6", "email": "gisele.colaborador7@exemplo.local", "papel": "usuario"}, {"id": 8, "codigo": "COL-2045", "nome": "Hugo Colaborador", "status": "pendente", "valor": 490.45, "descricao": "Registro sintético de colaborador #8 (fábrica)", "origem": "synthetic", "projeto_id": "prj-62ff476ef6", "email": "hugo.colaborador8@exemplo.local", "papel": "operador"}], "solicitacao": [{"id": 1, "codigo": "SOL-4868", "nome": "Ana Solicitacao", "status": "ativo", "valor": 438.68, "descricao": "Registro sintético de solicitacao #1 (fábrica)", "origem": "synthetic", "projeto_id": "prj-62ff476ef6", "referencia": "REF-92868", "prioridade": "media"}, {"id": 2, "codigo": "SOL-5641", "nome": "Bruno Solicitacao", "status": "pendente", "valor": 496.41, "descricao": "Registro sintético de solicitacao #2 (fábrica)", "origem": "synthetic", "projeto_id": "prj-62ff476ef6", "referencia": "REF-48641", "prioridade": "baixa"}, {"id": 3, "codigo": "SOL-5108", "nome": "Carla Solicitacao", "status": "ativo", "valor": 51.08, "descricao": "Registro sintético de solicitacao #3 (fábrica)", "origem": "synthetic", "projeto_id": "prj-62ff476ef6", "referencia": "REF-54108", "prioridade": "media"}, {"id": 4, "codigo": "SOL-2632", "nome": "Diego Solicitacao", "status": "ativo", "valor": 456.32, "descricao": "Registro sintético de solicitacao #4 (fábrica)", "origem": "synthetic", "projeto_id": "prj-62ff476ef6", "referencia": "REF-44632", "prioridade": "baixa"}, {"id": 5, "codigo": "SOL-4734", "nome": "Elena Solicitacao", "status": "concluido", "valor": 27.34, "descricao": "Registro sintético de solicitacao #5 (fábrica)", "origem": "synthetic", "projeto_id": "prj-62ff476ef6", "referencia": "REF-51734", "prioridade": "alta"}, {"id": 6, "codigo": "SOL-8094", "nome": "Fábio Solicitacao", "status": "concluido", "valor": 60.94, "descricao": "Registro sintético de solicitacao #6 (fábrica)", "origem": "synthetic", "projeto_id": "prj-62ff476ef6", "referencia": "REF-55094", "prioridade": "alta"}, {"id": 7, "codigo": "SOL-9032", "nome": "Gisele Solicitacao", "status": "ativo", "valor": 80.32, "descricao": "Registro sintético de solicitacao #7 (fábrica)", "origem": "synthetic", "projeto_id": "prj-62ff476ef6", "referencia": "REF-07032", "prioridade": "media"}, {"id": 8, "codigo": "SOL-8549", "nome": "Hugo Solicitacao", "status": "pendente", "valor": 155.49, "descricao": "Registro sintético de solicitacao #8 (fábrica)", "origem": "synthetic", "projeto_id": "prj-62ff476ef6", "referencia": "REF-64549", "prioridade": "media"}], "aprovacao": [{"id": 1, "codigo": "APR-6640", "nome": "Ana Aprovacao", "status": "ativo", "valor": 26.4, "descricao": "Registro sintético de aprovacao #1 (fábrica)", "origem": "synthetic", "projeto_id": "prj-62ff476ef6"}, {"id": 2, "codigo": "APR-8200", "nome": "Bruno Aprovacao", "status": "ativo", "valor": 292.0, "descricao": "Registro sintético de aprovacao #2 (fábrica)", "origem": "synthetic", "projeto_id": "prj-62ff476ef6"}, {"id": 3, "codigo": "APR-7132", "nome": "Carla Aprovacao", "status": "ativo", "valor": 111.32, "descricao": "Registro sintético de aprovacao #3 (fábrica)", "origem": "synthetic", "projeto_id": "prj-62ff476ef6"}, {"id": 4, "codigo": "APR-3342", "nome": "Diego Aprovacao", "status": "concluido", "valor": 123.42, "descricao": "Registro sintético de aprovacao #4 (fábrica)", "origem": "synthetic", "projeto_id": "prj-62ff476ef6"}, {"id": 5, "codigo": "APR-6148", "nome": "Elena Aprovacao", "status": "ativo", "valor": 11.48, "descricao": "Registro sintético de aprovacao #5 (fábrica)", "origem": "synthetic", "projeto_id": "prj-62ff476ef6"}, {"id": 6, "codigo": "APR-2336", "nome": "Fábio Aprovacao", "status": "ativo", "valor": 463.36, "descricao": "Registro sintético de aprovacao #6 (fábrica)", "origem": "synthetic", "projeto_id": "prj-62ff476ef6"}, {"id": 7, "codigo": "APR-7252", "nome": "Gisele Aprovacao", "status": "ativo", "valor": 32.52, "descricao": "Registro sintético de aprovacao #7 (fábrica)", "origem": "synthetic", "projeto_id": "prj-62ff476ef6"}, {"id": 8, "codigo": "APR-5177", "nome": "Hugo Aprovacao", "status": "pendente", "valor": 361.77, "descricao": "Registro sintético de aprovacao #8 (fábrica)", "origem": "synthetic", "projeto_id": "prj-62ff476ef6"}], "anexo": [{"id": 1, "codigo": "ANE-4504", "nome": "Ana Anexo", "status": "ativo", "valor": 145.04, "descricao": "Registro sintético de anexo #1 (fábrica)", "origem": "synthetic", "projeto_id": "prj-62ff476ef6"}, {"id": 2, "codigo": "ANE-8718", "nome": "Bruno Anexo", "status": "concluido", "valor": 357.18, "descricao": "Registro sintético de anexo #2 (fábrica)", "origem": "synthetic", "projeto_id": "prj-62ff476ef6"}, {"id": 3, "codigo": "ANE-5901", "nome": "Carla Anexo", "status": "pendente", "valor": 509.01, "descricao": "Registro sintético de anexo #3 (fábrica)", "origem": "synthetic", "projeto_id": "prj-62ff476ef6"}, {"id": 4, "codigo": "ANE-8425", "nome": "Diego Anexo", "status": "pendente", "valor": 194.25, "descricao": "Registro sintético de anexo #4 (fábrica)", "origem": "synthetic", "projeto_id": "prj-62ff476ef6"}, {"id": 5, "codigo": "ANE-5649", "nome": "Elena Anexo", "status": "pendente", "valor": 366.49, "descricao": "Registro sintético de anexo #5 (fábrica)", "origem": "synthetic", "projeto_id": "prj-62ff476ef6"}, {"id": 6, "codigo": "ANE-1900", "nome": "Fábio Anexo", "status": "ativo", "valor": 49.0, "descricao": "Registro sintético de anexo #6 (fábrica)", "origem": "synthetic", "projeto_id": "prj-62ff476ef6"}, {"id": 7, "codigo": "ANE-8232", "nome": "Gisele Anexo", "status": "ativo", "valor": 192.32, "descricao": "Registro sintético de anexo #7 (fábrica)", "origem": "synthetic", "projeto_id": "prj-62ff476ef6"}, {"id": 8, "codigo": "ANE-4335", "nome": "Hugo Anexo", "status": "cancelado", "valor": 93.35, "descricao": "Registro sintético de anexo #8 (fábrica)", "origem": "synthetic", "projeto_id": "prj-62ff476ef6"}]}''')
_VALIDATION = json.loads(r'''{"colaborador": {"required": ["nome", "valor", "email"], "positive": ["valor"]}, "solicitacao": {"required": ["nome", "valor"], "positive": ["valor"]}, "aprovacao": {"required": ["nome", "valor"], "positive": ["valor"]}, "anexo": {"required": ["nome", "valor"], "positive": ["valor"]}}''')
ENTITY_SLUGS = json.loads(r'''[["colaborador", "colaborador"], ["solicitacao", "solicitacao"], ["aprovacao", "aprovacao"], ["anexo", "anexo"]]''')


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
