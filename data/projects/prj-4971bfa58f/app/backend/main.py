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

_SEED_EMBEDDED = json.loads(r'''{"colaborador": [{"id": 1, "codigo": "COL-5463", "nome": "Ana Colaborador", "status": "cancelado", "valor": 284.63, "descricao": "Registro sintético de colaborador #1 (fábrica)", "origem": "synthetic", "projeto_id": "prj-4971bfa58f", "email": "ana.colaborador1@exemplo.local", "papel": "usuario"}, {"id": 2, "codigo": "COL-1916", "nome": "Bruno Colaborador", "status": "ativo", "valor": 119.16, "descricao": "Registro sintético de colaborador #2 (fábrica)", "origem": "synthetic", "projeto_id": "prj-4971bfa58f", "email": "bruno.colaborador2@exemplo.local", "papel": "admin"}, {"id": 3, "codigo": "COL-9910", "nome": "Carla Colaborador", "status": "concluido", "valor": 39.1, "descricao": "Registro sintético de colaborador #3 (fábrica)", "origem": "synthetic", "projeto_id": "prj-4971bfa58f", "email": "carla.colaborador3@exemplo.local", "papel": "gestor"}, {"id": 4, "codigo": "COL-4938", "nome": "Diego Colaborador", "status": "concluido", "valor": 39.38, "descricao": "Registro sintético de colaborador #4 (fábrica)", "origem": "synthetic", "projeto_id": "prj-4971bfa58f", "email": "diego.colaborador4@exemplo.local", "papel": "gestor"}, {"id": 5, "codigo": "COL-9735", "nome": "Elena Colaborador", "status": "cancelado", "valor": 317.35, "descricao": "Registro sintético de colaborador #5 (fábrica)", "origem": "synthetic", "projeto_id": "prj-4971bfa58f", "email": "elena.colaborador5@exemplo.local", "papel": "usuario"}, {"id": 6, "codigo": "COL-6798", "nome": "Fábio Colaborador", "status": "concluido", "valor": 157.98, "descricao": "Registro sintético de colaborador #6 (fábrica)", "origem": "synthetic", "projeto_id": "prj-4971bfa58f", "email": "fábio.colaborador6@exemplo.local", "papel": "gestor"}, {"id": 7, "codigo": "COL-3307", "nome": "Gisele Colaborador", "status": "cancelado", "valor": 313.07, "descricao": "Registro sintético de colaborador #7 (fábrica)", "origem": "synthetic", "projeto_id": "prj-4971bfa58f", "email": "gisele.colaborador7@exemplo.local", "papel": "usuario"}, {"id": 8, "codigo": "COL-1219", "nome": "Hugo Colaborador", "status": "cancelado", "valor": 482.19, "descricao": "Registro sintético de colaborador #8 (fábrica)", "origem": "synthetic", "projeto_id": "prj-4971bfa58f", "email": "hugo.colaborador8@exemplo.local", "papel": "usuario"}], "solicitacao": [{"id": 1, "codigo": "SOL-9635", "nome": "Ana Solicitacao", "status": "cancelado", "valor": 386.35, "descricao": "Registro sintético de solicitacao #1 (fábrica)", "origem": "synthetic", "projeto_id": "prj-4971bfa58f", "referencia": "REF-37635", "prioridade": "media"}, {"id": 2, "codigo": "SOL-4877", "nome": "Bruno Solicitacao", "status": "pendente", "valor": 138.77, "descricao": "Registro sintético de solicitacao #2 (fábrica)", "origem": "synthetic", "projeto_id": "prj-4971bfa58f", "referencia": "REF-12877", "prioridade": "media"}, {"id": 3, "codigo": "SOL-7721", "nome": "Carla Solicitacao", "status": "pendente", "valor": 247.21, "descricao": "Registro sintético de solicitacao #3 (fábrica)", "origem": "synthetic", "projeto_id": "prj-4971bfa58f", "referencia": "REF-23721", "prioridade": "media"}, {"id": 4, "codigo": "SOL-6699", "nome": "Diego Solicitacao", "status": "cancelado", "valor": 466.99, "descricao": "Registro sintético de solicitacao #4 (fábrica)", "origem": "synthetic", "projeto_id": "prj-4971bfa58f", "referencia": "REF-95699", "prioridade": "alta"}, {"id": 5, "codigo": "SOL-9574", "nome": "Elena Solicitacao", "status": "concluido", "valor": 315.74, "descricao": "Registro sintético de solicitacao #5 (fábrica)", "origem": "synthetic", "projeto_id": "prj-4971bfa58f", "referencia": "REF-80574", "prioridade": "baixa"}, {"id": 6, "codigo": "SOL-5616", "nome": "Fábio Solicitacao", "status": "ativo", "valor": 366.16, "descricao": "Registro sintético de solicitacao #6 (fábrica)", "origem": "synthetic", "projeto_id": "prj-4971bfa58f", "referencia": "REF-85616", "prioridade": "alta"}, {"id": 7, "codigo": "SOL-1128", "nome": "Gisele Solicitacao", "status": "ativo", "valor": 201.28, "descricao": "Registro sintético de solicitacao #7 (fábrica)", "origem": "synthetic", "projeto_id": "prj-4971bfa58f", "referencia": "REF-69128", "prioridade": "alta"}, {"id": 8, "codigo": "SOL-4075", "nome": "Hugo Solicitacao", "status": "cancelado", "valor": 420.75, "descricao": "Registro sintético de solicitacao #8 (fábrica)", "origem": "synthetic", "projeto_id": "prj-4971bfa58f", "referencia": "REF-91075", "prioridade": "baixa"}], "aprovacao": [{"id": 1, "codigo": "APR-9026", "nome": "Ana Aprovacao", "status": "concluido", "valor": 460.26, "descricao": "Registro sintético de aprovacao #1 (fábrica)", "origem": "synthetic", "projeto_id": "prj-4971bfa58f"}, {"id": 2, "codigo": "APR-7157", "nome": "Bruno Aprovacao", "status": "pendente", "valor": 51.57, "descricao": "Registro sintético de aprovacao #2 (fábrica)", "origem": "synthetic", "projeto_id": "prj-4971bfa58f"}, {"id": 3, "codigo": "APR-9103", "nome": "Carla Aprovacao", "status": "cancelado", "valor": 461.03, "descricao": "Registro sintético de aprovacao #3 (fábrica)", "origem": "synthetic", "projeto_id": "prj-4971bfa58f"}, {"id": 4, "codigo": "APR-9060", "nome": "Diego Aprovacao", "status": "ativo", "valor": 60.6, "descricao": "Registro sintético de aprovacao #4 (fábrica)", "origem": "synthetic", "projeto_id": "prj-4971bfa58f"}, {"id": 5, "codigo": "APR-9817", "nome": "Elena Aprovacao", "status": "pendente", "valor": 438.17, "descricao": "Registro sintético de aprovacao #5 (fábrica)", "origem": "synthetic", "projeto_id": "prj-4971bfa58f"}, {"id": 6, "codigo": "APR-8594", "nome": "Fábio Aprovacao", "status": "concluido", "valor": 145.94, "descricao": "Registro sintético de aprovacao #6 (fábrica)", "origem": "synthetic", "projeto_id": "prj-4971bfa58f"}, {"id": 7, "codigo": "APR-9428", "nome": "Gisele Aprovacao", "status": "ativo", "valor": 364.28, "descricao": "Registro sintético de aprovacao #7 (fábrica)", "origem": "synthetic", "projeto_id": "prj-4971bfa58f"}, {"id": 8, "codigo": "APR-4125", "nome": "Hugo Aprovacao", "status": "pendente", "valor": 11.25, "descricao": "Registro sintético de aprovacao #8 (fábrica)", "origem": "synthetic", "projeto_id": "prj-4971bfa58f"}], "anexo": [{"id": 1, "codigo": "ANE-3518", "nome": "Ana Anexo", "status": "concluido", "valor": 125.18, "descricao": "Registro sintético de anexo #1 (fábrica)", "origem": "synthetic", "projeto_id": "prj-4971bfa58f"}, {"id": 2, "codigo": "ANE-3994", "nome": "Bruno Anexo", "status": "concluido", "valor": 339.94, "descricao": "Registro sintético de anexo #2 (fábrica)", "origem": "synthetic", "projeto_id": "prj-4971bfa58f"}, {"id": 3, "codigo": "ANE-6968", "nome": "Carla Anexo", "status": "ativo", "valor": 309.68, "descricao": "Registro sintético de anexo #3 (fábrica)", "origem": "synthetic", "projeto_id": "prj-4971bfa58f"}, {"id": 4, "codigo": "ANE-7763", "nome": "Diego Anexo", "status": "cancelado", "valor": 407.63, "descricao": "Registro sintético de anexo #4 (fábrica)", "origem": "synthetic", "projeto_id": "prj-4971bfa58f"}, {"id": 5, "codigo": "ANE-1805", "nome": "Elena Anexo", "status": "pendente", "valor": 248.05, "descricao": "Registro sintético de anexo #5 (fábrica)", "origem": "synthetic", "projeto_id": "prj-4971bfa58f"}, {"id": 6, "codigo": "ANE-5123", "nome": "Fábio Anexo", "status": "cancelado", "valor": 111.23, "descricao": "Registro sintético de anexo #6 (fábrica)", "origem": "synthetic", "projeto_id": "prj-4971bfa58f"}, {"id": 7, "codigo": "ANE-1483", "nome": "Gisele Anexo", "status": "cancelado", "valor": 474.83, "descricao": "Registro sintético de anexo #7 (fábrica)", "origem": "synthetic", "projeto_id": "prj-4971bfa58f"}, {"id": 8, "codigo": "ANE-4712", "nome": "Hugo Anexo", "status": "ativo", "valor": 417.12, "descricao": "Registro sintético de anexo #8 (fábrica)", "origem": "synthetic", "projeto_id": "prj-4971bfa58f"}]}''')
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
