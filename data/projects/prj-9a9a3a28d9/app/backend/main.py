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

_SEED_EMBEDDED = json.loads(r'''{"colaborador": [{"id": 1, "codigo": "COL-4091", "nome": "Ana Colaborador", "status": "cancelado", "valor": 170.91, "descricao": "Registro sintético de colaborador #1 (fábrica)", "origem": "synthetic", "projeto_id": "prj-9a9a3a28d9", "email": "ana.colaborador1@exemplo.local", "papel": "usuario"}, {"id": 2, "codigo": "COL-9298", "nome": "Bruno Colaborador", "status": "concluido", "valor": 32.98, "descricao": "Registro sintético de colaborador #2 (fábrica)", "origem": "synthetic", "projeto_id": "prj-9a9a3a28d9", "email": "bruno.colaborador2@exemplo.local", "papel": "gestor"}, {"id": 3, "codigo": "COL-8408", "nome": "Carla Colaborador", "status": "ativo", "valor": 484.08, "descricao": "Registro sintético de colaborador #3 (fábrica)", "origem": "synthetic", "projeto_id": "prj-9a9a3a28d9", "email": "carla.colaborador3@exemplo.local", "papel": "admin"}, {"id": 4, "codigo": "COL-7172", "nome": "Diego Colaborador", "status": "ativo", "valor": 21.72, "descricao": "Registro sintético de colaborador #4 (fábrica)", "origem": "synthetic", "projeto_id": "prj-9a9a3a28d9", "email": "diego.colaborador4@exemplo.local", "papel": "admin"}, {"id": 5, "codigo": "COL-5812", "nome": "Elena Colaborador", "status": "ativo", "valor": 508.12, "descricao": "Registro sintético de colaborador #5 (fábrica)", "origem": "synthetic", "projeto_id": "prj-9a9a3a28d9", "email": "elena.colaborador5@exemplo.local", "papel": "admin"}, {"id": 6, "codigo": "COL-2510", "nome": "Fábio Colaborador", "status": "concluido", "valor": 485.1, "descricao": "Registro sintético de colaborador #6 (fábrica)", "origem": "synthetic", "projeto_id": "prj-9a9a3a28d9", "email": "fábio.colaborador6@exemplo.local", "papel": "gestor"}, {"id": 7, "codigo": "COL-3257", "nome": "Gisele Colaborador", "status": "pendente", "valor": 162.57, "descricao": "Registro sintético de colaborador #7 (fábrica)", "origem": "synthetic", "projeto_id": "prj-9a9a3a28d9", "email": "gisele.colaborador7@exemplo.local", "papel": "operador"}, {"id": 8, "codigo": "COL-5186", "nome": "Hugo Colaborador", "status": "concluido", "valor": 181.86, "descricao": "Registro sintético de colaborador #8 (fábrica)", "origem": "synthetic", "projeto_id": "prj-9a9a3a28d9", "email": "hugo.colaborador8@exemplo.local", "papel": "gestor"}], "solicitacao": [{"id": 1, "codigo": "SOL-2698", "nome": "Ana Solicitacao", "status": "concluido", "valor": 266.98, "descricao": "Registro sintético de solicitacao #1 (fábrica)", "origem": "synthetic", "projeto_id": "prj-9a9a3a28d9", "referencia": "REF-25698", "prioridade": "baixa"}, {"id": 2, "codigo": "SOL-7619", "nome": "Bruno Solicitacao", "status": "cancelado", "valor": 136.19, "descricao": "Registro sintético de solicitacao #2 (fábrica)", "origem": "synthetic", "projeto_id": "prj-9a9a3a28d9", "referencia": "REF-12619", "prioridade": "media"}, {"id": 3, "codigo": "SOL-8462", "nome": "Carla Solicitacao", "status": "concluido", "valor": 504.62, "descricao": "Registro sintético de solicitacao #3 (fábrica)", "origem": "synthetic", "projeto_id": "prj-9a9a3a28d9", "referencia": "REF-49462", "prioridade": "media"}, {"id": 4, "codigo": "SOL-2401", "nome": "Diego Solicitacao", "status": "pendente", "valor": 134.01, "descricao": "Registro sintético de solicitacao #4 (fábrica)", "origem": "synthetic", "projeto_id": "prj-9a9a3a28d9", "referencia": "REF-12401", "prioridade": "baixa"}, {"id": 5, "codigo": "SOL-8011", "nome": "Elena Solicitacao", "status": "cancelado", "valor": 260.11, "descricao": "Registro sintético de solicitacao #5 (fábrica)", "origem": "synthetic", "projeto_id": "prj-9a9a3a28d9", "referencia": "REF-75011", "prioridade": "baixa"}, {"id": 6, "codigo": "SOL-8974", "nome": "Fábio Solicitacao", "status": "concluido", "valor": 329.74, "descricao": "Registro sintético de solicitacao #6 (fábrica)", "origem": "synthetic", "projeto_id": "prj-9a9a3a28d9", "referencia": "REF-31974", "prioridade": "baixa"}, {"id": 7, "codigo": "SOL-8988", "nome": "Gisele Solicitacao", "status": "ativo", "valor": 269.88, "descricao": "Registro sintético de solicitacao #7 (fábrica)", "origem": "synthetic", "projeto_id": "prj-9a9a3a28d9", "referencia": "REF-75988", "prioridade": "alta"}, {"id": 8, "codigo": "SOL-5045", "nome": "Hugo Solicitacao", "status": "pendente", "valor": 90.45, "descricao": "Registro sintético de solicitacao #8 (fábrica)", "origem": "synthetic", "projeto_id": "prj-9a9a3a28d9", "referencia": "REF-58045", "prioridade": "media"}], "aprovacao": [{"id": 1, "codigo": "APR-1335", "nome": "Ana Aprovacao", "status": "cancelado", "valor": 403.35, "descricao": "Registro sintético de aprovacao #1 (fábrica)", "origem": "synthetic", "projeto_id": "prj-9a9a3a28d9"}, {"id": 2, "codigo": "APR-9990", "nome": "Bruno Aprovacao", "status": "concluido", "valor": 79.9, "descricao": "Registro sintético de aprovacao #2 (fábrica)", "origem": "synthetic", "projeto_id": "prj-9a9a3a28d9"}, {"id": 3, "codigo": "APR-7449", "nome": "Carla Aprovacao", "status": "pendente", "valor": 244.49, "descricao": "Registro sintético de aprovacao #3 (fábrica)", "origem": "synthetic", "projeto_id": "prj-9a9a3a28d9"}, {"id": 4, "codigo": "APR-1536", "nome": "Diego Aprovacao", "status": "ativo", "valor": 385.36, "descricao": "Registro sintético de aprovacao #4 (fábrica)", "origem": "synthetic", "projeto_id": "prj-9a9a3a28d9"}, {"id": 5, "codigo": "APR-2188", "nome": "Elena Aprovacao", "status": "ativo", "valor": 361.88, "descricao": "Registro sintético de aprovacao #5 (fábrica)", "origem": "synthetic", "projeto_id": "prj-9a9a3a28d9"}, {"id": 6, "codigo": "APR-1428", "nome": "Fábio Aprovacao", "status": "ativo", "valor": 64.28, "descricao": "Registro sintético de aprovacao #6 (fábrica)", "origem": "synthetic", "projeto_id": "prj-9a9a3a28d9"}, {"id": 7, "codigo": "APR-5102", "nome": "Gisele Aprovacao", "status": "concluido", "valor": 141.02, "descricao": "Registro sintético de aprovacao #7 (fábrica)", "origem": "synthetic", "projeto_id": "prj-9a9a3a28d9"}, {"id": 8, "codigo": "APR-7935", "nome": "Hugo Aprovacao", "status": "cancelado", "valor": 169.35, "descricao": "Registro sintético de aprovacao #8 (fábrica)", "origem": "synthetic", "projeto_id": "prj-9a9a3a28d9"}], "anexo": [{"id": 1, "codigo": "ANE-1909", "nome": "Ana Anexo", "status": "pendente", "valor": 229.09, "descricao": "Registro sintético de anexo #1 (fábrica)", "origem": "synthetic", "projeto_id": "prj-9a9a3a28d9"}, {"id": 2, "codigo": "ANE-1117", "nome": "Bruno Anexo", "status": "pendente", "valor": 491.17, "descricao": "Registro sintético de anexo #2 (fábrica)", "origem": "synthetic", "projeto_id": "prj-9a9a3a28d9"}, {"id": 3, "codigo": "ANE-7564", "nome": "Carla Anexo", "status": "ativo", "valor": 285.64, "descricao": "Registro sintético de anexo #3 (fábrica)", "origem": "synthetic", "projeto_id": "prj-9a9a3a28d9"}, {"id": 4, "codigo": "ANE-5859", "nome": "Diego Anexo", "status": "cancelado", "valor": 278.59, "descricao": "Registro sintético de anexo #4 (fábrica)", "origem": "synthetic", "projeto_id": "prj-9a9a3a28d9"}, {"id": 5, "codigo": "ANE-8361", "nome": "Elena Anexo", "status": "pendente", "valor": 303.61, "descricao": "Registro sintético de anexo #5 (fábrica)", "origem": "synthetic", "projeto_id": "prj-9a9a3a28d9"}, {"id": 6, "codigo": "ANE-5723", "nome": "Fábio Anexo", "status": "cancelado", "valor": 197.23, "descricao": "Registro sintético de anexo #6 (fábrica)", "origem": "synthetic", "projeto_id": "prj-9a9a3a28d9"}, {"id": 7, "codigo": "ANE-8464", "nome": "Gisele Anexo", "status": "ativo", "valor": 494.64, "descricao": "Registro sintético de anexo #7 (fábrica)", "origem": "synthetic", "projeto_id": "prj-9a9a3a28d9"}, {"id": 8, "codigo": "ANE-5070", "nome": "Hugo Anexo", "status": "concluido", "valor": 490.7, "descricao": "Registro sintético de anexo #8 (fábrica)", "origem": "synthetic", "projeto_id": "prj-9a9a3a28d9"}]}''')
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
