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

_SEED_EMBEDDED = json.loads(r'''{"colaborador": [{"id": 1, "codigo": "COL-9103", "nome": "Ana Colaborador", "status": "cancelado", "valor": 151.03, "descricao": "Registro sintético de colaborador #1 (fábrica)", "origem": "synthetic", "projeto_id": "prj-3efbc508df", "email": "ana.colaborador1@exemplo.local", "papel": "usuario"}, {"id": 2, "codigo": "COL-2237", "nome": "Bruno Colaborador", "status": "pendente", "valor": 362.37, "descricao": "Registro sintético de colaborador #2 (fábrica)", "origem": "synthetic", "projeto_id": "prj-3efbc508df", "email": "bruno.colaborador2@exemplo.local", "papel": "operador"}, {"id": 3, "codigo": "COL-4154", "nome": "Carla Colaborador", "status": "concluido", "valor": 381.54, "descricao": "Registro sintético de colaborador #3 (fábrica)", "origem": "synthetic", "projeto_id": "prj-3efbc508df", "email": "carla.colaborador3@exemplo.local", "papel": "gestor"}, {"id": 4, "codigo": "COL-1888", "nome": "Diego Colaborador", "status": "ativo", "valor": 218.88, "descricao": "Registro sintético de colaborador #4 (fábrica)", "origem": "synthetic", "projeto_id": "prj-3efbc508df", "email": "diego.colaborador4@exemplo.local", "papel": "admin"}, {"id": 5, "codigo": "COL-8077", "nome": "Elena Colaborador", "status": "pendente", "valor": 470.77, "descricao": "Registro sintético de colaborador #5 (fábrica)", "origem": "synthetic", "projeto_id": "prj-3efbc508df", "email": "elena.colaborador5@exemplo.local", "papel": "operador"}, {"id": 6, "codigo": "COL-4808", "nome": "Fábio Colaborador", "status": "ativo", "valor": 328.08, "descricao": "Registro sintético de colaborador #6 (fábrica)", "origem": "synthetic", "projeto_id": "prj-3efbc508df", "email": "fábio.colaborador6@exemplo.local", "papel": "admin"}, {"id": 7, "codigo": "COL-9351", "nome": "Gisele Colaborador", "status": "cancelado", "valor": 163.51, "descricao": "Registro sintético de colaborador #7 (fábrica)", "origem": "synthetic", "projeto_id": "prj-3efbc508df", "email": "gisele.colaborador7@exemplo.local", "papel": "usuario"}, {"id": 8, "codigo": "COL-7247", "nome": "Hugo Colaborador", "status": "cancelado", "valor": 292.47, "descricao": "Registro sintético de colaborador #8 (fábrica)", "origem": "synthetic", "projeto_id": "prj-3efbc508df", "email": "hugo.colaborador8@exemplo.local", "papel": "usuario"}], "solicitacao": [{"id": 1, "codigo": "SOL-9871", "nome": "Ana Solicitacao", "status": "cancelado", "valor": 168.71, "descricao": "Registro sintético de solicitacao #1 (fábrica)", "origem": "synthetic", "projeto_id": "prj-3efbc508df", "referencia": "REF-15871", "prioridade": "baixa"}, {"id": 2, "codigo": "SOL-1735", "nome": "Bruno Solicitacao", "status": "cancelado", "valor": 367.35, "descricao": "Registro sintético de solicitacao #2 (fábrica)", "origem": "synthetic", "projeto_id": "prj-3efbc508df", "referencia": "REF-85735", "prioridade": "baixa"}, {"id": 3, "codigo": "SOL-2726", "nome": "Carla Solicitacao", "status": "concluido", "valor": 287.26, "descricao": "Registro sintético de solicitacao #3 (fábrica)", "origem": "synthetic", "projeto_id": "prj-3efbc508df", "referencia": "REF-77726", "prioridade": "media"}, {"id": 4, "codigo": "SOL-4535", "nome": "Diego Solicitacao", "status": "cancelado", "valor": 495.35, "descricao": "Registro sintético de solicitacao #4 (fábrica)", "origem": "synthetic", "projeto_id": "prj-3efbc508df", "referencia": "REF-98535", "prioridade": "media"}, {"id": 5, "codigo": "SOL-7749", "nome": "Elena Solicitacao", "status": "pendente", "valor": 207.49, "descricao": "Registro sintético de solicitacao #5 (fábrica)", "origem": "synthetic", "projeto_id": "prj-3efbc508df", "referencia": "REF-69749", "prioridade": "alta"}, {"id": 6, "codigo": "SOL-1613", "nome": "Fábio Solicitacao", "status": "pendente", "valor": 16.13, "descricao": "Registro sintético de solicitacao #6 (fábrica)", "origem": "synthetic", "projeto_id": "prj-3efbc508df", "referencia": "REF-00613", "prioridade": "media"}, {"id": 7, "codigo": "SOL-6099", "nome": "Gisele Solicitacao", "status": "cancelado", "valor": 280.99, "descricao": "Registro sintético de solicitacao #7 (fábrica)", "origem": "synthetic", "projeto_id": "prj-3efbc508df", "referencia": "REF-27099", "prioridade": "alta"}, {"id": 8, "codigo": "SOL-3451", "nome": "Hugo Solicitacao", "status": "cancelado", "valor": 114.51, "descricao": "Registro sintético de solicitacao #8 (fábrica)", "origem": "synthetic", "projeto_id": "prj-3efbc508df", "referencia": "REF-60451", "prioridade": "baixa"}], "aprovacao": [{"id": 1, "codigo": "APR-2038", "nome": "Ana Aprovacao", "status": "concluido", "valor": 90.38, "descricao": "Registro sintético de aprovacao #1 (fábrica)", "origem": "synthetic", "projeto_id": "prj-3efbc508df"}, {"id": 2, "codigo": "APR-3923", "nome": "Bruno Aprovacao", "status": "cancelado", "valor": 509.23, "descricao": "Registro sintético de aprovacao #2 (fábrica)", "origem": "synthetic", "projeto_id": "prj-3efbc508df"}, {"id": 3, "codigo": "APR-1758", "nome": "Carla Aprovacao", "status": "concluido", "valor": 487.58, "descricao": "Registro sintético de aprovacao #3 (fábrica)", "origem": "synthetic", "projeto_id": "prj-3efbc508df"}, {"id": 4, "codigo": "APR-2065", "nome": "Diego Aprovacao", "status": "pendente", "valor": 220.65, "descricao": "Registro sintético de aprovacao #4 (fábrica)", "origem": "synthetic", "projeto_id": "prj-3efbc508df"}, {"id": 5, "codigo": "APR-1629", "nome": "Elena Aprovacao", "status": "pendente", "valor": 376.29, "descricao": "Registro sintético de aprovacao #5 (fábrica)", "origem": "synthetic", "projeto_id": "prj-3efbc508df"}, {"id": 6, "codigo": "APR-1276", "nome": "Fábio Aprovacao", "status": "ativo", "valor": 232.76, "descricao": "Registro sintético de aprovacao #6 (fábrica)", "origem": "synthetic", "projeto_id": "prj-3efbc508df"}, {"id": 7, "codigo": "APR-2202", "nome": "Gisele Aprovacao", "status": "concluido", "valor": 492.02, "descricao": "Registro sintético de aprovacao #7 (fábrica)", "origem": "synthetic", "projeto_id": "prj-3efbc508df"}, {"id": 8, "codigo": "APR-8005", "nome": "Hugo Aprovacao", "status": "pendente", "valor": 100.05, "descricao": "Registro sintético de aprovacao #8 (fábrica)", "origem": "synthetic", "projeto_id": "prj-3efbc508df"}], "anexo": [{"id": 1, "codigo": "ANE-2855", "nome": "Ana Anexo", "status": "cancelado", "valor": 358.55, "descricao": "Registro sintético de anexo #1 (fábrica)", "origem": "synthetic", "projeto_id": "prj-3efbc508df"}, {"id": 2, "codigo": "ANE-6396", "nome": "Bruno Anexo", "status": "ativo", "valor": 163.96, "descricao": "Registro sintético de anexo #2 (fábrica)", "origem": "synthetic", "projeto_id": "prj-3efbc508df"}, {"id": 3, "codigo": "ANE-9422", "nome": "Carla Anexo", "status": "concluido", "valor": 274.22, "descricao": "Registro sintético de anexo #3 (fábrica)", "origem": "synthetic", "projeto_id": "prj-3efbc508df"}, {"id": 4, "codigo": "ANE-4601", "nome": "Diego Anexo", "status": "pendente", "valor": 356.01, "descricao": "Registro sintético de anexo #4 (fábrica)", "origem": "synthetic", "projeto_id": "prj-3efbc508df"}, {"id": 5, "codigo": "ANE-9077", "nome": "Elena Anexo", "status": "pendente", "valor": 30.77, "descricao": "Registro sintético de anexo #5 (fábrica)", "origem": "synthetic", "projeto_id": "prj-3efbc508df"}, {"id": 6, "codigo": "ANE-3055", "nome": "Fábio Anexo", "status": "cancelado", "valor": 350.55, "descricao": "Registro sintético de anexo #6 (fábrica)", "origem": "synthetic", "projeto_id": "prj-3efbc508df"}, {"id": 7, "codigo": "ANE-2612", "nome": "Gisele Anexo", "status": "ativo", "valor": 406.12, "descricao": "Registro sintético de anexo #7 (fábrica)", "origem": "synthetic", "projeto_id": "prj-3efbc508df"}, {"id": 8, "codigo": "ANE-7475", "nome": "Hugo Anexo", "status": "cancelado", "valor": 484.75, "descricao": "Registro sintético de anexo #8 (fábrica)", "origem": "synthetic", "projeto_id": "prj-3efbc508df"}]}''')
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
