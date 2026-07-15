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

_SEED_EMBEDDED = json.loads(r'''{"colaborador": [{"id": 1, "codigo": "COL-8299", "nome": "Ana Colaborador", "status": "cancelado", "valor": 482.99, "descricao": "Registro sintético de colaborador #1 (fábrica)", "origem": "synthetic", "projeto_id": "prj-fabc065de4", "email": "ana.colaborador1@exemplo.local", "papel": "usuario"}, {"id": 2, "codigo": "COL-6954", "nome": "Bruno Colaborador", "status": "concluido", "valor": 389.54, "descricao": "Registro sintético de colaborador #2 (fábrica)", "origem": "synthetic", "projeto_id": "prj-fabc065de4", "email": "bruno.colaborador2@exemplo.local", "papel": "gestor"}, {"id": 3, "codigo": "COL-4486", "nome": "Carla Colaborador", "status": "concluido", "valor": 24.86, "descricao": "Registro sintético de colaborador #3 (fábrica)", "origem": "synthetic", "projeto_id": "prj-fabc065de4", "email": "carla.colaborador3@exemplo.local", "papel": "gestor"}, {"id": 4, "codigo": "COL-8602", "nome": "Diego Colaborador", "status": "concluido", "valor": 196.02, "descricao": "Registro sintético de colaborador #4 (fábrica)", "origem": "synthetic", "projeto_id": "prj-fabc065de4", "email": "diego.colaborador4@exemplo.local", "papel": "gestor"}, {"id": 5, "codigo": "COL-6616", "nome": "Elena Colaborador", "status": "ativo", "valor": 316.16, "descricao": "Registro sintético de colaborador #5 (fábrica)", "origem": "synthetic", "projeto_id": "prj-fabc065de4", "email": "elena.colaborador5@exemplo.local", "papel": "admin"}, {"id": 6, "codigo": "COL-7205", "nome": "Fábio Colaborador", "status": "pendente", "valor": 312.05, "descricao": "Registro sintético de colaborador #6 (fábrica)", "origem": "synthetic", "projeto_id": "prj-fabc065de4", "email": "fábio.colaborador6@exemplo.local", "papel": "operador"}, {"id": 7, "codigo": "COL-2235", "nome": "Gisele Colaborador", "status": "cancelado", "valor": 82.35, "descricao": "Registro sintético de colaborador #7 (fábrica)", "origem": "synthetic", "projeto_id": "prj-fabc065de4", "email": "gisele.colaborador7@exemplo.local", "papel": "usuario"}, {"id": 8, "codigo": "COL-4892", "nome": "Hugo Colaborador", "status": "ativo", "valor": 498.92, "descricao": "Registro sintético de colaborador #8 (fábrica)", "origem": "synthetic", "projeto_id": "prj-fabc065de4", "email": "hugo.colaborador8@exemplo.local", "papel": "admin"}], "solicitacao": [{"id": 1, "codigo": "SOL-5331", "nome": "Ana Solicitacao", "status": "cancelado", "valor": 383.31, "descricao": "Registro sintético de solicitacao #1 (fábrica)", "origem": "synthetic", "projeto_id": "prj-fabc065de4", "referencia": "REF-37331", "prioridade": "alta"}, {"id": 2, "codigo": "SOL-3691", "nome": "Bruno Solicitacao", "status": "cancelado", "valor": 166.91, "descricao": "Registro sintético de solicitacao #2 (fábrica)", "origem": "synthetic", "projeto_id": "prj-fabc065de4", "referencia": "REF-15691", "prioridade": "baixa"}, {"id": 3, "codigo": "SOL-3429", "nome": "Carla Solicitacao", "status": "pendente", "valor": 374.29, "descricao": "Registro sintético de solicitacao #3 (fábrica)", "origem": "synthetic", "projeto_id": "prj-fabc065de4", "referencia": "REF-36429", "prioridade": "alta"}, {"id": 4, "codigo": "SOL-7468", "nome": "Diego Solicitacao", "status": "ativo", "valor": 194.68, "descricao": "Registro sintético de solicitacao #4 (fábrica)", "origem": "synthetic", "projeto_id": "prj-fabc065de4", "referencia": "REF-18468", "prioridade": "baixa"}, {"id": 5, "codigo": "SOL-3163", "nome": "Elena Solicitacao", "status": "cancelado", "valor": 101.63, "descricao": "Registro sintético de solicitacao #5 (fábrica)", "origem": "synthetic", "projeto_id": "prj-fabc065de4", "referencia": "REF-09163", "prioridade": "baixa"}, {"id": 6, "codigo": "SOL-6828", "nome": "Fábio Solicitacao", "status": "ativo", "valor": 448.28, "descricao": "Registro sintético de solicitacao #6 (fábrica)", "origem": "synthetic", "projeto_id": "prj-fabc065de4", "referencia": "REF-43828", "prioridade": "alta"}, {"id": 7, "codigo": "SOL-6318", "nome": "Gisele Solicitacao", "status": "concluido", "valor": 223.18, "descricao": "Registro sintético de solicitacao #7 (fábrica)", "origem": "synthetic", "projeto_id": "prj-fabc065de4", "referencia": "REF-21318", "prioridade": "alta"}, {"id": 8, "codigo": "SOL-3051", "nome": "Hugo Solicitacao", "status": "cancelado", "valor": 470.51, "descricao": "Registro sintético de solicitacao #8 (fábrica)", "origem": "synthetic", "projeto_id": "prj-fabc065de4", "referencia": "REF-46051", "prioridade": "alta"}], "aprovacao": [{"id": 1, "codigo": "APR-5186", "nome": "Ana Aprovacao", "status": "concluido", "valor": 441.86, "descricao": "Registro sintético de aprovacao #1 (fábrica)", "origem": "synthetic", "projeto_id": "prj-fabc065de4"}, {"id": 2, "codigo": "APR-6692", "nome": "Bruno Aprovacao", "status": "ativo", "valor": 506.92, "descricao": "Registro sintético de aprovacao #2 (fábrica)", "origem": "synthetic", "projeto_id": "prj-fabc065de4"}, {"id": 3, "codigo": "APR-6798", "nome": "Carla Aprovacao", "status": "concluido", "valor": 387.98, "descricao": "Registro sintético de aprovacao #3 (fábrica)", "origem": "synthetic", "projeto_id": "prj-fabc065de4"}, {"id": 4, "codigo": "APR-8089", "nome": "Diego Aprovacao", "status": "pendente", "valor": 240.89, "descricao": "Registro sintético de aprovacao #4 (fábrica)", "origem": "synthetic", "projeto_id": "prj-fabc065de4"}, {"id": 5, "codigo": "APR-3053", "nome": "Elena Aprovacao", "status": "pendente", "valor": 160.53, "descricao": "Registro sintético de aprovacao #5 (fábrica)", "origem": "synthetic", "projeto_id": "prj-fabc065de4"}, {"id": 6, "codigo": "APR-8048", "nome": "Fábio Aprovacao", "status": "ativo", "valor": 190.48, "descricao": "Registro sintético de aprovacao #6 (fábrica)", "origem": "synthetic", "projeto_id": "prj-fabc065de4"}, {"id": 7, "codigo": "APR-6595", "nome": "Gisele Aprovacao", "status": "cancelado", "valor": 485.95, "descricao": "Registro sintético de aprovacao #7 (fábrica)", "origem": "synthetic", "projeto_id": "prj-fabc065de4"}, {"id": 8, "codigo": "APR-7721", "nome": "Hugo Aprovacao", "status": "pendente", "valor": 267.21, "descricao": "Registro sintético de aprovacao #8 (fábrica)", "origem": "synthetic", "projeto_id": "prj-fabc065de4"}], "anexo": [{"id": 1, "codigo": "ANE-5209", "nome": "Ana Anexo", "status": "pendente", "valor": 122.09, "descricao": "Registro sintético de anexo #1 (fábrica)", "origem": "synthetic", "projeto_id": "prj-fabc065de4"}, {"id": 2, "codigo": "ANE-8892", "nome": "Bruno Anexo", "status": "ativo", "valor": 338.92, "descricao": "Registro sintético de anexo #2 (fábrica)", "origem": "synthetic", "projeto_id": "prj-fabc065de4"}, {"id": 3, "codigo": "ANE-5502", "nome": "Carla Anexo", "status": "concluido", "valor": 385.02, "descricao": "Registro sintético de anexo #3 (fábrica)", "origem": "synthetic", "projeto_id": "prj-fabc065de4"}, {"id": 4, "codigo": "ANE-2182", "nome": "Diego Anexo", "status": "concluido", "valor": 191.82, "descricao": "Registro sintético de anexo #4 (fábrica)", "origem": "synthetic", "projeto_id": "prj-fabc065de4"}, {"id": 5, "codigo": "ANE-9154", "nome": "Elena Anexo", "status": "concluido", "valor": 411.54, "descricao": "Registro sintético de anexo #5 (fábrica)", "origem": "synthetic", "projeto_id": "prj-fabc065de4"}, {"id": 6, "codigo": "ANE-7281", "nome": "Fábio Anexo", "status": "pendente", "valor": 52.81, "descricao": "Registro sintético de anexo #6 (fábrica)", "origem": "synthetic", "projeto_id": "prj-fabc065de4"}, {"id": 7, "codigo": "ANE-3366", "nome": "Gisele Anexo", "status": "concluido", "valor": 133.66, "descricao": "Registro sintético de anexo #7 (fábrica)", "origem": "synthetic", "projeto_id": "prj-fabc065de4"}, {"id": 8, "codigo": "ANE-5459", "nome": "Hugo Anexo", "status": "cancelado", "valor": 414.59, "descricao": "Registro sintético de anexo #8 (fábrica)", "origem": "synthetic", "projeto_id": "prj-fabc065de4"}]}''')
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
