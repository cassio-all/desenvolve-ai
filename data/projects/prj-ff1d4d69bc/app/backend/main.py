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

_SEED_EMBEDDED = json.loads(r'''{"colaborador": [{"id": 1, "codigo": "COL-6252", "nome": "Ana Colaborador", "status": "ativo", "valor": 352.52, "descricao": "Registro sintético de colaborador #1 (fábrica)", "origem": "synthetic", "projeto_id": "prj-ff1d4d69bc", "email": "ana.colaborador1@exemplo.local", "papel": "admin"}, {"id": 2, "codigo": "COL-2399", "nome": "Bruno Colaborador", "status": "cancelado", "valor": 63.99, "descricao": "Registro sintético de colaborador #2 (fábrica)", "origem": "synthetic", "projeto_id": "prj-ff1d4d69bc", "email": "bruno.colaborador2@exemplo.local", "papel": "usuario"}, {"id": 3, "codigo": "COL-5586", "nome": "Carla Colaborador", "status": "concluido", "valor": 215.86, "descricao": "Registro sintético de colaborador #3 (fábrica)", "origem": "synthetic", "projeto_id": "prj-ff1d4d69bc", "email": "carla.colaborador3@exemplo.local", "papel": "gestor"}, {"id": 4, "codigo": "COL-6604", "nome": "Diego Colaborador", "status": "ativo", "valor": 476.04, "descricao": "Registro sintético de colaborador #4 (fábrica)", "origem": "synthetic", "projeto_id": "prj-ff1d4d69bc", "email": "diego.colaborador4@exemplo.local", "papel": "admin"}, {"id": 5, "codigo": "COL-7702", "nome": "Elena Colaborador", "status": "concluido", "valor": 177.02, "descricao": "Registro sintético de colaborador #5 (fábrica)", "origem": "synthetic", "projeto_id": "prj-ff1d4d69bc", "email": "elena.colaborador5@exemplo.local", "papel": "gestor"}, {"id": 6, "codigo": "COL-3153", "nome": "Fábio Colaborador", "status": "pendente", "valor": 351.53, "descricao": "Registro sintético de colaborador #6 (fábrica)", "origem": "synthetic", "projeto_id": "prj-ff1d4d69bc", "email": "fábio.colaborador6@exemplo.local", "papel": "operador"}, {"id": 7, "codigo": "COL-9589", "nome": "Gisele Colaborador", "status": "pendente", "valor": 195.89, "descricao": "Registro sintético de colaborador #7 (fábrica)", "origem": "synthetic", "projeto_id": "prj-ff1d4d69bc", "email": "gisele.colaborador7@exemplo.local", "papel": "operador"}, {"id": 8, "codigo": "COL-4234", "nome": "Hugo Colaborador", "status": "concluido", "valor": 372.34, "descricao": "Registro sintético de colaborador #8 (fábrica)", "origem": "synthetic", "projeto_id": "prj-ff1d4d69bc", "email": "hugo.colaborador8@exemplo.local", "papel": "gestor"}], "solicitacao": [{"id": 1, "codigo": "SOL-3234", "nome": "Ana Solicitacao", "status": "concluido", "valor": 222.34, "descricao": "Registro sintético de solicitacao #1 (fábrica)", "origem": "synthetic", "projeto_id": "prj-ff1d4d69bc", "referencia": "REF-71234", "prioridade": "alta"}, {"id": 2, "codigo": "SOL-1302", "nome": "Bruno Solicitacao", "status": "concluido", "valor": 363.02, "descricao": "Registro sintético de solicitacao #2 (fábrica)", "origem": "synthetic", "projeto_id": "prj-ff1d4d69bc", "referencia": "REF-35302", "prioridade": "alta"}, {"id": 3, "codigo": "SOL-7086", "nome": "Carla Solicitacao", "status": "concluido", "valor": 470.86, "descricao": "Registro sintético de solicitacao #3 (fábrica)", "origem": "synthetic", "projeto_id": "prj-ff1d4d69bc", "referencia": "REF-46086", "prioridade": "alta"}, {"id": 4, "codigo": "SOL-8632", "nome": "Diego Solicitacao", "status": "ativo", "valor": 276.32, "descricao": "Registro sintético de solicitacao #4 (fábrica)", "origem": "synthetic", "projeto_id": "prj-ff1d4d69bc", "referencia": "REF-76632", "prioridade": "baixa"}, {"id": 5, "codigo": "SOL-1415", "nome": "Elena Solicitacao", "status": "cancelado", "valor": 364.15, "descricao": "Registro sintético de solicitacao #5 (fábrica)", "origem": "synthetic", "projeto_id": "prj-ff1d4d69bc", "referencia": "REF-85415", "prioridade": "media"}, {"id": 6, "codigo": "SOL-2740", "nome": "Fábio Solicitacao", "status": "ativo", "valor": 337.4, "descricao": "Registro sintético de solicitacao #6 (fábrica)", "origem": "synthetic", "projeto_id": "prj-ff1d4d69bc", "referencia": "REF-82740", "prioridade": "baixa"}, {"id": 7, "codigo": "SOL-7899", "nome": "Gisele Solicitacao", "status": "cancelado", "valor": 268.99, "descricao": "Registro sintético de solicitacao #7 (fábrica)", "origem": "synthetic", "projeto_id": "prj-ff1d4d69bc", "referencia": "REF-75899", "prioridade": "alta"}, {"id": 8, "codigo": "SOL-1809", "nome": "Hugo Solicitacao", "status": "pendente", "valor": 428.09, "descricao": "Registro sintético de solicitacao #8 (fábrica)", "origem": "synthetic", "projeto_id": "prj-ff1d4d69bc", "referencia": "REF-41809", "prioridade": "alta"}], "aprovacao": [{"id": 1, "codigo": "APR-5809", "nome": "Ana Aprovacao", "status": "pendente", "valor": 188.09, "descricao": "Registro sintético de aprovacao #1 (fábrica)", "origem": "synthetic", "projeto_id": "prj-ff1d4d69bc"}, {"id": 2, "codigo": "APR-3185", "nome": "Bruno Aprovacao", "status": "pendente", "valor": 491.85, "descricao": "Registro sintético de aprovacao #2 (fábrica)", "origem": "synthetic", "projeto_id": "prj-ff1d4d69bc"}, {"id": 3, "codigo": "APR-3716", "nome": "Carla Aprovacao", "status": "ativo", "valor": 367.16, "descricao": "Registro sintético de aprovacao #3 (fábrica)", "origem": "synthetic", "projeto_id": "prj-ff1d4d69bc"}, {"id": 4, "codigo": "APR-6027", "nome": "Diego Aprovacao", "status": "cancelado", "valor": 110.27, "descricao": "Registro sintético de aprovacao #4 (fábrica)", "origem": "synthetic", "projeto_id": "prj-ff1d4d69bc"}, {"id": 5, "codigo": "APR-4713", "nome": "Elena Aprovacao", "status": "pendente", "valor": 97.13, "descricao": "Registro sintético de aprovacao #5 (fábrica)", "origem": "synthetic", "projeto_id": "prj-ff1d4d69bc"}, {"id": 6, "codigo": "APR-5780", "nome": "Fábio Aprovacao", "status": "ativo", "valor": 37.8, "descricao": "Registro sintético de aprovacao #6 (fábrica)", "origem": "synthetic", "projeto_id": "prj-ff1d4d69bc"}, {"id": 7, "codigo": "APR-3113", "nome": "Gisele Aprovacao", "status": "pendente", "valor": 151.13, "descricao": "Registro sintético de aprovacao #7 (fábrica)", "origem": "synthetic", "projeto_id": "prj-ff1d4d69bc"}, {"id": 8, "codigo": "APR-1143", "nome": "Hugo Aprovacao", "status": "cancelado", "valor": 311.43, "descricao": "Registro sintético de aprovacao #8 (fábrica)", "origem": "synthetic", "projeto_id": "prj-ff1d4d69bc"}], "anexo": [{"id": 1, "codigo": "ANE-5818", "nome": "Ana Anexo", "status": "concluido", "valor": 428.18, "descricao": "Registro sintético de anexo #1 (fábrica)", "origem": "synthetic", "projeto_id": "prj-ff1d4d69bc"}, {"id": 2, "codigo": "ANE-8440", "nome": "Bruno Anexo", "status": "ativo", "valor": 324.4, "descricao": "Registro sintético de anexo #2 (fábrica)", "origem": "synthetic", "projeto_id": "prj-ff1d4d69bc"}, {"id": 3, "codigo": "ANE-4010", "nome": "Carla Anexo", "status": "concluido", "valor": 360.1, "descricao": "Registro sintético de anexo #3 (fábrica)", "origem": "synthetic", "projeto_id": "prj-ff1d4d69bc"}, {"id": 4, "codigo": "ANE-2653", "nome": "Diego Anexo", "status": "pendente", "valor": 296.53, "descricao": "Registro sintético de anexo #4 (fábrica)", "origem": "synthetic", "projeto_id": "prj-ff1d4d69bc"}, {"id": 5, "codigo": "ANE-6880", "nome": "Elena Anexo", "status": "ativo", "valor": 248.8, "descricao": "Registro sintético de anexo #5 (fábrica)", "origem": "synthetic", "projeto_id": "prj-ff1d4d69bc"}, {"id": 6, "codigo": "ANE-1505", "nome": "Fábio Anexo", "status": "pendente", "valor": 265.05, "descricao": "Registro sintético de anexo #6 (fábrica)", "origem": "synthetic", "projeto_id": "prj-ff1d4d69bc"}, {"id": 7, "codigo": "ANE-1222", "nome": "Gisele Anexo", "status": "concluido", "valor": 502.22, "descricao": "Registro sintético de anexo #7 (fábrica)", "origem": "synthetic", "projeto_id": "prj-ff1d4d69bc"}, {"id": 8, "codigo": "ANE-8961", "nome": "Hugo Anexo", "status": "pendente", "valor": 289.61, "descricao": "Registro sintético de anexo #8 (fábrica)", "origem": "synthetic", "projeto_id": "prj-ff1d4d69bc"}]}''')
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
