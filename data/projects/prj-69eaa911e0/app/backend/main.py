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

_SEED_EMBEDDED = json.loads(r'''{"colaborador": [{"id": 1, "codigo": "COL-7367", "nome": "Ana Colaborador", "status": "cancelado", "valor": 13.67, "descricao": "Registro sintético de colaborador #1 (fábrica)", "origem": "synthetic", "projeto_id": "prj-69eaa911e0", "email": "ana.colaborador1@exemplo.local", "papel": "usuario"}, {"id": 2, "codigo": "COL-4582", "nome": "Bruno Colaborador", "status": "concluido", "valor": 415.82, "descricao": "Registro sintético de colaborador #2 (fábrica)", "origem": "synthetic", "projeto_id": "prj-69eaa911e0", "email": "bruno.colaborador2@exemplo.local", "papel": "gestor"}, {"id": 3, "codigo": "COL-1623", "nome": "Carla Colaborador", "status": "cancelado", "valor": 506.23, "descricao": "Registro sintético de colaborador #3 (fábrica)", "origem": "synthetic", "projeto_id": "prj-69eaa911e0", "email": "carla.colaborador3@exemplo.local", "papel": "usuario"}, {"id": 4, "codigo": "COL-2457", "nome": "Diego Colaborador", "status": "pendente", "valor": 434.57, "descricao": "Registro sintético de colaborador #4 (fábrica)", "origem": "synthetic", "projeto_id": "prj-69eaa911e0", "email": "diego.colaborador4@exemplo.local", "papel": "operador"}, {"id": 5, "codigo": "COL-7771", "nome": "Elena Colaborador", "status": "cancelado", "valor": 27.71, "descricao": "Registro sintético de colaborador #5 (fábrica)", "origem": "synthetic", "projeto_id": "prj-69eaa911e0", "email": "elena.colaborador5@exemplo.local", "papel": "usuario"}, {"id": 6, "codigo": "COL-5638", "nome": "Fábio Colaborador", "status": "concluido", "valor": 476.38, "descricao": "Registro sintético de colaborador #6 (fábrica)", "origem": "synthetic", "projeto_id": "prj-69eaa911e0", "email": "fábio.colaborador6@exemplo.local", "papel": "gestor"}, {"id": 7, "codigo": "COL-6905", "nome": "Gisele Colaborador", "status": "pendente", "valor": 489.05, "descricao": "Registro sintético de colaborador #7 (fábrica)", "origem": "synthetic", "projeto_id": "prj-69eaa911e0", "email": "gisele.colaborador7@exemplo.local", "papel": "operador"}, {"id": 8, "codigo": "COL-5708", "nome": "Hugo Colaborador", "status": "ativo", "valor": 177.08, "descricao": "Registro sintético de colaborador #8 (fábrica)", "origem": "synthetic", "projeto_id": "prj-69eaa911e0", "email": "hugo.colaborador8@exemplo.local", "papel": "admin"}], "solicitacao": [{"id": 1, "codigo": "SOL-1982", "nome": "Ana Solicitacao", "status": "concluido", "valor": 359.82, "descricao": "Registro sintético de solicitacao #1 (fábrica)", "origem": "synthetic", "projeto_id": "prj-69eaa911e0", "referencia": "REF-84982", "prioridade": "media"}, {"id": 2, "codigo": "SOL-7544", "nome": "Bruno Solicitacao", "status": "ativo", "valor": 95.44, "descricao": "Registro sintético de solicitacao #2 (fábrica)", "origem": "synthetic", "projeto_id": "prj-69eaa911e0", "referencia": "REF-08544", "prioridade": "media"}, {"id": 3, "codigo": "SOL-3801", "nome": "Carla Solicitacao", "status": "pendente", "valor": 478.01, "descricao": "Registro sintético de solicitacao #3 (fábrica)", "origem": "synthetic", "projeto_id": "prj-69eaa911e0", "referencia": "REF-96801", "prioridade": "alta"}, {"id": 4, "codigo": "SOL-3412", "nome": "Diego Solicitacao", "status": "ativo", "valor": 164.12, "descricao": "Registro sintético de solicitacao #4 (fábrica)", "origem": "synthetic", "projeto_id": "prj-69eaa911e0", "referencia": "REF-65412", "prioridade": "baixa"}, {"id": 5, "codigo": "SOL-4062", "nome": "Elena Solicitacao", "status": "concluido", "valor": 200.62, "descricao": "Registro sintético de solicitacao #5 (fábrica)", "origem": "synthetic", "projeto_id": "prj-69eaa911e0", "referencia": "REF-19062", "prioridade": "alta"}, {"id": 6, "codigo": "SOL-5771", "nome": "Fábio Solicitacao", "status": "cancelado", "valor": 447.71, "descricao": "Registro sintético de solicitacao #6 (fábrica)", "origem": "synthetic", "projeto_id": "prj-69eaa911e0", "referencia": "REF-93771", "prioridade": "media"}, {"id": 7, "codigo": "SOL-7247", "nome": "Gisele Solicitacao", "status": "cancelado", "valor": 472.47, "descricao": "Registro sintético de solicitacao #7 (fábrica)", "origem": "synthetic", "projeto_id": "prj-69eaa911e0", "referencia": "REF-46247", "prioridade": "media"}, {"id": 8, "codigo": "SOL-8778", "nome": "Hugo Solicitacao", "status": "concluido", "valor": 267.78, "descricao": "Registro sintético de solicitacao #8 (fábrica)", "origem": "synthetic", "projeto_id": "prj-69eaa911e0", "referencia": "REF-75778", "prioridade": "alta"}], "aprovacao": [{"id": 1, "codigo": "APR-9095", "nome": "Ana Aprovacao", "status": "cancelado", "valor": 70.95, "descricao": "Registro sintético de aprovacao #1 (fábrica)", "origem": "synthetic", "projeto_id": "prj-69eaa911e0"}, {"id": 2, "codigo": "APR-8116", "nome": "Bruno Aprovacao", "status": "ativo", "valor": 361.16, "descricao": "Registro sintético de aprovacao #2 (fábrica)", "origem": "synthetic", "projeto_id": "prj-69eaa911e0"}, {"id": 3, "codigo": "APR-9157", "nome": "Carla Aprovacao", "status": "pendente", "valor": 151.57, "descricao": "Registro sintético de aprovacao #3 (fábrica)", "origem": "synthetic", "projeto_id": "prj-69eaa911e0"}, {"id": 4, "codigo": "APR-7385", "nome": "Diego Aprovacao", "status": "pendente", "valor": 233.85, "descricao": "Registro sintético de aprovacao #4 (fábrica)", "origem": "synthetic", "projeto_id": "prj-69eaa911e0"}, {"id": 5, "codigo": "APR-3261", "nome": "Elena Aprovacao", "status": "pendente", "valor": 122.61, "descricao": "Registro sintético de aprovacao #5 (fábrica)", "origem": "synthetic", "projeto_id": "prj-69eaa911e0"}, {"id": 6, "codigo": "APR-2377", "nome": "Fábio Aprovacao", "status": "pendente", "valor": 23.77, "descricao": "Registro sintético de aprovacao #6 (fábrica)", "origem": "synthetic", "projeto_id": "prj-69eaa911e0"}, {"id": 7, "codigo": "APR-6102", "nome": "Gisele Aprovacao", "status": "concluido", "valor": 391.02, "descricao": "Registro sintético de aprovacao #7 (fábrica)", "origem": "synthetic", "projeto_id": "prj-69eaa911e0"}, {"id": 8, "codigo": "APR-6544", "nome": "Hugo Aprovacao", "status": "ativo", "valor": 455.44, "descricao": "Registro sintético de aprovacao #8 (fábrica)", "origem": "synthetic", "projeto_id": "prj-69eaa911e0"}], "anexo": [{"id": 1, "codigo": "ANE-5651", "nome": "Ana Anexo", "status": "cancelado", "valor": 476.51, "descricao": "Registro sintético de anexo #1 (fábrica)", "origem": "synthetic", "projeto_id": "prj-69eaa911e0"}, {"id": 2, "codigo": "ANE-1850", "nome": "Bruno Anexo", "status": "concluido", "valor": 208.5, "descricao": "Registro sintético de anexo #2 (fábrica)", "origem": "synthetic", "projeto_id": "prj-69eaa911e0"}, {"id": 3, "codigo": "ANE-4697", "nome": "Carla Anexo", "status": "pendente", "valor": 166.97, "descricao": "Registro sintético de anexo #3 (fábrica)", "origem": "synthetic", "projeto_id": "prj-69eaa911e0"}, {"id": 4, "codigo": "ANE-7094", "nome": "Diego Anexo", "status": "concluido", "valor": 340.94, "descricao": "Registro sintético de anexo #4 (fábrica)", "origem": "synthetic", "projeto_id": "prj-69eaa911e0"}, {"id": 5, "codigo": "ANE-5708", "nome": "Elena Anexo", "status": "ativo", "valor": 327.08, "descricao": "Registro sintético de anexo #5 (fábrica)", "origem": "synthetic", "projeto_id": "prj-69eaa911e0"}, {"id": 6, "codigo": "ANE-5826", "nome": "Fábio Anexo", "status": "concluido", "valor": 58.26, "descricao": "Registro sintético de anexo #6 (fábrica)", "origem": "synthetic", "projeto_id": "prj-69eaa911e0"}, {"id": 7, "codigo": "ANE-9061", "nome": "Gisele Anexo", "status": "pendente", "valor": 140.61, "descricao": "Registro sintético de anexo #7 (fábrica)", "origem": "synthetic", "projeto_id": "prj-69eaa911e0"}, {"id": 8, "codigo": "ANE-8393", "nome": "Hugo Anexo", "status": "pendente", "valor": 103.93, "descricao": "Registro sintético de anexo #8 (fábrica)", "origem": "synthetic", "projeto_id": "prj-69eaa911e0"}]}''')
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
