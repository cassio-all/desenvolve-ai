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

_SEED_EMBEDDED = json.loads(r'''{"colaborador": [{"id": 1, "codigo": "COL-9373", "nome": "Ana Colaborador", "status": "pendente", "valor": 383.73, "descricao": "Registro sintético de colaborador #1 (fábrica)", "origem": "synthetic", "projeto_id": "prj-e77bd2cdef", "email": "ana.colaborador1@exemplo.local", "papel": "operador"}, {"id": 2, "codigo": "COL-8891", "nome": "Bruno Colaborador", "status": "cancelado", "valor": 218.91, "descricao": "Registro sintético de colaborador #2 (fábrica)", "origem": "synthetic", "projeto_id": "prj-e77bd2cdef", "email": "bruno.colaborador2@exemplo.local", "papel": "usuario"}, {"id": 3, "codigo": "COL-8578", "nome": "Carla Colaborador", "status": "concluido", "valor": 45.78, "descricao": "Registro sintético de colaborador #3 (fábrica)", "origem": "synthetic", "projeto_id": "prj-e77bd2cdef", "email": "carla.colaborador3@exemplo.local", "papel": "gestor"}, {"id": 4, "codigo": "COL-5459", "nome": "Diego Colaborador", "status": "cancelado", "valor": 484.59, "descricao": "Registro sintético de colaborador #4 (fábrica)", "origem": "synthetic", "projeto_id": "prj-e77bd2cdef", "email": "diego.colaborador4@exemplo.local", "papel": "usuario"}, {"id": 5, "codigo": "COL-8775", "nome": "Elena Colaborador", "status": "cancelado", "valor": 147.75, "descricao": "Registro sintético de colaborador #5 (fábrica)", "origem": "synthetic", "projeto_id": "prj-e77bd2cdef", "email": "elena.colaborador5@exemplo.local", "papel": "usuario"}, {"id": 6, "codigo": "COL-7439", "nome": "Fábio Colaborador", "status": "cancelado", "valor": 394.39, "descricao": "Registro sintético de colaborador #6 (fábrica)", "origem": "synthetic", "projeto_id": "prj-e77bd2cdef", "email": "fábio.colaborador6@exemplo.local", "papel": "usuario"}, {"id": 7, "codigo": "COL-2062", "nome": "Gisele Colaborador", "status": "concluido", "valor": 30.62, "descricao": "Registro sintético de colaborador #7 (fábrica)", "origem": "synthetic", "projeto_id": "prj-e77bd2cdef", "email": "gisele.colaborador7@exemplo.local", "papel": "gestor"}, {"id": 8, "codigo": "COL-5456", "nome": "Hugo Colaborador", "status": "ativo", "valor": 154.56, "descricao": "Registro sintético de colaborador #8 (fábrica)", "origem": "synthetic", "projeto_id": "prj-e77bd2cdef", "email": "hugo.colaborador8@exemplo.local", "papel": "admin"}], "solicitacao": [{"id": 1, "codigo": "SOL-6177", "nome": "Ana Solicitacao", "status": "pendente", "valor": 151.77, "descricao": "Registro sintético de solicitacao #1 (fábrica)", "origem": "synthetic", "projeto_id": "prj-e77bd2cdef", "referencia": "REF-64177", "prioridade": "alta"}, {"id": 2, "codigo": "SOL-5599", "nome": "Bruno Solicitacao", "status": "cancelado", "valor": 465.99, "descricao": "Registro sintético de solicitacao #2 (fábrica)", "origem": "synthetic", "projeto_id": "prj-e77bd2cdef", "referencia": "REF-95599", "prioridade": "baixa"}, {"id": 3, "codigo": "SOL-1951", "nome": "Carla Solicitacao", "status": "cancelado", "valor": 309.51, "descricao": "Registro sintético de solicitacao #3 (fábrica)", "origem": "synthetic", "projeto_id": "prj-e77bd2cdef", "referencia": "REF-79951", "prioridade": "baixa"}, {"id": 4, "codigo": "SOL-8111", "nome": "Diego Solicitacao", "status": "cancelado", "valor": 171.11, "descricao": "Registro sintético de solicitacao #4 (fábrica)", "origem": "synthetic", "projeto_id": "prj-e77bd2cdef", "referencia": "REF-16111", "prioridade": "media"}, {"id": 5, "codigo": "SOL-5369", "nome": "Elena Solicitacao", "status": "pendente", "valor": 123.69, "descricao": "Registro sintético de solicitacao #5 (fábrica)", "origem": "synthetic", "projeto_id": "prj-e77bd2cdef", "referencia": "REF-11369", "prioridade": "media"}, {"id": 6, "codigo": "SOL-2076", "nome": "Fábio Solicitacao", "status": "ativo", "valor": 190.76, "descricao": "Registro sintético de solicitacao #6 (fábrica)", "origem": "synthetic", "projeto_id": "prj-e77bd2cdef", "referencia": "REF-18076", "prioridade": "alta"}, {"id": 7, "codigo": "SOL-6766", "nome": "Gisele Solicitacao", "status": "concluido", "valor": 87.66, "descricao": "Registro sintético de solicitacao #7 (fábrica)", "origem": "synthetic", "projeto_id": "prj-e77bd2cdef", "referencia": "REF-07766", "prioridade": "baixa"}, {"id": 8, "codigo": "SOL-9157", "nome": "Hugo Solicitacao", "status": "pendente", "valor": 151.57, "descricao": "Registro sintético de solicitacao #8 (fábrica)", "origem": "synthetic", "projeto_id": "prj-e77bd2cdef", "referencia": "REF-64157", "prioridade": "baixa"}], "aprovacao": [{"id": 1, "codigo": "APR-8523", "nome": "Ana Aprovacao", "status": "cancelado", "valor": 435.23, "descricao": "Registro sintético de aprovacao #1 (fábrica)", "origem": "synthetic", "projeto_id": "prj-e77bd2cdef"}, {"id": 2, "codigo": "APR-4533", "nome": "Bruno Aprovacao", "status": "pendente", "valor": 215.33, "descricao": "Registro sintético de aprovacao #2 (fábrica)", "origem": "synthetic", "projeto_id": "prj-e77bd2cdef"}, {"id": 3, "codigo": "APR-5441", "nome": "Carla Aprovacao", "status": "pendente", "valor": 184.41, "descricao": "Registro sintético de aprovacao #3 (fábrica)", "origem": "synthetic", "projeto_id": "prj-e77bd2cdef"}, {"id": 4, "codigo": "APR-2516", "nome": "Diego Aprovacao", "status": "ativo", "valor": 55.16, "descricao": "Registro sintético de aprovacao #4 (fábrica)", "origem": "synthetic", "projeto_id": "prj-e77bd2cdef"}, {"id": 5, "codigo": "APR-6317", "nome": "Elena Aprovacao", "status": "pendente", "valor": 33.17, "descricao": "Registro sintético de aprovacao #5 (fábrica)", "origem": "synthetic", "projeto_id": "prj-e77bd2cdef"}, {"id": 6, "codigo": "APR-8778", "nome": "Fábio Aprovacao", "status": "concluido", "valor": 427.78, "descricao": "Registro sintético de aprovacao #6 (fábrica)", "origem": "synthetic", "projeto_id": "prj-e77bd2cdef"}, {"id": 7, "codigo": "APR-3022", "nome": "Gisele Aprovacao", "status": "concluido", "valor": 40.22, "descricao": "Registro sintético de aprovacao #7 (fábrica)", "origem": "synthetic", "projeto_id": "prj-e77bd2cdef"}, {"id": 8, "codigo": "APR-5272", "nome": "Hugo Aprovacao", "status": "ativo", "valor": 392.72, "descricao": "Registro sintético de aprovacao #8 (fábrica)", "origem": "synthetic", "projeto_id": "prj-e77bd2cdef"}], "anexo": [{"id": 1, "codigo": "ANE-2043", "nome": "Ana Anexo", "status": "cancelado", "valor": 170.43, "descricao": "Registro sintético de anexo #1 (fábrica)", "origem": "synthetic", "projeto_id": "prj-e77bd2cdef"}, {"id": 2, "codigo": "ANE-1678", "nome": "Bruno Anexo", "status": "concluido", "valor": 476.78, "descricao": "Registro sintético de anexo #2 (fábrica)", "origem": "synthetic", "projeto_id": "prj-e77bd2cdef"}, {"id": 3, "codigo": "ANE-2548", "nome": "Carla Anexo", "status": "ativo", "valor": 405.48, "descricao": "Registro sintético de anexo #3 (fábrica)", "origem": "synthetic", "projeto_id": "prj-e77bd2cdef"}, {"id": 4, "codigo": "ANE-7408", "nome": "Diego Anexo", "status": "ativo", "valor": 344.08, "descricao": "Registro sintético de anexo #4 (fábrica)", "origem": "synthetic", "projeto_id": "prj-e77bd2cdef"}, {"id": 5, "codigo": "ANE-9618", "nome": "Elena Anexo", "status": "concluido", "valor": 396.18, "descricao": "Registro sintético de anexo #5 (fábrica)", "origem": "synthetic", "projeto_id": "prj-e77bd2cdef"}, {"id": 6, "codigo": "ANE-7382", "nome": "Fábio Anexo", "status": "concluido", "valor": 133.82, "descricao": "Registro sintético de anexo #6 (fábrica)", "origem": "synthetic", "projeto_id": "prj-e77bd2cdef"}, {"id": 7, "codigo": "ANE-4681", "nome": "Gisele Anexo", "status": "pendente", "valor": 486.81, "descricao": "Registro sintético de anexo #7 (fábrica)", "origem": "synthetic", "projeto_id": "prj-e77bd2cdef"}, {"id": 8, "codigo": "ANE-1378", "nome": "Hugo Anexo", "status": "concluido", "valor": 73.78, "descricao": "Registro sintético de anexo #8 (fábrica)", "origem": "synthetic", "projeto_id": "prj-e77bd2cdef"}]}''')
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
