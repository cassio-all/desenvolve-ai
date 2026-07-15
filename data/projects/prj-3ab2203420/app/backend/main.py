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

_SEED_EMBEDDED = json.loads(r'''{"colaborador": [{"id": 1, "codigo": "COL-1251", "nome": "Ana Colaborador", "status": "cancelado", "valor": 302.51, "descricao": "Registro sintético de colaborador #1 (fábrica)", "origem": "synthetic", "projeto_id": "prj-3ab2203420", "email": "ana.colaborador1@exemplo.local", "papel": "usuario"}, {"id": 2, "codigo": "COL-5647", "nome": "Bruno Colaborador", "status": "cancelado", "valor": 496.47, "descricao": "Registro sintético de colaborador #2 (fábrica)", "origem": "synthetic", "projeto_id": "prj-3ab2203420", "email": "bruno.colaborador2@exemplo.local", "papel": "usuario"}, {"id": 3, "codigo": "COL-1315", "nome": "Carla Colaborador", "status": "cancelado", "valor": 143.15, "descricao": "Registro sintético de colaborador #3 (fábrica)", "origem": "synthetic", "projeto_id": "prj-3ab2203420", "email": "carla.colaborador3@exemplo.local", "papel": "usuario"}, {"id": 4, "codigo": "COL-5514", "nome": "Diego Colaborador", "status": "concluido", "valor": 345.14, "descricao": "Registro sintético de colaborador #4 (fábrica)", "origem": "synthetic", "projeto_id": "prj-3ab2203420", "email": "diego.colaborador4@exemplo.local", "papel": "gestor"}, {"id": 5, "codigo": "COL-2389", "nome": "Elena Colaborador", "status": "pendente", "valor": 453.89, "descricao": "Registro sintético de colaborador #5 (fábrica)", "origem": "synthetic", "projeto_id": "prj-3ab2203420", "email": "elena.colaborador5@exemplo.local", "papel": "operador"}, {"id": 6, "codigo": "COL-8976", "nome": "Fábio Colaborador", "status": "ativo", "valor": 509.76, "descricao": "Registro sintético de colaborador #6 (fábrica)", "origem": "synthetic", "projeto_id": "prj-3ab2203420", "email": "fábio.colaborador6@exemplo.local", "papel": "admin"}, {"id": 7, "codigo": "COL-9726", "nome": "Gisele Colaborador", "status": "concluido", "valor": 107.26, "descricao": "Registro sintético de colaborador #7 (fábrica)", "origem": "synthetic", "projeto_id": "prj-3ab2203420", "email": "gisele.colaborador7@exemplo.local", "papel": "gestor"}, {"id": 8, "codigo": "COL-4922", "nome": "Hugo Colaborador", "status": "concluido", "valor": 309.22, "descricao": "Registro sintético de colaborador #8 (fábrica)", "origem": "synthetic", "projeto_id": "prj-3ab2203420", "email": "hugo.colaborador8@exemplo.local", "papel": "gestor"}], "solicitacao": [{"id": 1, "codigo": "SOL-6494", "nome": "Ana Solicitacao", "status": "concluido", "valor": 394.94, "descricao": "Registro sintético de solicitacao #1 (fábrica)", "origem": "synthetic", "projeto_id": "prj-3ab2203420", "referencia": "REF-38494", "prioridade": "media"}, {"id": 2, "codigo": "SOL-1121", "nome": "Bruno Solicitacao", "status": "pendente", "valor": 381.21, "descricao": "Registro sintético de solicitacao #2 (fábrica)", "origem": "synthetic", "projeto_id": "prj-3ab2203420", "referencia": "REF-37121", "prioridade": "media"}, {"id": 3, "codigo": "SOL-3227", "nome": "Carla Solicitacao", "status": "cancelado", "valor": 102.27, "descricao": "Registro sintético de solicitacao #3 (fábrica)", "origem": "synthetic", "projeto_id": "prj-3ab2203420", "referencia": "REF-09227", "prioridade": "media"}, {"id": 4, "codigo": "SOL-2613", "nome": "Diego Solicitacao", "status": "pendente", "valor": 416.13, "descricao": "Registro sintético de solicitacao #4 (fábrica)", "origem": "synthetic", "projeto_id": "prj-3ab2203420", "referencia": "REF-40613", "prioridade": "alta"}, {"id": 5, "codigo": "SOL-6037", "nome": "Elena Solicitacao", "status": "pendente", "valor": 160.37, "descricao": "Registro sintético de solicitacao #5 (fábrica)", "origem": "synthetic", "projeto_id": "prj-3ab2203420", "referencia": "REF-65037", "prioridade": "baixa"}, {"id": 6, "codigo": "SOL-1553", "nome": "Fábio Solicitacao", "status": "pendente", "valor": 245.53, "descricao": "Registro sintético de solicitacao #6 (fábrica)", "origem": "synthetic", "projeto_id": "prj-3ab2203420", "referencia": "REF-73553", "prioridade": "media"}, {"id": 7, "codigo": "SOL-3376", "nome": "Gisele Solicitacao", "status": "ativo", "valor": 463.76, "descricao": "Registro sintético de solicitacao #7 (fábrica)", "origem": "synthetic", "projeto_id": "prj-3ab2203420", "referencia": "REF-95376", "prioridade": "baixa"}, {"id": 8, "codigo": "SOL-5680", "nome": "Hugo Solicitacao", "status": "ativo", "valor": 136.8, "descricao": "Registro sintético de solicitacao #8 (fábrica)", "origem": "synthetic", "projeto_id": "prj-3ab2203420", "referencia": "REF-12680", "prioridade": "baixa"}], "aprovacao": [{"id": 1, "codigo": "APR-7172", "nome": "Ana Aprovacao", "status": "ativo", "valor": 331.72, "descricao": "Registro sintético de aprovacao #1 (fábrica)", "origem": "synthetic", "projeto_id": "prj-3ab2203420"}, {"id": 2, "codigo": "APR-4137", "nome": "Bruno Aprovacao", "status": "pendente", "valor": 471.37, "descricao": "Registro sintético de aprovacao #2 (fábrica)", "origem": "synthetic", "projeto_id": "prj-3ab2203420"}, {"id": 3, "codigo": "APR-6730", "nome": "Carla Aprovacao", "status": "concluido", "valor": 137.3, "descricao": "Registro sintético de aprovacao #3 (fábrica)", "origem": "synthetic", "projeto_id": "prj-3ab2203420"}, {"id": 4, "codigo": "APR-6809", "nome": "Diego Aprovacao", "status": "pendente", "valor": 78.09, "descricao": "Registro sintético de aprovacao #4 (fábrica)", "origem": "synthetic", "projeto_id": "prj-3ab2203420"}, {"id": 5, "codigo": "APR-2141", "nome": "Elena Aprovacao", "status": "pendente", "valor": 371.41, "descricao": "Registro sintético de aprovacao #5 (fábrica)", "origem": "synthetic", "projeto_id": "prj-3ab2203420"}, {"id": 6, "codigo": "APR-5968", "nome": "Fábio Aprovacao", "status": "ativo", "valor": 139.68, "descricao": "Registro sintético de aprovacao #6 (fábrica)", "origem": "synthetic", "projeto_id": "prj-3ab2203420"}, {"id": 7, "codigo": "APR-5683", "nome": "Gisele Aprovacao", "status": "cancelado", "valor": 436.83, "descricao": "Registro sintético de aprovacao #7 (fábrica)", "origem": "synthetic", "projeto_id": "prj-3ab2203420"}, {"id": 8, "codigo": "APR-4880", "nome": "Hugo Aprovacao", "status": "ativo", "valor": 248.8, "descricao": "Registro sintético de aprovacao #8 (fábrica)", "origem": "synthetic", "projeto_id": "prj-3ab2203420"}], "anexo": [{"id": 1, "codigo": "ANE-9376", "nome": "Ana Anexo", "status": "ativo", "valor": 103.76, "descricao": "Registro sintético de anexo #1 (fábrica)", "origem": "synthetic", "projeto_id": "prj-3ab2203420"}, {"id": 2, "codigo": "ANE-8828", "nome": "Bruno Anexo", "status": "ativo", "valor": 368.28, "descricao": "Registro sintético de anexo #2 (fábrica)", "origem": "synthetic", "projeto_id": "prj-3ab2203420"}, {"id": 3, "codigo": "ANE-4800", "nome": "Carla Anexo", "status": "ativo", "valor": 208.0, "descricao": "Registro sintético de anexo #3 (fábrica)", "origem": "synthetic", "projeto_id": "prj-3ab2203420"}, {"id": 4, "codigo": "ANE-4847", "nome": "Diego Anexo", "status": "cancelado", "valor": 288.47, "descricao": "Registro sintético de anexo #4 (fábrica)", "origem": "synthetic", "projeto_id": "prj-3ab2203420"}, {"id": 5, "codigo": "ANE-3810", "nome": "Elena Anexo", "status": "concluido", "valor": 388.1, "descricao": "Registro sintético de anexo #5 (fábrica)", "origem": "synthetic", "projeto_id": "prj-3ab2203420"}, {"id": 6, "codigo": "ANE-7754", "nome": "Fábio Anexo", "status": "concluido", "valor": 237.54, "descricao": "Registro sintético de anexo #6 (fábrica)", "origem": "synthetic", "projeto_id": "prj-3ab2203420"}, {"id": 7, "codigo": "ANE-1439", "nome": "Gisele Anexo", "status": "cancelado", "valor": 414.39, "descricao": "Registro sintético de anexo #7 (fábrica)", "origem": "synthetic", "projeto_id": "prj-3ab2203420"}, {"id": 8, "codigo": "ANE-1385", "nome": "Hugo Anexo", "status": "pendente", "valor": 173.85, "descricao": "Registro sintético de anexo #8 (fábrica)", "origem": "synthetic", "projeto_id": "prj-3ab2203420"}]}''')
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
