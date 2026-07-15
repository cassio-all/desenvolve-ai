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

_SEED_EMBEDDED = json.loads(r'''{"colaborador": [{"id": 1, "codigo": "COL-9844", "nome": "Ana Colaborador", "status": "ativo", "valor": 88.44, "descricao": "Registro sintético de colaborador #1 (fábrica)", "origem": "synthetic", "projeto_id": "prj-0a8e53474a", "email": "ana.colaborador1@exemplo.local", "papel": "admin"}, {"id": 2, "codigo": "COL-4370", "nome": "Bruno Colaborador", "status": "concluido", "valor": 423.7, "descricao": "Registro sintético de colaborador #2 (fábrica)", "origem": "synthetic", "projeto_id": "prj-0a8e53474a", "email": "bruno.colaborador2@exemplo.local", "papel": "gestor"}, {"id": 3, "codigo": "COL-6276", "nome": "Carla Colaborador", "status": "ativo", "valor": 332.76, "descricao": "Registro sintético de colaborador #3 (fábrica)", "origem": "synthetic", "projeto_id": "prj-0a8e53474a", "email": "carla.colaborador3@exemplo.local", "papel": "admin"}, {"id": 4, "codigo": "COL-2309", "nome": "Diego Colaborador", "status": "pendente", "valor": 233.09, "descricao": "Registro sintético de colaborador #4 (fábrica)", "origem": "synthetic", "projeto_id": "prj-0a8e53474a", "email": "diego.colaborador4@exemplo.local", "papel": "operador"}, {"id": 5, "codigo": "COL-5564", "nome": "Elena Colaborador", "status": "ativo", "valor": 175.64, "descricao": "Registro sintético de colaborador #5 (fábrica)", "origem": "synthetic", "projeto_id": "prj-0a8e53474a", "email": "elena.colaborador5@exemplo.local", "papel": "admin"}, {"id": 6, "codigo": "COL-2962", "nome": "Fábio Colaborador", "status": "concluido", "valor": 179.62, "descricao": "Registro sintético de colaborador #6 (fábrica)", "origem": "synthetic", "projeto_id": "prj-0a8e53474a", "email": "fábio.colaborador6@exemplo.local", "papel": "gestor"}, {"id": 7, "codigo": "COL-3459", "nome": "Gisele Colaborador", "status": "cancelado", "valor": 354.59, "descricao": "Registro sintético de colaborador #7 (fábrica)", "origem": "synthetic", "projeto_id": "prj-0a8e53474a", "email": "gisele.colaborador7@exemplo.local", "papel": "usuario"}, {"id": 8, "codigo": "COL-2941", "nome": "Hugo Colaborador", "status": "pendente", "valor": 449.41, "descricao": "Registro sintético de colaborador #8 (fábrica)", "origem": "synthetic", "projeto_id": "prj-0a8e53474a", "email": "hugo.colaborador8@exemplo.local", "papel": "operador"}], "solicitacao": [{"id": 1, "codigo": "SOL-5159", "nome": "Ana Solicitacao", "status": "cancelado", "valor": 141.59, "descricao": "Registro sintético de solicitacao #1 (fábrica)", "origem": "synthetic", "projeto_id": "prj-0a8e53474a", "referencia": "REF-13159", "prioridade": "media"}, {"id": 2, "codigo": "SOL-6507", "nome": "Bruno Solicitacao", "status": "cancelado", "valor": 495.07, "descricao": "Registro sintético de solicitacao #2 (fábrica)", "origem": "synthetic", "projeto_id": "prj-0a8e53474a", "referencia": "REF-48507", "prioridade": "alta"}, {"id": 3, "codigo": "SOL-1611", "nome": "Carla Solicitacao", "status": "cancelado", "valor": 326.11, "descricao": "Registro sintético de solicitacao #3 (fábrica)", "origem": "synthetic", "projeto_id": "prj-0a8e53474a", "referencia": "REF-81611", "prioridade": "alta"}, {"id": 4, "codigo": "SOL-4708", "nome": "Diego Solicitacao", "status": "ativo", "valor": 117.08, "descricao": "Registro sintético de solicitacao #4 (fábrica)", "origem": "synthetic", "projeto_id": "prj-0a8e53474a", "referencia": "REF-10708", "prioridade": "baixa"}, {"id": 5, "codigo": "SOL-3098", "nome": "Elena Solicitacao", "status": "concluido", "valor": 300.98, "descricao": "Registro sintético de solicitacao #5 (fábrica)", "origem": "synthetic", "projeto_id": "prj-0a8e53474a", "referencia": "REF-79098", "prioridade": "media"}, {"id": 6, "codigo": "SOL-2663", "nome": "Fábio Solicitacao", "status": "cancelado", "valor": 16.63, "descricao": "Registro sintético de solicitacao #6 (fábrica)", "origem": "synthetic", "projeto_id": "prj-0a8e53474a", "referencia": "REF-00663", "prioridade": "media"}, {"id": 7, "codigo": "SOL-7959", "nome": "Gisele Solicitacao", "status": "cancelado", "valor": 289.59, "descricao": "Registro sintético de solicitacao #7 (fábrica)", "origem": "synthetic", "projeto_id": "prj-0a8e53474a", "referencia": "REF-77959", "prioridade": "alta"}, {"id": 8, "codigo": "SOL-2975", "nome": "Hugo Solicitacao", "status": "cancelado", "valor": 489.75, "descricao": "Registro sintético de solicitacao #8 (fábrica)", "origem": "synthetic", "projeto_id": "prj-0a8e53474a", "referencia": "REF-47975", "prioridade": "media"}], "aprovacao": [{"id": 1, "codigo": "APR-9629", "nome": "Ana Aprovacao", "status": "pendente", "valor": 16.29, "descricao": "Registro sintético de aprovacao #1 (fábrica)", "origem": "synthetic", "projeto_id": "prj-0a8e53474a"}, {"id": 2, "codigo": "APR-3686", "nome": "Bruno Aprovacao", "status": "concluido", "valor": 86.86, "descricao": "Registro sintético de aprovacao #2 (fábrica)", "origem": "synthetic", "projeto_id": "prj-0a8e53474a"}, {"id": 3, "codigo": "APR-6361", "nome": "Carla Aprovacao", "status": "pendente", "valor": 503.61, "descricao": "Registro sintético de aprovacao #3 (fábrica)", "origem": "synthetic", "projeto_id": "prj-0a8e53474a"}, {"id": 4, "codigo": "APR-5330", "nome": "Diego Aprovacao", "status": "concluido", "valor": 223.3, "descricao": "Registro sintético de aprovacao #4 (fábrica)", "origem": "synthetic", "projeto_id": "prj-0a8e53474a"}, {"id": 5, "codigo": "APR-1924", "nome": "Elena Aprovacao", "status": "ativo", "valor": 79.24, "descricao": "Registro sintético de aprovacao #5 (fábrica)", "origem": "synthetic", "projeto_id": "prj-0a8e53474a"}, {"id": 6, "codigo": "APR-6888", "nome": "Fábio Aprovacao", "status": "ativo", "valor": 268.88, "descricao": "Registro sintético de aprovacao #6 (fábrica)", "origem": "synthetic", "projeto_id": "prj-0a8e53474a"}, {"id": 7, "codigo": "APR-2382", "nome": "Gisele Aprovacao", "status": "concluido", "valor": 233.82, "descricao": "Registro sintético de aprovacao #7 (fábrica)", "origem": "synthetic", "projeto_id": "prj-0a8e53474a"}, {"id": 8, "codigo": "APR-6626", "nome": "Hugo Aprovacao", "status": "concluido", "valor": 386.26, "descricao": "Registro sintético de aprovacao #8 (fábrica)", "origem": "synthetic", "projeto_id": "prj-0a8e53474a"}], "anexo": [{"id": 1, "codigo": "ANE-3395", "nome": "Ana Anexo", "status": "cancelado", "valor": 373.95, "descricao": "Registro sintético de anexo #1 (fábrica)", "origem": "synthetic", "projeto_id": "prj-0a8e53474a"}, {"id": 2, "codigo": "ANE-8864", "nome": "Bruno Anexo", "status": "ativo", "valor": 278.64, "descricao": "Registro sintético de anexo #2 (fábrica)", "origem": "synthetic", "projeto_id": "prj-0a8e53474a"}, {"id": 3, "codigo": "ANE-6773", "nome": "Carla Anexo", "status": "pendente", "valor": 17.73, "descricao": "Registro sintético de anexo #3 (fábrica)", "origem": "synthetic", "projeto_id": "prj-0a8e53474a"}, {"id": 4, "codigo": "ANE-5594", "nome": "Diego Anexo", "status": "concluido", "valor": 405.94, "descricao": "Registro sintético de anexo #4 (fábrica)", "origem": "synthetic", "projeto_id": "prj-0a8e53474a"}, {"id": 5, "codigo": "ANE-4932", "nome": "Elena Anexo", "status": "ativo", "valor": 419.32, "descricao": "Registro sintético de anexo #5 (fábrica)", "origem": "synthetic", "projeto_id": "prj-0a8e53474a"}, {"id": 6, "codigo": "ANE-7732", "nome": "Fábio Anexo", "status": "ativo", "valor": 97.32, "descricao": "Registro sintético de anexo #6 (fábrica)", "origem": "synthetic", "projeto_id": "prj-0a8e53474a"}, {"id": 7, "codigo": "ANE-2891", "nome": "Gisele Anexo", "status": "cancelado", "valor": 378.91, "descricao": "Registro sintético de anexo #7 (fábrica)", "origem": "synthetic", "projeto_id": "prj-0a8e53474a"}, {"id": 8, "codigo": "ANE-6568", "nome": "Hugo Anexo", "status": "ativo", "valor": 405.68, "descricao": "Registro sintético de anexo #8 (fábrica)", "origem": "synthetic", "projeto_id": "prj-0a8e53474a"}]}''')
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
