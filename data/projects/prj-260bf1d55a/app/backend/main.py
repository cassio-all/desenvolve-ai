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

_SEED_EMBEDDED = json.loads(r'''{"colaborador": [{"id": 1, "codigo": "COL-1210", "nome": "Ana Colaborador", "status": "concluido", "valor": 352.1, "descricao": "Registro sintético de colaborador #1 (fábrica)", "origem": "synthetic", "projeto_id": "prj-260bf1d55a", "email": "ana.colaborador1@exemplo.local", "papel": "gestor"}, {"id": 2, "codigo": "COL-3911", "nome": "Bruno Colaborador", "status": "cancelado", "valor": 89.11, "descricao": "Registro sintético de colaborador #2 (fábrica)", "origem": "synthetic", "projeto_id": "prj-260bf1d55a", "email": "bruno.colaborador2@exemplo.local", "papel": "usuario"}, {"id": 3, "codigo": "COL-4904", "nome": "Carla Colaborador", "status": "ativo", "valor": 499.04, "descricao": "Registro sintético de colaborador #3 (fábrica)", "origem": "synthetic", "projeto_id": "prj-260bf1d55a", "email": "carla.colaborador3@exemplo.local", "papel": "admin"}, {"id": 4, "codigo": "COL-9132", "nome": "Diego Colaborador", "status": "ativo", "valor": 161.32, "descricao": "Registro sintético de colaborador #4 (fábrica)", "origem": "synthetic", "projeto_id": "prj-260bf1d55a", "email": "diego.colaborador4@exemplo.local", "papel": "admin"}, {"id": 5, "codigo": "COL-3489", "nome": "Elena Colaborador", "status": "pendente", "valor": 294.89, "descricao": "Registro sintético de colaborador #5 (fábrica)", "origem": "synthetic", "projeto_id": "prj-260bf1d55a", "email": "elena.colaborador5@exemplo.local", "papel": "operador"}, {"id": 6, "codigo": "COL-9936", "nome": "Fábio Colaborador", "status": "ativo", "valor": 119.36, "descricao": "Registro sintético de colaborador #6 (fábrica)", "origem": "synthetic", "projeto_id": "prj-260bf1d55a", "email": "fábio.colaborador6@exemplo.local", "papel": "admin"}, {"id": 7, "codigo": "COL-8939", "nome": "Gisele Colaborador", "status": "cancelado", "valor": 249.39, "descricao": "Registro sintético de colaborador #7 (fábrica)", "origem": "synthetic", "projeto_id": "prj-260bf1d55a", "email": "gisele.colaborador7@exemplo.local", "papel": "usuario"}, {"id": 8, "codigo": "COL-6831", "nome": "Hugo Colaborador", "status": "cancelado", "valor": 398.31, "descricao": "Registro sintético de colaborador #8 (fábrica)", "origem": "synthetic", "projeto_id": "prj-260bf1d55a", "email": "hugo.colaborador8@exemplo.local", "papel": "usuario"}], "solicitacao": [{"id": 1, "codigo": "SOL-7836", "nome": "Ana Solicitacao", "status": "ativo", "valor": 318.36, "descricao": "Registro sintético de solicitacao #1 (fábrica)", "origem": "synthetic", "projeto_id": "prj-260bf1d55a", "referencia": "REF-80836", "prioridade": "alta"}, {"id": 2, "codigo": "SOL-1223", "nome": "Bruno Solicitacao", "status": "cancelado", "valor": 262.23, "descricao": "Registro sintético de solicitacao #2 (fábrica)", "origem": "synthetic", "projeto_id": "prj-260bf1d55a", "referencia": "REF-75223", "prioridade": "media"}, {"id": 3, "codigo": "SOL-6585", "nome": "Carla Solicitacao", "status": "pendente", "valor": 55.85, "descricao": "Registro sintético de solicitacao #3 (fábrica)", "origem": "synthetic", "projeto_id": "prj-260bf1d55a", "referencia": "REF-04585", "prioridade": "alta"}, {"id": 4, "codigo": "SOL-9837", "nome": "Diego Solicitacao", "status": "pendente", "valor": 278.37, "descricao": "Registro sintético de solicitacao #4 (fábrica)", "origem": "synthetic", "projeto_id": "prj-260bf1d55a", "referencia": "REF-26837", "prioridade": "alta"}, {"id": 5, "codigo": "SOL-4192", "nome": "Elena Solicitacao", "status": "ativo", "valor": 31.92, "descricao": "Registro sintético de solicitacao #5 (fábrica)", "origem": "synthetic", "projeto_id": "prj-260bf1d55a", "referencia": "REF-02192", "prioridade": "baixa"}, {"id": 6, "codigo": "SOL-6594", "nome": "Fábio Solicitacao", "status": "concluido", "valor": 505.94, "descricao": "Registro sintético de solicitacao #6 (fábrica)", "origem": "synthetic", "projeto_id": "prj-260bf1d55a", "referencia": "REF-49594", "prioridade": "alta"}, {"id": 7, "codigo": "SOL-2813", "nome": "Gisele Solicitacao", "status": "pendente", "valor": 58.13, "descricao": "Registro sintético de solicitacao #7 (fábrica)", "origem": "synthetic", "projeto_id": "prj-260bf1d55a", "referencia": "REF-04813", "prioridade": "media"}, {"id": 8, "codigo": "SOL-5872", "nome": "Hugo Solicitacao", "status": "ativo", "valor": 368.72, "descricao": "Registro sintético de solicitacao #8 (fábrica)", "origem": "synthetic", "projeto_id": "prj-260bf1d55a", "referencia": "REF-35872", "prioridade": "baixa"}], "aprovacao": [{"id": 1, "codigo": "APR-9982", "nome": "Ana Aprovacao", "status": "concluido", "valor": 59.82, "descricao": "Registro sintético de aprovacao #1 (fábrica)", "origem": "synthetic", "projeto_id": "prj-260bf1d55a"}, {"id": 2, "codigo": "APR-5356", "nome": "Bruno Aprovacao", "status": "ativo", "valor": 263.56, "descricao": "Registro sintético de aprovacao #2 (fábrica)", "origem": "synthetic", "projeto_id": "prj-260bf1d55a"}, {"id": 3, "codigo": "APR-5239", "nome": "Carla Aprovacao", "status": "cancelado", "valor": 412.39, "descricao": "Registro sintético de aprovacao #3 (fábrica)", "origem": "synthetic", "projeto_id": "prj-260bf1d55a"}, {"id": 4, "codigo": "APR-1061", "nome": "Diego Aprovacao", "status": "pendente", "valor": 190.61, "descricao": "Registro sintético de aprovacao #4 (fábrica)", "origem": "synthetic", "projeto_id": "prj-260bf1d55a"}, {"id": 5, "codigo": "APR-2663", "nome": "Elena Aprovacao", "status": "cancelado", "valor": 146.63, "descricao": "Registro sintético de aprovacao #5 (fábrica)", "origem": "synthetic", "projeto_id": "prj-260bf1d55a"}, {"id": 6, "codigo": "APR-2318", "nome": "Fábio Aprovacao", "status": "concluido", "valor": 253.18, "descricao": "Registro sintético de aprovacao #6 (fábrica)", "origem": "synthetic", "projeto_id": "prj-260bf1d55a"}, {"id": 7, "codigo": "APR-9246", "nome": "Gisele Aprovacao", "status": "concluido", "valor": 402.46, "descricao": "Registro sintético de aprovacao #7 (fábrica)", "origem": "synthetic", "projeto_id": "prj-260bf1d55a"}, {"id": 8, "codigo": "APR-1686", "nome": "Hugo Aprovacao", "status": "concluido", "valor": 46.86, "descricao": "Registro sintético de aprovacao #8 (fábrica)", "origem": "synthetic", "projeto_id": "prj-260bf1d55a"}], "anexo": [{"id": 1, "codigo": "ANE-9703", "nome": "Ana Anexo", "status": "cancelado", "valor": 157.03, "descricao": "Registro sintético de anexo #1 (fábrica)", "origem": "synthetic", "projeto_id": "prj-260bf1d55a"}, {"id": 2, "codigo": "ANE-9213", "nome": "Bruno Anexo", "status": "pendente", "valor": 142.13, "descricao": "Registro sintético de anexo #2 (fábrica)", "origem": "synthetic", "projeto_id": "prj-260bf1d55a"}, {"id": 3, "codigo": "ANE-4615", "nome": "Carla Anexo", "status": "cancelado", "valor": 436.15, "descricao": "Registro sintético de anexo #3 (fábrica)", "origem": "synthetic", "projeto_id": "prj-260bf1d55a"}, {"id": 4, "codigo": "ANE-2045", "nome": "Diego Anexo", "status": "pendente", "valor": 490.45, "descricao": "Registro sintético de anexo #4 (fábrica)", "origem": "synthetic", "projeto_id": "prj-260bf1d55a"}, {"id": 5, "codigo": "ANE-8869", "nome": "Elena Anexo", "status": "pendente", "valor": 108.69, "descricao": "Registro sintético de anexo #5 (fábrica)", "origem": "synthetic", "projeto_id": "prj-260bf1d55a"}, {"id": 6, "codigo": "ANE-2696", "nome": "Fábio Anexo", "status": "ativo", "valor": 56.96, "descricao": "Registro sintético de anexo #6 (fábrica)", "origem": "synthetic", "projeto_id": "prj-260bf1d55a"}, {"id": 7, "codigo": "ANE-3642", "nome": "Gisele Anexo", "status": "concluido", "valor": 456.42, "descricao": "Registro sintético de anexo #7 (fábrica)", "origem": "synthetic", "projeto_id": "prj-260bf1d55a"}, {"id": 8, "codigo": "ANE-6475", "nome": "Hugo Anexo", "status": "cancelado", "valor": 44.75, "descricao": "Registro sintético de anexo #8 (fábrica)", "origem": "synthetic", "projeto_id": "prj-260bf1d55a"}]}''')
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
