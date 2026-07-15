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

_SEED_EMBEDDED = json.loads(r'''{"colaborador": [{"id": 1, "codigo": "COL-3156", "nome": "Ana Colaborador", "status": "ativo", "valor": 221.56, "descricao": "Registro sintético de colaborador #1 (fábrica)", "origem": "synthetic", "projeto_id": "prj-5335c22ece", "email": "ana.colaborador1@exemplo.local", "papel": "admin"}, {"id": 2, "codigo": "COL-5756", "nome": "Bruno Colaborador", "status": "ativo", "valor": 37.56, "descricao": "Registro sintético de colaborador #2 (fábrica)", "origem": "synthetic", "projeto_id": "prj-5335c22ece", "email": "bruno.colaborador2@exemplo.local", "papel": "admin"}, {"id": 3, "codigo": "COL-6501", "nome": "Carla Colaborador", "status": "pendente", "valor": 15.01, "descricao": "Registro sintético de colaborador #3 (fábrica)", "origem": "synthetic", "projeto_id": "prj-5335c22ece", "email": "carla.colaborador3@exemplo.local", "papel": "operador"}, {"id": 4, "codigo": "COL-2755", "nome": "Diego Colaborador", "status": "cancelado", "valor": 107.55, "descricao": "Registro sintético de colaborador #4 (fábrica)", "origem": "synthetic", "projeto_id": "prj-5335c22ece", "email": "diego.colaborador4@exemplo.local", "papel": "usuario"}, {"id": 5, "codigo": "COL-1106", "nome": "Elena Colaborador", "status": "concluido", "valor": 351.06, "descricao": "Registro sintético de colaborador #5 (fábrica)", "origem": "synthetic", "projeto_id": "prj-5335c22ece", "email": "elena.colaborador5@exemplo.local", "papel": "gestor"}, {"id": 6, "codigo": "COL-8087", "nome": "Fábio Colaborador", "status": "cancelado", "valor": 420.87, "descricao": "Registro sintético de colaborador #6 (fábrica)", "origem": "synthetic", "projeto_id": "prj-5335c22ece", "email": "fábio.colaborador6@exemplo.local", "papel": "usuario"}, {"id": 7, "codigo": "COL-8408", "nome": "Gisele Colaborador", "status": "ativo", "valor": 244.08, "descricao": "Registro sintético de colaborador #7 (fábrica)", "origem": "synthetic", "projeto_id": "prj-5335c22ece", "email": "gisele.colaborador7@exemplo.local", "papel": "admin"}, {"id": 8, "codigo": "COL-9902", "nome": "Hugo Colaborador", "status": "concluido", "valor": 179.02, "descricao": "Registro sintético de colaborador #8 (fábrica)", "origem": "synthetic", "projeto_id": "prj-5335c22ece", "email": "hugo.colaborador8@exemplo.local", "papel": "gestor"}], "solicitacao": [{"id": 1, "codigo": "SOL-7687", "nome": "Ana Solicitacao", "status": "cancelado", "valor": 496.87, "descricao": "Registro sintético de solicitacao #1 (fábrica)", "origem": "synthetic", "projeto_id": "prj-5335c22ece", "referencia": "REF-48687", "prioridade": "baixa"}, {"id": 2, "codigo": "SOL-9202", "nome": "Bruno Solicitacao", "status": "concluido", "valor": 332.02, "descricao": "Registro sintético de solicitacao #2 (fábrica)", "origem": "synthetic", "projeto_id": "prj-5335c22ece", "referencia": "REF-32202", "prioridade": "baixa"}, {"id": 3, "codigo": "SOL-6941", "nome": "Carla Solicitacao", "status": "pendente", "valor": 339.41, "descricao": "Registro sintético de solicitacao #3 (fábrica)", "origem": "synthetic", "projeto_id": "prj-5335c22ece", "referencia": "REF-82941", "prioridade": "media"}, {"id": 4, "codigo": "SOL-9423", "nome": "Diego Solicitacao", "status": "cancelado", "valor": 174.23, "descricao": "Registro sintético de solicitacao #4 (fábrica)", "origem": "synthetic", "projeto_id": "prj-5335c22ece", "referencia": "REF-66423", "prioridade": "alta"}, {"id": 5, "codigo": "SOL-4799", "nome": "Elena Solicitacao", "status": "cancelado", "valor": 97.99, "descricao": "Registro sintético de solicitacao #5 (fábrica)", "origem": "synthetic", "projeto_id": "prj-5335c22ece", "referencia": "REF-58799", "prioridade": "media"}, {"id": 6, "codigo": "SOL-2857", "nome": "Fábio Solicitacao", "status": "pendente", "valor": 368.57, "descricao": "Registro sintético de solicitacao #6 (fábrica)", "origem": "synthetic", "projeto_id": "prj-5335c22ece", "referencia": "REF-85857", "prioridade": "baixa"}, {"id": 7, "codigo": "SOL-4652", "nome": "Gisele Solicitacao", "status": "ativo", "valor": 246.52, "descricao": "Registro sintético de solicitacao #7 (fábrica)", "origem": "synthetic", "projeto_id": "prj-5335c22ece", "referencia": "REF-73652", "prioridade": "media"}, {"id": 8, "codigo": "SOL-3656", "nome": "Hugo Solicitacao", "status": "ativo", "valor": 96.56, "descricao": "Registro sintético de solicitacao #8 (fábrica)", "origem": "synthetic", "projeto_id": "prj-5335c22ece", "referencia": "REF-08656", "prioridade": "media"}], "aprovacao": [{"id": 1, "codigo": "APR-9052", "nome": "Ana Aprovacao", "status": "ativo", "valor": 70.52, "descricao": "Registro sintético de aprovacao #1 (fábrica)", "origem": "synthetic", "projeto_id": "prj-5335c22ece"}, {"id": 2, "codigo": "APR-1630", "nome": "Bruno Aprovacao", "status": "concluido", "valor": 446.3, "descricao": "Registro sintético de aprovacao #2 (fábrica)", "origem": "synthetic", "projeto_id": "prj-5335c22ece"}, {"id": 3, "codigo": "APR-7897", "nome": "Carla Aprovacao", "status": "pendente", "valor": 278.97, "descricao": "Registro sintético de aprovacao #3 (fábrica)", "origem": "synthetic", "projeto_id": "prj-5335c22ece"}, {"id": 4, "codigo": "APR-4217", "nome": "Diego Aprovacao", "status": "pendente", "valor": 32.17, "descricao": "Registro sintético de aprovacao #4 (fábrica)", "origem": "synthetic", "projeto_id": "prj-5335c22ece"}, {"id": 5, "codigo": "APR-6410", "nome": "Elena Aprovacao", "status": "concluido", "valor": 334.1, "descricao": "Registro sintético de aprovacao #5 (fábrica)", "origem": "synthetic", "projeto_id": "prj-5335c22ece"}, {"id": 6, "codigo": "APR-9873", "nome": "Fábio Aprovacao", "status": "pendente", "valor": 318.73, "descricao": "Registro sintético de aprovacao #6 (fábrica)", "origem": "synthetic", "projeto_id": "prj-5335c22ece"}, {"id": 7, "codigo": "APR-7454", "nome": "Gisele Aprovacao", "status": "concluido", "valor": 114.54, "descricao": "Registro sintético de aprovacao #7 (fábrica)", "origem": "synthetic", "projeto_id": "prj-5335c22ece"}, {"id": 8, "codigo": "APR-7685", "nome": "Hugo Aprovacao", "status": "pendente", "valor": 356.85, "descricao": "Registro sintético de aprovacao #8 (fábrica)", "origem": "synthetic", "projeto_id": "prj-5335c22ece"}], "anexo": [{"id": 1, "codigo": "ANE-6573", "nome": "Ana Anexo", "status": "pendente", "valor": 305.73, "descricao": "Registro sintético de anexo #1 (fábrica)", "origem": "synthetic", "projeto_id": "prj-5335c22ece"}, {"id": 2, "codigo": "ANE-6657", "nome": "Bruno Anexo", "status": "pendente", "valor": 406.57, "descricao": "Registro sintético de anexo #2 (fábrica)", "origem": "synthetic", "projeto_id": "prj-5335c22ece"}, {"id": 3, "codigo": "ANE-5231", "nome": "Carla Anexo", "status": "cancelado", "valor": 42.31, "descricao": "Registro sintético de anexo #3 (fábrica)", "origem": "synthetic", "projeto_id": "prj-5335c22ece"}, {"id": 4, "codigo": "ANE-4869", "nome": "Diego Anexo", "status": "pendente", "valor": 128.69, "descricao": "Registro sintético de anexo #4 (fábrica)", "origem": "synthetic", "projeto_id": "prj-5335c22ece"}, {"id": 5, "codigo": "ANE-6608", "nome": "Elena Anexo", "status": "ativo", "valor": 186.08, "descricao": "Registro sintético de anexo #5 (fábrica)", "origem": "synthetic", "projeto_id": "prj-5335c22ece"}, {"id": 6, "codigo": "ANE-7632", "nome": "Fábio Anexo", "status": "ativo", "valor": 186.32, "descricao": "Registro sintético de anexo #6 (fábrica)", "origem": "synthetic", "projeto_id": "prj-5335c22ece"}, {"id": 7, "codigo": "ANE-9728", "nome": "Gisele Anexo", "status": "ativo", "valor": 207.28, "descricao": "Registro sintético de anexo #7 (fábrica)", "origem": "synthetic", "projeto_id": "prj-5335c22ece"}, {"id": 8, "codigo": "ANE-7315", "nome": "Hugo Anexo", "status": "cancelado", "valor": 343.15, "descricao": "Registro sintético de anexo #8 (fábrica)", "origem": "synthetic", "projeto_id": "prj-5335c22ece"}]}''')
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
