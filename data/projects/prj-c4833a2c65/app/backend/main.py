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

_SEED_EMBEDDED = json.loads(r'''{"colaborador": [{"id": 1, "codigo": "COL-2444", "nome": "Ana Colaborador", "status": "ativo", "valor": 94.44, "descricao": "Registro sintético de colaborador #1 (fábrica)", "origem": "synthetic", "projeto_id": "prj-c4833a2c65", "email": "ana.colaborador1@exemplo.local", "papel": "admin"}, {"id": 2, "codigo": "COL-1636", "nome": "Bruno Colaborador", "status": "ativo", "valor": 86.36, "descricao": "Registro sintético de colaborador #2 (fábrica)", "origem": "synthetic", "projeto_id": "prj-c4833a2c65", "email": "bruno.colaborador2@exemplo.local", "papel": "admin"}, {"id": 3, "codigo": "COL-2374", "nome": "Carla Colaborador", "status": "concluido", "valor": 443.74, "descricao": "Registro sintético de colaborador #3 (fábrica)", "origem": "synthetic", "projeto_id": "prj-c4833a2c65", "email": "carla.colaborador3@exemplo.local", "papel": "gestor"}, {"id": 4, "codigo": "COL-2792", "nome": "Diego Colaborador", "status": "ativo", "valor": 217.92, "descricao": "Registro sintético de colaborador #4 (fábrica)", "origem": "synthetic", "projeto_id": "prj-c4833a2c65", "email": "diego.colaborador4@exemplo.local", "papel": "admin"}, {"id": 5, "codigo": "COL-6825", "nome": "Elena Colaborador", "status": "pendente", "valor": 468.25, "descricao": "Registro sintético de colaborador #5 (fábrica)", "origem": "synthetic", "projeto_id": "prj-c4833a2c65", "email": "elena.colaborador5@exemplo.local", "papel": "operador"}, {"id": 6, "codigo": "COL-5203", "nome": "Fábio Colaborador", "status": "cancelado", "valor": 362.03, "descricao": "Registro sintético de colaborador #6 (fábrica)", "origem": "synthetic", "projeto_id": "prj-c4833a2c65", "email": "fábio.colaborador6@exemplo.local", "papel": "usuario"}, {"id": 7, "codigo": "COL-4885", "nome": "Gisele Colaborador", "status": "pendente", "valor": 428.85, "descricao": "Registro sintético de colaborador #7 (fábrica)", "origem": "synthetic", "projeto_id": "prj-c4833a2c65", "email": "gisele.colaborador7@exemplo.local", "papel": "operador"}, {"id": 8, "codigo": "COL-2013", "nome": "Hugo Colaborador", "status": "pendente", "valor": 170.13, "descricao": "Registro sintético de colaborador #8 (fábrica)", "origem": "synthetic", "projeto_id": "prj-c4833a2c65", "email": "hugo.colaborador8@exemplo.local", "papel": "operador"}], "solicitacao": [{"id": 1, "codigo": "SOL-6026", "nome": "Ana Solicitacao", "status": "concluido", "valor": 450.26, "descricao": "Registro sintético de solicitacao #1 (fábrica)", "origem": "synthetic", "projeto_id": "prj-c4833a2c65", "referencia": "REF-44026", "prioridade": "media"}, {"id": 2, "codigo": "SOL-8829", "nome": "Bruno Solicitacao", "status": "pendente", "valor": 148.29, "descricao": "Registro sintético de solicitacao #2 (fábrica)", "origem": "synthetic", "projeto_id": "prj-c4833a2c65", "referencia": "REF-63829", "prioridade": "alta"}, {"id": 3, "codigo": "SOL-5232", "nome": "Carla Solicitacao", "status": "ativo", "valor": 312.32, "descricao": "Registro sintético de solicitacao #3 (fábrica)", "origem": "synthetic", "projeto_id": "prj-c4833a2c65", "referencia": "REF-30232", "prioridade": "alta"}, {"id": 4, "codigo": "SOL-7564", "nome": "Diego Solicitacao", "status": "ativo", "valor": 285.64, "descricao": "Registro sintético de solicitacao #4 (fábrica)", "origem": "synthetic", "projeto_id": "prj-c4833a2c65", "referencia": "REF-27564", "prioridade": "baixa"}, {"id": 5, "codigo": "SOL-7401", "nome": "Elena Solicitacao", "status": "pendente", "valor": 164.01, "descricao": "Registro sintético de solicitacao #5 (fábrica)", "origem": "synthetic", "projeto_id": "prj-c4833a2c65", "referencia": "REF-15401", "prioridade": "alta"}, {"id": 6, "codigo": "SOL-5520", "nome": "Fábio Solicitacao", "status": "ativo", "valor": 255.2, "descricao": "Registro sintético de solicitacao #6 (fábrica)", "origem": "synthetic", "projeto_id": "prj-c4833a2c65", "referencia": "REF-74520", "prioridade": "alta"}, {"id": 7, "codigo": "SOL-7049", "nome": "Gisele Solicitacao", "status": "pendente", "valor": 170.49, "descricao": "Registro sintético de solicitacao #7 (fábrica)", "origem": "synthetic", "projeto_id": "prj-c4833a2c65", "referencia": "REF-16049", "prioridade": "media"}, {"id": 8, "codigo": "SOL-9353", "nome": "Hugo Solicitacao", "status": "pendente", "valor": 263.53, "descricao": "Registro sintético de solicitacao #8 (fábrica)", "origem": "synthetic", "projeto_id": "prj-c4833a2c65", "referencia": "REF-25353", "prioridade": "media"}], "aprovacao": [{"id": 1, "codigo": "APR-2111", "nome": "Ana Aprovacao", "status": "cancelado", "valor": 61.11, "descricao": "Registro sintético de aprovacao #1 (fábrica)", "origem": "synthetic", "projeto_id": "prj-c4833a2c65"}, {"id": 2, "codigo": "APR-8264", "nome": "Bruno Aprovacao", "status": "ativo", "valor": 52.64, "descricao": "Registro sintético de aprovacao #2 (fábrica)", "origem": "synthetic", "projeto_id": "prj-c4833a2c65"}, {"id": 3, "codigo": "APR-7141", "nome": "Carla Aprovacao", "status": "pendente", "valor": 181.41, "descricao": "Registro sintético de aprovacao #3 (fábrica)", "origem": "synthetic", "projeto_id": "prj-c4833a2c65"}, {"id": 4, "codigo": "APR-7935", "nome": "Diego Aprovacao", "status": "cancelado", "valor": 39.35, "descricao": "Registro sintético de aprovacao #4 (fábrica)", "origem": "synthetic", "projeto_id": "prj-c4833a2c65"}, {"id": 5, "codigo": "APR-9946", "nome": "Elena Aprovacao", "status": "concluido", "valor": 299.46, "descricao": "Registro sintético de aprovacao #5 (fábrica)", "origem": "synthetic", "projeto_id": "prj-c4833a2c65"}, {"id": 6, "codigo": "APR-4785", "nome": "Fábio Aprovacao", "status": "pendente", "valor": 77.85, "descricao": "Registro sintético de aprovacao #6 (fábrica)", "origem": "synthetic", "projeto_id": "prj-c4833a2c65"}, {"id": 7, "codigo": "APR-8542", "nome": "Gisele Aprovacao", "status": "concluido", "valor": 225.42, "descricao": "Registro sintético de aprovacao #7 (fábrica)", "origem": "synthetic", "projeto_id": "prj-c4833a2c65"}, {"id": 8, "codigo": "APR-3312", "nome": "Hugo Aprovacao", "status": "ativo", "valor": 283.12, "descricao": "Registro sintético de aprovacao #8 (fábrica)", "origem": "synthetic", "projeto_id": "prj-c4833a2c65"}], "anexo": [{"id": 1, "codigo": "ANE-8536", "nome": "Ana Anexo", "status": "ativo", "valor": 175.36, "descricao": "Registro sintético de anexo #1 (fábrica)", "origem": "synthetic", "projeto_id": "prj-c4833a2c65"}, {"id": 2, "codigo": "ANE-3815", "nome": "Bruno Anexo", "status": "cancelado", "valor": 198.15, "descricao": "Registro sintético de anexo #2 (fábrica)", "origem": "synthetic", "projeto_id": "prj-c4833a2c65"}, {"id": 3, "codigo": "ANE-6788", "nome": "Carla Anexo", "status": "ativo", "valor": 357.88, "descricao": "Registro sintético de anexo #3 (fábrica)", "origem": "synthetic", "projeto_id": "prj-c4833a2c65"}, {"id": 4, "codigo": "ANE-8638", "nome": "Diego Anexo", "status": "concluido", "valor": 16.38, "descricao": "Registro sintético de anexo #4 (fábrica)", "origem": "synthetic", "projeto_id": "prj-c4833a2c65"}, {"id": 5, "codigo": "ANE-6056", "nome": "Elena Anexo", "status": "ativo", "valor": 410.56, "descricao": "Registro sintético de anexo #5 (fábrica)", "origem": "synthetic", "projeto_id": "prj-c4833a2c65"}, {"id": 6, "codigo": "ANE-8971", "nome": "Fábio Anexo", "status": "cancelado", "valor": 149.71, "descricao": "Registro sintético de anexo #6 (fábrica)", "origem": "synthetic", "projeto_id": "prj-c4833a2c65"}, {"id": 7, "codigo": "ANE-8665", "nome": "Gisele Anexo", "status": "pendente", "valor": 256.65, "descricao": "Registro sintético de anexo #7 (fábrica)", "origem": "synthetic", "projeto_id": "prj-c4833a2c65"}, {"id": 8, "codigo": "ANE-8030", "nome": "Hugo Anexo", "status": "concluido", "valor": 470.3, "descricao": "Registro sintético de anexo #8 (fábrica)", "origem": "synthetic", "projeto_id": "prj-c4833a2c65"}]}''')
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
