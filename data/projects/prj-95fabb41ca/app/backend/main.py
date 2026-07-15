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

_SEED_EMBEDDED = json.loads(r'''{"colaborador": [{"id": 1, "codigo": "COL-4036", "nome": "Ana Colaborador", "status": "ativo", "valor": 110.36, "descricao": "Registro sintético de colaborador #1 (fábrica)", "origem": "synthetic", "projeto_id": "prj-95fabb41ca", "email": "ana.colaborador1@exemplo.local", "papel": "admin"}, {"id": 2, "codigo": "COL-6576", "nome": "Bruno Colaborador", "status": "ativo", "valor": 285.76, "descricao": "Registro sintético de colaborador #2 (fábrica)", "origem": "synthetic", "projeto_id": "prj-95fabb41ca", "email": "bruno.colaborador2@exemplo.local", "papel": "admin"}, {"id": 3, "codigo": "COL-6830", "nome": "Carla Colaborador", "status": "concluido", "valor": 308.3, "descricao": "Registro sintético de colaborador #3 (fábrica)", "origem": "synthetic", "projeto_id": "prj-95fabb41ca", "email": "carla.colaborador3@exemplo.local", "papel": "gestor"}, {"id": 4, "codigo": "COL-4064", "nome": "Diego Colaborador", "status": "ativo", "valor": 190.64, "descricao": "Registro sintético de colaborador #4 (fábrica)", "origem": "synthetic", "projeto_id": "prj-95fabb41ca", "email": "diego.colaborador4@exemplo.local", "papel": "admin"}, {"id": 5, "codigo": "COL-1813", "nome": "Elena Colaborador", "status": "pendente", "valor": 508.13, "descricao": "Registro sintético de colaborador #5 (fábrica)", "origem": "synthetic", "projeto_id": "prj-95fabb41ca", "email": "elena.colaborador5@exemplo.local", "papel": "operador"}, {"id": 6, "codigo": "COL-4961", "nome": "Fábio Colaborador", "status": "pendente", "valor": 309.61, "descricao": "Registro sintético de colaborador #6 (fábrica)", "origem": "synthetic", "projeto_id": "prj-95fabb41ca", "email": "fábio.colaborador6@exemplo.local", "papel": "operador"}, {"id": 7, "codigo": "COL-1089", "nome": "Gisele Colaborador", "status": "pendente", "valor": 320.89, "descricao": "Registro sintético de colaborador #7 (fábrica)", "origem": "synthetic", "projeto_id": "prj-95fabb41ca", "email": "gisele.colaborador7@exemplo.local", "papel": "operador"}, {"id": 8, "codigo": "COL-8306", "nome": "Hugo Colaborador", "status": "concluido", "valor": 53.06, "descricao": "Registro sintético de colaborador #8 (fábrica)", "origem": "synthetic", "projeto_id": "prj-95fabb41ca", "email": "hugo.colaborador8@exemplo.local", "papel": "gestor"}], "solicitacao": [{"id": 1, "codigo": "SOL-3086", "nome": "Ana Solicitacao", "status": "concluido", "valor": 80.86, "descricao": "Registro sintético de solicitacao #1 (fábrica)", "origem": "synthetic", "projeto_id": "prj-95fabb41ca", "referencia": "REF-07086", "prioridade": "media"}, {"id": 2, "codigo": "SOL-6212", "nome": "Bruno Solicitacao", "status": "ativo", "valor": 432.12, "descricao": "Registro sintético de solicitacao #2 (fábrica)", "origem": "synthetic", "projeto_id": "prj-95fabb41ca", "referencia": "REF-92212", "prioridade": "media"}, {"id": 3, "codigo": "SOL-9689", "nome": "Carla Solicitacao", "status": "pendente", "valor": 396.89, "descricao": "Registro sintético de solicitacao #3 (fábrica)", "origem": "synthetic", "projeto_id": "prj-95fabb41ca", "referencia": "REF-38689", "prioridade": "media"}, {"id": 4, "codigo": "SOL-1652", "nome": "Diego Solicitacao", "status": "ativo", "valor": 496.52, "descricao": "Registro sintético de solicitacao #4 (fábrica)", "origem": "synthetic", "projeto_id": "prj-95fabb41ca", "referencia": "REF-48652", "prioridade": "media"}, {"id": 5, "codigo": "SOL-7121", "nome": "Elena Solicitacao", "status": "pendente", "valor": 431.21, "descricao": "Registro sintético de solicitacao #5 (fábrica)", "origem": "synthetic", "projeto_id": "prj-95fabb41ca", "referencia": "REF-42121", "prioridade": "media"}, {"id": 6, "codigo": "SOL-7567", "nome": "Fábio Solicitacao", "status": "cancelado", "valor": 85.67, "descricao": "Registro sintético de solicitacao #6 (fábrica)", "origem": "synthetic", "projeto_id": "prj-95fabb41ca", "referencia": "REF-57567", "prioridade": "baixa"}, {"id": 7, "codigo": "SOL-1056", "nome": "Gisele Solicitacao", "status": "ativo", "valor": 240.56, "descricao": "Registro sintético de solicitacao #7 (fábrica)", "origem": "synthetic", "projeto_id": "prj-95fabb41ca", "referencia": "REF-73056", "prioridade": "alta"}, {"id": 8, "codigo": "SOL-5963", "nome": "Hugo Solicitacao", "status": "cancelado", "valor": 99.63, "descricao": "Registro sintético de solicitacao #8 (fábrica)", "origem": "synthetic", "projeto_id": "prj-95fabb41ca", "referencia": "REF-08963", "prioridade": "media"}], "aprovacao": [{"id": 1, "codigo": "APR-7024", "nome": "Ana Aprovacao", "status": "ativo", "valor": 40.24, "descricao": "Registro sintético de aprovacao #1 (fábrica)", "origem": "synthetic", "projeto_id": "prj-95fabb41ca"}, {"id": 2, "codigo": "APR-5591", "nome": "Bruno Aprovacao", "status": "cancelado", "valor": 475.91, "descricao": "Registro sintético de aprovacao #2 (fábrica)", "origem": "synthetic", "projeto_id": "prj-95fabb41ca"}, {"id": 3, "codigo": "APR-3676", "nome": "Carla Aprovacao", "status": "ativo", "valor": 166.76, "descricao": "Registro sintético de aprovacao #3 (fábrica)", "origem": "synthetic", "projeto_id": "prj-95fabb41ca"}, {"id": 4, "codigo": "APR-7508", "nome": "Diego Aprovacao", "status": "ativo", "valor": 95.08, "descricao": "Registro sintético de aprovacao #4 (fábrica)", "origem": "synthetic", "projeto_id": "prj-95fabb41ca"}, {"id": 5, "codigo": "APR-4968", "nome": "Elena Aprovacao", "status": "ativo", "valor": 199.68, "descricao": "Registro sintético de aprovacao #5 (fábrica)", "origem": "synthetic", "projeto_id": "prj-95fabb41ca"}, {"id": 6, "codigo": "APR-2828", "nome": "Fábio Aprovacao", "status": "ativo", "valor": 438.28, "descricao": "Registro sintético de aprovacao #6 (fábrica)", "origem": "synthetic", "projeto_id": "prj-95fabb41ca"}, {"id": 7, "codigo": "APR-1364", "nome": "Gisele Aprovacao", "status": "ativo", "valor": 453.64, "descricao": "Registro sintético de aprovacao #7 (fábrica)", "origem": "synthetic", "projeto_id": "prj-95fabb41ca"}, {"id": 8, "codigo": "APR-1423", "nome": "Hugo Aprovacao", "status": "cancelado", "valor": 474.23, "descricao": "Registro sintético de aprovacao #8 (fábrica)", "origem": "synthetic", "projeto_id": "prj-95fabb41ca"}], "anexo": [{"id": 1, "codigo": "ANE-6973", "nome": "Ana Anexo", "status": "pendente", "valor": 59.73, "descricao": "Registro sintético de anexo #1 (fábrica)", "origem": "synthetic", "projeto_id": "prj-95fabb41ca"}, {"id": 2, "codigo": "ANE-3541", "nome": "Bruno Anexo", "status": "pendente", "valor": 195.41, "descricao": "Registro sintético de anexo #2 (fábrica)", "origem": "synthetic", "projeto_id": "prj-95fabb41ca"}, {"id": 3, "codigo": "ANE-3297", "nome": "Carla Anexo", "status": "pendente", "valor": 282.97, "descricao": "Registro sintético de anexo #3 (fábrica)", "origem": "synthetic", "projeto_id": "prj-95fabb41ca"}, {"id": 4, "codigo": "ANE-5544", "nome": "Diego Anexo", "status": "ativo", "valor": 295.44, "descricao": "Registro sintético de anexo #4 (fábrica)", "origem": "synthetic", "projeto_id": "prj-95fabb41ca"}, {"id": 5, "codigo": "ANE-6600", "nome": "Elena Anexo", "status": "ativo", "valor": 386.0, "descricao": "Registro sintético de anexo #5 (fábrica)", "origem": "synthetic", "projeto_id": "prj-95fabb41ca"}, {"id": 6, "codigo": "ANE-1534", "nome": "Fábio Anexo", "status": "concluido", "valor": 335.34, "descricao": "Registro sintético de anexo #6 (fábrica)", "origem": "synthetic", "projeto_id": "prj-95fabb41ca"}, {"id": 7, "codigo": "ANE-1146", "nome": "Gisele Anexo", "status": "concluido", "valor": 201.46, "descricao": "Registro sintético de anexo #7 (fábrica)", "origem": "synthetic", "projeto_id": "prj-95fabb41ca"}, {"id": 8, "codigo": "ANE-1176", "nome": "Hugo Anexo", "status": "ativo", "valor": 321.76, "descricao": "Registro sintético de anexo #8 (fábrica)", "origem": "synthetic", "projeto_id": "prj-95fabb41ca"}]}''')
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
