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

_SEED_EMBEDDED = json.loads(r'''{"colaborador": [{"id": 1, "codigo": "COL-1115", "nome": "Ana Colaborador", "status": "cancelado", "valor": 241.15, "descricao": "Registro sintético de colaborador #1 (fábrica)", "origem": "synthetic", "projeto_id": "prj-b960db9053", "email": "ana.colaborador1@exemplo.local", "papel": "usuario"}, {"id": 2, "codigo": "COL-4439", "nome": "Bruno Colaborador", "status": "cancelado", "valor": 374.39, "descricao": "Registro sintético de colaborador #2 (fábrica)", "origem": "synthetic", "projeto_id": "prj-b960db9053", "email": "bruno.colaborador2@exemplo.local", "papel": "usuario"}, {"id": 3, "codigo": "COL-7491", "nome": "Carla Colaborador", "status": "cancelado", "valor": 324.91, "descricao": "Registro sintético de colaborador #3 (fábrica)", "origem": "synthetic", "projeto_id": "prj-b960db9053", "email": "carla.colaborador3@exemplo.local", "papel": "usuario"}, {"id": 4, "codigo": "COL-2817", "nome": "Diego Colaborador", "status": "pendente", "valor": 38.17, "descricao": "Registro sintético de colaborador #4 (fábrica)", "origem": "synthetic", "projeto_id": "prj-b960db9053", "email": "diego.colaborador4@exemplo.local", "papel": "operador"}, {"id": 5, "codigo": "COL-5335", "nome": "Elena Colaborador", "status": "cancelado", "valor": 123.35, "descricao": "Registro sintético de colaborador #5 (fábrica)", "origem": "synthetic", "projeto_id": "prj-b960db9053", "email": "elena.colaborador5@exemplo.local", "papel": "usuario"}, {"id": 6, "codigo": "COL-8991", "nome": "Fábio Colaborador", "status": "cancelado", "valor": 289.91, "descricao": "Registro sintético de colaborador #6 (fábrica)", "origem": "synthetic", "projeto_id": "prj-b960db9053", "email": "fábio.colaborador6@exemplo.local", "papel": "usuario"}, {"id": 7, "codigo": "COL-4700", "nome": "Gisele Colaborador", "status": "ativo", "valor": 327.0, "descricao": "Registro sintético de colaborador #7 (fábrica)", "origem": "synthetic", "projeto_id": "prj-b960db9053", "email": "gisele.colaborador7@exemplo.local", "papel": "admin"}, {"id": 8, "codigo": "COL-7556", "nome": "Hugo Colaborador", "status": "ativo", "valor": 225.56, "descricao": "Registro sintético de colaborador #8 (fábrica)", "origem": "synthetic", "projeto_id": "prj-b960db9053", "email": "hugo.colaborador8@exemplo.local", "papel": "admin"}], "solicitacao": [{"id": 1, "codigo": "SOL-6907", "nome": "Ana Solicitacao", "status": "cancelado", "valor": 229.07, "descricao": "Registro sintético de solicitacao #1 (fábrica)", "origem": "synthetic", "projeto_id": "prj-b960db9053", "referencia": "REF-71907", "prioridade": "baixa"}, {"id": 2, "codigo": "SOL-1074", "nome": "Bruno Solicitacao", "status": "concluido", "valor": 450.74, "descricao": "Registro sintético de solicitacao #2 (fábrica)", "origem": "synthetic", "projeto_id": "prj-b960db9053", "referencia": "REF-44074", "prioridade": "alta"}, {"id": 3, "codigo": "SOL-7054", "nome": "Carla Solicitacao", "status": "concluido", "valor": 230.54, "descricao": "Registro sintético de solicitacao #3 (fábrica)", "origem": "synthetic", "projeto_id": "prj-b960db9053", "referencia": "REF-72054", "prioridade": "baixa"}, {"id": 4, "codigo": "SOL-4265", "nome": "Diego Solicitacao", "status": "pendente", "valor": 362.65, "descricao": "Registro sintético de solicitacao #4 (fábrica)", "origem": "synthetic", "projeto_id": "prj-b960db9053", "referencia": "REF-35265", "prioridade": "media"}, {"id": 5, "codigo": "SOL-7178", "nome": "Elena Solicitacao", "status": "concluido", "valor": 491.78, "descricao": "Registro sintético de solicitacao #5 (fábrica)", "origem": "synthetic", "projeto_id": "prj-b960db9053", "referencia": "REF-48178", "prioridade": "media"}, {"id": 6, "codigo": "SOL-4381", "nome": "Fábio Solicitacao", "status": "pendente", "valor": 253.81, "descricao": "Registro sintético de solicitacao #6 (fábrica)", "origem": "synthetic", "projeto_id": "prj-b960db9053", "referencia": "REF-74381", "prioridade": "baixa"}, {"id": 7, "codigo": "SOL-5836", "nome": "Gisele Solicitacao", "status": "ativo", "valor": 298.36, "descricao": "Registro sintético de solicitacao #7 (fábrica)", "origem": "synthetic", "projeto_id": "prj-b960db9053", "referencia": "REF-78836", "prioridade": "baixa"}, {"id": 8, "codigo": "SOL-5761", "nome": "Hugo Solicitacao", "status": "pendente", "valor": 347.61, "descricao": "Registro sintético de solicitacao #8 (fábrica)", "origem": "synthetic", "projeto_id": "prj-b960db9053", "referencia": "REF-83761", "prioridade": "baixa"}], "aprovacao": [{"id": 1, "codigo": "APR-1166", "nome": "Ana Aprovacao", "status": "concluido", "valor": 71.66, "descricao": "Registro sintético de aprovacao #1 (fábrica)", "origem": "synthetic", "projeto_id": "prj-b960db9053"}, {"id": 2, "codigo": "APR-8727", "nome": "Bruno Aprovacao", "status": "cancelado", "valor": 487.27, "descricao": "Registro sintético de aprovacao #2 (fábrica)", "origem": "synthetic", "projeto_id": "prj-b960db9053"}, {"id": 3, "codigo": "APR-2529", "nome": "Carla Aprovacao", "status": "pendente", "valor": 455.29, "descricao": "Registro sintético de aprovacao #3 (fábrica)", "origem": "synthetic", "projeto_id": "prj-b960db9053"}, {"id": 4, "codigo": "APR-2896", "nome": "Diego Aprovacao", "status": "ativo", "valor": 448.96, "descricao": "Registro sintético de aprovacao #4 (fábrica)", "origem": "synthetic", "projeto_id": "prj-b960db9053"}, {"id": 5, "codigo": "APR-7188", "nome": "Elena Aprovacao", "status": "ativo", "valor": 111.88, "descricao": "Registro sintético de aprovacao #5 (fábrica)", "origem": "synthetic", "projeto_id": "prj-b960db9053"}, {"id": 6, "codigo": "APR-2728", "nome": "Fábio Aprovacao", "status": "ativo", "valor": 397.28, "descricao": "Registro sintético de aprovacao #6 (fábrica)", "origem": "synthetic", "projeto_id": "prj-b960db9053"}, {"id": 7, "codigo": "APR-2433", "nome": "Gisele Aprovacao", "status": "pendente", "valor": 294.33, "descricao": "Registro sintético de aprovacao #7 (fábrica)", "origem": "synthetic", "projeto_id": "prj-b960db9053"}, {"id": 8, "codigo": "APR-3491", "nome": "Hugo Aprovacao", "status": "cancelado", "valor": 14.91, "descricao": "Registro sintético de aprovacao #8 (fábrica)", "origem": "synthetic", "projeto_id": "prj-b960db9053"}], "anexo": [{"id": 1, "codigo": "ANE-7314", "nome": "Ana Anexo", "status": "concluido", "valor": 53.14, "descricao": "Registro sintético de anexo #1 (fábrica)", "origem": "synthetic", "projeto_id": "prj-b960db9053"}, {"id": 2, "codigo": "ANE-1472", "nome": "Bruno Anexo", "status": "ativo", "valor": 314.72, "descricao": "Registro sintético de anexo #2 (fábrica)", "origem": "synthetic", "projeto_id": "prj-b960db9053"}, {"id": 3, "codigo": "ANE-8533", "nome": "Carla Anexo", "status": "pendente", "valor": 55.33, "descricao": "Registro sintético de anexo #3 (fábrica)", "origem": "synthetic", "projeto_id": "prj-b960db9053"}, {"id": 4, "codigo": "ANE-4123", "nome": "Diego Anexo", "status": "cancelado", "valor": 171.23, "descricao": "Registro sintético de anexo #4 (fábrica)", "origem": "synthetic", "projeto_id": "prj-b960db9053"}, {"id": 5, "codigo": "ANE-8758", "nome": "Elena Anexo", "status": "concluido", "valor": 247.58, "descricao": "Registro sintético de anexo #5 (fábrica)", "origem": "synthetic", "projeto_id": "prj-b960db9053"}, {"id": 6, "codigo": "ANE-6050", "nome": "Fábio Anexo", "status": "concluido", "valor": 120.5, "descricao": "Registro sintético de anexo #6 (fábrica)", "origem": "synthetic", "projeto_id": "prj-b960db9053"}, {"id": 7, "codigo": "ANE-1181", "nome": "Gisele Anexo", "status": "pendente", "valor": 381.81, "descricao": "Registro sintético de anexo #7 (fábrica)", "origem": "synthetic", "projeto_id": "prj-b960db9053"}, {"id": 8, "codigo": "ANE-4996", "nome": "Hugo Anexo", "status": "ativo", "valor": 209.96, "descricao": "Registro sintético de anexo #8 (fábrica)", "origem": "synthetic", "projeto_id": "prj-b960db9053"}]}''')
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
