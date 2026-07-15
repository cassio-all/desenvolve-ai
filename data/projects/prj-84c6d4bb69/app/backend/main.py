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

_SEED_EMBEDDED = json.loads(r'''{"colaborador": [{"id": 1, "codigo": "COL-9473", "nome": "Ana Colaborador", "status": "pendente", "valor": 464.73, "descricao": "Registro sintético de colaborador #1 (fábrica)", "origem": "synthetic", "projeto_id": "prj-84c6d4bb69", "email": "ana.colaborador1@exemplo.local", "papel": "operador"}, {"id": 2, "codigo": "COL-3426", "nome": "Bruno Colaborador", "status": "concluido", "valor": 144.26, "descricao": "Registro sintético de colaborador #2 (fábrica)", "origem": "synthetic", "projeto_id": "prj-84c6d4bb69", "email": "bruno.colaborador2@exemplo.local", "papel": "gestor"}, {"id": 3, "codigo": "COL-8606", "nome": "Carla Colaborador", "status": "concluido", "valor": 206.06, "descricao": "Registro sintético de colaborador #3 (fábrica)", "origem": "synthetic", "projeto_id": "prj-84c6d4bb69", "email": "carla.colaborador3@exemplo.local", "papel": "gestor"}, {"id": 4, "codigo": "COL-8460", "nome": "Diego Colaborador", "status": "ativo", "valor": 174.6, "descricao": "Registro sintético de colaborador #4 (fábrica)", "origem": "synthetic", "projeto_id": "prj-84c6d4bb69", "email": "diego.colaborador4@exemplo.local", "papel": "admin"}, {"id": 5, "codigo": "COL-6323", "nome": "Elena Colaborador", "status": "cancelado", "valor": 293.23, "descricao": "Registro sintético de colaborador #5 (fábrica)", "origem": "synthetic", "projeto_id": "prj-84c6d4bb69", "email": "elena.colaborador5@exemplo.local", "papel": "usuario"}, {"id": 6, "codigo": "COL-7739", "nome": "Fábio Colaborador", "status": "cancelado", "valor": 217.39, "descricao": "Registro sintético de colaborador #6 (fábrica)", "origem": "synthetic", "projeto_id": "prj-84c6d4bb69", "email": "fábio.colaborador6@exemplo.local", "papel": "usuario"}, {"id": 7, "codigo": "COL-1706", "nome": "Gisele Colaborador", "status": "concluido", "valor": 227.06, "descricao": "Registro sintético de colaborador #7 (fábrica)", "origem": "synthetic", "projeto_id": "prj-84c6d4bb69", "email": "gisele.colaborador7@exemplo.local", "papel": "gestor"}, {"id": 8, "codigo": "COL-6046", "nome": "Hugo Colaborador", "status": "concluido", "valor": 50.46, "descricao": "Registro sintético de colaborador #8 (fábrica)", "origem": "synthetic", "projeto_id": "prj-84c6d4bb69", "email": "hugo.colaborador8@exemplo.local", "papel": "gestor"}], "solicitacao": [{"id": 1, "codigo": "SOL-5920", "nome": "Ana Solicitacao", "status": "ativo", "valor": 239.2, "descricao": "Registro sintético de solicitacao #1 (fábrica)", "origem": "synthetic", "projeto_id": "prj-84c6d4bb69", "referencia": "REF-22920", "prioridade": "baixa"}, {"id": 2, "codigo": "SOL-5551", "nome": "Bruno Solicitacao", "status": "cancelado", "valor": 425.51, "descricao": "Registro sintético de solicitacao #2 (fábrica)", "origem": "synthetic", "projeto_id": "prj-84c6d4bb69", "referencia": "REF-91551", "prioridade": "baixa"}, {"id": 3, "codigo": "SOL-2049", "nome": "Carla Solicitacao", "status": "pendente", "valor": 110.49, "descricao": "Registro sintético de solicitacao #3 (fábrica)", "origem": "synthetic", "projeto_id": "prj-84c6d4bb69", "referencia": "REF-60049", "prioridade": "alta"}, {"id": 4, "codigo": "SOL-1853", "nome": "Diego Solicitacao", "status": "pendente", "valor": 188.53, "descricao": "Registro sintético de solicitacao #4 (fábrica)", "origem": "synthetic", "projeto_id": "prj-84c6d4bb69", "referencia": "REF-17853", "prioridade": "media"}, {"id": 5, "codigo": "SOL-5211", "nome": "Elena Solicitacao", "status": "cancelado", "valor": 462.11, "descricao": "Registro sintético de solicitacao #5 (fábrica)", "origem": "synthetic", "projeto_id": "prj-84c6d4bb69", "referencia": "REF-45211", "prioridade": "alta"}, {"id": 6, "codigo": "SOL-3678", "nome": "Fábio Solicitacao", "status": "concluido", "valor": 276.78, "descricao": "Registro sintético de solicitacao #6 (fábrica)", "origem": "synthetic", "projeto_id": "prj-84c6d4bb69", "referencia": "REF-76678", "prioridade": "alta"}, {"id": 7, "codigo": "SOL-9016", "nome": "Gisele Solicitacao", "status": "ativo", "valor": 170.16, "descricao": "Registro sintético de solicitacao #7 (fábrica)", "origem": "synthetic", "projeto_id": "prj-84c6d4bb69", "referencia": "REF-16016", "prioridade": "baixa"}, {"id": 8, "codigo": "SOL-4702", "nome": "Hugo Solicitacao", "status": "concluido", "valor": 207.02, "descricao": "Registro sintético de solicitacao #8 (fábrica)", "origem": "synthetic", "projeto_id": "prj-84c6d4bb69", "referencia": "REF-69702", "prioridade": "baixa"}], "aprovacao": [{"id": 1, "codigo": "APR-3937", "nome": "Ana Aprovacao", "status": "pendente", "valor": 469.37, "descricao": "Registro sintético de aprovacao #1 (fábrica)", "origem": "synthetic", "projeto_id": "prj-84c6d4bb69"}, {"id": 2, "codigo": "APR-2297", "nome": "Bruno Aprovacao", "status": "pendente", "valor": 492.97, "descricao": "Registro sintético de aprovacao #2 (fábrica)", "origem": "synthetic", "projeto_id": "prj-84c6d4bb69"}, {"id": 3, "codigo": "APR-2125", "nome": "Carla Aprovacao", "status": "pendente", "valor": 71.25, "descricao": "Registro sintético de aprovacao #3 (fábrica)", "origem": "synthetic", "projeto_id": "prj-84c6d4bb69"}, {"id": 4, "codigo": "APR-1136", "nome": "Diego Aprovacao", "status": "ativo", "valor": 461.36, "descricao": "Registro sintético de aprovacao #4 (fábrica)", "origem": "synthetic", "projeto_id": "prj-84c6d4bb69"}, {"id": 5, "codigo": "APR-8438", "nome": "Elena Aprovacao", "status": "concluido", "valor": 84.38, "descricao": "Registro sintético de aprovacao #5 (fábrica)", "origem": "synthetic", "projeto_id": "prj-84c6d4bb69"}, {"id": 6, "codigo": "APR-2609", "nome": "Fábio Aprovacao", "status": "pendente", "valor": 376.09, "descricao": "Registro sintético de aprovacao #6 (fábrica)", "origem": "synthetic", "projeto_id": "prj-84c6d4bb69"}, {"id": 7, "codigo": "APR-8439", "nome": "Gisele Aprovacao", "status": "cancelado", "valor": 374.39, "descricao": "Registro sintético de aprovacao #7 (fábrica)", "origem": "synthetic", "projeto_id": "prj-84c6d4bb69"}, {"id": 8, "codigo": "APR-4480", "nome": "Hugo Aprovacao", "status": "ativo", "valor": 74.8, "descricao": "Registro sintético de aprovacao #8 (fábrica)", "origem": "synthetic", "projeto_id": "prj-84c6d4bb69"}], "anexo": [{"id": 1, "codigo": "ANE-6012", "nome": "Ana Anexo", "status": "ativo", "valor": 40.12, "descricao": "Registro sintético de anexo #1 (fábrica)", "origem": "synthetic", "projeto_id": "prj-84c6d4bb69"}, {"id": 2, "codigo": "ANE-9483", "nome": "Bruno Anexo", "status": "cancelado", "valor": 44.83, "descricao": "Registro sintético de anexo #2 (fábrica)", "origem": "synthetic", "projeto_id": "prj-84c6d4bb69"}, {"id": 3, "codigo": "ANE-2033", "nome": "Carla Anexo", "status": "pendente", "valor": 260.33, "descricao": "Registro sintético de anexo #3 (fábrica)", "origem": "synthetic", "projeto_id": "prj-84c6d4bb69"}, {"id": 4, "codigo": "ANE-6900", "nome": "Diego Anexo", "status": "ativo", "valor": 129.0, "descricao": "Registro sintético de anexo #4 (fábrica)", "origem": "synthetic", "projeto_id": "prj-84c6d4bb69"}, {"id": 5, "codigo": "ANE-9322", "nome": "Elena Anexo", "status": "concluido", "valor": 243.22, "descricao": "Registro sintético de anexo #5 (fábrica)", "origem": "synthetic", "projeto_id": "prj-84c6d4bb69"}, {"id": 6, "codigo": "ANE-5669", "nome": "Fábio Anexo", "status": "pendente", "valor": 326.69, "descricao": "Registro sintético de anexo #6 (fábrica)", "origem": "synthetic", "projeto_id": "prj-84c6d4bb69"}, {"id": 7, "codigo": "ANE-9764", "nome": "Gisele Anexo", "status": "ativo", "valor": 137.64, "descricao": "Registro sintético de anexo #7 (fábrica)", "origem": "synthetic", "projeto_id": "prj-84c6d4bb69"}, {"id": 8, "codigo": "ANE-8132", "nome": "Hugo Anexo", "status": "ativo", "valor": 241.32, "descricao": "Registro sintético de anexo #8 (fábrica)", "origem": "synthetic", "projeto_id": "prj-84c6d4bb69"}]}''')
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
