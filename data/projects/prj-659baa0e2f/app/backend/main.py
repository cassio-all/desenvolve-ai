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

_SEED_EMBEDDED = json.loads(r'''{"colaborador": [{"id": 1, "codigo": "COL-5219", "nome": "Ana Colaborador", "status": "cancelado", "valor": 232.19, "descricao": "Registro sintético de colaborador #1 (fábrica)", "origem": "synthetic", "projeto_id": "prj-659baa0e2f", "email": "ana.colaborador1@exemplo.local", "papel": "usuario"}, {"id": 2, "codigo": "COL-8723", "nome": "Bruno Colaborador", "status": "cancelado", "valor": 467.23, "descricao": "Registro sintético de colaborador #2 (fábrica)", "origem": "synthetic", "projeto_id": "prj-659baa0e2f", "email": "bruno.colaborador2@exemplo.local", "papel": "usuario"}, {"id": 3, "codigo": "COL-4805", "nome": "Carla Colaborador", "status": "pendente", "valor": 108.05, "descricao": "Registro sintético de colaborador #3 (fábrica)", "origem": "synthetic", "projeto_id": "prj-659baa0e2f", "email": "carla.colaborador3@exemplo.local", "papel": "operador"}, {"id": 4, "codigo": "COL-9628", "nome": "Diego Colaborador", "status": "ativo", "valor": 486.28, "descricao": "Registro sintético de colaborador #4 (fábrica)", "origem": "synthetic", "projeto_id": "prj-659baa0e2f", "email": "diego.colaborador4@exemplo.local", "papel": "admin"}, {"id": 5, "codigo": "COL-3756", "nome": "Elena Colaborador", "status": "ativo", "valor": 387.56, "descricao": "Registro sintético de colaborador #5 (fábrica)", "origem": "synthetic", "projeto_id": "prj-659baa0e2f", "email": "elena.colaborador5@exemplo.local", "papel": "admin"}, {"id": 6, "codigo": "COL-2017", "nome": "Fábio Colaborador", "status": "pendente", "valor": 350.17, "descricao": "Registro sintético de colaborador #6 (fábrica)", "origem": "synthetic", "projeto_id": "prj-659baa0e2f", "email": "fábio.colaborador6@exemplo.local", "papel": "operador"}, {"id": 7, "codigo": "COL-4793", "nome": "Gisele Colaborador", "status": "pendente", "valor": 417.93, "descricao": "Registro sintético de colaborador #7 (fábrica)", "origem": "synthetic", "projeto_id": "prj-659baa0e2f", "email": "gisele.colaborador7@exemplo.local", "papel": "operador"}, {"id": 8, "codigo": "COL-7052", "nome": "Hugo Colaborador", "status": "ativo", "valor": 20.52, "descricao": "Registro sintético de colaborador #8 (fábrica)", "origem": "synthetic", "projeto_id": "prj-659baa0e2f", "email": "hugo.colaborador8@exemplo.local", "papel": "admin"}], "solicitacao": [{"id": 1, "codigo": "SOL-4779", "nome": "Ana Solicitacao", "status": "cancelado", "valor": 387.79, "descricao": "Registro sintético de solicitacao #1 (fábrica)", "origem": "synthetic", "projeto_id": "prj-659baa0e2f", "referencia": "REF-37779", "prioridade": "alta"}, {"id": 2, "codigo": "SOL-6546", "nome": "Bruno Solicitacao", "status": "concluido", "valor": 205.46, "descricao": "Registro sintético de solicitacao #2 (fábrica)", "origem": "synthetic", "projeto_id": "prj-659baa0e2f", "referencia": "REF-69546", "prioridade": "alta"}, {"id": 3, "codigo": "SOL-6423", "nome": "Carla Solicitacao", "status": "cancelado", "valor": 474.23, "descricao": "Registro sintético de solicitacao #3 (fábrica)", "origem": "synthetic", "projeto_id": "prj-659baa0e2f", "referencia": "REF-46423", "prioridade": "alta"}, {"id": 4, "codigo": "SOL-7321", "nome": "Diego Solicitacao", "status": "pendente", "valor": 93.21, "descricao": "Registro sintético de solicitacao #4 (fábrica)", "origem": "synthetic", "projeto_id": "prj-659baa0e2f", "referencia": "REF-58321", "prioridade": "baixa"}, {"id": 5, "codigo": "SOL-3104", "nome": "Elena Solicitacao", "status": "ativo", "valor": 161.04, "descricao": "Registro sintético de solicitacao #5 (fábrica)", "origem": "synthetic", "projeto_id": "prj-659baa0e2f", "referencia": "REF-65104", "prioridade": "media"}, {"id": 6, "codigo": "SOL-7728", "nome": "Fábio Solicitacao", "status": "ativo", "valor": 97.28, "descricao": "Registro sintético de solicitacao #6 (fábrica)", "origem": "synthetic", "projeto_id": "prj-659baa0e2f", "referencia": "REF-08728", "prioridade": "alta"}, {"id": 7, "codigo": "SOL-4019", "nome": "Gisele Solicitacao", "status": "cancelado", "valor": 280.19, "descricao": "Registro sintético de solicitacao #7 (fábrica)", "origem": "synthetic", "projeto_id": "prj-659baa0e2f", "referencia": "REF-27019", "prioridade": "media"}, {"id": 8, "codigo": "SOL-6862", "nome": "Hugo Solicitacao", "status": "concluido", "valor": 388.62, "descricao": "Registro sintético de solicitacao #8 (fábrica)", "origem": "synthetic", "projeto_id": "prj-659baa0e2f", "referencia": "REF-37862", "prioridade": "baixa"}], "aprovacao": [{"id": 1, "codigo": "APR-3993", "nome": "Ana Aprovacao", "status": "pendente", "valor": 429.93, "descricao": "Registro sintético de aprovacao #1 (fábrica)", "origem": "synthetic", "projeto_id": "prj-659baa0e2f"}, {"id": 2, "codigo": "APR-1887", "nome": "Bruno Aprovacao", "status": "cancelado", "valor": 418.87, "descricao": "Registro sintético de aprovacao #2 (fábrica)", "origem": "synthetic", "projeto_id": "prj-659baa0e2f"}, {"id": 3, "codigo": "APR-5879", "nome": "Carla Aprovacao", "status": "cancelado", "valor": 248.79, "descricao": "Registro sintético de aprovacao #3 (fábrica)", "origem": "synthetic", "projeto_id": "prj-659baa0e2f"}, {"id": 4, "codigo": "APR-6111", "nome": "Diego Aprovacao", "status": "cancelado", "valor": 361.11, "descricao": "Registro sintético de aprovacao #4 (fábrica)", "origem": "synthetic", "projeto_id": "prj-659baa0e2f"}, {"id": 5, "codigo": "APR-7620", "nome": "Elena Aprovacao", "status": "ativo", "valor": 36.2, "descricao": "Registro sintético de aprovacao #5 (fábrica)", "origem": "synthetic", "projeto_id": "prj-659baa0e2f"}, {"id": 6, "codigo": "APR-2133", "nome": "Fábio Aprovacao", "status": "pendente", "valor": 261.33, "descricao": "Registro sintético de aprovacao #6 (fábrica)", "origem": "synthetic", "projeto_id": "prj-659baa0e2f"}, {"id": 7, "codigo": "APR-9002", "nome": "Gisele Aprovacao", "status": "concluido", "valor": 260.02, "descricao": "Registro sintético de aprovacao #7 (fábrica)", "origem": "synthetic", "projeto_id": "prj-659baa0e2f"}, {"id": 8, "codigo": "APR-2283", "nome": "Hugo Aprovacao", "status": "cancelado", "valor": 272.83, "descricao": "Registro sintético de aprovacao #8 (fábrica)", "origem": "synthetic", "projeto_id": "prj-659baa0e2f"}], "anexo": [{"id": 1, "codigo": "ANE-1160", "nome": "Ana Anexo", "status": "ativo", "valor": 171.6, "descricao": "Registro sintético de anexo #1 (fábrica)", "origem": "synthetic", "projeto_id": "prj-659baa0e2f"}, {"id": 2, "codigo": "ANE-8156", "nome": "Bruno Anexo", "status": "ativo", "valor": 461.56, "descricao": "Registro sintético de anexo #2 (fábrica)", "origem": "synthetic", "projeto_id": "prj-659baa0e2f"}, {"id": 3, "codigo": "ANE-3511", "nome": "Carla Anexo", "status": "cancelado", "valor": 335.11, "descricao": "Registro sintético de anexo #3 (fábrica)", "origem": "synthetic", "projeto_id": "prj-659baa0e2f"}, {"id": 4, "codigo": "ANE-3684", "nome": "Diego Anexo", "status": "ativo", "valor": 16.84, "descricao": "Registro sintético de anexo #4 (fábrica)", "origem": "synthetic", "projeto_id": "prj-659baa0e2f"}, {"id": 5, "codigo": "ANE-2993", "nome": "Elena Anexo", "status": "pendente", "valor": 439.93, "descricao": "Registro sintético de anexo #5 (fábrica)", "origem": "synthetic", "projeto_id": "prj-659baa0e2f"}, {"id": 6, "codigo": "ANE-5548", "nome": "Fábio Anexo", "status": "ativo", "valor": 85.48, "descricao": "Registro sintético de anexo #6 (fábrica)", "origem": "synthetic", "projeto_id": "prj-659baa0e2f"}, {"id": 7, "codigo": "ANE-7382", "nome": "Gisele Anexo", "status": "concluido", "valor": 153.82, "descricao": "Registro sintético de anexo #7 (fábrica)", "origem": "synthetic", "projeto_id": "prj-659baa0e2f"}, {"id": 8, "codigo": "ANE-8705", "nome": "Hugo Anexo", "status": "pendente", "valor": 287.05, "descricao": "Registro sintético de anexo #8 (fábrica)", "origem": "synthetic", "projeto_id": "prj-659baa0e2f"}]}''')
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
