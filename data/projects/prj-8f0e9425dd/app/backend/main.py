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

_SEED_EMBEDDED = json.loads(r'''{"colaborador": [{"id": 1, "codigo": "COL-8375", "nome": "Ana Colaborador", "status": "cancelado", "valor": 213.75, "descricao": "Registro sintético de colaborador #1 (fábrica)", "origem": "synthetic", "projeto_id": "prj-8f0e9425dd", "email": "ana.colaborador1@exemplo.local", "papel": "usuario"}, {"id": 2, "codigo": "COL-9122", "nome": "Bruno Colaborador", "status": "concluido", "valor": 381.22, "descricao": "Registro sintético de colaborador #2 (fábrica)", "origem": "synthetic", "projeto_id": "prj-8f0e9425dd", "email": "bruno.colaborador2@exemplo.local", "papel": "gestor"}, {"id": 3, "codigo": "COL-7508", "nome": "Carla Colaborador", "status": "ativo", "valor": 245.08, "descricao": "Registro sintético de colaborador #3 (fábrica)", "origem": "synthetic", "projeto_id": "prj-8f0e9425dd", "email": "carla.colaborador3@exemplo.local", "papel": "admin"}, {"id": 4, "codigo": "COL-3130", "nome": "Diego Colaborador", "status": "concluido", "valor": 411.3, "descricao": "Registro sintético de colaborador #4 (fábrica)", "origem": "synthetic", "projeto_id": "prj-8f0e9425dd", "email": "diego.colaborador4@exemplo.local", "papel": "gestor"}, {"id": 5, "codigo": "COL-3213", "nome": "Elena Colaborador", "status": "pendente", "valor": 302.13, "descricao": "Registro sintético de colaborador #5 (fábrica)", "origem": "synthetic", "projeto_id": "prj-8f0e9425dd", "email": "elena.colaborador5@exemplo.local", "papel": "operador"}, {"id": 6, "codigo": "COL-1326", "nome": "Fábio Colaborador", "status": "concluido", "valor": 63.26, "descricao": "Registro sintético de colaborador #6 (fábrica)", "origem": "synthetic", "projeto_id": "prj-8f0e9425dd", "email": "fábio.colaborador6@exemplo.local", "papel": "gestor"}, {"id": 7, "codigo": "COL-3715", "nome": "Gisele Colaborador", "status": "cancelado", "valor": 397.15, "descricao": "Registro sintético de colaborador #7 (fábrica)", "origem": "synthetic", "projeto_id": "prj-8f0e9425dd", "email": "gisele.colaborador7@exemplo.local", "papel": "usuario"}, {"id": 8, "codigo": "COL-2837", "nome": "Hugo Colaborador", "status": "pendente", "valor": 108.37, "descricao": "Registro sintético de colaborador #8 (fábrica)", "origem": "synthetic", "projeto_id": "prj-8f0e9425dd", "email": "hugo.colaborador8@exemplo.local", "papel": "operador"}], "solicitacao": [{"id": 1, "codigo": "SOL-6256", "nome": "Ana Solicitacao", "status": "ativo", "valor": 32.56, "descricao": "Registro sintético de solicitacao #1 (fábrica)", "origem": "synthetic", "projeto_id": "prj-8f0e9425dd", "referencia": "REF-02256", "prioridade": "baixa"}, {"id": 2, "codigo": "SOL-2873", "nome": "Bruno Solicitacao", "status": "pendente", "valor": 478.73, "descricao": "Registro sintético de solicitacao #2 (fábrica)", "origem": "synthetic", "projeto_id": "prj-8f0e9425dd", "referencia": "REF-46873", "prioridade": "media"}, {"id": 3, "codigo": "SOL-7262", "nome": "Carla Solicitacao", "status": "concluido", "valor": 372.62, "descricao": "Registro sintético de solicitacao #3 (fábrica)", "origem": "synthetic", "projeto_id": "prj-8f0e9425dd", "referencia": "REF-86262", "prioridade": "media"}, {"id": 4, "codigo": "SOL-2673", "nome": "Diego Solicitacao", "status": "pendente", "valor": 186.73, "descricao": "Registro sintético de solicitacao #4 (fábrica)", "origem": "synthetic", "projeto_id": "prj-8f0e9425dd", "referencia": "REF-17673", "prioridade": "alta"}, {"id": 5, "codigo": "SOL-6469", "nome": "Elena Solicitacao", "status": "pendente", "valor": 324.69, "descricao": "Registro sintético de solicitacao #5 (fábrica)", "origem": "synthetic", "projeto_id": "prj-8f0e9425dd", "referencia": "REF-81469", "prioridade": "baixa"}, {"id": 6, "codigo": "SOL-5753", "nome": "Fábio Solicitacao", "status": "pendente", "valor": 47.53, "descricao": "Registro sintético de solicitacao #6 (fábrica)", "origem": "synthetic", "projeto_id": "prj-8f0e9425dd", "referencia": "REF-53753", "prioridade": "media"}, {"id": 7, "codigo": "SOL-4148", "nome": "Gisele Solicitacao", "status": "ativo", "valor": 151.48, "descricao": "Registro sintético de solicitacao #7 (fábrica)", "origem": "synthetic", "projeto_id": "prj-8f0e9425dd", "referencia": "REF-64148", "prioridade": "media"}, {"id": 8, "codigo": "SOL-2907", "nome": "Hugo Solicitacao", "status": "cancelado", "valor": 59.07, "descricao": "Registro sintético de solicitacao #8 (fábrica)", "origem": "synthetic", "projeto_id": "prj-8f0e9425dd", "referencia": "REF-04907", "prioridade": "alta"}], "aprovacao": [{"id": 1, "codigo": "APR-2621", "nome": "Ana Aprovacao", "status": "pendente", "valor": 496.21, "descricao": "Registro sintético de aprovacao #1 (fábrica)", "origem": "synthetic", "projeto_id": "prj-8f0e9425dd"}, {"id": 2, "codigo": "APR-5541", "nome": "Bruno Aprovacao", "status": "pendente", "valor": 225.41, "descricao": "Registro sintético de aprovacao #2 (fábrica)", "origem": "synthetic", "projeto_id": "prj-8f0e9425dd"}, {"id": 3, "codigo": "APR-2916", "nome": "Carla Aprovacao", "status": "ativo", "valor": 319.16, "descricao": "Registro sintético de aprovacao #3 (fábrica)", "origem": "synthetic", "projeto_id": "prj-8f0e9425dd"}, {"id": 4, "codigo": "APR-1748", "nome": "Diego Aprovacao", "status": "ativo", "valor": 437.48, "descricao": "Registro sintético de aprovacao #4 (fábrica)", "origem": "synthetic", "projeto_id": "prj-8f0e9425dd"}, {"id": 5, "codigo": "APR-4568", "nome": "Elena Aprovacao", "status": "ativo", "valor": 335.68, "descricao": "Registro sintético de aprovacao #5 (fábrica)", "origem": "synthetic", "projeto_id": "prj-8f0e9425dd"}, {"id": 6, "codigo": "APR-6221", "nome": "Fábio Aprovacao", "status": "pendente", "valor": 162.21, "descricao": "Registro sintético de aprovacao #6 (fábrica)", "origem": "synthetic", "projeto_id": "prj-8f0e9425dd"}, {"id": 7, "codigo": "APR-4878", "nome": "Gisele Aprovacao", "status": "concluido", "valor": 488.78, "descricao": "Registro sintético de aprovacao #7 (fábrica)", "origem": "synthetic", "projeto_id": "prj-8f0e9425dd"}, {"id": 8, "codigo": "APR-4474", "nome": "Hugo Aprovacao", "status": "concluido", "valor": 464.74, "descricao": "Registro sintético de aprovacao #8 (fábrica)", "origem": "synthetic", "projeto_id": "prj-8f0e9425dd"}], "anexo": [{"id": 1, "codigo": "ANE-5131", "nome": "Ana Anexo", "status": "cancelado", "valor": 391.31, "descricao": "Registro sintético de anexo #1 (fábrica)", "origem": "synthetic", "projeto_id": "prj-8f0e9425dd"}, {"id": 2, "codigo": "ANE-5803", "nome": "Bruno Anexo", "status": "cancelado", "valor": 78.03, "descricao": "Registro sintético de anexo #2 (fábrica)", "origem": "synthetic", "projeto_id": "prj-8f0e9425dd"}, {"id": 3, "codigo": "ANE-3038", "nome": "Carla Anexo", "status": "concluido", "valor": 340.38, "descricao": "Registro sintético de anexo #3 (fábrica)", "origem": "synthetic", "projeto_id": "prj-8f0e9425dd"}, {"id": 4, "codigo": "ANE-5240", "nome": "Diego Anexo", "status": "ativo", "valor": 112.4, "descricao": "Registro sintético de anexo #4 (fábrica)", "origem": "synthetic", "projeto_id": "prj-8f0e9425dd"}, {"id": 5, "codigo": "ANE-2736", "nome": "Elena Anexo", "status": "ativo", "valor": 287.36, "descricao": "Registro sintético de anexo #5 (fábrica)", "origem": "synthetic", "projeto_id": "prj-8f0e9425dd"}, {"id": 6, "codigo": "ANE-8720", "nome": "Fábio Anexo", "status": "ativo", "valor": 477.2, "descricao": "Registro sintético de anexo #6 (fábrica)", "origem": "synthetic", "projeto_id": "prj-8f0e9425dd"}, {"id": 7, "codigo": "ANE-3915", "nome": "Gisele Anexo", "status": "cancelado", "valor": 39.15, "descricao": "Registro sintético de anexo #7 (fábrica)", "origem": "synthetic", "projeto_id": "prj-8f0e9425dd"}, {"id": 8, "codigo": "ANE-6559", "nome": "Hugo Anexo", "status": "cancelado", "valor": 275.59, "descricao": "Registro sintético de anexo #8 (fábrica)", "origem": "synthetic", "projeto_id": "prj-8f0e9425dd"}]}''')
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
