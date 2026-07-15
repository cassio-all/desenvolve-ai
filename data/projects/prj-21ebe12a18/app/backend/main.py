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

_SEED_EMBEDDED = json.loads(r'''{"colaborador": [{"id": 1, "codigo": "COL-3931", "nome": "Ana Colaborador", "status": "cancelado", "valor": 319.31, "descricao": "Registro sintético de colaborador #1 (fábrica)", "origem": "synthetic", "projeto_id": "prj-21ebe12a18", "email": "ana.colaborador1@exemplo.local", "papel": "usuario"}, {"id": 2, "codigo": "COL-8331", "nome": "Bruno Colaborador", "status": "cancelado", "valor": 423.31, "descricao": "Registro sintético de colaborador #2 (fábrica)", "origem": "synthetic", "projeto_id": "prj-21ebe12a18", "email": "bruno.colaborador2@exemplo.local", "papel": "usuario"}, {"id": 3, "codigo": "COL-9957", "nome": "Carla Colaborador", "status": "pendente", "valor": 189.57, "descricao": "Registro sintético de colaborador #3 (fábrica)", "origem": "synthetic", "projeto_id": "prj-21ebe12a18", "email": "carla.colaborador3@exemplo.local", "papel": "operador"}, {"id": 4, "codigo": "COL-9914", "nome": "Diego Colaborador", "status": "concluido", "valor": 59.14, "descricao": "Registro sintético de colaborador #4 (fábrica)", "origem": "synthetic", "projeto_id": "prj-21ebe12a18", "email": "diego.colaborador4@exemplo.local", "papel": "gestor"}, {"id": 5, "codigo": "COL-5029", "nome": "Elena Colaborador", "status": "pendente", "valor": 270.29, "descricao": "Registro sintético de colaborador #5 (fábrica)", "origem": "synthetic", "projeto_id": "prj-21ebe12a18", "email": "elena.colaborador5@exemplo.local", "papel": "operador"}, {"id": 6, "codigo": "COL-3433", "nome": "Fábio Colaborador", "status": "pendente", "valor": 74.33, "descricao": "Registro sintético de colaborador #6 (fábrica)", "origem": "synthetic", "projeto_id": "prj-21ebe12a18", "email": "fábio.colaborador6@exemplo.local", "papel": "operador"}, {"id": 7, "codigo": "COL-5635", "nome": "Gisele Colaborador", "status": "cancelado", "valor": 26.35, "descricao": "Registro sintético de colaborador #7 (fábrica)", "origem": "synthetic", "projeto_id": "prj-21ebe12a18", "email": "gisele.colaborador7@exemplo.local", "papel": "usuario"}, {"id": 8, "codigo": "COL-5439", "nome": "Hugo Colaborador", "status": "cancelado", "valor": 404.39, "descricao": "Registro sintético de colaborador #8 (fábrica)", "origem": "synthetic", "projeto_id": "prj-21ebe12a18", "email": "hugo.colaborador8@exemplo.local", "papel": "usuario"}], "solicitacao": [{"id": 1, "codigo": "SOL-3734", "nome": "Ana Solicitacao", "status": "concluido", "valor": 257.34, "descricao": "Registro sintético de solicitacao #1 (fábrica)", "origem": "synthetic", "projeto_id": "prj-21ebe12a18", "referencia": "REF-24734", "prioridade": "media"}, {"id": 2, "codigo": "SOL-7351", "nome": "Bruno Solicitacao", "status": "cancelado", "valor": 293.51, "descricao": "Registro sintético de solicitacao #2 (fábrica)", "origem": "synthetic", "projeto_id": "prj-21ebe12a18", "referencia": "REF-28351", "prioridade": "baixa"}, {"id": 3, "codigo": "SOL-2416", "nome": "Carla Solicitacao", "status": "ativo", "valor": 454.16, "descricao": "Registro sintético de solicitacao #3 (fábrica)", "origem": "synthetic", "projeto_id": "prj-21ebe12a18", "referencia": "REF-94416", "prioridade": "baixa"}, {"id": 4, "codigo": "SOL-7493", "nome": "Diego Solicitacao", "status": "pendente", "valor": 144.93, "descricao": "Registro sintético de solicitacao #4 (fábrica)", "origem": "synthetic", "projeto_id": "prj-21ebe12a18", "referencia": "REF-63493", "prioridade": "media"}, {"id": 5, "codigo": "SOL-3016", "nome": "Elena Solicitacao", "status": "ativo", "valor": 480.16, "descricao": "Registro sintético de solicitacao #5 (fábrica)", "origem": "synthetic", "projeto_id": "prj-21ebe12a18", "referencia": "REF-97016", "prioridade": "baixa"}, {"id": 6, "codigo": "SOL-3618", "nome": "Fábio Solicitacao", "status": "concluido", "valor": 416.18, "descricao": "Registro sintético de solicitacao #6 (fábrica)", "origem": "synthetic", "projeto_id": "prj-21ebe12a18", "referencia": "REF-40618", "prioridade": "alta"}, {"id": 7, "codigo": "SOL-7603", "nome": "Gisele Solicitacao", "status": "cancelado", "valor": 56.03, "descricao": "Registro sintético de solicitacao #7 (fábrica)", "origem": "synthetic", "projeto_id": "prj-21ebe12a18", "referencia": "REF-54603", "prioridade": "baixa"}, {"id": 8, "codigo": "SOL-9067", "nome": "Hugo Solicitacao", "status": "cancelado", "valor": 10.67, "descricao": "Registro sintético de solicitacao #8 (fábrica)", "origem": "synthetic", "projeto_id": "prj-21ebe12a18", "referencia": "REF-00067", "prioridade": "baixa"}], "aprovacao": [{"id": 1, "codigo": "APR-8205", "nome": "Ana Aprovacao", "status": "pendente", "valor": 302.05, "descricao": "Registro sintético de aprovacao #1 (fábrica)", "origem": "synthetic", "projeto_id": "prj-21ebe12a18"}, {"id": 2, "codigo": "APR-3168", "nome": "Bruno Aprovacao", "status": "ativo", "valor": 321.68, "descricao": "Registro sintético de aprovacao #2 (fábrica)", "origem": "synthetic", "projeto_id": "prj-21ebe12a18"}, {"id": 3, "codigo": "APR-4920", "nome": "Carla Aprovacao", "status": "ativo", "valor": 29.2, "descricao": "Registro sintético de aprovacao #3 (fábrica)", "origem": "synthetic", "projeto_id": "prj-21ebe12a18"}, {"id": 4, "codigo": "APR-7396", "nome": "Diego Aprovacao", "status": "ativo", "valor": 273.96, "descricao": "Registro sintético de aprovacao #4 (fábrica)", "origem": "synthetic", "projeto_id": "prj-21ebe12a18"}, {"id": 5, "codigo": "APR-3680", "nome": "Elena Aprovacao", "status": "ativo", "valor": 416.8, "descricao": "Registro sintético de aprovacao #5 (fábrica)", "origem": "synthetic", "projeto_id": "prj-21ebe12a18"}, {"id": 6, "codigo": "APR-1959", "nome": "Fábio Aprovacao", "status": "cancelado", "valor": 169.59, "descricao": "Registro sintético de aprovacao #6 (fábrica)", "origem": "synthetic", "projeto_id": "prj-21ebe12a18"}, {"id": 7, "codigo": "APR-4877", "nome": "Gisele Aprovacao", "status": "pendente", "valor": 418.77, "descricao": "Registro sintético de aprovacao #7 (fábrica)", "origem": "synthetic", "projeto_id": "prj-21ebe12a18"}, {"id": 8, "codigo": "APR-7904", "nome": "Hugo Aprovacao", "status": "ativo", "valor": 429.04, "descricao": "Registro sintético de aprovacao #8 (fábrica)", "origem": "synthetic", "projeto_id": "prj-21ebe12a18"}], "anexo": [{"id": 1, "codigo": "ANE-5171", "nome": "Ana Anexo", "status": "cancelado", "valor": 461.71, "descricao": "Registro sintético de anexo #1 (fábrica)", "origem": "synthetic", "projeto_id": "prj-21ebe12a18"}, {"id": 2, "codigo": "ANE-6237", "nome": "Bruno Anexo", "status": "pendente", "valor": 162.37, "descricao": "Registro sintético de anexo #2 (fábrica)", "origem": "synthetic", "projeto_id": "prj-21ebe12a18"}, {"id": 3, "codigo": "ANE-5769", "nome": "Carla Anexo", "status": "pendente", "valor": 147.69, "descricao": "Registro sintético de anexo #3 (fábrica)", "origem": "synthetic", "projeto_id": "prj-21ebe12a18"}, {"id": 4, "codigo": "ANE-5836", "nome": "Diego Anexo", "status": "ativo", "valor": 278.36, "descricao": "Registro sintético de anexo #4 (fábrica)", "origem": "synthetic", "projeto_id": "prj-21ebe12a18"}, {"id": 5, "codigo": "ANE-3223", "nome": "Elena Anexo", "status": "cancelado", "valor": 322.23, "descricao": "Registro sintético de anexo #5 (fábrica)", "origem": "synthetic", "projeto_id": "prj-21ebe12a18"}, {"id": 6, "codigo": "ANE-6883", "nome": "Fábio Anexo", "status": "cancelado", "valor": 138.83, "descricao": "Registro sintético de anexo #6 (fábrica)", "origem": "synthetic", "projeto_id": "prj-21ebe12a18"}, {"id": 7, "codigo": "ANE-2431", "nome": "Gisele Anexo", "status": "cancelado", "valor": 384.31, "descricao": "Registro sintético de anexo #7 (fábrica)", "origem": "synthetic", "projeto_id": "prj-21ebe12a18"}, {"id": 8, "codigo": "ANE-5030", "nome": "Hugo Anexo", "status": "concluido", "valor": 120.3, "descricao": "Registro sintético de anexo #8 (fábrica)", "origem": "synthetic", "projeto_id": "prj-21ebe12a18"}]}''')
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
