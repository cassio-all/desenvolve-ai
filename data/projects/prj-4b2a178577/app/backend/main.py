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

_SEED_EMBEDDED = json.loads(r'''{"colaborador": [{"id": 1, "codigo": "COL-4739", "nome": "Ana Colaborador", "status": "cancelado", "valor": 447.39, "descricao": "Registro sintético de colaborador #1 (fábrica)", "origem": "synthetic", "projeto_id": "prj-4b2a178577", "email": "ana.colaborador1@exemplo.local", "papel": "usuario"}, {"id": 2, "codigo": "COL-3540", "nome": "Bruno Colaborador", "status": "ativo", "valor": 75.4, "descricao": "Registro sintético de colaborador #2 (fábrica)", "origem": "synthetic", "projeto_id": "prj-4b2a178577", "email": "bruno.colaborador2@exemplo.local", "papel": "admin"}, {"id": 3, "codigo": "COL-6144", "nome": "Carla Colaborador", "status": "ativo", "valor": 221.44, "descricao": "Registro sintético de colaborador #3 (fábrica)", "origem": "synthetic", "projeto_id": "prj-4b2a178577", "email": "carla.colaborador3@exemplo.local", "papel": "admin"}, {"id": 4, "codigo": "COL-2060", "nome": "Diego Colaborador", "status": "ativo", "valor": 200.6, "descricao": "Registro sintético de colaborador #4 (fábrica)", "origem": "synthetic", "projeto_id": "prj-4b2a178577", "email": "diego.colaborador4@exemplo.local", "papel": "admin"}, {"id": 5, "codigo": "COL-3434", "nome": "Elena Colaborador", "status": "concluido", "valor": 374.34, "descricao": "Registro sintético de colaborador #5 (fábrica)", "origem": "synthetic", "projeto_id": "prj-4b2a178577", "email": "elena.colaborador5@exemplo.local", "papel": "gestor"}, {"id": 6, "codigo": "COL-8189", "nome": "Fábio Colaborador", "status": "pendente", "valor": 331.89, "descricao": "Registro sintético de colaborador #6 (fábrica)", "origem": "synthetic", "projeto_id": "prj-4b2a178577", "email": "fábio.colaborador6@exemplo.local", "papel": "operador"}, {"id": 7, "codigo": "COL-8257", "nome": "Gisele Colaborador", "status": "pendente", "valor": 412.57, "descricao": "Registro sintético de colaborador #7 (fábrica)", "origem": "synthetic", "projeto_id": "prj-4b2a178577", "email": "gisele.colaborador7@exemplo.local", "papel": "operador"}, {"id": 8, "codigo": "COL-4897", "nome": "Hugo Colaborador", "status": "pendente", "valor": 388.97, "descricao": "Registro sintético de colaborador #8 (fábrica)", "origem": "synthetic", "projeto_id": "prj-4b2a178577", "email": "hugo.colaborador8@exemplo.local", "papel": "operador"}], "solicitacao": [{"id": 1, "codigo": "SOL-8419", "nome": "Ana Solicitacao", "status": "cancelado", "valor": 344.19, "descricao": "Registro sintético de solicitacao #1 (fábrica)", "origem": "synthetic", "projeto_id": "prj-4b2a178577", "referencia": "REF-83419", "prioridade": "baixa"}, {"id": 2, "codigo": "SOL-4037", "nome": "Bruno Solicitacao", "status": "pendente", "valor": 10.37, "descricao": "Registro sintético de solicitacao #2 (fábrica)", "origem": "synthetic", "projeto_id": "prj-4b2a178577", "referencia": "REF-50037", "prioridade": "media"}, {"id": 3, "codigo": "SOL-4130", "nome": "Carla Solicitacao", "status": "concluido", "valor": 431.3, "descricao": "Registro sintético de solicitacao #3 (fábrica)", "origem": "synthetic", "projeto_id": "prj-4b2a178577", "referencia": "REF-42130", "prioridade": "media"}, {"id": 4, "codigo": "SOL-2665", "nome": "Diego Solicitacao", "status": "pendente", "valor": 156.65, "descricao": "Registro sintético de solicitacao #4 (fábrica)", "origem": "synthetic", "projeto_id": "prj-4b2a178577", "referencia": "REF-14665", "prioridade": "baixa"}, {"id": 5, "codigo": "SOL-3312", "nome": "Elena Solicitacao", "status": "ativo", "valor": 313.12, "descricao": "Registro sintético de solicitacao #5 (fábrica)", "origem": "synthetic", "projeto_id": "prj-4b2a178577", "referencia": "REF-80312", "prioridade": "alta"}, {"id": 6, "codigo": "SOL-9985", "nome": "Fábio Solicitacao", "status": "pendente", "valor": 289.85, "descricao": "Registro sintético de solicitacao #6 (fábrica)", "origem": "synthetic", "projeto_id": "prj-4b2a178577", "referencia": "REF-77985", "prioridade": "baixa"}, {"id": 7, "codigo": "SOL-6657", "nome": "Gisele Solicitacao", "status": "pendente", "valor": 486.57, "descricao": "Registro sintético de solicitacao #7 (fábrica)", "origem": "synthetic", "projeto_id": "prj-4b2a178577", "referencia": "REF-47657", "prioridade": "alta"}, {"id": 8, "codigo": "SOL-4316", "nome": "Hugo Solicitacao", "status": "ativo", "valor": 53.16, "descricao": "Registro sintético de solicitacao #8 (fábrica)", "origem": "synthetic", "projeto_id": "prj-4b2a178577", "referencia": "REF-54316", "prioridade": "media"}], "aprovacao": [{"id": 1, "codigo": "APR-9088", "nome": "Ana Aprovacao", "status": "ativo", "valor": 410.88, "descricao": "Registro sintético de aprovacao #1 (fábrica)", "origem": "synthetic", "projeto_id": "prj-4b2a178577"}, {"id": 2, "codigo": "APR-2545", "nome": "Bruno Aprovacao", "status": "pendente", "valor": 165.45, "descricao": "Registro sintético de aprovacao #2 (fábrica)", "origem": "synthetic", "projeto_id": "prj-4b2a178577"}, {"id": 3, "codigo": "APR-9576", "nome": "Carla Aprovacao", "status": "ativo", "valor": 365.76, "descricao": "Registro sintético de aprovacao #3 (fábrica)", "origem": "synthetic", "projeto_id": "prj-4b2a178577"}, {"id": 4, "codigo": "APR-7249", "nome": "Diego Aprovacao", "status": "pendente", "valor": 312.49, "descricao": "Registro sintético de aprovacao #4 (fábrica)", "origem": "synthetic", "projeto_id": "prj-4b2a178577"}, {"id": 5, "codigo": "APR-5471", "nome": "Elena Aprovacao", "status": "cancelado", "valor": 444.71, "descricao": "Registro sintético de aprovacao #5 (fábrica)", "origem": "synthetic", "projeto_id": "prj-4b2a178577"}, {"id": 6, "codigo": "APR-3336", "nome": "Fábio Aprovacao", "status": "ativo", "valor": 303.36, "descricao": "Registro sintético de aprovacao #6 (fábrica)", "origem": "synthetic", "projeto_id": "prj-4b2a178577"}, {"id": 7, "codigo": "APR-2514", "nome": "Gisele Aprovacao", "status": "concluido", "valor": 345.14, "descricao": "Registro sintético de aprovacao #7 (fábrica)", "origem": "synthetic", "projeto_id": "prj-4b2a178577"}, {"id": 8, "codigo": "APR-8077", "nome": "Hugo Aprovacao", "status": "pendente", "valor": 110.77, "descricao": "Registro sintético de aprovacao #8 (fábrica)", "origem": "synthetic", "projeto_id": "prj-4b2a178577"}], "anexo": [{"id": 1, "codigo": "ANE-4277", "nome": "Ana Anexo", "status": "pendente", "valor": 302.77, "descricao": "Registro sintético de anexo #1 (fábrica)", "origem": "synthetic", "projeto_id": "prj-4b2a178577"}, {"id": 2, "codigo": "ANE-7931", "nome": "Bruno Anexo", "status": "cancelado", "valor": 289.31, "descricao": "Registro sintético de anexo #2 (fábrica)", "origem": "synthetic", "projeto_id": "prj-4b2a178577"}, {"id": 3, "codigo": "ANE-3400", "nome": "Carla Anexo", "status": "ativo", "valor": 224.0, "descricao": "Registro sintético de anexo #3 (fábrica)", "origem": "synthetic", "projeto_id": "prj-4b2a178577"}, {"id": 4, "codigo": "ANE-9409", "nome": "Diego Anexo", "status": "pendente", "valor": 84.09, "descricao": "Registro sintético de anexo #4 (fábrica)", "origem": "synthetic", "projeto_id": "prj-4b2a178577"}, {"id": 5, "codigo": "ANE-3431", "nome": "Elena Anexo", "status": "cancelado", "valor": 54.31, "descricao": "Registro sintético de anexo #5 (fábrica)", "origem": "synthetic", "projeto_id": "prj-4b2a178577"}, {"id": 6, "codigo": "ANE-9119", "nome": "Fábio Anexo", "status": "cancelado", "valor": 101.19, "descricao": "Registro sintético de anexo #6 (fábrica)", "origem": "synthetic", "projeto_id": "prj-4b2a178577"}, {"id": 7, "codigo": "ANE-6686", "nome": "Gisele Anexo", "status": "concluido", "valor": 56.86, "descricao": "Registro sintético de anexo #7 (fábrica)", "origem": "synthetic", "projeto_id": "prj-4b2a178577"}, {"id": 8, "codigo": "ANE-6456", "nome": "Hugo Anexo", "status": "ativo", "valor": 344.56, "descricao": "Registro sintético de anexo #8 (fábrica)", "origem": "synthetic", "projeto_id": "prj-4b2a178577"}]}''')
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
