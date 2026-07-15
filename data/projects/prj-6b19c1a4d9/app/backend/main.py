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

_SEED_EMBEDDED = json.loads(r'''{"colaborador": [{"id": 1, "codigo": "COL-2088", "nome": "Ana Colaborador", "status": "ativo", "valor": 310.88, "descricao": "Registro sintético de colaborador #1 (fábrica)", "origem": "synthetic", "projeto_id": "prj-6b19c1a4d9", "email": "ana.colaborador1@exemplo.local", "papel": "admin"}, {"id": 2, "codigo": "COL-7428", "nome": "Bruno Colaborador", "status": "ativo", "valor": 234.28, "descricao": "Registro sintético de colaborador #2 (fábrica)", "origem": "synthetic", "projeto_id": "prj-6b19c1a4d9", "email": "bruno.colaborador2@exemplo.local", "papel": "admin"}, {"id": 3, "codigo": "COL-5797", "nome": "Carla Colaborador", "status": "pendente", "valor": 237.97, "descricao": "Registro sintético de colaborador #3 (fábrica)", "origem": "synthetic", "projeto_id": "prj-6b19c1a4d9", "email": "carla.colaborador3@exemplo.local", "papel": "operador"}, {"id": 4, "codigo": "COL-4687", "nome": "Diego Colaborador", "status": "cancelado", "valor": 36.87, "descricao": "Registro sintético de colaborador #4 (fábrica)", "origem": "synthetic", "projeto_id": "prj-6b19c1a4d9", "email": "diego.colaborador4@exemplo.local", "papel": "usuario"}, {"id": 5, "codigo": "COL-2841", "nome": "Elena Colaborador", "status": "pendente", "valor": 338.41, "descricao": "Registro sintético de colaborador #5 (fábrica)", "origem": "synthetic", "projeto_id": "prj-6b19c1a4d9", "email": "elena.colaborador5@exemplo.local", "papel": "operador"}, {"id": 6, "codigo": "COL-2625", "nome": "Fábio Colaborador", "status": "pendente", "valor": 276.25, "descricao": "Registro sintético de colaborador #6 (fábrica)", "origem": "synthetic", "projeto_id": "prj-6b19c1a4d9", "email": "fábio.colaborador6@exemplo.local", "papel": "operador"}, {"id": 7, "codigo": "COL-8642", "nome": "Gisele Colaborador", "status": "concluido", "valor": 386.42, "descricao": "Registro sintético de colaborador #7 (fábrica)", "origem": "synthetic", "projeto_id": "prj-6b19c1a4d9", "email": "gisele.colaborador7@exemplo.local", "papel": "gestor"}, {"id": 8, "codigo": "COL-1783", "nome": "Hugo Colaborador", "status": "cancelado", "valor": 477.83, "descricao": "Registro sintético de colaborador #8 (fábrica)", "origem": "synthetic", "projeto_id": "prj-6b19c1a4d9", "email": "hugo.colaborador8@exemplo.local", "papel": "usuario"}], "solicitacao": [{"id": 1, "codigo": "SOL-6862", "nome": "Ana Solicitacao", "status": "concluido", "valor": 458.62, "descricao": "Registro sintético de solicitacao #1 (fábrica)", "origem": "synthetic", "projeto_id": "prj-6b19c1a4d9", "referencia": "REF-44862", "prioridade": "baixa"}, {"id": 2, "codigo": "SOL-4308", "nome": "Bruno Solicitacao", "status": "ativo", "valor": 343.08, "descricao": "Registro sintético de solicitacao #2 (fábrica)", "origem": "synthetic", "projeto_id": "prj-6b19c1a4d9", "referencia": "REF-83308", "prioridade": "alta"}, {"id": 3, "codigo": "SOL-2553", "nome": "Carla Solicitacao", "status": "pendente", "valor": 475.53, "descricao": "Registro sintético de solicitacao #3 (fábrica)", "origem": "synthetic", "projeto_id": "prj-6b19c1a4d9", "referencia": "REF-96553", "prioridade": "alta"}, {"id": 4, "codigo": "SOL-2270", "nome": "Diego Solicitacao", "status": "concluido", "valor": 332.7, "descricao": "Registro sintético de solicitacao #4 (fábrica)", "origem": "synthetic", "projeto_id": "prj-6b19c1a4d9", "referencia": "REF-32270", "prioridade": "media"}, {"id": 5, "codigo": "SOL-1905", "nome": "Elena Solicitacao", "status": "pendente", "valor": 429.05, "descricao": "Registro sintético de solicitacao #5 (fábrica)", "origem": "synthetic", "projeto_id": "prj-6b19c1a4d9", "referencia": "REF-41905", "prioridade": "alta"}, {"id": 6, "codigo": "SOL-9918", "nome": "Fábio Solicitacao", "status": "concluido", "valor": 349.18, "descricao": "Registro sintético de solicitacao #6 (fábrica)", "origem": "synthetic", "projeto_id": "prj-6b19c1a4d9", "referencia": "REF-83918", "prioridade": "alta"}, {"id": 7, "codigo": "SOL-9833", "nome": "Gisele Solicitacao", "status": "pendente", "valor": 178.33, "descricao": "Registro sintético de solicitacao #7 (fábrica)", "origem": "synthetic", "projeto_id": "prj-6b19c1a4d9", "referencia": "REF-16833", "prioridade": "media"}, {"id": 8, "codigo": "SOL-7033", "nome": "Hugo Solicitacao", "status": "pendente", "valor": 140.33, "descricao": "Registro sintético de solicitacao #8 (fábrica)", "origem": "synthetic", "projeto_id": "prj-6b19c1a4d9", "referencia": "REF-63033", "prioridade": "baixa"}], "aprovacao": [{"id": 1, "codigo": "APR-6582", "nome": "Ana Aprovacao", "status": "concluido", "valor": 435.82, "descricao": "Registro sintético de aprovacao #1 (fábrica)", "origem": "synthetic", "projeto_id": "prj-6b19c1a4d9"}, {"id": 2, "codigo": "APR-7190", "nome": "Bruno Aprovacao", "status": "concluido", "valor": 221.9, "descricao": "Registro sintético de aprovacao #2 (fábrica)", "origem": "synthetic", "projeto_id": "prj-6b19c1a4d9"}, {"id": 3, "codigo": "APR-5244", "nome": "Carla Aprovacao", "status": "ativo", "valor": 282.44, "descricao": "Registro sintético de aprovacao #3 (fábrica)", "origem": "synthetic", "projeto_id": "prj-6b19c1a4d9"}, {"id": 4, "codigo": "APR-3199", "nome": "Diego Aprovacao", "status": "cancelado", "valor": 251.99, "descricao": "Registro sintético de aprovacao #4 (fábrica)", "origem": "synthetic", "projeto_id": "prj-6b19c1a4d9"}, {"id": 5, "codigo": "APR-3626", "nome": "Elena Aprovacao", "status": "concluido", "valor": 276.26, "descricao": "Registro sintético de aprovacao #5 (fábrica)", "origem": "synthetic", "projeto_id": "prj-6b19c1a4d9"}, {"id": 6, "codigo": "APR-3841", "nome": "Fábio Aprovacao", "status": "pendente", "valor": 398.41, "descricao": "Registro sintético de aprovacao #6 (fábrica)", "origem": "synthetic", "projeto_id": "prj-6b19c1a4d9"}, {"id": 7, "codigo": "APR-5729", "nome": "Gisele Aprovacao", "status": "pendente", "valor": 67.29, "descricao": "Registro sintético de aprovacao #7 (fábrica)", "origem": "synthetic", "projeto_id": "prj-6b19c1a4d9"}, {"id": 8, "codigo": "APR-8624", "nome": "Hugo Aprovacao", "status": "ativo", "valor": 336.24, "descricao": "Registro sintético de aprovacao #8 (fábrica)", "origem": "synthetic", "projeto_id": "prj-6b19c1a4d9"}], "anexo": [{"id": 1, "codigo": "ANE-4063", "nome": "Ana Anexo", "status": "cancelado", "valor": 210.63, "descricao": "Registro sintético de anexo #1 (fábrica)", "origem": "synthetic", "projeto_id": "prj-6b19c1a4d9"}, {"id": 2, "codigo": "ANE-4259", "nome": "Bruno Anexo", "status": "cancelado", "valor": 492.59, "descricao": "Registro sintético de anexo #2 (fábrica)", "origem": "synthetic", "projeto_id": "prj-6b19c1a4d9"}, {"id": 3, "codigo": "ANE-5895", "nome": "Carla Anexo", "status": "cancelado", "valor": 208.95, "descricao": "Registro sintético de anexo #3 (fábrica)", "origem": "synthetic", "projeto_id": "prj-6b19c1a4d9"}, {"id": 4, "codigo": "ANE-7282", "nome": "Diego Anexo", "status": "concluido", "valor": 72.82, "descricao": "Registro sintético de anexo #4 (fábrica)", "origem": "synthetic", "projeto_id": "prj-6b19c1a4d9"}, {"id": 5, "codigo": "ANE-3681", "nome": "Elena Anexo", "status": "pendente", "valor": 196.81, "descricao": "Registro sintético de anexo #5 (fábrica)", "origem": "synthetic", "projeto_id": "prj-6b19c1a4d9"}, {"id": 6, "codigo": "ANE-2609", "nome": "Fábio Anexo", "status": "pendente", "valor": 446.09, "descricao": "Registro sintético de anexo #6 (fábrica)", "origem": "synthetic", "projeto_id": "prj-6b19c1a4d9"}, {"id": 7, "codigo": "ANE-5776", "nome": "Gisele Anexo", "status": "ativo", "valor": 327.76, "descricao": "Registro sintético de anexo #7 (fábrica)", "origem": "synthetic", "projeto_id": "prj-6b19c1a4d9"}, {"id": 8, "codigo": "ANE-5355", "nome": "Hugo Anexo", "status": "cancelado", "valor": 433.55, "descricao": "Registro sintético de anexo #8 (fábrica)", "origem": "synthetic", "projeto_id": "prj-6b19c1a4d9"}]}''')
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
