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

_SEED_EMBEDDED = json.loads(r'''{"colaborador": [{"id": 1, "codigo": "COL-6985", "nome": "Ana Colaborador", "status": "pendente", "valor": 129.85, "descricao": "Registro sintético de colaborador #1 (fábrica)", "origem": "synthetic", "projeto_id": "prj-e6b929117b", "email": "ana.colaborador1@exemplo.local", "papel": "operador"}, {"id": 2, "codigo": "COL-1886", "nome": "Bruno Colaborador", "status": "concluido", "valor": 28.86, "descricao": "Registro sintético de colaborador #2 (fábrica)", "origem": "synthetic", "projeto_id": "prj-e6b929117b", "email": "bruno.colaborador2@exemplo.local", "papel": "gestor"}, {"id": 3, "codigo": "COL-3521", "nome": "Carla Colaborador", "status": "pendente", "valor": 85.21, "descricao": "Registro sintético de colaborador #3 (fábrica)", "origem": "synthetic", "projeto_id": "prj-e6b929117b", "email": "carla.colaborador3@exemplo.local", "papel": "operador"}, {"id": 4, "codigo": "COL-4077", "nome": "Diego Colaborador", "status": "pendente", "valor": 50.77, "descricao": "Registro sintético de colaborador #4 (fábrica)", "origem": "synthetic", "projeto_id": "prj-e6b929117b", "email": "diego.colaborador4@exemplo.local", "papel": "operador"}, {"id": 5, "codigo": "COL-5820", "nome": "Elena Colaborador", "status": "ativo", "valor": 418.2, "descricao": "Registro sintético de colaborador #5 (fábrica)", "origem": "synthetic", "projeto_id": "prj-e6b929117b", "email": "elena.colaborador5@exemplo.local", "papel": "admin"}, {"id": 6, "codigo": "COL-8188", "nome": "Fábio Colaborador", "status": "ativo", "valor": 231.88, "descricao": "Registro sintético de colaborador #6 (fábrica)", "origem": "synthetic", "projeto_id": "prj-e6b929117b", "email": "fábio.colaborador6@exemplo.local", "papel": "admin"}, {"id": 7, "codigo": "COL-2560", "nome": "Gisele Colaborador", "status": "ativo", "valor": 265.6, "descricao": "Registro sintético de colaborador #7 (fábrica)", "origem": "synthetic", "projeto_id": "prj-e6b929117b", "email": "gisele.colaborador7@exemplo.local", "papel": "admin"}, {"id": 8, "codigo": "COL-7831", "nome": "Hugo Colaborador", "status": "cancelado", "valor": 78.31, "descricao": "Registro sintético de colaborador #8 (fábrica)", "origem": "synthetic", "projeto_id": "prj-e6b929117b", "email": "hugo.colaborador8@exemplo.local", "papel": "usuario"}], "solicitacao": [{"id": 1, "codigo": "SOL-9918", "nome": "Ana Solicitacao", "status": "concluido", "valor": 179.18, "descricao": "Registro sintético de solicitacao #1 (fábrica)", "origem": "synthetic", "projeto_id": "prj-e6b929117b", "referencia": "REF-66918", "prioridade": "alta"}, {"id": 2, "codigo": "SOL-7644", "nome": "Bruno Solicitacao", "status": "ativo", "valor": 436.44, "descricao": "Registro sintético de solicitacao #2 (fábrica)", "origem": "synthetic", "projeto_id": "prj-e6b929117b", "referencia": "REF-92644", "prioridade": "alta"}, {"id": 3, "codigo": "SOL-5703", "nome": "Carla Solicitacao", "status": "cancelado", "valor": 37.03, "descricao": "Registro sintético de solicitacao #3 (fábrica)", "origem": "synthetic", "projeto_id": "prj-e6b929117b", "referencia": "REF-52703", "prioridade": "alta"}, {"id": 4, "codigo": "SOL-7297", "nome": "Diego Solicitacao", "status": "pendente", "valor": 132.97, "descricao": "Registro sintético de solicitacao #4 (fábrica)", "origem": "synthetic", "projeto_id": "prj-e6b929117b", "referencia": "REF-12297", "prioridade": "baixa"}, {"id": 5, "codigo": "SOL-2076", "nome": "Elena Solicitacao", "status": "ativo", "valor": 100.76, "descricao": "Registro sintético de solicitacao #5 (fábrica)", "origem": "synthetic", "projeto_id": "prj-e6b929117b", "referencia": "REF-09076", "prioridade": "alta"}, {"id": 6, "codigo": "SOL-3365", "nome": "Fábio Solicitacao", "status": "pendente", "valor": 83.65, "descricao": "Registro sintético de solicitacao #6 (fábrica)", "origem": "synthetic", "projeto_id": "prj-e6b929117b", "referencia": "REF-57365", "prioridade": "media"}, {"id": 7, "codigo": "SOL-3512", "nome": "Gisele Solicitacao", "status": "ativo", "valor": 185.12, "descricao": "Registro sintético de solicitacao #7 (fábrica)", "origem": "synthetic", "projeto_id": "prj-e6b929117b", "referencia": "REF-17512", "prioridade": "media"}, {"id": 8, "codigo": "SOL-7850", "nome": "Hugo Solicitacao", "status": "concluido", "valor": 488.5, "descricao": "Registro sintético de solicitacao #8 (fábrica)", "origem": "synthetic", "projeto_id": "prj-e6b929117b", "referencia": "REF-47850", "prioridade": "media"}], "aprovacao": [{"id": 1, "codigo": "APR-8534", "nome": "Ana Aprovacao", "status": "concluido", "valor": 175.34, "descricao": "Registro sintético de aprovacao #1 (fábrica)", "origem": "synthetic", "projeto_id": "prj-e6b929117b"}, {"id": 2, "codigo": "APR-9557", "nome": "Bruno Aprovacao", "status": "pendente", "valor": 15.57, "descricao": "Registro sintético de aprovacao #2 (fábrica)", "origem": "synthetic", "projeto_id": "prj-e6b929117b"}, {"id": 3, "codigo": "APR-7690", "nome": "Carla Aprovacao", "status": "concluido", "valor": 506.9, "descricao": "Registro sintético de aprovacao #3 (fábrica)", "origem": "synthetic", "projeto_id": "prj-e6b929117b"}, {"id": 4, "codigo": "APR-1341", "nome": "Diego Aprovacao", "status": "pendente", "valor": 453.41, "descricao": "Registro sintético de aprovacao #4 (fábrica)", "origem": "synthetic", "projeto_id": "prj-e6b929117b"}, {"id": 5, "codigo": "APR-7631", "nome": "Elena Aprovacao", "status": "cancelado", "valor": 386.31, "descricao": "Registro sintético de aprovacao #5 (fábrica)", "origem": "synthetic", "projeto_id": "prj-e6b929117b"}, {"id": 6, "codigo": "APR-3482", "nome": "Fábio Aprovacao", "status": "concluido", "valor": 14.82, "descricao": "Registro sintético de aprovacao #6 (fábrica)", "origem": "synthetic", "projeto_id": "prj-e6b929117b"}, {"id": 7, "codigo": "APR-3941", "nome": "Gisele Aprovacao", "status": "pendente", "valor": 169.41, "descricao": "Registro sintético de aprovacao #7 (fábrica)", "origem": "synthetic", "projeto_id": "prj-e6b929117b"}, {"id": 8, "codigo": "APR-1695", "nome": "Hugo Aprovacao", "status": "cancelado", "valor": 306.95, "descricao": "Registro sintético de aprovacao #8 (fábrica)", "origem": "synthetic", "projeto_id": "prj-e6b929117b"}], "anexo": [{"id": 1, "codigo": "ANE-4419", "nome": "Ana Anexo", "status": "cancelado", "valor": 474.19, "descricao": "Registro sintético de anexo #1 (fábrica)", "origem": "synthetic", "projeto_id": "prj-e6b929117b"}, {"id": 2, "codigo": "ANE-9301", "nome": "Bruno Anexo", "status": "pendente", "valor": 383.01, "descricao": "Registro sintético de anexo #2 (fábrica)", "origem": "synthetic", "projeto_id": "prj-e6b929117b"}, {"id": 3, "codigo": "ANE-1656", "nome": "Carla Anexo", "status": "ativo", "valor": 336.56, "descricao": "Registro sintético de anexo #3 (fábrica)", "origem": "synthetic", "projeto_id": "prj-e6b929117b"}, {"id": 4, "codigo": "ANE-5304", "nome": "Diego Anexo", "status": "ativo", "valor": 133.04, "descricao": "Registro sintético de anexo #4 (fábrica)", "origem": "synthetic", "projeto_id": "prj-e6b929117b"}, {"id": 5, "codigo": "ANE-6403", "nome": "Elena Anexo", "status": "cancelado", "valor": 164.03, "descricao": "Registro sintético de anexo #5 (fábrica)", "origem": "synthetic", "projeto_id": "prj-e6b929117b"}, {"id": 6, "codigo": "ANE-6641", "nome": "Fábio Anexo", "status": "pendente", "valor": 156.41, "descricao": "Registro sintético de anexo #6 (fábrica)", "origem": "synthetic", "projeto_id": "prj-e6b929117b"}, {"id": 7, "codigo": "ANE-4189", "nome": "Gisele Anexo", "status": "pendente", "valor": 451.89, "descricao": "Registro sintético de anexo #7 (fábrica)", "origem": "synthetic", "projeto_id": "prj-e6b929117b"}, {"id": 8, "codigo": "ANE-5111", "nome": "Hugo Anexo", "status": "cancelado", "valor": 201.11, "descricao": "Registro sintético de anexo #8 (fábrica)", "origem": "synthetic", "projeto_id": "prj-e6b929117b"}]}''')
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
