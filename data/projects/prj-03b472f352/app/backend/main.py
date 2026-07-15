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

_SEED_EMBEDDED = json.loads(r'''{"colaborador": [{"id": 1, "codigo": "COL-9215", "nome": "Ana Colaborador", "status": "cancelado", "valor": 72.15, "descricao": "Registro sintético de colaborador #1 (fábrica)", "origem": "synthetic", "projeto_id": "prj-03b472f352", "email": "ana.colaborador1@exemplo.local", "papel": "usuario"}, {"id": 2, "codigo": "COL-3248", "nome": "Bruno Colaborador", "status": "ativo", "valor": 432.48, "descricao": "Registro sintético de colaborador #2 (fábrica)", "origem": "synthetic", "projeto_id": "prj-03b472f352", "email": "bruno.colaborador2@exemplo.local", "papel": "admin"}, {"id": 3, "codigo": "COL-9203", "nome": "Carla Colaborador", "status": "cancelado", "valor": 282.03, "descricao": "Registro sintético de colaborador #3 (fábrica)", "origem": "synthetic", "projeto_id": "prj-03b472f352", "email": "carla.colaborador3@exemplo.local", "papel": "usuario"}, {"id": 4, "codigo": "COL-9111", "nome": "Diego Colaborador", "status": "cancelado", "valor": 51.11, "descricao": "Registro sintético de colaborador #4 (fábrica)", "origem": "synthetic", "projeto_id": "prj-03b472f352", "email": "diego.colaborador4@exemplo.local", "papel": "usuario"}, {"id": 5, "codigo": "COL-2851", "nome": "Elena Colaborador", "status": "cancelado", "valor": 178.51, "descricao": "Registro sintético de colaborador #5 (fábrica)", "origem": "synthetic", "projeto_id": "prj-03b472f352", "email": "elena.colaborador5@exemplo.local", "papel": "usuario"}, {"id": 6, "codigo": "COL-4223", "nome": "Fábio Colaborador", "status": "cancelado", "valor": 262.23, "descricao": "Registro sintético de colaborador #6 (fábrica)", "origem": "synthetic", "projeto_id": "prj-03b472f352", "email": "fábio.colaborador6@exemplo.local", "papel": "usuario"}, {"id": 7, "codigo": "COL-7601", "nome": "Gisele Colaborador", "status": "pendente", "valor": 316.01, "descricao": "Registro sintético de colaborador #7 (fábrica)", "origem": "synthetic", "projeto_id": "prj-03b472f352", "email": "gisele.colaborador7@exemplo.local", "papel": "operador"}, {"id": 8, "codigo": "COL-9470", "nome": "Hugo Colaborador", "status": "concluido", "valor": 14.7, "descricao": "Registro sintético de colaborador #8 (fábrica)", "origem": "synthetic", "projeto_id": "prj-03b472f352", "email": "hugo.colaborador8@exemplo.local", "papel": "gestor"}], "solicitacao": [{"id": 1, "codigo": "SOL-3815", "nome": "Ana Solicitacao", "status": "cancelado", "valor": 438.15, "descricao": "Registro sintético de solicitacao #1 (fábrica)", "origem": "synthetic", "projeto_id": "prj-03b472f352", "referencia": "REF-42815", "prioridade": "media"}, {"id": 2, "codigo": "SOL-2972", "nome": "Bruno Solicitacao", "status": "ativo", "valor": 279.72, "descricao": "Registro sintético de solicitacao #2 (fábrica)", "origem": "synthetic", "projeto_id": "prj-03b472f352", "referencia": "REF-76972", "prioridade": "media"}, {"id": 3, "codigo": "SOL-2376", "nome": "Carla Solicitacao", "status": "ativo", "valor": 303.76, "descricao": "Registro sintético de solicitacao #3 (fábrica)", "origem": "synthetic", "projeto_id": "prj-03b472f352", "referencia": "REF-79376", "prioridade": "alta"}, {"id": 4, "codigo": "SOL-1756", "nome": "Diego Solicitacao", "status": "ativo", "valor": 387.56, "descricao": "Registro sintético de solicitacao #4 (fábrica)", "origem": "synthetic", "projeto_id": "prj-03b472f352", "referencia": "REF-37756", "prioridade": "baixa"}, {"id": 5, "codigo": "SOL-6774", "nome": "Elena Solicitacao", "status": "concluido", "valor": 87.74, "descricao": "Registro sintético de solicitacao #5 (fábrica)", "origem": "synthetic", "projeto_id": "prj-03b472f352", "referencia": "REF-57774", "prioridade": "alta"}, {"id": 6, "codigo": "SOL-5973", "nome": "Fábio Solicitacao", "status": "pendente", "valor": 179.73, "descricao": "Registro sintético de solicitacao #6 (fábrica)", "origem": "synthetic", "projeto_id": "prj-03b472f352", "referencia": "REF-16973", "prioridade": "alta"}, {"id": 7, "codigo": "SOL-8913", "nome": "Gisele Solicitacao", "status": "pendente", "valor": 279.13, "descricao": "Registro sintético de solicitacao #7 (fábrica)", "origem": "synthetic", "projeto_id": "prj-03b472f352", "referencia": "REF-26913", "prioridade": "alta"}, {"id": 8, "codigo": "SOL-1616", "nome": "Hugo Solicitacao", "status": "ativo", "valor": 66.16, "descricao": "Registro sintético de solicitacao #8 (fábrica)", "origem": "synthetic", "projeto_id": "prj-03b472f352", "referencia": "REF-55616", "prioridade": "media"}], "aprovacao": [{"id": 1, "codigo": "APR-2138", "nome": "Ana Aprovacao", "status": "concluido", "valor": 321.38, "descricao": "Registro sintético de aprovacao #1 (fábrica)", "origem": "synthetic", "projeto_id": "prj-03b472f352"}, {"id": 2, "codigo": "APR-7933", "nome": "Bruno Aprovacao", "status": "pendente", "valor": 219.33, "descricao": "Registro sintético de aprovacao #2 (fábrica)", "origem": "synthetic", "projeto_id": "prj-03b472f352"}, {"id": 3, "codigo": "APR-9265", "nome": "Carla Aprovacao", "status": "pendente", "valor": 112.65, "descricao": "Registro sintético de aprovacao #3 (fábrica)", "origem": "synthetic", "projeto_id": "prj-03b472f352"}, {"id": 4, "codigo": "APR-6908", "nome": "Diego Aprovacao", "status": "ativo", "valor": 319.08, "descricao": "Registro sintético de aprovacao #4 (fábrica)", "origem": "synthetic", "projeto_id": "prj-03b472f352"}, {"id": 5, "codigo": "APR-6892", "nome": "Elena Aprovacao", "status": "ativo", "valor": 498.92, "descricao": "Registro sintético de aprovacao #5 (fábrica)", "origem": "synthetic", "projeto_id": "prj-03b472f352"}, {"id": 6, "codigo": "APR-8151", "nome": "Fábio Aprovacao", "status": "cancelado", "valor": 371.51, "descricao": "Registro sintético de aprovacao #6 (fábrica)", "origem": "synthetic", "projeto_id": "prj-03b472f352"}, {"id": 7, "codigo": "APR-9564", "nome": "Gisele Aprovacao", "status": "ativo", "valor": 85.64, "descricao": "Registro sintético de aprovacao #7 (fábrica)", "origem": "synthetic", "projeto_id": "prj-03b472f352"}, {"id": 8, "codigo": "APR-4221", "nome": "Hugo Aprovacao", "status": "pendente", "valor": 322.21, "descricao": "Registro sintético de aprovacao #8 (fábrica)", "origem": "synthetic", "projeto_id": "prj-03b472f352"}], "anexo": [{"id": 1, "codigo": "ANE-9797", "nome": "Ana Anexo", "status": "pendente", "valor": 357.97, "descricao": "Registro sintético de anexo #1 (fábrica)", "origem": "synthetic", "projeto_id": "prj-03b472f352"}, {"id": 2, "codigo": "ANE-7223", "nome": "Bruno Anexo", "status": "cancelado", "valor": 152.23, "descricao": "Registro sintético de anexo #2 (fábrica)", "origem": "synthetic", "projeto_id": "prj-03b472f352"}, {"id": 3, "codigo": "ANE-1744", "nome": "Carla Anexo", "status": "ativo", "valor": 137.44, "descricao": "Registro sintético de anexo #3 (fábrica)", "origem": "synthetic", "projeto_id": "prj-03b472f352"}, {"id": 4, "codigo": "ANE-4051", "nome": "Diego Anexo", "status": "cancelado", "valor": 340.51, "descricao": "Registro sintético de anexo #4 (fábrica)", "origem": "synthetic", "projeto_id": "prj-03b472f352"}, {"id": 5, "codigo": "ANE-3286", "nome": "Elena Anexo", "status": "concluido", "valor": 52.86, "descricao": "Registro sintético de anexo #5 (fábrica)", "origem": "synthetic", "projeto_id": "prj-03b472f352"}, {"id": 6, "codigo": "ANE-8736", "nome": "Fábio Anexo", "status": "ativo", "valor": 317.36, "descricao": "Registro sintético de anexo #6 (fábrica)", "origem": "synthetic", "projeto_id": "prj-03b472f352"}, {"id": 7, "codigo": "ANE-1070", "nome": "Gisele Anexo", "status": "concluido", "valor": 30.7, "descricao": "Registro sintético de anexo #7 (fábrica)", "origem": "synthetic", "projeto_id": "prj-03b472f352"}, {"id": 8, "codigo": "ANE-4505", "nome": "Hugo Anexo", "status": "pendente", "valor": 75.05, "descricao": "Registro sintético de anexo #8 (fábrica)", "origem": "synthetic", "projeto_id": "prj-03b472f352"}]}''')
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
