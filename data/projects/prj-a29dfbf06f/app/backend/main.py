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

_SEED_EMBEDDED = json.loads(r'''{"colaborador": [{"id": 1, "codigo": "COL-7767", "nome": "Ana Colaborador", "status": "cancelado", "valor": 377.67, "descricao": "Registro sintético de colaborador #1 (fábrica)", "origem": "synthetic", "projeto_id": "prj-a29dfbf06f", "email": "ana.colaborador1@exemplo.local", "papel": "usuario"}, {"id": 2, "codigo": "COL-8008", "nome": "Bruno Colaborador", "status": "ativo", "valor": 40.08, "descricao": "Registro sintético de colaborador #2 (fábrica)", "origem": "synthetic", "projeto_id": "prj-a29dfbf06f", "email": "bruno.colaborador2@exemplo.local", "papel": "admin"}, {"id": 3, "codigo": "COL-2547", "nome": "Carla Colaborador", "status": "cancelado", "valor": 485.47, "descricao": "Registro sintético de colaborador #3 (fábrica)", "origem": "synthetic", "projeto_id": "prj-a29dfbf06f", "email": "carla.colaborador3@exemplo.local", "papel": "usuario"}, {"id": 4, "codigo": "COL-3797", "nome": "Diego Colaborador", "status": "pendente", "valor": 267.97, "descricao": "Registro sintético de colaborador #4 (fábrica)", "origem": "synthetic", "projeto_id": "prj-a29dfbf06f", "email": "diego.colaborador4@exemplo.local", "papel": "operador"}, {"id": 5, "codigo": "COL-2018", "nome": "Elena Colaborador", "status": "concluido", "valor": 40.18, "descricao": "Registro sintético de colaborador #5 (fábrica)", "origem": "synthetic", "projeto_id": "prj-a29dfbf06f", "email": "elena.colaborador5@exemplo.local", "papel": "gestor"}, {"id": 6, "codigo": "COL-2189", "nome": "Fábio Colaborador", "status": "pendente", "valor": 211.89, "descricao": "Registro sintético de colaborador #6 (fábrica)", "origem": "synthetic", "projeto_id": "prj-a29dfbf06f", "email": "fábio.colaborador6@exemplo.local", "papel": "operador"}, {"id": 7, "codigo": "COL-3138", "nome": "Gisele Colaborador", "status": "concluido", "valor": 271.38, "descricao": "Registro sintético de colaborador #7 (fábrica)", "origem": "synthetic", "projeto_id": "prj-a29dfbf06f", "email": "gisele.colaborador7@exemplo.local", "papel": "gestor"}, {"id": 8, "codigo": "COL-6817", "nome": "Hugo Colaborador", "status": "pendente", "valor": 158.17, "descricao": "Registro sintético de colaborador #8 (fábrica)", "origem": "synthetic", "projeto_id": "prj-a29dfbf06f", "email": "hugo.colaborador8@exemplo.local", "papel": "operador"}], "solicitacao": [{"id": 1, "codigo": "SOL-9917", "nome": "Ana Solicitacao", "status": "pendente", "valor": 459.17, "descricao": "Registro sintético de solicitacao #1 (fábrica)", "origem": "synthetic", "projeto_id": "prj-a29dfbf06f", "referencia": "REF-94917", "prioridade": "media"}, {"id": 2, "codigo": "SOL-3202", "nome": "Bruno Solicitacao", "status": "concluido", "valor": 302.02, "descricao": "Registro sintético de solicitacao #2 (fábrica)", "origem": "synthetic", "projeto_id": "prj-a29dfbf06f", "referencia": "REF-29202", "prioridade": "baixa"}, {"id": 3, "codigo": "SOL-4350", "nome": "Carla Solicitacao", "status": "concluido", "valor": 183.5, "descricao": "Registro sintético de solicitacao #3 (fábrica)", "origem": "synthetic", "projeto_id": "prj-a29dfbf06f", "referencia": "REF-17350", "prioridade": "alta"}, {"id": 4, "codigo": "SOL-1365", "nome": "Diego Solicitacao", "status": "pendente", "valor": 273.65, "descricao": "Registro sintético de solicitacao #4 (fábrica)", "origem": "synthetic", "projeto_id": "prj-a29dfbf06f", "referencia": "REF-26365", "prioridade": "alta"}, {"id": 5, "codigo": "SOL-2181", "nome": "Elena Solicitacao", "status": "pendente", "valor": 311.81, "descricao": "Registro sintético de solicitacao #5 (fábrica)", "origem": "synthetic", "projeto_id": "prj-a29dfbf06f", "referencia": "REF-30181", "prioridade": "alta"}, {"id": 6, "codigo": "SOL-8596", "nome": "Fábio Solicitacao", "status": "ativo", "valor": 195.96, "descricao": "Registro sintético de solicitacao #6 (fábrica)", "origem": "synthetic", "projeto_id": "prj-a29dfbf06f", "referencia": "REF-18596", "prioridade": "baixa"}, {"id": 7, "codigo": "SOL-2338", "nome": "Gisele Solicitacao", "status": "concluido", "valor": 383.38, "descricao": "Registro sintético de solicitacao #7 (fábrica)", "origem": "synthetic", "projeto_id": "prj-a29dfbf06f", "referencia": "REF-87338", "prioridade": "baixa"}, {"id": 8, "codigo": "SOL-1158", "nome": "Hugo Solicitacao", "status": "concluido", "valor": 411.58, "descricao": "Registro sintético de solicitacao #8 (fábrica)", "origem": "synthetic", "projeto_id": "prj-a29dfbf06f", "referencia": "REF-90158", "prioridade": "alta"}], "aprovacao": [{"id": 1, "codigo": "APR-4031", "nome": "Ana Aprovacao", "status": "cancelado", "valor": 320.31, "descricao": "Registro sintético de aprovacao #1 (fábrica)", "origem": "synthetic", "projeto_id": "prj-a29dfbf06f"}, {"id": 2, "codigo": "APR-8369", "nome": "Bruno Aprovacao", "status": "pendente", "valor": 13.69, "descricao": "Registro sintético de aprovacao #2 (fábrica)", "origem": "synthetic", "projeto_id": "prj-a29dfbf06f"}, {"id": 3, "codigo": "APR-4607", "nome": "Carla Aprovacao", "status": "cancelado", "valor": 446.07, "descricao": "Registro sintético de aprovacao #3 (fábrica)", "origem": "synthetic", "projeto_id": "prj-a29dfbf06f"}, {"id": 4, "codigo": "APR-3519", "nome": "Diego Aprovacao", "status": "cancelado", "valor": 15.19, "descricao": "Registro sintético de aprovacao #4 (fábrica)", "origem": "synthetic", "projeto_id": "prj-a29dfbf06f"}, {"id": 5, "codigo": "APR-9058", "nome": "Elena Aprovacao", "status": "concluido", "valor": 150.58, "descricao": "Registro sintético de aprovacao #5 (fábrica)", "origem": "synthetic", "projeto_id": "prj-a29dfbf06f"}, {"id": 6, "codigo": "APR-6909", "nome": "Fábio Aprovacao", "status": "pendente", "valor": 119.09, "descricao": "Registro sintético de aprovacao #6 (fábrica)", "origem": "synthetic", "projeto_id": "prj-a29dfbf06f"}, {"id": 7, "codigo": "APR-1411", "nome": "Gisele Aprovacao", "status": "cancelado", "valor": 444.11, "descricao": "Registro sintético de aprovacao #7 (fábrica)", "origem": "synthetic", "projeto_id": "prj-a29dfbf06f"}, {"id": 8, "codigo": "APR-2469", "nome": "Hugo Aprovacao", "status": "pendente", "valor": 24.69, "descricao": "Registro sintético de aprovacao #8 (fábrica)", "origem": "synthetic", "projeto_id": "prj-a29dfbf06f"}], "anexo": [{"id": 1, "codigo": "ANE-7557", "nome": "Ana Anexo", "status": "pendente", "valor": 15.57, "descricao": "Registro sintético de anexo #1 (fábrica)", "origem": "synthetic", "projeto_id": "prj-a29dfbf06f"}, {"id": 2, "codigo": "ANE-4057", "nome": "Bruno Anexo", "status": "pendente", "valor": 350.57, "descricao": "Registro sintético de anexo #2 (fábrica)", "origem": "synthetic", "projeto_id": "prj-a29dfbf06f"}, {"id": 3, "codigo": "ANE-1554", "nome": "Carla Anexo", "status": "concluido", "valor": 255.54, "descricao": "Registro sintético de anexo #3 (fábrica)", "origem": "synthetic", "projeto_id": "prj-a29dfbf06f"}, {"id": 4, "codigo": "ANE-1610", "nome": "Diego Anexo", "status": "concluido", "valor": 176.1, "descricao": "Registro sintético de anexo #4 (fábrica)", "origem": "synthetic", "projeto_id": "prj-a29dfbf06f"}, {"id": 5, "codigo": "ANE-6857", "nome": "Elena Anexo", "status": "pendente", "valor": 158.57, "descricao": "Registro sintético de anexo #5 (fábrica)", "origem": "synthetic", "projeto_id": "prj-a29dfbf06f"}, {"id": 6, "codigo": "ANE-9496", "nome": "Fábio Anexo", "status": "ativo", "valor": 184.96, "descricao": "Registro sintético de anexo #6 (fábrica)", "origem": "synthetic", "projeto_id": "prj-a29dfbf06f"}, {"id": 7, "codigo": "ANE-8559", "nome": "Gisele Anexo", "status": "cancelado", "valor": 315.59, "descricao": "Registro sintético de anexo #7 (fábrica)", "origem": "synthetic", "projeto_id": "prj-a29dfbf06f"}, {"id": 8, "codigo": "ANE-1821", "nome": "Hugo Anexo", "status": "pendente", "valor": 478.21, "descricao": "Registro sintético de anexo #8 (fábrica)", "origem": "synthetic", "projeto_id": "prj-a29dfbf06f"}]}''')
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
