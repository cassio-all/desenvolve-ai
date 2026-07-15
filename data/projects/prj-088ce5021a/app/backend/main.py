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

_SEED_EMBEDDED = json.loads(r'''{"colaborador": [{"id": 1, "codigo": "COL-7518", "nome": "Ana Colaborador", "status": "concluido", "valor": 215.18, "descricao": "Registro sintético de colaborador #1 (fábrica)", "origem": "synthetic", "projeto_id": "prj-088ce5021a", "email": "ana.colaborador1@exemplo.local", "papel": "gestor"}, {"id": 2, "codigo": "COL-4540", "nome": "Bruno Colaborador", "status": "ativo", "valor": 335.4, "descricao": "Registro sintético de colaborador #2 (fábrica)", "origem": "synthetic", "projeto_id": "prj-088ce5021a", "email": "bruno.colaborador2@exemplo.local", "papel": "admin"}, {"id": 3, "codigo": "COL-2819", "nome": "Carla Colaborador", "status": "cancelado", "valor": 98.19, "descricao": "Registro sintético de colaborador #3 (fábrica)", "origem": "synthetic", "projeto_id": "prj-088ce5021a", "email": "carla.colaborador3@exemplo.local", "papel": "usuario"}, {"id": 4, "codigo": "COL-3249", "nome": "Diego Colaborador", "status": "pendente", "valor": 292.49, "descricao": "Registro sintético de colaborador #4 (fábrica)", "origem": "synthetic", "projeto_id": "prj-088ce5021a", "email": "diego.colaborador4@exemplo.local", "papel": "operador"}, {"id": 5, "codigo": "COL-7721", "nome": "Elena Colaborador", "status": "pendente", "valor": 317.21, "descricao": "Registro sintético de colaborador #5 (fábrica)", "origem": "synthetic", "projeto_id": "prj-088ce5021a", "email": "elena.colaborador5@exemplo.local", "papel": "operador"}, {"id": 6, "codigo": "COL-4304", "nome": "Fábio Colaborador", "status": "ativo", "valor": 483.04, "descricao": "Registro sintético de colaborador #6 (fábrica)", "origem": "synthetic", "projeto_id": "prj-088ce5021a", "email": "fábio.colaborador6@exemplo.local", "papel": "admin"}, {"id": 7, "codigo": "COL-2019", "nome": "Gisele Colaborador", "status": "cancelado", "valor": 200.19, "descricao": "Registro sintético de colaborador #7 (fábrica)", "origem": "synthetic", "projeto_id": "prj-088ce5021a", "email": "gisele.colaborador7@exemplo.local", "papel": "usuario"}, {"id": 8, "codigo": "COL-3098", "nome": "Hugo Colaborador", "status": "concluido", "valor": 20.98, "descricao": "Registro sintético de colaborador #8 (fábrica)", "origem": "synthetic", "projeto_id": "prj-088ce5021a", "email": "hugo.colaborador8@exemplo.local", "papel": "gestor"}], "solicitacao": [{"id": 1, "codigo": "SOL-1072", "nome": "Ana Solicitacao", "status": "ativo", "valor": 170.72, "descricao": "Registro sintético de solicitacao #1 (fábrica)", "origem": "synthetic", "projeto_id": "prj-088ce5021a", "referencia": "REF-16072", "prioridade": "baixa"}, {"id": 2, "codigo": "SOL-3496", "nome": "Bruno Solicitacao", "status": "ativo", "valor": 184.96, "descricao": "Registro sintético de solicitacao #2 (fábrica)", "origem": "synthetic", "projeto_id": "prj-088ce5021a", "referencia": "REF-17496", "prioridade": "baixa"}, {"id": 3, "codigo": "SOL-7651", "nome": "Carla Solicitacao", "status": "cancelado", "valor": 456.51, "descricao": "Registro sintético de solicitacao #3 (fábrica)", "origem": "synthetic", "projeto_id": "prj-088ce5021a", "referencia": "REF-94651", "prioridade": "baixa"}, {"id": 4, "codigo": "SOL-8987", "nome": "Diego Solicitacao", "status": "cancelado", "valor": 129.87, "descricao": "Registro sintético de solicitacao #4 (fábrica)", "origem": "synthetic", "projeto_id": "prj-088ce5021a", "referencia": "REF-11987", "prioridade": "media"}, {"id": 5, "codigo": "SOL-4399", "nome": "Elena Solicitacao", "status": "cancelado", "valor": 143.99, "descricao": "Registro sintético de solicitacao #5 (fábrica)", "origem": "synthetic", "projeto_id": "prj-088ce5021a", "referencia": "REF-13399", "prioridade": "baixa"}, {"id": 6, "codigo": "SOL-9563", "nome": "Fábio Solicitacao", "status": "cancelado", "valor": 75.63, "descricao": "Registro sintético de solicitacao #6 (fábrica)", "origem": "synthetic", "projeto_id": "prj-088ce5021a", "referencia": "REF-06563", "prioridade": "media"}, {"id": 7, "codigo": "SOL-4352", "nome": "Gisele Solicitacao", "status": "ativo", "valor": 233.52, "descricao": "Registro sintético de solicitacao #7 (fábrica)", "origem": "synthetic", "projeto_id": "prj-088ce5021a", "referencia": "REF-72352", "prioridade": "media"}, {"id": 8, "codigo": "SOL-8828", "nome": "Hugo Solicitacao", "status": "ativo", "valor": 348.28, "descricao": "Registro sintético de solicitacao #8 (fábrica)", "origem": "synthetic", "projeto_id": "prj-088ce5021a", "referencia": "REF-33828", "prioridade": "media"}], "aprovacao": [{"id": 1, "codigo": "APR-7145", "nome": "Ana Aprovacao", "status": "pendente", "valor": 221.45, "descricao": "Registro sintético de aprovacao #1 (fábrica)", "origem": "synthetic", "projeto_id": "prj-088ce5021a"}, {"id": 2, "codigo": "APR-5003", "nome": "Bruno Aprovacao", "status": "cancelado", "valor": 490.03, "descricao": "Registro sintético de aprovacao #2 (fábrica)", "origem": "synthetic", "projeto_id": "prj-088ce5021a"}, {"id": 3, "codigo": "APR-4391", "nome": "Carla Aprovacao", "status": "cancelado", "valor": 193.91, "descricao": "Registro sintético de aprovacao #3 (fábrica)", "origem": "synthetic", "projeto_id": "prj-088ce5021a"}, {"id": 4, "codigo": "APR-4934", "nome": "Diego Aprovacao", "status": "concluido", "valor": 499.34, "descricao": "Registro sintético de aprovacao #4 (fábrica)", "origem": "synthetic", "projeto_id": "prj-088ce5021a"}, {"id": 5, "codigo": "APR-6512", "nome": "Elena Aprovacao", "status": "ativo", "valor": 155.12, "descricao": "Registro sintético de aprovacao #5 (fábrica)", "origem": "synthetic", "projeto_id": "prj-088ce5021a"}, {"id": 6, "codigo": "APR-2007", "nome": "Fábio Aprovacao", "status": "cancelado", "valor": 420.07, "descricao": "Registro sintético de aprovacao #6 (fábrica)", "origem": "synthetic", "projeto_id": "prj-088ce5021a"}, {"id": 7, "codigo": "APR-7529", "nome": "Gisele Aprovacao", "status": "pendente", "valor": 435.29, "descricao": "Registro sintético de aprovacao #7 (fábrica)", "origem": "synthetic", "projeto_id": "prj-088ce5021a"}, {"id": 8, "codigo": "APR-9324", "nome": "Hugo Aprovacao", "status": "ativo", "valor": 323.24, "descricao": "Registro sintético de aprovacao #8 (fábrica)", "origem": "synthetic", "projeto_id": "prj-088ce5021a"}], "anexo": [{"id": 1, "codigo": "ANE-7479", "nome": "Ana Anexo", "status": "cancelado", "valor": 424.79, "descricao": "Registro sintético de anexo #1 (fábrica)", "origem": "synthetic", "projeto_id": "prj-088ce5021a"}, {"id": 2, "codigo": "ANE-8033", "nome": "Bruno Anexo", "status": "pendente", "valor": 130.33, "descricao": "Registro sintético de anexo #2 (fábrica)", "origem": "synthetic", "projeto_id": "prj-088ce5021a"}, {"id": 3, "codigo": "ANE-5078", "nome": "Carla Anexo", "status": "concluido", "valor": 230.78, "descricao": "Registro sintético de anexo #3 (fábrica)", "origem": "synthetic", "projeto_id": "prj-088ce5021a"}, {"id": 4, "codigo": "ANE-5672", "nome": "Diego Anexo", "status": "ativo", "valor": 56.72, "descricao": "Registro sintético de anexo #4 (fábrica)", "origem": "synthetic", "projeto_id": "prj-088ce5021a"}, {"id": 5, "codigo": "ANE-8382", "nome": "Elena Anexo", "status": "concluido", "valor": 213.82, "descricao": "Registro sintético de anexo #5 (fábrica)", "origem": "synthetic", "projeto_id": "prj-088ce5021a"}, {"id": 6, "codigo": "ANE-2715", "nome": "Fábio Anexo", "status": "cancelado", "valor": 377.15, "descricao": "Registro sintético de anexo #6 (fábrica)", "origem": "synthetic", "projeto_id": "prj-088ce5021a"}, {"id": 7, "codigo": "ANE-7898", "nome": "Gisele Anexo", "status": "concluido", "valor": 98.98, "descricao": "Registro sintético de anexo #7 (fábrica)", "origem": "synthetic", "projeto_id": "prj-088ce5021a"}, {"id": 8, "codigo": "ANE-8210", "nome": "Hugo Anexo", "status": "concluido", "valor": 152.1, "descricao": "Registro sintético de anexo #8 (fábrica)", "origem": "synthetic", "projeto_id": "prj-088ce5021a"}]}''')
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
