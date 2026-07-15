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

_SEED_EMBEDDED = json.loads(r'''{"colaborador": [{"id": 1, "codigo": "COL-3130", "nome": "Ana Colaborador", "status": "concluido", "valor": 401.3, "descricao": "Registro sintético de colaborador #1 (fábrica)", "origem": "synthetic", "projeto_id": "prj-ad23423fee", "email": "ana.colaborador1@exemplo.local", "papel": "gestor"}, {"id": 2, "codigo": "COL-3236", "nome": "Bruno Colaborador", "status": "ativo", "valor": 422.36, "descricao": "Registro sintético de colaborador #2 (fábrica)", "origem": "synthetic", "projeto_id": "prj-ad23423fee", "email": "bruno.colaborador2@exemplo.local", "papel": "admin"}, {"id": 3, "codigo": "COL-1494", "nome": "Carla Colaborador", "status": "concluido", "valor": 344.94, "descricao": "Registro sintético de colaborador #3 (fábrica)", "origem": "synthetic", "projeto_id": "prj-ad23423fee", "email": "carla.colaborador3@exemplo.local", "papel": "gestor"}, {"id": 4, "codigo": "COL-7839", "nome": "Diego Colaborador", "status": "cancelado", "valor": 418.39, "descricao": "Registro sintético de colaborador #4 (fábrica)", "origem": "synthetic", "projeto_id": "prj-ad23423fee", "email": "diego.colaborador4@exemplo.local", "papel": "usuario"}, {"id": 5, "codigo": "COL-5034", "nome": "Elena Colaborador", "status": "concluido", "valor": 190.34, "descricao": "Registro sintético de colaborador #5 (fábrica)", "origem": "synthetic", "projeto_id": "prj-ad23423fee", "email": "elena.colaborador5@exemplo.local", "papel": "gestor"}, {"id": 6, "codigo": "COL-9300", "nome": "Fábio Colaborador", "status": "ativo", "valor": 353.0, "descricao": "Registro sintético de colaborador #6 (fábrica)", "origem": "synthetic", "projeto_id": "prj-ad23423fee", "email": "fábio.colaborador6@exemplo.local", "papel": "admin"}, {"id": 7, "codigo": "COL-1103", "nome": "Gisele Colaborador", "status": "cancelado", "valor": 411.03, "descricao": "Registro sintético de colaborador #7 (fábrica)", "origem": "synthetic", "projeto_id": "prj-ad23423fee", "email": "gisele.colaborador7@exemplo.local", "papel": "usuario"}, {"id": 8, "codigo": "COL-7386", "nome": "Hugo Colaborador", "status": "concluido", "valor": 293.86, "descricao": "Registro sintético de colaborador #8 (fábrica)", "origem": "synthetic", "projeto_id": "prj-ad23423fee", "email": "hugo.colaborador8@exemplo.local", "papel": "gestor"}], "solicitacao": [{"id": 1, "codigo": "SOL-3728", "nome": "Ana Solicitacao", "status": "ativo", "valor": 257.28, "descricao": "Registro sintético de solicitacao #1 (fábrica)", "origem": "synthetic", "projeto_id": "prj-ad23423fee", "referencia": "REF-74728", "prioridade": "media"}, {"id": 2, "codigo": "SOL-2208", "nome": "Bruno Solicitacao", "status": "ativo", "valor": 282.08, "descricao": "Registro sintético de solicitacao #2 (fábrica)", "origem": "synthetic", "projeto_id": "prj-ad23423fee", "referencia": "REF-27208", "prioridade": "alta"}, {"id": 3, "codigo": "SOL-8445", "nome": "Carla Solicitacao", "status": "pendente", "valor": 354.45, "descricao": "Registro sintético de solicitacao #3 (fábrica)", "origem": "synthetic", "projeto_id": "prj-ad23423fee", "referencia": "REF-34445", "prioridade": "alta"}, {"id": 4, "codigo": "SOL-9494", "nome": "Diego Solicitacao", "status": "concluido", "valor": 164.94, "descricao": "Registro sintético de solicitacao #4 (fábrica)", "origem": "synthetic", "projeto_id": "prj-ad23423fee", "referencia": "REF-65494", "prioridade": "media"}, {"id": 5, "codigo": "SOL-1508", "nome": "Elena Solicitacao", "status": "ativo", "valor": 505.08, "descricao": "Registro sintético de solicitacao #5 (fábrica)", "origem": "synthetic", "projeto_id": "prj-ad23423fee", "referencia": "REF-49508", "prioridade": "media"}, {"id": 6, "codigo": "SOL-6299", "nome": "Fábio Solicitacao", "status": "cancelado", "valor": 132.99, "descricao": "Registro sintético de solicitacao #6 (fábrica)", "origem": "synthetic", "projeto_id": "prj-ad23423fee", "referencia": "REF-12299", "prioridade": "media"}, {"id": 7, "codigo": "SOL-7148", "nome": "Gisele Solicitacao", "status": "ativo", "valor": 101.48, "descricao": "Registro sintético de solicitacao #7 (fábrica)", "origem": "synthetic", "projeto_id": "prj-ad23423fee", "referencia": "REF-09148", "prioridade": "media"}, {"id": 8, "codigo": "SOL-1370", "nome": "Hugo Solicitacao", "status": "concluido", "valor": 433.7, "descricao": "Registro sintético de solicitacao #8 (fábrica)", "origem": "synthetic", "projeto_id": "prj-ad23423fee", "referencia": "REF-92370", "prioridade": "media"}], "aprovacao": [{"id": 1, "codigo": "APR-7830", "nome": "Ana Aprovacao", "status": "concluido", "valor": 488.3, "descricao": "Registro sintético de aprovacao #1 (fábrica)", "origem": "synthetic", "projeto_id": "prj-ad23423fee"}, {"id": 2, "codigo": "APR-8601", "nome": "Bruno Aprovacao", "status": "pendente", "valor": 416.01, "descricao": "Registro sintético de aprovacao #2 (fábrica)", "origem": "synthetic", "projeto_id": "prj-ad23423fee"}, {"id": 3, "codigo": "APR-1213", "nome": "Carla Aprovacao", "status": "pendente", "valor": 242.13, "descricao": "Registro sintético de aprovacao #3 (fábrica)", "origem": "synthetic", "projeto_id": "prj-ad23423fee"}, {"id": 4, "codigo": "APR-2591", "nome": "Diego Aprovacao", "status": "cancelado", "valor": 225.91, "descricao": "Registro sintético de aprovacao #4 (fábrica)", "origem": "synthetic", "projeto_id": "prj-ad23423fee"}, {"id": 5, "codigo": "APR-8465", "nome": "Elena Aprovacao", "status": "pendente", "valor": 404.65, "descricao": "Registro sintético de aprovacao #5 (fábrica)", "origem": "synthetic", "projeto_id": "prj-ad23423fee"}, {"id": 6, "codigo": "APR-3273", "nome": "Fábio Aprovacao", "status": "pendente", "valor": 342.73, "descricao": "Registro sintético de aprovacao #6 (fábrica)", "origem": "synthetic", "projeto_id": "prj-ad23423fee"}, {"id": 7, "codigo": "APR-2449", "nome": "Gisele Aprovacao", "status": "pendente", "valor": 404.49, "descricao": "Registro sintético de aprovacao #7 (fábrica)", "origem": "synthetic", "projeto_id": "prj-ad23423fee"}, {"id": 8, "codigo": "APR-8481", "nome": "Hugo Aprovacao", "status": "pendente", "valor": 274.81, "descricao": "Registro sintético de aprovacao #8 (fábrica)", "origem": "synthetic", "projeto_id": "prj-ad23423fee"}], "anexo": [{"id": 1, "codigo": "ANE-4254", "nome": "Ana Anexo", "status": "concluido", "valor": 372.54, "descricao": "Registro sintético de anexo #1 (fábrica)", "origem": "synthetic", "projeto_id": "prj-ad23423fee"}, {"id": 2, "codigo": "ANE-3107", "nome": "Bruno Anexo", "status": "cancelado", "valor": 461.07, "descricao": "Registro sintético de anexo #2 (fábrica)", "origem": "synthetic", "projeto_id": "prj-ad23423fee"}, {"id": 3, "codigo": "ANE-1638", "nome": "Carla Anexo", "status": "concluido", "valor": 456.38, "descricao": "Registro sintético de anexo #3 (fábrica)", "origem": "synthetic", "projeto_id": "prj-ad23423fee"}, {"id": 4, "codigo": "ANE-6103", "nome": "Diego Anexo", "status": "cancelado", "valor": 321.03, "descricao": "Registro sintético de anexo #4 (fábrica)", "origem": "synthetic", "projeto_id": "prj-ad23423fee"}, {"id": 5, "codigo": "ANE-5486", "nome": "Elena Anexo", "status": "concluido", "valor": 244.86, "descricao": "Registro sintético de anexo #5 (fábrica)", "origem": "synthetic", "projeto_id": "prj-ad23423fee"}, {"id": 6, "codigo": "ANE-1596", "nome": "Fábio Anexo", "status": "ativo", "valor": 15.96, "descricao": "Registro sintético de anexo #6 (fábrica)", "origem": "synthetic", "projeto_id": "prj-ad23423fee"}, {"id": 7, "codigo": "ANE-5021", "nome": "Gisele Anexo", "status": "pendente", "valor": 310.21, "descricao": "Registro sintético de anexo #7 (fábrica)", "origem": "synthetic", "projeto_id": "prj-ad23423fee"}, {"id": 8, "codigo": "ANE-5431", "nome": "Hugo Anexo", "status": "cancelado", "valor": 444.31, "descricao": "Registro sintético de anexo #8 (fábrica)", "origem": "synthetic", "projeto_id": "prj-ad23423fee"}]}''')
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
