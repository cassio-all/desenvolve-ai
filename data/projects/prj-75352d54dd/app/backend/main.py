"""Backend gerado por projeto (FastAPI) — CRUD do domínio sobre o seed.

Implementa o contrato: list/create/get/update/delete por entidade, com validação das
regras de negócio (obrigatórios, valor > 0) e erros em application/problem+json.
"""
from __future__ import annotations

import json
from pathlib import Path

from fastapi import FastAPI, Response
from fastapi.responses import JSONResponse

app = FastAPI(title='Agenda de Clínicas. Problema: recepção e pacientes')

_SEED_EMBEDDED = json.loads(r'''{"colaborador": [{"id": 1, "codigo": "COL-5598", "nome": "Ana Colaborador", "status": "concluido", "valor": 415.98, "descricao": "Registro sintético de colaborador #1 (fábrica)", "origem": "synthetic", "projeto_id": "prj-75352d54dd", "email": "ana.colaborador1@exemplo.local", "papel": "gestor"}, {"id": 2, "codigo": "COL-5484", "nome": "Bruno Colaborador", "status": "ativo", "valor": 404.84, "descricao": "Registro sintético de colaborador #2 (fábrica)", "origem": "synthetic", "projeto_id": "prj-75352d54dd", "email": "bruno.colaborador2@exemplo.local", "papel": "admin"}, {"id": 3, "codigo": "COL-6325", "nome": "Carla Colaborador", "status": "pendente", "valor": 133.25, "descricao": "Registro sintético de colaborador #3 (fábrica)", "origem": "synthetic", "projeto_id": "prj-75352d54dd", "email": "carla.colaborador3@exemplo.local", "papel": "operador"}, {"id": 4, "codigo": "COL-4825", "nome": "Diego Colaborador", "status": "pendente", "valor": 258.25, "descricao": "Registro sintético de colaborador #4 (fábrica)", "origem": "synthetic", "projeto_id": "prj-75352d54dd", "email": "diego.colaborador4@exemplo.local", "papel": "operador"}, {"id": 5, "codigo": "COL-5255", "nome": "Elena Colaborador", "status": "cancelado", "valor": 452.55, "descricao": "Registro sintético de colaborador #5 (fábrica)", "origem": "synthetic", "projeto_id": "prj-75352d54dd", "email": "elena.colaborador5@exemplo.local", "papel": "usuario"}, {"id": 6, "codigo": "COL-9995", "nome": "Fábio Colaborador", "status": "cancelado", "valor": 99.95, "descricao": "Registro sintético de colaborador #6 (fábrica)", "origem": "synthetic", "projeto_id": "prj-75352d54dd", "email": "fábio.colaborador6@exemplo.local", "papel": "usuario"}, {"id": 7, "codigo": "COL-1773", "nome": "Gisele Colaborador", "status": "pendente", "valor": 137.73, "descricao": "Registro sintético de colaborador #7 (fábrica)", "origem": "synthetic", "projeto_id": "prj-75352d54dd", "email": "gisele.colaborador7@exemplo.local", "papel": "operador"}, {"id": 8, "codigo": "COL-8317", "nome": "Hugo Colaborador", "status": "pendente", "valor": 193.17, "descricao": "Registro sintético de colaborador #8 (fábrica)", "origem": "synthetic", "projeto_id": "prj-75352d54dd", "email": "hugo.colaborador8@exemplo.local", "papel": "operador"}], "solicitacao": [{"id": 1, "codigo": "SOL-5919", "nome": "Ana Solicitacao", "status": "cancelado", "valor": 99.19, "descricao": "Registro sintético de solicitacao #1 (fábrica)", "origem": "synthetic", "projeto_id": "prj-75352d54dd", "referencia": "REF-08919", "prioridade": "alta"}, {"id": 2, "codigo": "SOL-2390", "nome": "Bruno Solicitacao", "status": "concluido", "valor": 113.9, "descricao": "Registro sintético de solicitacao #2 (fábrica)", "origem": "synthetic", "projeto_id": "prj-75352d54dd", "referencia": "REF-60390", "prioridade": "media"}, {"id": 3, "codigo": "SOL-6454", "nome": "Carla Solicitacao", "status": "concluido", "valor": 384.54, "descricao": "Registro sintético de solicitacao #3 (fábrica)", "origem": "synthetic", "projeto_id": "prj-75352d54dd", "referencia": "REF-37454", "prioridade": "baixa"}, {"id": 4, "codigo": "SOL-5084", "nome": "Diego Solicitacao", "status": "ativo", "valor": 240.84, "descricao": "Registro sintético de solicitacao #4 (fábrica)", "origem": "synthetic", "projeto_id": "prj-75352d54dd", "referencia": "REF-23084", "prioridade": "media"}, {"id": 5, "codigo": "SOL-7138", "nome": "Elena Solicitacao", "status": "concluido", "valor": 231.38, "descricao": "Registro sintético de solicitacao #5 (fábrica)", "origem": "synthetic", "projeto_id": "prj-75352d54dd", "referencia": "REF-72138", "prioridade": "baixa"}, {"id": 6, "codigo": "SOL-4873", "nome": "Fábio Solicitacao", "status": "pendente", "valor": 258.73, "descricao": "Registro sintético de solicitacao #6 (fábrica)", "origem": "synthetic", "projeto_id": "prj-75352d54dd", "referencia": "REF-74873", "prioridade": "baixa"}, {"id": 7, "codigo": "SOL-5672", "nome": "Gisele Solicitacao", "status": "ativo", "valor": 116.72, "descricao": "Registro sintético de solicitacao #7 (fábrica)", "origem": "synthetic", "projeto_id": "prj-75352d54dd", "referencia": "REF-10672", "prioridade": "media"}, {"id": 8, "codigo": "SOL-3551", "nome": "Hugo Solicitacao", "status": "cancelado", "valor": 175.51, "descricao": "Registro sintético de solicitacao #8 (fábrica)", "origem": "synthetic", "projeto_id": "prj-75352d54dd", "referencia": "REF-16551", "prioridade": "media"}], "aprovacao": [{"id": 1, "codigo": "APR-8953", "nome": "Ana Aprovacao", "status": "pendente", "valor": 389.53, "descricao": "Registro sintético de aprovacao #1 (fábrica)", "origem": "synthetic", "projeto_id": "prj-75352d54dd"}, {"id": 2, "codigo": "APR-2728", "nome": "Bruno Aprovacao", "status": "ativo", "valor": 437.28, "descricao": "Registro sintético de aprovacao #2 (fábrica)", "origem": "synthetic", "projeto_id": "prj-75352d54dd"}, {"id": 3, "codigo": "APR-5781", "nome": "Carla Aprovacao", "status": "pendente", "valor": 507.81, "descricao": "Registro sintético de aprovacao #3 (fábrica)", "origem": "synthetic", "projeto_id": "prj-75352d54dd"}, {"id": 4, "codigo": "APR-9779", "nome": "Diego Aprovacao", "status": "cancelado", "valor": 487.79, "descricao": "Registro sintético de aprovacao #4 (fábrica)", "origem": "synthetic", "projeto_id": "prj-75352d54dd"}, {"id": 5, "codigo": "APR-2445", "nome": "Elena Aprovacao", "status": "pendente", "valor": 314.45, "descricao": "Registro sintético de aprovacao #5 (fábrica)", "origem": "synthetic", "projeto_id": "prj-75352d54dd"}, {"id": 6, "codigo": "APR-1403", "nome": "Fábio Aprovacao", "status": "cancelado", "valor": 464.03, "descricao": "Registro sintético de aprovacao #6 (fábrica)", "origem": "synthetic", "projeto_id": "prj-75352d54dd"}, {"id": 7, "codigo": "APR-6394", "nome": "Gisele Aprovacao", "status": "concluido", "valor": 443.94, "descricao": "Registro sintético de aprovacao #7 (fábrica)", "origem": "synthetic", "projeto_id": "prj-75352d54dd"}, {"id": 8, "codigo": "APR-1045", "nome": "Hugo Aprovacao", "status": "pendente", "valor": 360.45, "descricao": "Registro sintético de aprovacao #8 (fábrica)", "origem": "synthetic", "projeto_id": "prj-75352d54dd"}], "anexo": [{"id": 1, "codigo": "ANE-1490", "nome": "Ana Anexo", "status": "concluido", "valor": 454.9, "descricao": "Registro sintético de anexo #1 (fábrica)", "origem": "synthetic", "projeto_id": "prj-75352d54dd"}, {"id": 2, "codigo": "ANE-5662", "nome": "Bruno Anexo", "status": "concluido", "valor": 36.62, "descricao": "Registro sintético de anexo #2 (fábrica)", "origem": "synthetic", "projeto_id": "prj-75352d54dd"}, {"id": 3, "codigo": "ANE-6003", "nome": "Carla Anexo", "status": "cancelado", "valor": 160.03, "descricao": "Registro sintético de anexo #3 (fábrica)", "origem": "synthetic", "projeto_id": "prj-75352d54dd"}, {"id": 4, "codigo": "ANE-6282", "nome": "Diego Anexo", "status": "concluido", "valor": 252.82, "descricao": "Registro sintético de anexo #4 (fábrica)", "origem": "synthetic", "projeto_id": "prj-75352d54dd"}, {"id": 5, "codigo": "ANE-6565", "nome": "Elena Anexo", "status": "pendente", "valor": 405.65, "descricao": "Registro sintético de anexo #5 (fábrica)", "origem": "synthetic", "projeto_id": "prj-75352d54dd"}, {"id": 6, "codigo": "ANE-3261", "nome": "Fábio Anexo", "status": "pendente", "valor": 322.61, "descricao": "Registro sintético de anexo #6 (fábrica)", "origem": "synthetic", "projeto_id": "prj-75352d54dd"}, {"id": 7, "codigo": "ANE-3527", "nome": "Gisele Anexo", "status": "cancelado", "valor": 75.27, "descricao": "Registro sintético de anexo #7 (fábrica)", "origem": "synthetic", "projeto_id": "prj-75352d54dd"}, {"id": 8, "codigo": "ANE-9602", "nome": "Hugo Anexo", "status": "concluido", "valor": 286.02, "descricao": "Registro sintético de anexo #8 (fábrica)", "origem": "synthetic", "projeto_id": "prj-75352d54dd"}]}''')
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
