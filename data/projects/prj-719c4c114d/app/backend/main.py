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

_SEED_EMBEDDED = json.loads(r'''{"colaborador": [{"id": 1, "codigo": "COL-6005", "nome": "Ana Colaborador", "status": "pendente", "valor": 140.05, "descricao": "Registro sintético de colaborador #1 (fábrica)", "origem": "synthetic", "projeto_id": "prj-719c4c114d", "email": "ana.colaborador1@exemplo.local", "papel": "operador"}, {"id": 2, "codigo": "COL-7470", "nome": "Bruno Colaborador", "status": "concluido", "valor": 364.7, "descricao": "Registro sintético de colaborador #2 (fábrica)", "origem": "synthetic", "projeto_id": "prj-719c4c114d", "email": "bruno.colaborador2@exemplo.local", "papel": "gestor"}, {"id": 3, "codigo": "COL-3766", "nome": "Carla Colaborador", "status": "concluido", "valor": 307.66, "descricao": "Registro sintético de colaborador #3 (fábrica)", "origem": "synthetic", "projeto_id": "prj-719c4c114d", "email": "carla.colaborador3@exemplo.local", "papel": "gestor"}, {"id": 4, "codigo": "COL-6784", "nome": "Diego Colaborador", "status": "ativo", "valor": 117.84, "descricao": "Registro sintético de colaborador #4 (fábrica)", "origem": "synthetic", "projeto_id": "prj-719c4c114d", "email": "diego.colaborador4@exemplo.local", "papel": "admin"}, {"id": 5, "codigo": "COL-2061", "nome": "Elena Colaborador", "status": "pendente", "valor": 170.61, "descricao": "Registro sintético de colaborador #5 (fábrica)", "origem": "synthetic", "projeto_id": "prj-719c4c114d", "email": "elena.colaborador5@exemplo.local", "papel": "operador"}, {"id": 6, "codigo": "COL-6705", "nome": "Fábio Colaborador", "status": "pendente", "valor": 457.05, "descricao": "Registro sintético de colaborador #6 (fábrica)", "origem": "synthetic", "projeto_id": "prj-719c4c114d", "email": "fábio.colaborador6@exemplo.local", "papel": "operador"}, {"id": 7, "codigo": "COL-6218", "nome": "Gisele Colaborador", "status": "concluido", "valor": 282.18, "descricao": "Registro sintético de colaborador #7 (fábrica)", "origem": "synthetic", "projeto_id": "prj-719c4c114d", "email": "gisele.colaborador7@exemplo.local", "papel": "gestor"}, {"id": 8, "codigo": "COL-9703", "nome": "Hugo Colaborador", "status": "cancelado", "valor": 77.03, "descricao": "Registro sintético de colaborador #8 (fábrica)", "origem": "synthetic", "projeto_id": "prj-719c4c114d", "email": "hugo.colaborador8@exemplo.local", "papel": "usuario"}], "solicitacao": [{"id": 1, "codigo": "SOL-3390", "nome": "Ana Solicitacao", "status": "concluido", "valor": 343.9, "descricao": "Registro sintético de solicitacao #1 (fábrica)", "origem": "synthetic", "projeto_id": "prj-719c4c114d", "referencia": "REF-33390", "prioridade": "alta"}, {"id": 2, "codigo": "SOL-1541", "nome": "Bruno Solicitacao", "status": "pendente", "valor": 125.41, "descricao": "Registro sintético de solicitacao #2 (fábrica)", "origem": "synthetic", "projeto_id": "prj-719c4c114d", "referencia": "REF-11541", "prioridade": "media"}, {"id": 3, "codigo": "SOL-3461", "nome": "Carla Solicitacao", "status": "pendente", "valor": 464.61, "descricao": "Registro sintético de solicitacao #3 (fábrica)", "origem": "synthetic", "projeto_id": "prj-719c4c114d", "referencia": "REF-95461", "prioridade": "media"}, {"id": 4, "codigo": "SOL-9697", "nome": "Diego Solicitacao", "status": "pendente", "valor": 286.97, "descricao": "Registro sintético de solicitacao #4 (fábrica)", "origem": "synthetic", "projeto_id": "prj-719c4c114d", "referencia": "REF-27697", "prioridade": "baixa"}, {"id": 5, "codigo": "SOL-8303", "nome": "Elena Solicitacao", "status": "cancelado", "valor": 253.03, "descricao": "Registro sintético de solicitacao #5 (fábrica)", "origem": "synthetic", "projeto_id": "prj-719c4c114d", "referencia": "REF-74303", "prioridade": "media"}, {"id": 6, "codigo": "SOL-5690", "nome": "Fábio Solicitacao", "status": "concluido", "valor": 456.9, "descricao": "Registro sintético de solicitacao #6 (fábrica)", "origem": "synthetic", "projeto_id": "prj-719c4c114d", "referencia": "REF-94690", "prioridade": "media"}, {"id": 7, "codigo": "SOL-2241", "nome": "Gisele Solicitacao", "status": "pendente", "valor": 332.41, "descricao": "Registro sintético de solicitacao #7 (fábrica)", "origem": "synthetic", "projeto_id": "prj-719c4c114d", "referencia": "REF-32241", "prioridade": "alta"}, {"id": 8, "codigo": "SOL-3236", "nome": "Hugo Solicitacao", "status": "ativo", "valor": 242.36, "descricao": "Registro sintético de solicitacao #8 (fábrica)", "origem": "synthetic", "projeto_id": "prj-719c4c114d", "referencia": "REF-73236", "prioridade": "media"}], "aprovacao": [{"id": 1, "codigo": "APR-8759", "nome": "Ana Aprovacao", "status": "cancelado", "valor": 437.59, "descricao": "Registro sintético de aprovacao #1 (fábrica)", "origem": "synthetic", "projeto_id": "prj-719c4c114d"}, {"id": 2, "codigo": "APR-1281", "nome": "Bruno Aprovacao", "status": "pendente", "valor": 92.81, "descricao": "Registro sintético de aprovacao #2 (fábrica)", "origem": "synthetic", "projeto_id": "prj-719c4c114d"}, {"id": 3, "codigo": "APR-8191", "nome": "Carla Aprovacao", "status": "cancelado", "valor": 351.91, "descricao": "Registro sintético de aprovacao #3 (fábrica)", "origem": "synthetic", "projeto_id": "prj-719c4c114d"}, {"id": 4, "codigo": "APR-3270", "nome": "Diego Aprovacao", "status": "concluido", "valor": 162.7, "descricao": "Registro sintético de aprovacao #4 (fábrica)", "origem": "synthetic", "projeto_id": "prj-719c4c114d"}, {"id": 5, "codigo": "APR-5479", "nome": "Elena Aprovacao", "status": "cancelado", "valor": 44.79, "descricao": "Registro sintético de aprovacao #5 (fábrica)", "origem": "synthetic", "projeto_id": "prj-719c4c114d"}, {"id": 6, "codigo": "APR-9210", "nome": "Fábio Aprovacao", "status": "concluido", "valor": 42.1, "descricao": "Registro sintético de aprovacao #6 (fábrica)", "origem": "synthetic", "projeto_id": "prj-719c4c114d"}, {"id": 7, "codigo": "APR-7308", "nome": "Gisele Aprovacao", "status": "ativo", "valor": 353.08, "descricao": "Registro sintético de aprovacao #7 (fábrica)", "origem": "synthetic", "projeto_id": "prj-719c4c114d"}, {"id": 8, "codigo": "APR-1251", "nome": "Hugo Aprovacao", "status": "cancelado", "valor": 242.51, "descricao": "Registro sintético de aprovacao #8 (fábrica)", "origem": "synthetic", "projeto_id": "prj-719c4c114d"}], "anexo": [{"id": 1, "codigo": "ANE-5794", "nome": "Ana Anexo", "status": "concluido", "valor": 217.94, "descricao": "Registro sintético de anexo #1 (fábrica)", "origem": "synthetic", "projeto_id": "prj-719c4c114d"}, {"id": 2, "codigo": "ANE-4821", "nome": "Bruno Anexo", "status": "pendente", "valor": 478.21, "descricao": "Registro sintético de anexo #2 (fábrica)", "origem": "synthetic", "projeto_id": "prj-719c4c114d"}, {"id": 3, "codigo": "ANE-1455", "nome": "Carla Anexo", "status": "cancelado", "valor": 254.55, "descricao": "Registro sintético de anexo #3 (fábrica)", "origem": "synthetic", "projeto_id": "prj-719c4c114d"}, {"id": 4, "codigo": "ANE-8395", "nome": "Diego Anexo", "status": "cancelado", "valor": 403.95, "descricao": "Registro sintético de anexo #4 (fábrica)", "origem": "synthetic", "projeto_id": "prj-719c4c114d"}, {"id": 5, "codigo": "ANE-7608", "nome": "Elena Anexo", "status": "ativo", "valor": 106.08, "descricao": "Registro sintético de anexo #5 (fábrica)", "origem": "synthetic", "projeto_id": "prj-719c4c114d"}, {"id": 6, "codigo": "ANE-1993", "nome": "Fábio Anexo", "status": "pendente", "valor": 469.93, "descricao": "Registro sintético de anexo #6 (fábrica)", "origem": "synthetic", "projeto_id": "prj-719c4c114d"}, {"id": 7, "codigo": "ANE-1058", "nome": "Gisele Anexo", "status": "concluido", "valor": 110.58, "descricao": "Registro sintético de anexo #7 (fábrica)", "origem": "synthetic", "projeto_id": "prj-719c4c114d"}, {"id": 8, "codigo": "ANE-2395", "nome": "Hugo Anexo", "status": "cancelado", "valor": 383.95, "descricao": "Registro sintético de anexo #8 (fábrica)", "origem": "synthetic", "projeto_id": "prj-719c4c114d"}]}''')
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
