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

_SEED_EMBEDDED = json.loads(r'''{"colaborador": [{"id": 1, "codigo": "COL-8310", "nome": "Ana Colaborador", "status": "concluido", "valor": 363.1, "descricao": "Registro sintético de colaborador #1 (fábrica)", "origem": "synthetic", "projeto_id": "prj-eae71a6405", "email": "ana.colaborador1@exemplo.local", "papel": "gestor"}, {"id": 2, "codigo": "COL-5069", "nome": "Bruno Colaborador", "status": "pendente", "valor": 440.69, "descricao": "Registro sintético de colaborador #2 (fábrica)", "origem": "synthetic", "projeto_id": "prj-eae71a6405", "email": "bruno.colaborador2@exemplo.local", "papel": "operador"}, {"id": 3, "codigo": "COL-4894", "nome": "Carla Colaborador", "status": "concluido", "valor": 108.94, "descricao": "Registro sintético de colaborador #3 (fábrica)", "origem": "synthetic", "projeto_id": "prj-eae71a6405", "email": "carla.colaborador3@exemplo.local", "papel": "gestor"}, {"id": 4, "codigo": "COL-4734", "nome": "Diego Colaborador", "status": "concluido", "valor": 267.34, "descricao": "Registro sintético de colaborador #4 (fábrica)", "origem": "synthetic", "projeto_id": "prj-eae71a6405", "email": "diego.colaborador4@exemplo.local", "papel": "gestor"}, {"id": 5, "codigo": "COL-3484", "nome": "Elena Colaborador", "status": "ativo", "valor": 34.84, "descricao": "Registro sintético de colaborador #5 (fábrica)", "origem": "synthetic", "projeto_id": "prj-eae71a6405", "email": "elena.colaborador5@exemplo.local", "papel": "admin"}, {"id": 6, "codigo": "COL-7992", "nome": "Fábio Colaborador", "status": "ativo", "valor": 439.92, "descricao": "Registro sintético de colaborador #6 (fábrica)", "origem": "synthetic", "projeto_id": "prj-eae71a6405", "email": "fábio.colaborador6@exemplo.local", "papel": "admin"}, {"id": 7, "codigo": "COL-1840", "nome": "Gisele Colaborador", "status": "ativo", "valor": 68.4, "descricao": "Registro sintético de colaborador #7 (fábrica)", "origem": "synthetic", "projeto_id": "prj-eae71a6405", "email": "gisele.colaborador7@exemplo.local", "papel": "admin"}, {"id": 8, "codigo": "COL-6095", "nome": "Hugo Colaborador", "status": "cancelado", "valor": 390.95, "descricao": "Registro sintético de colaborador #8 (fábrica)", "origem": "synthetic", "projeto_id": "prj-eae71a6405", "email": "hugo.colaborador8@exemplo.local", "papel": "usuario"}], "solicitacao": [{"id": 1, "codigo": "SOL-5583", "nome": "Ana Solicitacao", "status": "cancelado", "valor": 75.83, "descricao": "Registro sintético de solicitacao #1 (fábrica)", "origem": "synthetic", "projeto_id": "prj-eae71a6405", "referencia": "REF-06583", "prioridade": "alta"}, {"id": 2, "codigo": "SOL-7610", "nome": "Bruno Solicitacao", "status": "concluido", "valor": 326.1, "descricao": "Registro sintético de solicitacao #2 (fábrica)", "origem": "synthetic", "projeto_id": "prj-eae71a6405", "referencia": "REF-81610", "prioridade": "media"}, {"id": 3, "codigo": "SOL-9736", "nome": "Carla Solicitacao", "status": "ativo", "valor": 427.36, "descricao": "Registro sintético de solicitacao #3 (fábrica)", "origem": "synthetic", "projeto_id": "prj-eae71a6405", "referencia": "REF-41736", "prioridade": "baixa"}, {"id": 4, "codigo": "SOL-2953", "nome": "Diego Solicitacao", "status": "pendente", "valor": 109.53, "descricao": "Registro sintético de solicitacao #4 (fábrica)", "origem": "synthetic", "projeto_id": "prj-eae71a6405", "referencia": "REF-59953", "prioridade": "baixa"}, {"id": 5, "codigo": "SOL-4476", "nome": "Elena Solicitacao", "status": "ativo", "valor": 24.76, "descricao": "Registro sintético de solicitacao #5 (fábrica)", "origem": "synthetic", "projeto_id": "prj-eae71a6405", "referencia": "REF-51476", "prioridade": "alta"}, {"id": 6, "codigo": "SOL-3299", "nome": "Fábio Solicitacao", "status": "cancelado", "valor": 112.99, "descricao": "Registro sintético de solicitacao #6 (fábrica)", "origem": "synthetic", "projeto_id": "prj-eae71a6405", "referencia": "REF-10299", "prioridade": "media"}, {"id": 7, "codigo": "SOL-1919", "nome": "Gisele Solicitacao", "status": "cancelado", "valor": 409.19, "descricao": "Registro sintético de solicitacao #7 (fábrica)", "origem": "synthetic", "projeto_id": "prj-eae71a6405", "referencia": "REF-39919", "prioridade": "media"}, {"id": 8, "codigo": "SOL-4068", "nome": "Hugo Solicitacao", "status": "ativo", "valor": 210.68, "descricao": "Registro sintético de solicitacao #8 (fábrica)", "origem": "synthetic", "projeto_id": "prj-eae71a6405", "referencia": "REF-70068", "prioridade": "alta"}], "aprovacao": [{"id": 1, "codigo": "APR-4569", "nome": "Ana Aprovacao", "status": "pendente", "valor": 355.69, "descricao": "Registro sintético de aprovacao #1 (fábrica)", "origem": "synthetic", "projeto_id": "prj-eae71a6405"}, {"id": 2, "codigo": "APR-7650", "nome": "Bruno Aprovacao", "status": "concluido", "valor": 406.5, "descricao": "Registro sintético de aprovacao #2 (fábrica)", "origem": "synthetic", "projeto_id": "prj-eae71a6405"}, {"id": 3, "codigo": "APR-9559", "nome": "Carla Aprovacao", "status": "cancelado", "valor": 505.59, "descricao": "Registro sintético de aprovacao #3 (fábrica)", "origem": "synthetic", "projeto_id": "prj-eae71a6405"}, {"id": 4, "codigo": "APR-2201", "nome": "Diego Aprovacao", "status": "pendente", "valor": 132.01, "descricao": "Registro sintético de aprovacao #4 (fábrica)", "origem": "synthetic", "projeto_id": "prj-eae71a6405"}, {"id": 5, "codigo": "APR-4056", "nome": "Elena Aprovacao", "status": "ativo", "valor": 300.56, "descricao": "Registro sintético de aprovacao #5 (fábrica)", "origem": "synthetic", "projeto_id": "prj-eae71a6405"}, {"id": 6, "codigo": "APR-5047", "nome": "Fábio Aprovacao", "status": "cancelado", "valor": 360.47, "descricao": "Registro sintético de aprovacao #6 (fábrica)", "origem": "synthetic", "projeto_id": "prj-eae71a6405"}, {"id": 7, "codigo": "APR-7032", "nome": "Gisele Aprovacao", "status": "ativo", "valor": 450.32, "descricao": "Registro sintético de aprovacao #7 (fábrica)", "origem": "synthetic", "projeto_id": "prj-eae71a6405"}, {"id": 8, "codigo": "APR-7677", "nome": "Hugo Aprovacao", "status": "pendente", "valor": 446.77, "descricao": "Registro sintético de aprovacao #8 (fábrica)", "origem": "synthetic", "projeto_id": "prj-eae71a6405"}], "anexo": [{"id": 1, "codigo": "ANE-2071", "nome": "Ana Anexo", "status": "cancelado", "valor": 50.71, "descricao": "Registro sintético de anexo #1 (fábrica)", "origem": "synthetic", "projeto_id": "prj-eae71a6405"}, {"id": 2, "codigo": "ANE-4383", "nome": "Bruno Anexo", "status": "cancelado", "valor": 303.83, "descricao": "Registro sintético de anexo #2 (fábrica)", "origem": "synthetic", "projeto_id": "prj-eae71a6405"}, {"id": 3, "codigo": "ANE-1067", "nome": "Carla Anexo", "status": "cancelado", "valor": 240.67, "descricao": "Registro sintético de anexo #3 (fábrica)", "origem": "synthetic", "projeto_id": "prj-eae71a6405"}, {"id": 4, "codigo": "ANE-9375", "nome": "Diego Anexo", "status": "cancelado", "valor": 283.75, "descricao": "Registro sintético de anexo #4 (fábrica)", "origem": "synthetic", "projeto_id": "prj-eae71a6405"}, {"id": 5, "codigo": "ANE-7149", "nome": "Elena Anexo", "status": "pendente", "valor": 451.49, "descricao": "Registro sintético de anexo #5 (fábrica)", "origem": "synthetic", "projeto_id": "prj-eae71a6405"}, {"id": 6, "codigo": "ANE-8981", "nome": "Fábio Anexo", "status": "pendente", "valor": 259.81, "descricao": "Registro sintético de anexo #6 (fábrica)", "origem": "synthetic", "projeto_id": "prj-eae71a6405"}, {"id": 7, "codigo": "ANE-4875", "nome": "Gisele Anexo", "status": "cancelado", "valor": 28.75, "descricao": "Registro sintético de anexo #7 (fábrica)", "origem": "synthetic", "projeto_id": "prj-eae71a6405"}, {"id": 8, "codigo": "ANE-3792", "nome": "Hugo Anexo", "status": "ativo", "valor": 207.92, "descricao": "Registro sintético de anexo #8 (fábrica)", "origem": "synthetic", "projeto_id": "prj-eae71a6405"}]}''')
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
