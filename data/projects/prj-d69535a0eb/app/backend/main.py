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

_SEED_EMBEDDED = json.loads(r'''{"colaborador": [{"id": 1, "codigo": "COL-2114", "nome": "Ana Colaborador", "status": "concluido", "valor": 351.14, "descricao": "Registro sintético de colaborador #1 (fábrica)", "origem": "synthetic", "projeto_id": "prj-d69535a0eb", "email": "ana.colaborador1@exemplo.local", "papel": "gestor"}, {"id": 2, "codigo": "COL-2606", "nome": "Bruno Colaborador", "status": "concluido", "valor": 496.06, "descricao": "Registro sintético de colaborador #2 (fábrica)", "origem": "synthetic", "projeto_id": "prj-d69535a0eb", "email": "bruno.colaborador2@exemplo.local", "papel": "gestor"}, {"id": 3, "codigo": "COL-9627", "nome": "Carla Colaborador", "status": "cancelado", "valor": 386.27, "descricao": "Registro sintético de colaborador #3 (fábrica)", "origem": "synthetic", "projeto_id": "prj-d69535a0eb", "email": "carla.colaborador3@exemplo.local", "papel": "usuario"}, {"id": 4, "codigo": "COL-1422", "nome": "Diego Colaborador", "status": "concluido", "valor": 234.22, "descricao": "Registro sintético de colaborador #4 (fábrica)", "origem": "synthetic", "projeto_id": "prj-d69535a0eb", "email": "diego.colaborador4@exemplo.local", "papel": "gestor"}, {"id": 5, "codigo": "COL-7106", "nome": "Elena Colaborador", "status": "concluido", "valor": 101.06, "descricao": "Registro sintético de colaborador #5 (fábrica)", "origem": "synthetic", "projeto_id": "prj-d69535a0eb", "email": "elena.colaborador5@exemplo.local", "papel": "gestor"}, {"id": 6, "codigo": "COL-3415", "nome": "Fábio Colaborador", "status": "cancelado", "valor": 354.15, "descricao": "Registro sintético de colaborador #6 (fábrica)", "origem": "synthetic", "projeto_id": "prj-d69535a0eb", "email": "fábio.colaborador6@exemplo.local", "papel": "usuario"}, {"id": 7, "codigo": "COL-4956", "nome": "Gisele Colaborador", "status": "ativo", "valor": 139.56, "descricao": "Registro sintético de colaborador #7 (fábrica)", "origem": "synthetic", "projeto_id": "prj-d69535a0eb", "email": "gisele.colaborador7@exemplo.local", "papel": "admin"}, {"id": 8, "codigo": "COL-4820", "nome": "Hugo Colaborador", "status": "ativo", "valor": 478.2, "descricao": "Registro sintético de colaborador #8 (fábrica)", "origem": "synthetic", "projeto_id": "prj-d69535a0eb", "email": "hugo.colaborador8@exemplo.local", "papel": "admin"}], "solicitacao": [{"id": 1, "codigo": "SOL-7749", "nome": "Ana Solicitacao", "status": "pendente", "valor": 257.49, "descricao": "Registro sintético de solicitacao #1 (fábrica)", "origem": "synthetic", "projeto_id": "prj-d69535a0eb", "referencia": "REF-74749", "prioridade": "alta"}, {"id": 2, "codigo": "SOL-2223", "nome": "Bruno Solicitacao", "status": "cancelado", "valor": 482.23, "descricao": "Registro sintético de solicitacao #2 (fábrica)", "origem": "synthetic", "projeto_id": "prj-d69535a0eb", "referencia": "REF-97223", "prioridade": "alta"}, {"id": 3, "codigo": "SOL-7371", "nome": "Carla Solicitacao", "status": "cancelado", "valor": 293.71, "descricao": "Registro sintético de solicitacao #3 (fábrica)", "origem": "synthetic", "projeto_id": "prj-d69535a0eb", "referencia": "REF-78371", "prioridade": "alta"}, {"id": 4, "codigo": "SOL-8206", "nome": "Diego Solicitacao", "status": "concluido", "valor": 212.06, "descricao": "Registro sintético de solicitacao #4 (fábrica)", "origem": "synthetic", "projeto_id": "prj-d69535a0eb", "referencia": "REF-70206", "prioridade": "baixa"}, {"id": 5, "codigo": "SOL-3523", "nome": "Elena Solicitacao", "status": "cancelado", "valor": 25.23, "descricao": "Registro sintético de solicitacao #5 (fábrica)", "origem": "synthetic", "projeto_id": "prj-d69535a0eb", "referencia": "REF-01523", "prioridade": "baixa"}, {"id": 6, "codigo": "SOL-2805", "nome": "Fábio Solicitacao", "status": "pendente", "valor": 428.05, "descricao": "Registro sintético de solicitacao #6 (fábrica)", "origem": "synthetic", "projeto_id": "prj-d69535a0eb", "referencia": "REF-41805", "prioridade": "alta"}, {"id": 7, "codigo": "SOL-8584", "nome": "Gisele Solicitacao", "status": "ativo", "valor": 325.84, "descricao": "Registro sintético de solicitacao #7 (fábrica)", "origem": "synthetic", "projeto_id": "prj-d69535a0eb", "referencia": "REF-31584", "prioridade": "baixa"}, {"id": 8, "codigo": "SOL-1883", "nome": "Hugo Solicitacao", "status": "cancelado", "valor": 348.83, "descricao": "Registro sintético de solicitacao #8 (fábrica)", "origem": "synthetic", "projeto_id": "prj-d69535a0eb", "referencia": "REF-33883", "prioridade": "media"}], "aprovacao": [{"id": 1, "codigo": "APR-4254", "nome": "Ana Aprovacao", "status": "concluido", "valor": 62.54, "descricao": "Registro sintético de aprovacao #1 (fábrica)", "origem": "synthetic", "projeto_id": "prj-d69535a0eb"}, {"id": 2, "codigo": "APR-6406", "nome": "Bruno Aprovacao", "status": "concluido", "valor": 374.06, "descricao": "Registro sintético de aprovacao #2 (fábrica)", "origem": "synthetic", "projeto_id": "prj-d69535a0eb"}, {"id": 3, "codigo": "APR-4300", "nome": "Carla Aprovacao", "status": "ativo", "valor": 273.0, "descricao": "Registro sintético de aprovacao #3 (fábrica)", "origem": "synthetic", "projeto_id": "prj-d69535a0eb"}, {"id": 4, "codigo": "APR-6079", "nome": "Diego Aprovacao", "status": "cancelado", "valor": 400.79, "descricao": "Registro sintético de aprovacao #4 (fábrica)", "origem": "synthetic", "projeto_id": "prj-d69535a0eb"}, {"id": 5, "codigo": "APR-5329", "nome": "Elena Aprovacao", "status": "pendente", "valor": 123.29, "descricao": "Registro sintético de aprovacao #5 (fábrica)", "origem": "synthetic", "projeto_id": "prj-d69535a0eb"}, {"id": 6, "codigo": "APR-3865", "nome": "Fábio Aprovacao", "status": "pendente", "valor": 448.65, "descricao": "Registro sintético de aprovacao #6 (fábrica)", "origem": "synthetic", "projeto_id": "prj-d69535a0eb"}, {"id": 7, "codigo": "APR-5504", "nome": "Gisele Aprovacao", "status": "ativo", "valor": 425.04, "descricao": "Registro sintético de aprovacao #7 (fábrica)", "origem": "synthetic", "projeto_id": "prj-d69535a0eb"}, {"id": 8, "codigo": "APR-6623", "nome": "Hugo Aprovacao", "status": "cancelado", "valor": 406.23, "descricao": "Registro sintético de aprovacao #8 (fábrica)", "origem": "synthetic", "projeto_id": "prj-d69535a0eb"}], "anexo": [{"id": 1, "codigo": "ANE-8785", "nome": "Ana Anexo", "status": "pendente", "valor": 97.85, "descricao": "Registro sintético de anexo #1 (fábrica)", "origem": "synthetic", "projeto_id": "prj-d69535a0eb"}, {"id": 2, "codigo": "ANE-3165", "nome": "Bruno Anexo", "status": "pendente", "valor": 251.65, "descricao": "Registro sintético de anexo #2 (fábrica)", "origem": "synthetic", "projeto_id": "prj-d69535a0eb"}, {"id": 3, "codigo": "ANE-3597", "nome": "Carla Anexo", "status": "pendente", "valor": 475.97, "descricao": "Registro sintético de anexo #3 (fábrica)", "origem": "synthetic", "projeto_id": "prj-d69535a0eb"}, {"id": 4, "codigo": "ANE-1658", "nome": "Diego Anexo", "status": "concluido", "valor": 56.58, "descricao": "Registro sintético de anexo #4 (fábrica)", "origem": "synthetic", "projeto_id": "prj-d69535a0eb"}, {"id": 5, "codigo": "ANE-1127", "nome": "Elena Anexo", "status": "cancelado", "valor": 321.27, "descricao": "Registro sintético de anexo #5 (fábrica)", "origem": "synthetic", "projeto_id": "prj-d69535a0eb"}, {"id": 6, "codigo": "ANE-9018", "nome": "Fábio Anexo", "status": "concluido", "valor": 500.18, "descricao": "Registro sintético de anexo #6 (fábrica)", "origem": "synthetic", "projeto_id": "prj-d69535a0eb"}, {"id": 7, "codigo": "ANE-3231", "nome": "Gisele Anexo", "status": "cancelado", "valor": 312.31, "descricao": "Registro sintético de anexo #7 (fábrica)", "origem": "synthetic", "projeto_id": "prj-d69535a0eb"}, {"id": 8, "codigo": "ANE-1989", "nome": "Hugo Anexo", "status": "pendente", "valor": 199.89, "descricao": "Registro sintético de anexo #8 (fábrica)", "origem": "synthetic", "projeto_id": "prj-d69535a0eb"}]}''')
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
