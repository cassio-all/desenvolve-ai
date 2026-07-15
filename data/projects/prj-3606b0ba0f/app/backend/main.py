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

_SEED_EMBEDDED = json.loads(r'''{"colaborador": [{"id": 1, "codigo": "COL-4619", "nome": "Ana Colaborador", "status": "cancelado", "valor": 356.19, "descricao": "Registro sintético de colaborador #1 (fábrica)", "origem": "synthetic", "projeto_id": "prj-3606b0ba0f", "email": "ana.colaborador1@exemplo.local", "papel": "usuario"}, {"id": 2, "codigo": "COL-6642", "nome": "Bruno Colaborador", "status": "concluido", "valor": 456.42, "descricao": "Registro sintético de colaborador #2 (fábrica)", "origem": "synthetic", "projeto_id": "prj-3606b0ba0f", "email": "bruno.colaborador2@exemplo.local", "papel": "gestor"}, {"id": 3, "codigo": "COL-5746", "nome": "Carla Colaborador", "status": "concluido", "valor": 67.46, "descricao": "Registro sintético de colaborador #3 (fábrica)", "origem": "synthetic", "projeto_id": "prj-3606b0ba0f", "email": "carla.colaborador3@exemplo.local", "papel": "gestor"}, {"id": 4, "codigo": "COL-1745", "nome": "Diego Colaborador", "status": "pendente", "valor": 107.45, "descricao": "Registro sintético de colaborador #4 (fábrica)", "origem": "synthetic", "projeto_id": "prj-3606b0ba0f", "email": "diego.colaborador4@exemplo.local", "papel": "operador"}, {"id": 5, "codigo": "COL-1986", "nome": "Elena Colaborador", "status": "concluido", "valor": 359.86, "descricao": "Registro sintético de colaborador #5 (fábrica)", "origem": "synthetic", "projeto_id": "prj-3606b0ba0f", "email": "elena.colaborador5@exemplo.local", "papel": "gestor"}, {"id": 6, "codigo": "COL-4980", "nome": "Fábio Colaborador", "status": "ativo", "valor": 389.8, "descricao": "Registro sintético de colaborador #6 (fábrica)", "origem": "synthetic", "projeto_id": "prj-3606b0ba0f", "email": "fábio.colaborador6@exemplo.local", "papel": "admin"}, {"id": 7, "codigo": "COL-4322", "nome": "Gisele Colaborador", "status": "concluido", "valor": 343.22, "descricao": "Registro sintético de colaborador #7 (fábrica)", "origem": "synthetic", "projeto_id": "prj-3606b0ba0f", "email": "gisele.colaborador7@exemplo.local", "papel": "gestor"}, {"id": 8, "codigo": "COL-9462", "nome": "Hugo Colaborador", "status": "concluido", "valor": 84.62, "descricao": "Registro sintético de colaborador #8 (fábrica)", "origem": "synthetic", "projeto_id": "prj-3606b0ba0f", "email": "hugo.colaborador8@exemplo.local", "papel": "gestor"}], "solicitacao": [{"id": 1, "codigo": "SOL-5315", "nome": "Ana Solicitacao", "status": "cancelado", "valor": 123.15, "descricao": "Registro sintético de solicitacao #1 (fábrica)", "origem": "synthetic", "projeto_id": "prj-3606b0ba0f", "referencia": "REF-61315", "prioridade": "media"}, {"id": 2, "codigo": "SOL-3159", "nome": "Bruno Solicitacao", "status": "cancelado", "valor": 191.59, "descricao": "Registro sintético de solicitacao #2 (fábrica)", "origem": "synthetic", "projeto_id": "prj-3606b0ba0f", "referencia": "REF-68159", "prioridade": "alta"}, {"id": 3, "codigo": "SOL-1805", "nome": "Carla Solicitacao", "status": "pendente", "valor": 238.05, "descricao": "Registro sintético de solicitacao #3 (fábrica)", "origem": "synthetic", "projeto_id": "prj-3606b0ba0f", "referencia": "REF-22805", "prioridade": "media"}, {"id": 4, "codigo": "SOL-8826", "nome": "Diego Solicitacao", "status": "concluido", "valor": 368.26, "descricao": "Registro sintético de solicitacao #4 (fábrica)", "origem": "synthetic", "projeto_id": "prj-3606b0ba0f", "referencia": "REF-85826", "prioridade": "alta"}, {"id": 5, "codigo": "SOL-6503", "nome": "Elena Solicitacao", "status": "cancelado", "valor": 25.03, "descricao": "Registro sintético de solicitacao #5 (fábrica)", "origem": "synthetic", "projeto_id": "prj-3606b0ba0f", "referencia": "REF-01503", "prioridade": "media"}, {"id": 6, "codigo": "SOL-8347", "nome": "Fábio Solicitacao", "status": "cancelado", "valor": 213.47, "descricao": "Registro sintético de solicitacao #6 (fábrica)", "origem": "synthetic", "projeto_id": "prj-3606b0ba0f", "referencia": "REF-20347", "prioridade": "baixa"}, {"id": 7, "codigo": "SOL-6780", "nome": "Gisele Solicitacao", "status": "ativo", "valor": 177.8, "descricao": "Registro sintético de solicitacao #7 (fábrica)", "origem": "synthetic", "projeto_id": "prj-3606b0ba0f", "referencia": "REF-16780", "prioridade": "alta"}, {"id": 8, "codigo": "SOL-6845", "nome": "Hugo Solicitacao", "status": "pendente", "valor": 248.45, "descricao": "Registro sintético de solicitacao #8 (fábrica)", "origem": "synthetic", "projeto_id": "prj-3606b0ba0f", "referencia": "REF-73845", "prioridade": "media"}], "aprovacao": [{"id": 1, "codigo": "APR-5198", "nome": "Ana Aprovacao", "status": "concluido", "valor": 491.98, "descricao": "Registro sintético de aprovacao #1 (fábrica)", "origem": "synthetic", "projeto_id": "prj-3606b0ba0f"}, {"id": 2, "codigo": "APR-3427", "nome": "Bruno Aprovacao", "status": "cancelado", "valor": 244.27, "descricao": "Registro sintético de aprovacao #2 (fábrica)", "origem": "synthetic", "projeto_id": "prj-3606b0ba0f"}, {"id": 3, "codigo": "APR-5146", "nome": "Carla Aprovacao", "status": "concluido", "valor": 471.46, "descricao": "Registro sintético de aprovacao #3 (fábrica)", "origem": "synthetic", "projeto_id": "prj-3606b0ba0f"}, {"id": 4, "codigo": "APR-8468", "nome": "Diego Aprovacao", "status": "ativo", "valor": 104.68, "descricao": "Registro sintético de aprovacao #4 (fábrica)", "origem": "synthetic", "projeto_id": "prj-3606b0ba0f"}, {"id": 5, "codigo": "APR-6755", "nome": "Elena Aprovacao", "status": "cancelado", "valor": 487.55, "descricao": "Registro sintético de aprovacao #5 (fábrica)", "origem": "synthetic", "projeto_id": "prj-3606b0ba0f"}, {"id": 6, "codigo": "APR-6493", "nome": "Fábio Aprovacao", "status": "pendente", "valor": 244.93, "descricao": "Registro sintético de aprovacao #6 (fábrica)", "origem": "synthetic", "projeto_id": "prj-3606b0ba0f"}, {"id": 7, "codigo": "APR-6613", "nome": "Gisele Aprovacao", "status": "pendente", "valor": 96.13, "descricao": "Registro sintético de aprovacao #7 (fábrica)", "origem": "synthetic", "projeto_id": "prj-3606b0ba0f"}, {"id": 8, "codigo": "APR-9731", "nome": "Hugo Aprovacao", "status": "cancelado", "valor": 47.31, "descricao": "Registro sintético de aprovacao #8 (fábrica)", "origem": "synthetic", "projeto_id": "prj-3606b0ba0f"}], "anexo": [{"id": 1, "codigo": "ANE-1334", "nome": "Ana Anexo", "status": "concluido", "valor": 53.34, "descricao": "Registro sintético de anexo #1 (fábrica)", "origem": "synthetic", "projeto_id": "prj-3606b0ba0f"}, {"id": 2, "codigo": "ANE-8256", "nome": "Bruno Anexo", "status": "ativo", "valor": 202.56, "descricao": "Registro sintético de anexo #2 (fábrica)", "origem": "synthetic", "projeto_id": "prj-3606b0ba0f"}, {"id": 3, "codigo": "ANE-1605", "nome": "Carla Anexo", "status": "pendente", "valor": 496.05, "descricao": "Registro sintético de anexo #3 (fábrica)", "origem": "synthetic", "projeto_id": "prj-3606b0ba0f"}, {"id": 4, "codigo": "ANE-7627", "nome": "Diego Anexo", "status": "cancelado", "valor": 416.27, "descricao": "Registro sintético de anexo #4 (fábrica)", "origem": "synthetic", "projeto_id": "prj-3606b0ba0f"}, {"id": 5, "codigo": "ANE-1104", "nome": "Elena Anexo", "status": "ativo", "valor": 401.04, "descricao": "Registro sintético de anexo #5 (fábrica)", "origem": "synthetic", "projeto_id": "prj-3606b0ba0f"}, {"id": 6, "codigo": "ANE-1409", "nome": "Fábio Anexo", "status": "pendente", "valor": 54.09, "descricao": "Registro sintético de anexo #6 (fábrica)", "origem": "synthetic", "projeto_id": "prj-3606b0ba0f"}, {"id": 7, "codigo": "ANE-5415", "nome": "Gisele Anexo", "status": "cancelado", "valor": 34.15, "descricao": "Registro sintético de anexo #7 (fábrica)", "origem": "synthetic", "projeto_id": "prj-3606b0ba0f"}, {"id": 8, "codigo": "ANE-2252", "nome": "Hugo Anexo", "status": "ativo", "valor": 12.52, "descricao": "Registro sintético de anexo #8 (fábrica)", "origem": "synthetic", "projeto_id": "prj-3606b0ba0f"}]}''')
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
