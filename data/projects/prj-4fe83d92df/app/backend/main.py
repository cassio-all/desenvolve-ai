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

_SEED_EMBEDDED = json.loads(r'''{"colaborador": [{"id": 1, "codigo": "COL-1315", "nome": "Ana Colaborador", "status": "cancelado", "valor": 333.15, "descricao": "Registro sintético de colaborador #1 (fábrica)", "origem": "synthetic", "projeto_id": "prj-4fe83d92df", "email": "ana.colaborador1@exemplo.local", "papel": "usuario"}, {"id": 2, "codigo": "COL-7360", "nome": "Bruno Colaborador", "status": "ativo", "valor": 223.6, "descricao": "Registro sintético de colaborador #2 (fábrica)", "origem": "synthetic", "projeto_id": "prj-4fe83d92df", "email": "bruno.colaborador2@exemplo.local", "papel": "admin"}, {"id": 3, "codigo": "COL-8511", "nome": "Carla Colaborador", "status": "cancelado", "valor": 465.11, "descricao": "Registro sintético de colaborador #3 (fábrica)", "origem": "synthetic", "projeto_id": "prj-4fe83d92df", "email": "carla.colaborador3@exemplo.local", "papel": "usuario"}, {"id": 4, "codigo": "COL-2089", "nome": "Diego Colaborador", "status": "pendente", "valor": 30.89, "descricao": "Registro sintético de colaborador #4 (fábrica)", "origem": "synthetic", "projeto_id": "prj-4fe83d92df", "email": "diego.colaborador4@exemplo.local", "papel": "operador"}, {"id": 5, "codigo": "COL-3480", "nome": "Elena Colaborador", "status": "ativo", "valor": 294.8, "descricao": "Registro sintético de colaborador #5 (fábrica)", "origem": "synthetic", "projeto_id": "prj-4fe83d92df", "email": "elena.colaborador5@exemplo.local", "papel": "admin"}, {"id": 6, "codigo": "COL-2291", "nome": "Fábio Colaborador", "status": "cancelado", "valor": 442.91, "descricao": "Registro sintético de colaborador #6 (fábrica)", "origem": "synthetic", "projeto_id": "prj-4fe83d92df", "email": "fábio.colaborador6@exemplo.local", "papel": "usuario"}, {"id": 7, "codigo": "COL-8078", "nome": "Gisele Colaborador", "status": "concluido", "valor": 500.78, "descricao": "Registro sintético de colaborador #7 (fábrica)", "origem": "synthetic", "projeto_id": "prj-4fe83d92df", "email": "gisele.colaborador7@exemplo.local", "papel": "gestor"}, {"id": 8, "codigo": "COL-9415", "nome": "Hugo Colaborador", "status": "cancelado", "valor": 294.15, "descricao": "Registro sintético de colaborador #8 (fábrica)", "origem": "synthetic", "projeto_id": "prj-4fe83d92df", "email": "hugo.colaborador8@exemplo.local", "papel": "usuario"}], "solicitacao": [{"id": 1, "codigo": "SOL-2090", "nome": "Ana Solicitacao", "status": "concluido", "valor": 50.9, "descricao": "Registro sintético de solicitacao #1 (fábrica)", "origem": "synthetic", "projeto_id": "prj-4fe83d92df", "referencia": "REF-04090", "prioridade": "media"}, {"id": 2, "codigo": "SOL-4231", "nome": "Bruno Solicitacao", "status": "cancelado", "valor": 292.31, "descricao": "Registro sintético de solicitacao #2 (fábrica)", "origem": "synthetic", "projeto_id": "prj-4fe83d92df", "referencia": "REF-28231", "prioridade": "baixa"}, {"id": 3, "codigo": "SOL-2394", "nome": "Carla Solicitacao", "status": "concluido", "valor": 493.94, "descricao": "Registro sintético de solicitacao #3 (fábrica)", "origem": "synthetic", "projeto_id": "prj-4fe83d92df", "referencia": "REF-98394", "prioridade": "alta"}, {"id": 4, "codigo": "SOL-2273", "nome": "Diego Solicitacao", "status": "pendente", "valor": 402.73, "descricao": "Registro sintético de solicitacao #4 (fábrica)", "origem": "synthetic", "projeto_id": "prj-4fe83d92df", "referencia": "REF-39273", "prioridade": "media"}, {"id": 5, "codigo": "SOL-5939", "nome": "Elena Solicitacao", "status": "cancelado", "valor": 19.39, "descricao": "Registro sintético de solicitacao #5 (fábrica)", "origem": "synthetic", "projeto_id": "prj-4fe83d92df", "referencia": "REF-00939", "prioridade": "media"}, {"id": 6, "codigo": "SOL-7084", "nome": "Fábio Solicitacao", "status": "ativo", "valor": 330.84, "descricao": "Registro sintético de solicitacao #6 (fábrica)", "origem": "synthetic", "projeto_id": "prj-4fe83d92df", "referencia": "REF-32084", "prioridade": "baixa"}, {"id": 7, "codigo": "SOL-1948", "nome": "Gisele Solicitacao", "status": "ativo", "valor": 159.48, "descricao": "Registro sintético de solicitacao #7 (fábrica)", "origem": "synthetic", "projeto_id": "prj-4fe83d92df", "referencia": "REF-64948", "prioridade": "baixa"}, {"id": 8, "codigo": "SOL-2179", "nome": "Hugo Solicitacao", "status": "cancelado", "valor": 61.79, "descricao": "Registro sintético de solicitacao #8 (fábrica)", "origem": "synthetic", "projeto_id": "prj-4fe83d92df", "referencia": "REF-05179", "prioridade": "baixa"}], "aprovacao": [{"id": 1, "codigo": "APR-9196", "nome": "Ana Aprovacao", "status": "ativo", "valor": 471.96, "descricao": "Registro sintético de aprovacao #1 (fábrica)", "origem": "synthetic", "projeto_id": "prj-4fe83d92df"}, {"id": 2, "codigo": "APR-3397", "nome": "Bruno Aprovacao", "status": "pendente", "valor": 263.97, "descricao": "Registro sintético de aprovacao #2 (fábrica)", "origem": "synthetic", "projeto_id": "prj-4fe83d92df"}, {"id": 3, "codigo": "APR-7880", "nome": "Carla Aprovacao", "status": "ativo", "valor": 178.8, "descricao": "Registro sintético de aprovacao #3 (fábrica)", "origem": "synthetic", "projeto_id": "prj-4fe83d92df"}, {"id": 4, "codigo": "APR-5553", "nome": "Diego Aprovacao", "status": "pendente", "valor": 65.53, "descricao": "Registro sintético de aprovacao #4 (fábrica)", "origem": "synthetic", "projeto_id": "prj-4fe83d92df"}, {"id": 5, "codigo": "APR-5733", "nome": "Elena Aprovacao", "status": "pendente", "valor": 187.33, "descricao": "Registro sintético de aprovacao #5 (fábrica)", "origem": "synthetic", "projeto_id": "prj-4fe83d92df"}, {"id": 6, "codigo": "APR-6278", "nome": "Fábio Aprovacao", "status": "concluido", "valor": 122.78, "descricao": "Registro sintético de aprovacao #6 (fábrica)", "origem": "synthetic", "projeto_id": "prj-4fe83d92df"}, {"id": 7, "codigo": "APR-9230", "nome": "Gisele Aprovacao", "status": "concluido", "valor": 302.3, "descricao": "Registro sintético de aprovacao #7 (fábrica)", "origem": "synthetic", "projeto_id": "prj-4fe83d92df"}, {"id": 8, "codigo": "APR-9809", "nome": "Hugo Aprovacao", "status": "pendente", "valor": 138.09, "descricao": "Registro sintético de aprovacao #8 (fábrica)", "origem": "synthetic", "projeto_id": "prj-4fe83d92df"}], "anexo": [{"id": 1, "codigo": "ANE-4038", "nome": "Ana Anexo", "status": "concluido", "valor": 10.38, "descricao": "Registro sintético de anexo #1 (fábrica)", "origem": "synthetic", "projeto_id": "prj-4fe83d92df"}, {"id": 2, "codigo": "ANE-6080", "nome": "Bruno Anexo", "status": "ativo", "valor": 110.8, "descricao": "Registro sintético de anexo #2 (fábrica)", "origem": "synthetic", "projeto_id": "prj-4fe83d92df"}, {"id": 3, "codigo": "ANE-2124", "nome": "Carla Anexo", "status": "ativo", "valor": 341.24, "descricao": "Registro sintético de anexo #3 (fábrica)", "origem": "synthetic", "projeto_id": "prj-4fe83d92df"}, {"id": 4, "codigo": "ANE-8959", "nome": "Diego Anexo", "status": "cancelado", "valor": 89.59, "descricao": "Registro sintético de anexo #4 (fábrica)", "origem": "synthetic", "projeto_id": "prj-4fe83d92df"}, {"id": 5, "codigo": "ANE-5792", "nome": "Elena Anexo", "status": "ativo", "valor": 367.92, "descricao": "Registro sintético de anexo #5 (fábrica)", "origem": "synthetic", "projeto_id": "prj-4fe83d92df"}, {"id": 6, "codigo": "ANE-1472", "nome": "Fábio Anexo", "status": "ativo", "valor": 274.72, "descricao": "Registro sintético de anexo #6 (fábrica)", "origem": "synthetic", "projeto_id": "prj-4fe83d92df"}, {"id": 7, "codigo": "ANE-3074", "nome": "Gisele Anexo", "status": "concluido", "valor": 290.74, "descricao": "Registro sintético de anexo #7 (fábrica)", "origem": "synthetic", "projeto_id": "prj-4fe83d92df"}, {"id": 8, "codigo": "ANE-9346", "nome": "Hugo Anexo", "status": "concluido", "valor": 453.46, "descricao": "Registro sintético de anexo #8 (fábrica)", "origem": "synthetic", "projeto_id": "prj-4fe83d92df"}]}''')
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
