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

_SEED_EMBEDDED = json.loads(r'''{"colaborador": [{"id": 1, "codigo": "COL-4327", "nome": "Ana Colaborador", "status": "cancelado", "valor": 273.27, "descricao": "Registro sintético de colaborador #1 (fábrica)", "origem": "synthetic", "projeto_id": "prj-484c110a72", "email": "ana.colaborador1@exemplo.local", "papel": "usuario"}, {"id": 2, "codigo": "COL-2569", "nome": "Bruno Colaborador", "status": "pendente", "valor": 505.69, "descricao": "Registro sintético de colaborador #2 (fábrica)", "origem": "synthetic", "projeto_id": "prj-484c110a72", "email": "bruno.colaborador2@exemplo.local", "papel": "operador"}, {"id": 3, "codigo": "COL-8858", "nome": "Carla Colaborador", "status": "concluido", "valor": 498.58, "descricao": "Registro sintético de colaborador #3 (fábrica)", "origem": "synthetic", "projeto_id": "prj-484c110a72", "email": "carla.colaborador3@exemplo.local", "papel": "gestor"}, {"id": 4, "codigo": "COL-3216", "nome": "Diego Colaborador", "status": "ativo", "valor": 382.16, "descricao": "Registro sintético de colaborador #4 (fábrica)", "origem": "synthetic", "projeto_id": "prj-484c110a72", "email": "diego.colaborador4@exemplo.local", "papel": "admin"}, {"id": 5, "codigo": "COL-2859", "nome": "Elena Colaborador", "status": "cancelado", "valor": 238.59, "descricao": "Registro sintético de colaborador #5 (fábrica)", "origem": "synthetic", "projeto_id": "prj-484c110a72", "email": "elena.colaborador5@exemplo.local", "papel": "usuario"}, {"id": 6, "codigo": "COL-4150", "nome": "Fábio Colaborador", "status": "concluido", "valor": 201.5, "descricao": "Registro sintético de colaborador #6 (fábrica)", "origem": "synthetic", "projeto_id": "prj-484c110a72", "email": "fábio.colaborador6@exemplo.local", "papel": "gestor"}, {"id": 7, "codigo": "COL-5233", "nome": "Gisele Colaborador", "status": "pendente", "valor": 32.33, "descricao": "Registro sintético de colaborador #7 (fábrica)", "origem": "synthetic", "projeto_id": "prj-484c110a72", "email": "gisele.colaborador7@exemplo.local", "papel": "operador"}, {"id": 8, "codigo": "COL-6054", "nome": "Hugo Colaborador", "status": "concluido", "valor": 190.54, "descricao": "Registro sintético de colaborador #8 (fábrica)", "origem": "synthetic", "projeto_id": "prj-484c110a72", "email": "hugo.colaborador8@exemplo.local", "papel": "gestor"}], "solicitacao": [{"id": 1, "codigo": "SOL-2340", "nome": "Ana Solicitacao", "status": "ativo", "valor": 453.4, "descricao": "Registro sintético de solicitacao #1 (fábrica)", "origem": "synthetic", "projeto_id": "prj-484c110a72", "referencia": "REF-94340", "prioridade": "alta"}, {"id": 2, "codigo": "SOL-4597", "nome": "Bruno Solicitacao", "status": "pendente", "valor": 325.97, "descricao": "Registro sintético de solicitacao #2 (fábrica)", "origem": "synthetic", "projeto_id": "prj-484c110a72", "referencia": "REF-31597", "prioridade": "baixa"}, {"id": 3, "codigo": "SOL-6831", "nome": "Carla Solicitacao", "status": "cancelado", "valor": 508.31, "descricao": "Registro sintético de solicitacao #3 (fábrica)", "origem": "synthetic", "projeto_id": "prj-484c110a72", "referencia": "REF-99831", "prioridade": "alta"}, {"id": 4, "codigo": "SOL-4558", "nome": "Diego Solicitacao", "status": "concluido", "valor": 485.58, "descricao": "Registro sintético de solicitacao #4 (fábrica)", "origem": "synthetic", "projeto_id": "prj-484c110a72", "referencia": "REF-97558", "prioridade": "baixa"}, {"id": 5, "codigo": "SOL-6341", "nome": "Elena Solicitacao", "status": "pendente", "valor": 83.41, "descricao": "Registro sintético de solicitacao #5 (fábrica)", "origem": "synthetic", "projeto_id": "prj-484c110a72", "referencia": "REF-57341", "prioridade": "media"}, {"id": 6, "codigo": "SOL-9812", "nome": "Fábio Solicitacao", "status": "ativo", "valor": 428.12, "descricao": "Registro sintético de solicitacao #6 (fábrica)", "origem": "synthetic", "projeto_id": "prj-484c110a72", "referencia": "REF-91812", "prioridade": "media"}, {"id": 7, "codigo": "SOL-6793", "nome": "Gisele Solicitacao", "status": "pendente", "valor": 197.93, "descricao": "Registro sintético de solicitacao #7 (fábrica)", "origem": "synthetic", "projeto_id": "prj-484c110a72", "referencia": "REF-68793", "prioridade": "baixa"}, {"id": 8, "codigo": "SOL-8511", "nome": "Hugo Solicitacao", "status": "cancelado", "valor": 95.11, "descricao": "Registro sintético de solicitacao #8 (fábrica)", "origem": "synthetic", "projeto_id": "prj-484c110a72", "referencia": "REF-58511", "prioridade": "alta"}], "aprovacao": [{"id": 1, "codigo": "APR-8238", "nome": "Ana Aprovacao", "status": "concluido", "valor": 262.38, "descricao": "Registro sintético de aprovacao #1 (fábrica)", "origem": "synthetic", "projeto_id": "prj-484c110a72"}, {"id": 2, "codigo": "APR-1521", "nome": "Bruno Aprovacao", "status": "pendente", "valor": 125.21, "descricao": "Registro sintético de aprovacao #2 (fábrica)", "origem": "synthetic", "projeto_id": "prj-484c110a72"}, {"id": 3, "codigo": "APR-2504", "nome": "Carla Aprovacao", "status": "ativo", "valor": 55.04, "descricao": "Registro sintético de aprovacao #3 (fábrica)", "origem": "synthetic", "projeto_id": "prj-484c110a72"}, {"id": 4, "codigo": "APR-4667", "nome": "Diego Aprovacao", "status": "cancelado", "valor": 266.67, "descricao": "Registro sintético de aprovacao #4 (fábrica)", "origem": "synthetic", "projeto_id": "prj-484c110a72"}, {"id": 5, "codigo": "APR-5477", "nome": "Elena Aprovacao", "status": "pendente", "valor": 24.77, "descricao": "Registro sintético de aprovacao #5 (fábrica)", "origem": "synthetic", "projeto_id": "prj-484c110a72"}, {"id": 6, "codigo": "APR-4050", "nome": "Fábio Aprovacao", "status": "concluido", "valor": 370.5, "descricao": "Registro sintético de aprovacao #6 (fábrica)", "origem": "synthetic", "projeto_id": "prj-484c110a72"}, {"id": 7, "codigo": "APR-1867", "nome": "Gisele Aprovacao", "status": "cancelado", "valor": 498.67, "descricao": "Registro sintético de aprovacao #7 (fábrica)", "origem": "synthetic", "projeto_id": "prj-484c110a72"}, {"id": 8, "codigo": "APR-6961", "nome": "Hugo Aprovacao", "status": "pendente", "valor": 269.61, "descricao": "Registro sintético de aprovacao #8 (fábrica)", "origem": "synthetic", "projeto_id": "prj-484c110a72"}], "anexo": [{"id": 1, "codigo": "ANE-9917", "nome": "Ana Anexo", "status": "pendente", "valor": 309.17, "descricao": "Registro sintético de anexo #1 (fábrica)", "origem": "synthetic", "projeto_id": "prj-484c110a72"}, {"id": 2, "codigo": "ANE-4489", "nome": "Bruno Anexo", "status": "pendente", "valor": 94.89, "descricao": "Registro sintético de anexo #2 (fábrica)", "origem": "synthetic", "projeto_id": "prj-484c110a72"}, {"id": 3, "codigo": "ANE-6171", "nome": "Carla Anexo", "status": "cancelado", "valor": 121.71, "descricao": "Registro sintético de anexo #3 (fábrica)", "origem": "synthetic", "projeto_id": "prj-484c110a72"}, {"id": 4, "codigo": "ANE-5342", "nome": "Diego Anexo", "status": "concluido", "valor": 53.42, "descricao": "Registro sintético de anexo #4 (fábrica)", "origem": "synthetic", "projeto_id": "prj-484c110a72"}, {"id": 5, "codigo": "ANE-1682", "nome": "Elena Anexo", "status": "concluido", "valor": 156.82, "descricao": "Registro sintético de anexo #5 (fábrica)", "origem": "synthetic", "projeto_id": "prj-484c110a72"}, {"id": 6, "codigo": "ANE-4605", "nome": "Fábio Anexo", "status": "pendente", "valor": 206.05, "descricao": "Registro sintético de anexo #6 (fábrica)", "origem": "synthetic", "projeto_id": "prj-484c110a72"}, {"id": 7, "codigo": "ANE-1896", "nome": "Gisele Anexo", "status": "ativo", "valor": 18.96, "descricao": "Registro sintético de anexo #7 (fábrica)", "origem": "synthetic", "projeto_id": "prj-484c110a72"}, {"id": 8, "codigo": "ANE-6650", "nome": "Hugo Anexo", "status": "concluido", "valor": 196.5, "descricao": "Registro sintético de anexo #8 (fábrica)", "origem": "synthetic", "projeto_id": "prj-484c110a72"}]}''')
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
