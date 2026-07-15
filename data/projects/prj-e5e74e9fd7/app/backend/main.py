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

_SEED_EMBEDDED = json.loads(r'''{"colaborador": [{"id": 1, "codigo": "COL-6815", "nome": "Ana Colaborador", "status": "cancelado", "valor": 248.15, "descricao": "Registro sintético de colaborador #1 (fábrica)", "origem": "synthetic", "projeto_id": "prj-e5e74e9fd7", "email": "ana.colaborador1@exemplo.local", "papel": "usuario"}, {"id": 2, "codigo": "COL-2022", "nome": "Bruno Colaborador", "status": "concluido", "valor": 40.22, "descricao": "Registro sintético de colaborador #2 (fábrica)", "origem": "synthetic", "projeto_id": "prj-e5e74e9fd7", "email": "bruno.colaborador2@exemplo.local", "papel": "gestor"}, {"id": 3, "codigo": "COL-4374", "nome": "Carla Colaborador", "status": "concluido", "valor": 13.74, "descricao": "Registro sintético de colaborador #3 (fábrica)", "origem": "synthetic", "projeto_id": "prj-e5e74e9fd7", "email": "carla.colaborador3@exemplo.local", "papel": "gestor"}, {"id": 4, "codigo": "COL-2957", "nome": "Diego Colaborador", "status": "pendente", "valor": 19.57, "descricao": "Registro sintético de colaborador #4 (fábrica)", "origem": "synthetic", "projeto_id": "prj-e5e74e9fd7", "email": "diego.colaborador4@exemplo.local", "papel": "operador"}, {"id": 5, "codigo": "COL-9894", "nome": "Elena Colaborador", "status": "concluido", "valor": 78.94, "descricao": "Registro sintético de colaborador #5 (fábrica)", "origem": "synthetic", "projeto_id": "prj-e5e74e9fd7", "email": "elena.colaborador5@exemplo.local", "papel": "gestor"}, {"id": 6, "codigo": "COL-5458", "nome": "Fábio Colaborador", "status": "concluido", "valor": 274.58, "descricao": "Registro sintético de colaborador #6 (fábrica)", "origem": "synthetic", "projeto_id": "prj-e5e74e9fd7", "email": "fábio.colaborador6@exemplo.local", "papel": "gestor"}, {"id": 7, "codigo": "COL-4273", "nome": "Gisele Colaborador", "status": "pendente", "valor": 122.73, "descricao": "Registro sintético de colaborador #7 (fábrica)", "origem": "synthetic", "projeto_id": "prj-e5e74e9fd7", "email": "gisele.colaborador7@exemplo.local", "papel": "operador"}, {"id": 8, "codigo": "COL-2152", "nome": "Hugo Colaborador", "status": "ativo", "valor": 361.52, "descricao": "Registro sintético de colaborador #8 (fábrica)", "origem": "synthetic", "projeto_id": "prj-e5e74e9fd7", "email": "hugo.colaborador8@exemplo.local", "papel": "admin"}], "solicitacao": [{"id": 1, "codigo": "SOL-3785", "nome": "Ana Solicitacao", "status": "pendente", "valor": 267.85, "descricao": "Registro sintético de solicitacao #1 (fábrica)", "origem": "synthetic", "projeto_id": "prj-e5e74e9fd7", "referencia": "REF-25785", "prioridade": "media"}, {"id": 2, "codigo": "SOL-1840", "nome": "Bruno Solicitacao", "status": "ativo", "valor": 348.4, "descricao": "Registro sintético de solicitacao #2 (fábrica)", "origem": "synthetic", "projeto_id": "prj-e5e74e9fd7", "referencia": "REF-83840", "prioridade": "baixa"}, {"id": 3, "codigo": "SOL-4501", "nome": "Carla Solicitacao", "status": "pendente", "valor": 105.01, "descricao": "Registro sintético de solicitacao #3 (fábrica)", "origem": "synthetic", "projeto_id": "prj-e5e74e9fd7", "referencia": "REF-59501", "prioridade": "baixa"}, {"id": 4, "codigo": "SOL-5230", "nome": "Diego Solicitacao", "status": "concluido", "valor": 442.3, "descricao": "Registro sintético de solicitacao #4 (fábrica)", "origem": "synthetic", "projeto_id": "prj-e5e74e9fd7", "referencia": "REF-43230", "prioridade": "baixa"}, {"id": 5, "codigo": "SOL-9097", "nome": "Elena Solicitacao", "status": "pendente", "valor": 270.97, "descricao": "Registro sintético de solicitacao #5 (fábrica)", "origem": "synthetic", "projeto_id": "prj-e5e74e9fd7", "referencia": "REF-26097", "prioridade": "baixa"}, {"id": 6, "codigo": "SOL-1763", "nome": "Fábio Solicitacao", "status": "cancelado", "valor": 217.63, "descricao": "Registro sintético de solicitacao #6 (fábrica)", "origem": "synthetic", "projeto_id": "prj-e5e74e9fd7", "referencia": "REF-20763", "prioridade": "media"}, {"id": 7, "codigo": "SOL-2898", "nome": "Gisele Solicitacao", "status": "concluido", "valor": 78.98, "descricao": "Registro sintético de solicitacao #7 (fábrica)", "origem": "synthetic", "projeto_id": "prj-e5e74e9fd7", "referencia": "REF-06898", "prioridade": "alta"}, {"id": 8, "codigo": "SOL-8967", "nome": "Hugo Solicitacao", "status": "cancelado", "valor": 439.67, "descricao": "Registro sintético de solicitacao #8 (fábrica)", "origem": "synthetic", "projeto_id": "prj-e5e74e9fd7", "referencia": "REF-42967", "prioridade": "alta"}], "aprovacao": [{"id": 1, "codigo": "APR-6912", "nome": "Ana Aprovacao", "status": "ativo", "valor": 439.12, "descricao": "Registro sintético de aprovacao #1 (fábrica)", "origem": "synthetic", "projeto_id": "prj-e5e74e9fd7"}, {"id": 2, "codigo": "APR-2524", "nome": "Bruno Aprovacao", "status": "ativo", "valor": 375.24, "descricao": "Registro sintético de aprovacao #2 (fábrica)", "origem": "synthetic", "projeto_id": "prj-e5e74e9fd7"}, {"id": 3, "codigo": "APR-2857", "nome": "Carla Aprovacao", "status": "pendente", "valor": 468.57, "descricao": "Registro sintético de aprovacao #3 (fábrica)", "origem": "synthetic", "projeto_id": "prj-e5e74e9fd7"}, {"id": 4, "codigo": "APR-5068", "nome": "Diego Aprovacao", "status": "ativo", "valor": 10.68, "descricao": "Registro sintético de aprovacao #4 (fábrica)", "origem": "synthetic", "projeto_id": "prj-e5e74e9fd7"}, {"id": 5, "codigo": "APR-3972", "nome": "Elena Aprovacao", "status": "ativo", "valor": 19.72, "descricao": "Registro sintético de aprovacao #5 (fábrica)", "origem": "synthetic", "projeto_id": "prj-e5e74e9fd7"}, {"id": 6, "codigo": "APR-1383", "nome": "Fábio Aprovacao", "status": "cancelado", "valor": 183.83, "descricao": "Registro sintético de aprovacao #6 (fábrica)", "origem": "synthetic", "projeto_id": "prj-e5e74e9fd7"}, {"id": 7, "codigo": "APR-9062", "nome": "Gisele Aprovacao", "status": "concluido", "valor": 20.62, "descricao": "Registro sintético de aprovacao #7 (fábrica)", "origem": "synthetic", "projeto_id": "prj-e5e74e9fd7"}, {"id": 8, "codigo": "APR-3170", "nome": "Hugo Aprovacao", "status": "concluido", "valor": 191.7, "descricao": "Registro sintético de aprovacao #8 (fábrica)", "origem": "synthetic", "projeto_id": "prj-e5e74e9fd7"}], "anexo": [{"id": 1, "codigo": "ANE-1673", "nome": "Ana Anexo", "status": "pendente", "valor": 96.73, "descricao": "Registro sintético de anexo #1 (fábrica)", "origem": "synthetic", "projeto_id": "prj-e5e74e9fd7"}, {"id": 2, "codigo": "ANE-4440", "nome": "Bruno Anexo", "status": "ativo", "valor": 24.4, "descricao": "Registro sintético de anexo #2 (fábrica)", "origem": "synthetic", "projeto_id": "prj-e5e74e9fd7"}, {"id": 3, "codigo": "ANE-4822", "nome": "Carla Anexo", "status": "concluido", "valor": 408.22, "descricao": "Registro sintético de anexo #3 (fábrica)", "origem": "synthetic", "projeto_id": "prj-e5e74e9fd7"}, {"id": 4, "codigo": "ANE-2408", "nome": "Diego Anexo", "status": "ativo", "valor": 284.08, "descricao": "Registro sintético de anexo #4 (fábrica)", "origem": "synthetic", "projeto_id": "prj-e5e74e9fd7"}, {"id": 5, "codigo": "ANE-3720", "nome": "Elena Anexo", "status": "ativo", "valor": 107.2, "descricao": "Registro sintético de anexo #5 (fábrica)", "origem": "synthetic", "projeto_id": "prj-e5e74e9fd7"}, {"id": 6, "codigo": "ANE-5368", "nome": "Fábio Anexo", "status": "ativo", "valor": 303.68, "descricao": "Registro sintético de anexo #6 (fábrica)", "origem": "synthetic", "projeto_id": "prj-e5e74e9fd7"}, {"id": 7, "codigo": "ANE-1687", "nome": "Gisele Anexo", "status": "cancelado", "valor": 76.87, "descricao": "Registro sintético de anexo #7 (fábrica)", "origem": "synthetic", "projeto_id": "prj-e5e74e9fd7"}, {"id": 8, "codigo": "ANE-8572", "nome": "Hugo Anexo", "status": "ativo", "valor": 455.72, "descricao": "Registro sintético de anexo #8 (fábrica)", "origem": "synthetic", "projeto_id": "prj-e5e74e9fd7"}]}''')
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
