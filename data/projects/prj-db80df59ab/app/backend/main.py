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

_SEED_EMBEDDED = json.loads(r'''{"colaborador": [{"id": 1, "codigo": "COL-9630", "nome": "Ana Colaborador", "status": "concluido", "valor": 66.3, "descricao": "Registro sintético de colaborador #1 (fábrica)", "origem": "synthetic", "projeto_id": "prj-db80df59ab", "email": "ana.colaborador1@exemplo.local", "papel": "gestor"}, {"id": 2, "codigo": "COL-4892", "nome": "Bruno Colaborador", "status": "ativo", "valor": 238.92, "descricao": "Registro sintético de colaborador #2 (fábrica)", "origem": "synthetic", "projeto_id": "prj-db80df59ab", "email": "bruno.colaborador2@exemplo.local", "papel": "admin"}, {"id": 3, "codigo": "COL-6884", "nome": "Carla Colaborador", "status": "ativo", "valor": 98.84, "descricao": "Registro sintético de colaborador #3 (fábrica)", "origem": "synthetic", "projeto_id": "prj-db80df59ab", "email": "carla.colaborador3@exemplo.local", "papel": "admin"}, {"id": 4, "codigo": "COL-5080", "nome": "Diego Colaborador", "status": "ativo", "valor": 320.8, "descricao": "Registro sintético de colaborador #4 (fábrica)", "origem": "synthetic", "projeto_id": "prj-db80df59ab", "email": "diego.colaborador4@exemplo.local", "papel": "admin"}, {"id": 5, "codigo": "COL-2386", "nome": "Elena Colaborador", "status": "concluido", "valor": 93.86, "descricao": "Registro sintético de colaborador #5 (fábrica)", "origem": "synthetic", "projeto_id": "prj-db80df59ab", "email": "elena.colaborador5@exemplo.local", "papel": "gestor"}, {"id": 6, "codigo": "COL-6270", "nome": "Fábio Colaborador", "status": "concluido", "valor": 392.7, "descricao": "Registro sintético de colaborador #6 (fábrica)", "origem": "synthetic", "projeto_id": "prj-db80df59ab", "email": "fábio.colaborador6@exemplo.local", "papel": "gestor"}, {"id": 7, "codigo": "COL-5270", "nome": "Gisele Colaborador", "status": "concluido", "valor": 142.7, "descricao": "Registro sintético de colaborador #7 (fábrica)", "origem": "synthetic", "projeto_id": "prj-db80df59ab", "email": "gisele.colaborador7@exemplo.local", "papel": "gestor"}, {"id": 8, "codigo": "COL-9907", "nome": "Hugo Colaborador", "status": "cancelado", "valor": 399.07, "descricao": "Registro sintético de colaborador #8 (fábrica)", "origem": "synthetic", "projeto_id": "prj-db80df59ab", "email": "hugo.colaborador8@exemplo.local", "papel": "usuario"}], "solicitacao": [{"id": 1, "codigo": "SOL-1374", "nome": "Ana Solicitacao", "status": "concluido", "valor": 53.74, "descricao": "Registro sintético de solicitacao #1 (fábrica)", "origem": "synthetic", "projeto_id": "prj-db80df59ab", "referencia": "REF-54374", "prioridade": "alta"}, {"id": 2, "codigo": "SOL-9747", "nome": "Bruno Solicitacao", "status": "cancelado", "valor": 217.47, "descricao": "Registro sintético de solicitacao #2 (fábrica)", "origem": "synthetic", "projeto_id": "prj-db80df59ab", "referencia": "REF-20747", "prioridade": "alta"}, {"id": 3, "codigo": "SOL-8765", "nome": "Carla Solicitacao", "status": "pendente", "valor": 417.65, "descricao": "Registro sintético de solicitacao #3 (fábrica)", "origem": "synthetic", "projeto_id": "prj-db80df59ab", "referencia": "REF-90765", "prioridade": "media"}, {"id": 4, "codigo": "SOL-9943", "nome": "Diego Solicitacao", "status": "cancelado", "valor": 439.43, "descricao": "Registro sintético de solicitacao #4 (fábrica)", "origem": "synthetic", "projeto_id": "prj-db80df59ab", "referencia": "REF-42943", "prioridade": "baixa"}, {"id": 5, "codigo": "SOL-8447", "nome": "Elena Solicitacao", "status": "cancelado", "valor": 104.47, "descricao": "Registro sintético de solicitacao #5 (fábrica)", "origem": "synthetic", "projeto_id": "prj-db80df59ab", "referencia": "REF-09447", "prioridade": "media"}, {"id": 6, "codigo": "SOL-4786", "nome": "Fábio Solicitacao", "status": "concluido", "valor": 227.86, "descricao": "Registro sintético de solicitacao #6 (fábrica)", "origem": "synthetic", "projeto_id": "prj-db80df59ab", "referencia": "REF-71786", "prioridade": "baixa"}, {"id": 7, "codigo": "SOL-5000", "nome": "Gisele Solicitacao", "status": "ativo", "valor": 430.0, "descricao": "Registro sintético de solicitacao #7 (fábrica)", "origem": "synthetic", "projeto_id": "prj-db80df59ab", "referencia": "REF-92000", "prioridade": "media"}, {"id": 8, "codigo": "SOL-8360", "nome": "Hugo Solicitacao", "status": "ativo", "valor": 93.6, "descricao": "Registro sintético de solicitacao #8 (fábrica)", "origem": "synthetic", "projeto_id": "prj-db80df59ab", "referencia": "REF-58360", "prioridade": "media"}], "aprovacao": [{"id": 1, "codigo": "APR-3961", "nome": "Ana Aprovacao", "status": "pendente", "valor": 429.61, "descricao": "Registro sintético de aprovacao #1 (fábrica)", "origem": "synthetic", "projeto_id": "prj-db80df59ab"}, {"id": 2, "codigo": "APR-8558", "nome": "Bruno Aprovacao", "status": "concluido", "valor": 305.58, "descricao": "Registro sintético de aprovacao #2 (fábrica)", "origem": "synthetic", "projeto_id": "prj-db80df59ab"}, {"id": 3, "codigo": "APR-5347", "nome": "Carla Aprovacao", "status": "cancelado", "valor": 483.47, "descricao": "Registro sintético de aprovacao #3 (fábrica)", "origem": "synthetic", "projeto_id": "prj-db80df59ab"}, {"id": 4, "codigo": "APR-4272", "nome": "Diego Aprovacao", "status": "ativo", "valor": 152.72, "descricao": "Registro sintético de aprovacao #4 (fábrica)", "origem": "synthetic", "projeto_id": "prj-db80df59ab"}, {"id": 5, "codigo": "APR-1251", "nome": "Elena Aprovacao", "status": "cancelado", "valor": 432.51, "descricao": "Registro sintético de aprovacao #5 (fábrica)", "origem": "synthetic", "projeto_id": "prj-db80df59ab"}, {"id": 6, "codigo": "APR-3798", "nome": "Fábio Aprovacao", "status": "concluido", "valor": 497.98, "descricao": "Registro sintético de aprovacao #6 (fábrica)", "origem": "synthetic", "projeto_id": "prj-db80df59ab"}, {"id": 7, "codigo": "APR-7150", "nome": "Gisele Aprovacao", "status": "concluido", "valor": 351.5, "descricao": "Registro sintético de aprovacao #7 (fábrica)", "origem": "synthetic", "projeto_id": "prj-db80df59ab"}, {"id": 8, "codigo": "APR-6862", "nome": "Hugo Aprovacao", "status": "concluido", "valor": 108.62, "descricao": "Registro sintético de aprovacao #8 (fábrica)", "origem": "synthetic", "projeto_id": "prj-db80df59ab"}], "anexo": [{"id": 1, "codigo": "ANE-1296", "nome": "Ana Anexo", "status": "ativo", "valor": 312.96, "descricao": "Registro sintético de anexo #1 (fábrica)", "origem": "synthetic", "projeto_id": "prj-db80df59ab"}, {"id": 2, "codigo": "ANE-4588", "nome": "Bruno Anexo", "status": "ativo", "valor": 465.88, "descricao": "Registro sintético de anexo #2 (fábrica)", "origem": "synthetic", "projeto_id": "prj-db80df59ab"}, {"id": 3, "codigo": "ANE-7678", "nome": "Carla Anexo", "status": "concluido", "valor": 186.78, "descricao": "Registro sintético de anexo #3 (fábrica)", "origem": "synthetic", "projeto_id": "prj-db80df59ab"}, {"id": 4, "codigo": "ANE-8788", "nome": "Diego Anexo", "status": "ativo", "valor": 397.88, "descricao": "Registro sintético de anexo #4 (fábrica)", "origem": "synthetic", "projeto_id": "prj-db80df59ab"}, {"id": 5, "codigo": "ANE-1278", "nome": "Elena Anexo", "status": "concluido", "valor": 322.78, "descricao": "Registro sintético de anexo #5 (fábrica)", "origem": "synthetic", "projeto_id": "prj-db80df59ab"}, {"id": 6, "codigo": "ANE-9572", "nome": "Fábio Anexo", "status": "ativo", "valor": 325.72, "descricao": "Registro sintético de anexo #6 (fábrica)", "origem": "synthetic", "projeto_id": "prj-db80df59ab"}, {"id": 7, "codigo": "ANE-6071", "nome": "Gisele Anexo", "status": "cancelado", "valor": 390.71, "descricao": "Registro sintético de anexo #7 (fábrica)", "origem": "synthetic", "projeto_id": "prj-db80df59ab"}, {"id": 8, "codigo": "ANE-7034", "nome": "Hugo Anexo", "status": "concluido", "valor": 160.34, "descricao": "Registro sintético de anexo #8 (fábrica)", "origem": "synthetic", "projeto_id": "prj-db80df59ab"}]}''')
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
