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

_SEED_EMBEDDED = json.loads(r'''{"colaborador": [{"id": 1, "codigo": "COL-2381", "nome": "Ana Colaborador", "status": "pendente", "valor": 43.81, "descricao": "Registro sintético de colaborador #1 (fábrica)", "origem": "synthetic", "projeto_id": "prj-6895163a2f", "email": "ana.colaborador1@exemplo.local", "papel": "operador"}, {"id": 2, "codigo": "COL-9910", "nome": "Bruno Colaborador", "status": "concluido", "valor": 249.1, "descricao": "Registro sintético de colaborador #2 (fábrica)", "origem": "synthetic", "projeto_id": "prj-6895163a2f", "email": "bruno.colaborador2@exemplo.local", "papel": "gestor"}, {"id": 3, "codigo": "COL-4122", "nome": "Carla Colaborador", "status": "concluido", "valor": 501.22, "descricao": "Registro sintético de colaborador #3 (fábrica)", "origem": "synthetic", "projeto_id": "prj-6895163a2f", "email": "carla.colaborador3@exemplo.local", "papel": "gestor"}, {"id": 4, "codigo": "COL-2523", "nome": "Diego Colaborador", "status": "cancelado", "valor": 315.23, "descricao": "Registro sintético de colaborador #4 (fábrica)", "origem": "synthetic", "projeto_id": "prj-6895163a2f", "email": "diego.colaborador4@exemplo.local", "papel": "usuario"}, {"id": 5, "codigo": "COL-6741", "nome": "Elena Colaborador", "status": "pendente", "valor": 507.41, "descricao": "Registro sintético de colaborador #5 (fábrica)", "origem": "synthetic", "projeto_id": "prj-6895163a2f", "email": "elena.colaborador5@exemplo.local", "papel": "operador"}, {"id": 6, "codigo": "COL-8218", "nome": "Fábio Colaborador", "status": "concluido", "valor": 42.18, "descricao": "Registro sintético de colaborador #6 (fábrica)", "origem": "synthetic", "projeto_id": "prj-6895163a2f", "email": "fábio.colaborador6@exemplo.local", "papel": "gestor"}, {"id": 7, "codigo": "COL-8185", "nome": "Gisele Colaborador", "status": "pendente", "valor": 441.85, "descricao": "Registro sintético de colaborador #7 (fábrica)", "origem": "synthetic", "projeto_id": "prj-6895163a2f", "email": "gisele.colaborador7@exemplo.local", "papel": "operador"}, {"id": 8, "codigo": "COL-3100", "nome": "Hugo Colaborador", "status": "ativo", "valor": 271.0, "descricao": "Registro sintético de colaborador #8 (fábrica)", "origem": "synthetic", "projeto_id": "prj-6895163a2f", "email": "hugo.colaborador8@exemplo.local", "papel": "admin"}], "solicitacao": [{"id": 1, "codigo": "SOL-7019", "nome": "Ana Solicitacao", "status": "cancelado", "valor": 150.19, "descricao": "Registro sintético de solicitacao #1 (fábrica)", "origem": "synthetic", "projeto_id": "prj-6895163a2f", "referencia": "REF-14019", "prioridade": "media"}, {"id": 2, "codigo": "SOL-3382", "nome": "Bruno Solicitacao", "status": "concluido", "valor": 413.82, "descricao": "Registro sintético de solicitacao #2 (fábrica)", "origem": "synthetic", "projeto_id": "prj-6895163a2f", "referencia": "REF-40382", "prioridade": "baixa"}, {"id": 3, "codigo": "SOL-8102", "nome": "Carla Solicitacao", "status": "concluido", "valor": 431.02, "descricao": "Registro sintético de solicitacao #3 (fábrica)", "origem": "synthetic", "projeto_id": "prj-6895163a2f", "referencia": "REF-42102", "prioridade": "media"}, {"id": 4, "codigo": "SOL-3875", "nome": "Diego Solicitacao", "status": "cancelado", "valor": 118.75, "descricao": "Registro sintético de solicitacao #4 (fábrica)", "origem": "synthetic", "projeto_id": "prj-6895163a2f", "referencia": "REF-60875", "prioridade": "media"}, {"id": 5, "codigo": "SOL-3605", "nome": "Elena Solicitacao", "status": "pendente", "valor": 246.05, "descricao": "Registro sintético de solicitacao #5 (fábrica)", "origem": "synthetic", "projeto_id": "prj-6895163a2f", "referencia": "REF-73605", "prioridade": "media"}, {"id": 6, "codigo": "SOL-5668", "nome": "Fábio Solicitacao", "status": "ativo", "valor": 16.68, "descricao": "Registro sintético de solicitacao #6 (fábrica)", "origem": "synthetic", "projeto_id": "prj-6895163a2f", "referencia": "REF-50668", "prioridade": "baixa"}, {"id": 7, "codigo": "SOL-4673", "nome": "Gisele Solicitacao", "status": "pendente", "valor": 36.73, "descricao": "Registro sintético de solicitacao #7 (fábrica)", "origem": "synthetic", "projeto_id": "prj-6895163a2f", "referencia": "REF-52673", "prioridade": "media"}, {"id": 8, "codigo": "SOL-5488", "nome": "Hugo Solicitacao", "status": "ativo", "valor": 104.88, "descricao": "Registro sintético de solicitacao #8 (fábrica)", "origem": "synthetic", "projeto_id": "prj-6895163a2f", "referencia": "REF-09488", "prioridade": "baixa"}], "aprovacao": [{"id": 1, "codigo": "APR-2658", "nome": "Ana Aprovacao", "status": "concluido", "valor": 236.58, "descricao": "Registro sintético de aprovacao #1 (fábrica)", "origem": "synthetic", "projeto_id": "prj-6895163a2f"}, {"id": 2, "codigo": "APR-8733", "nome": "Bruno Aprovacao", "status": "pendente", "valor": 337.33, "descricao": "Registro sintético de aprovacao #2 (fábrica)", "origem": "synthetic", "projeto_id": "prj-6895163a2f"}, {"id": 3, "codigo": "APR-1458", "nome": "Carla Aprovacao", "status": "concluido", "valor": 454.58, "descricao": "Registro sintético de aprovacao #3 (fábrica)", "origem": "synthetic", "projeto_id": "prj-6895163a2f"}, {"id": 4, "codigo": "APR-8123", "nome": "Diego Aprovacao", "status": "cancelado", "valor": 271.23, "descricao": "Registro sintético de aprovacao #4 (fábrica)", "origem": "synthetic", "projeto_id": "prj-6895163a2f"}, {"id": 5, "codigo": "APR-8557", "nome": "Elena Aprovacao", "status": "pendente", "valor": 505.57, "descricao": "Registro sintético de aprovacao #5 (fábrica)", "origem": "synthetic", "projeto_id": "prj-6895163a2f"}, {"id": 6, "codigo": "APR-4488", "nome": "Fábio Aprovacao", "status": "ativo", "valor": 454.88, "descricao": "Registro sintético de aprovacao #6 (fábrica)", "origem": "synthetic", "projeto_id": "prj-6895163a2f"}, {"id": 7, "codigo": "APR-6481", "nome": "Gisele Aprovacao", "status": "pendente", "valor": 14.81, "descricao": "Registro sintético de aprovacao #7 (fábrica)", "origem": "synthetic", "projeto_id": "prj-6895163a2f"}, {"id": 8, "codigo": "APR-7220", "nome": "Hugo Aprovacao", "status": "ativo", "valor": 52.2, "descricao": "Registro sintético de aprovacao #8 (fábrica)", "origem": "synthetic", "projeto_id": "prj-6895163a2f"}], "anexo": [{"id": 1, "codigo": "ANE-7509", "nome": "Ana Anexo", "status": "pendente", "valor": 65.09, "descricao": "Registro sintético de anexo #1 (fábrica)", "origem": "synthetic", "projeto_id": "prj-6895163a2f"}, {"id": 2, "codigo": "ANE-8841", "nome": "Bruno Anexo", "status": "pendente", "valor": 88.41, "descricao": "Registro sintético de anexo #2 (fábrica)", "origem": "synthetic", "projeto_id": "prj-6895163a2f"}, {"id": 3, "codigo": "ANE-4979", "nome": "Carla Anexo", "status": "cancelado", "valor": 339.79, "descricao": "Registro sintético de anexo #3 (fábrica)", "origem": "synthetic", "projeto_id": "prj-6895163a2f"}, {"id": 4, "codigo": "ANE-3667", "nome": "Diego Anexo", "status": "cancelado", "valor": 326.67, "descricao": "Registro sintético de anexo #4 (fábrica)", "origem": "synthetic", "projeto_id": "prj-6895163a2f"}, {"id": 5, "codigo": "ANE-6142", "nome": "Elena Anexo", "status": "concluido", "valor": 101.42, "descricao": "Registro sintético de anexo #5 (fábrica)", "origem": "synthetic", "projeto_id": "prj-6895163a2f"}, {"id": 6, "codigo": "ANE-4548", "nome": "Fábio Anexo", "status": "ativo", "valor": 225.48, "descricao": "Registro sintético de anexo #6 (fábrica)", "origem": "synthetic", "projeto_id": "prj-6895163a2f"}, {"id": 7, "codigo": "ANE-7817", "nome": "Gisele Anexo", "status": "pendente", "valor": 148.17, "descricao": "Registro sintético de anexo #7 (fábrica)", "origem": "synthetic", "projeto_id": "prj-6895163a2f"}, {"id": 8, "codigo": "ANE-2640", "nome": "Hugo Anexo", "status": "ativo", "valor": 496.4, "descricao": "Registro sintético de anexo #8 (fábrica)", "origem": "synthetic", "projeto_id": "prj-6895163a2f"}]}''')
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
