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

_SEED_EMBEDDED = json.loads(r'''{"colaborador": [{"id": 1, "codigo": "COL-8380", "nome": "Ana Colaborador", "status": "ativo", "valor": 353.8, "descricao": "Registro sintético de colaborador #1 (fábrica)", "origem": "synthetic", "projeto_id": "prj-b0aae376ae", "email": "ana.colaborador1@exemplo.local", "papel": "admin"}, {"id": 2, "codigo": "COL-7597", "nome": "Bruno Colaborador", "status": "pendente", "valor": 265.97, "descricao": "Registro sintético de colaborador #2 (fábrica)", "origem": "synthetic", "projeto_id": "prj-b0aae376ae", "email": "bruno.colaborador2@exemplo.local", "papel": "operador"}, {"id": 3, "codigo": "COL-6078", "nome": "Carla Colaborador", "status": "concluido", "valor": 100.78, "descricao": "Registro sintético de colaborador #3 (fábrica)", "origem": "synthetic", "projeto_id": "prj-b0aae376ae", "email": "carla.colaborador3@exemplo.local", "papel": "gestor"}, {"id": 4, "codigo": "COL-1608", "nome": "Diego Colaborador", "status": "ativo", "valor": 106.08, "descricao": "Registro sintético de colaborador #4 (fábrica)", "origem": "synthetic", "projeto_id": "prj-b0aae376ae", "email": "diego.colaborador4@exemplo.local", "papel": "admin"}, {"id": 5, "codigo": "COL-6275", "nome": "Elena Colaborador", "status": "cancelado", "valor": 22.75, "descricao": "Registro sintético de colaborador #5 (fábrica)", "origem": "synthetic", "projeto_id": "prj-b0aae376ae", "email": "elena.colaborador5@exemplo.local", "papel": "usuario"}, {"id": 6, "codigo": "COL-3100", "nome": "Fábio Colaborador", "status": "ativo", "valor": 121.0, "descricao": "Registro sintético de colaborador #6 (fábrica)", "origem": "synthetic", "projeto_id": "prj-b0aae376ae", "email": "fábio.colaborador6@exemplo.local", "papel": "admin"}, {"id": 7, "codigo": "COL-1938", "nome": "Gisele Colaborador", "status": "concluido", "valor": 29.38, "descricao": "Registro sintético de colaborador #7 (fábrica)", "origem": "synthetic", "projeto_id": "prj-b0aae376ae", "email": "gisele.colaborador7@exemplo.local", "papel": "gestor"}, {"id": 8, "codigo": "COL-2616", "nome": "Hugo Colaborador", "status": "ativo", "valor": 136.16, "descricao": "Registro sintético de colaborador #8 (fábrica)", "origem": "synthetic", "projeto_id": "prj-b0aae376ae", "email": "hugo.colaborador8@exemplo.local", "papel": "admin"}], "solicitacao": [{"id": 1, "codigo": "SOL-2018", "nome": "Ana Solicitacao", "status": "concluido", "valor": 310.18, "descricao": "Registro sintético de solicitacao #1 (fábrica)", "origem": "synthetic", "projeto_id": "prj-b0aae376ae", "referencia": "REF-80018", "prioridade": "media"}, {"id": 2, "codigo": "SOL-1378", "nome": "Bruno Solicitacao", "status": "concluido", "valor": 383.78, "descricao": "Registro sintético de solicitacao #2 (fábrica)", "origem": "synthetic", "projeto_id": "prj-b0aae376ae", "referencia": "REF-87378", "prioridade": "baixa"}, {"id": 3, "codigo": "SOL-3673", "nome": "Carla Solicitacao", "status": "pendente", "valor": 406.73, "descricao": "Registro sintético de solicitacao #3 (fábrica)", "origem": "synthetic", "projeto_id": "prj-b0aae376ae", "referencia": "REF-89673", "prioridade": "baixa"}, {"id": 4, "codigo": "SOL-1236", "nome": "Diego Solicitacao", "status": "ativo", "valor": 32.36, "descricao": "Registro sintético de solicitacao #4 (fábrica)", "origem": "synthetic", "projeto_id": "prj-b0aae376ae", "referencia": "REF-52236", "prioridade": "alta"}, {"id": 5, "codigo": "SOL-3478", "nome": "Elena Solicitacao", "status": "concluido", "valor": 124.78, "descricao": "Registro sintético de solicitacao #5 (fábrica)", "origem": "synthetic", "projeto_id": "prj-b0aae376ae", "referencia": "REF-11478", "prioridade": "baixa"}, {"id": 6, "codigo": "SOL-1322", "nome": "Fábio Solicitacao", "status": "concluido", "valor": 183.22, "descricao": "Registro sintético de solicitacao #6 (fábrica)", "origem": "synthetic", "projeto_id": "prj-b0aae376ae", "referencia": "REF-17322", "prioridade": "media"}, {"id": 7, "codigo": "SOL-6942", "nome": "Gisele Solicitacao", "status": "concluido", "valor": 189.42, "descricao": "Registro sintético de solicitacao #7 (fábrica)", "origem": "synthetic", "projeto_id": "prj-b0aae376ae", "referencia": "REF-17942", "prioridade": "alta"}, {"id": 8, "codigo": "SOL-6101", "nome": "Hugo Solicitacao", "status": "pendente", "valor": 461.01, "descricao": "Registro sintético de solicitacao #8 (fábrica)", "origem": "synthetic", "projeto_id": "prj-b0aae376ae", "referencia": "REF-45101", "prioridade": "media"}], "aprovacao": [{"id": 1, "codigo": "APR-8560", "nome": "Ana Aprovacao", "status": "ativo", "valor": 395.6, "descricao": "Registro sintético de aprovacao #1 (fábrica)", "origem": "synthetic", "projeto_id": "prj-b0aae376ae"}, {"id": 2, "codigo": "APR-5582", "nome": "Bruno Aprovacao", "status": "concluido", "valor": 385.82, "descricao": "Registro sintético de aprovacao #2 (fábrica)", "origem": "synthetic", "projeto_id": "prj-b0aae376ae"}, {"id": 3, "codigo": "APR-7437", "nome": "Carla Aprovacao", "status": "pendente", "valor": 224.37, "descricao": "Registro sintético de aprovacao #3 (fábrica)", "origem": "synthetic", "projeto_id": "prj-b0aae376ae"}, {"id": 4, "codigo": "APR-1955", "nome": "Diego Aprovacao", "status": "cancelado", "valor": 299.55, "descricao": "Registro sintético de aprovacao #4 (fábrica)", "origem": "synthetic", "projeto_id": "prj-b0aae376ae"}, {"id": 5, "codigo": "APR-9230", "nome": "Elena Aprovacao", "status": "concluido", "valor": 382.3, "descricao": "Registro sintético de aprovacao #5 (fábrica)", "origem": "synthetic", "projeto_id": "prj-b0aae376ae"}, {"id": 6, "codigo": "APR-5543", "nome": "Fábio Aprovacao", "status": "cancelado", "valor": 75.43, "descricao": "Registro sintético de aprovacao #6 (fábrica)", "origem": "synthetic", "projeto_id": "prj-b0aae376ae"}, {"id": 7, "codigo": "APR-2463", "nome": "Gisele Aprovacao", "status": "cancelado", "valor": 434.63, "descricao": "Registro sintético de aprovacao #7 (fábrica)", "origem": "synthetic", "projeto_id": "prj-b0aae376ae"}, {"id": 8, "codigo": "APR-3929", "nome": "Hugo Aprovacao", "status": "pendente", "valor": 359.29, "descricao": "Registro sintético de aprovacao #8 (fábrica)", "origem": "synthetic", "projeto_id": "prj-b0aae376ae"}], "anexo": [{"id": 1, "codigo": "ANE-5950", "nome": "Ana Anexo", "status": "concluido", "valor": 259.5, "descricao": "Registro sintético de anexo #1 (fábrica)", "origem": "synthetic", "projeto_id": "prj-b0aae376ae"}, {"id": 2, "codigo": "ANE-9725", "nome": "Bruno Anexo", "status": "pendente", "valor": 267.25, "descricao": "Registro sintético de anexo #2 (fábrica)", "origem": "synthetic", "projeto_id": "prj-b0aae376ae"}, {"id": 3, "codigo": "ANE-2670", "nome": "Carla Anexo", "status": "concluido", "valor": 236.7, "descricao": "Registro sintético de anexo #3 (fábrica)", "origem": "synthetic", "projeto_id": "prj-b0aae376ae"}, {"id": 4, "codigo": "ANE-2351", "nome": "Diego Anexo", "status": "cancelado", "valor": 173.51, "descricao": "Registro sintético de anexo #4 (fábrica)", "origem": "synthetic", "projeto_id": "prj-b0aae376ae"}, {"id": 5, "codigo": "ANE-3015", "nome": "Elena Anexo", "status": "cancelado", "valor": 300.15, "descricao": "Registro sintético de anexo #5 (fábrica)", "origem": "synthetic", "projeto_id": "prj-b0aae376ae"}, {"id": 6, "codigo": "ANE-1217", "nome": "Fábio Anexo", "status": "pendente", "valor": 292.17, "descricao": "Registro sintético de anexo #6 (fábrica)", "origem": "synthetic", "projeto_id": "prj-b0aae376ae"}, {"id": 7, "codigo": "ANE-6934", "nome": "Gisele Anexo", "status": "concluido", "valor": 69.34, "descricao": "Registro sintético de anexo #7 (fábrica)", "origem": "synthetic", "projeto_id": "prj-b0aae376ae"}, {"id": 8, "codigo": "ANE-3332", "nome": "Hugo Anexo", "status": "ativo", "valor": 33.32, "descricao": "Registro sintético de anexo #8 (fábrica)", "origem": "synthetic", "projeto_id": "prj-b0aae376ae"}]}''')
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
