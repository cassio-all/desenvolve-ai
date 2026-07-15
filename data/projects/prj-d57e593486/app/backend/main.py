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

_SEED_EMBEDDED = json.loads(r'''{"colaborador": [{"id": 1, "codigo": "COL-5444", "nome": "Ana Colaborador", "status": "ativo", "valor": 354.44, "descricao": "Registro sintético de colaborador #1 (fábrica)", "origem": "synthetic", "projeto_id": "prj-d57e593486", "email": "ana.colaborador1@exemplo.local", "papel": "admin"}, {"id": 2, "codigo": "COL-8881", "nome": "Bruno Colaborador", "status": "pendente", "valor": 208.81, "descricao": "Registro sintético de colaborador #2 (fábrica)", "origem": "synthetic", "projeto_id": "prj-d57e593486", "email": "bruno.colaborador2@exemplo.local", "papel": "operador"}, {"id": 3, "codigo": "COL-7594", "nome": "Carla Colaborador", "status": "concluido", "valor": 95.94, "descricao": "Registro sintético de colaborador #3 (fábrica)", "origem": "synthetic", "projeto_id": "prj-d57e593486", "email": "carla.colaborador3@exemplo.local", "papel": "gestor"}, {"id": 4, "codigo": "COL-9076", "nome": "Diego Colaborador", "status": "ativo", "valor": 310.76, "descricao": "Registro sintético de colaborador #4 (fábrica)", "origem": "synthetic", "projeto_id": "prj-d57e593486", "email": "diego.colaborador4@exemplo.local", "papel": "admin"}, {"id": 5, "codigo": "COL-1963", "nome": "Elena Colaborador", "status": "cancelado", "valor": 379.63, "descricao": "Registro sintético de colaborador #5 (fábrica)", "origem": "synthetic", "projeto_id": "prj-d57e593486", "email": "elena.colaborador5@exemplo.local", "papel": "usuario"}, {"id": 6, "codigo": "COL-7400", "nome": "Fábio Colaborador", "status": "ativo", "valor": 354.0, "descricao": "Registro sintético de colaborador #6 (fábrica)", "origem": "synthetic", "projeto_id": "prj-d57e593486", "email": "fábio.colaborador6@exemplo.local", "papel": "admin"}, {"id": 7, "codigo": "COL-8022", "nome": "Gisele Colaborador", "status": "concluido", "valor": 270.22, "descricao": "Registro sintético de colaborador #7 (fábrica)", "origem": "synthetic", "projeto_id": "prj-d57e593486", "email": "gisele.colaborador7@exemplo.local", "papel": "gestor"}, {"id": 8, "codigo": "COL-1350", "nome": "Hugo Colaborador", "status": "concluido", "valor": 13.5, "descricao": "Registro sintético de colaborador #8 (fábrica)", "origem": "synthetic", "projeto_id": "prj-d57e593486", "email": "hugo.colaborador8@exemplo.local", "papel": "gestor"}], "solicitacao": [{"id": 1, "codigo": "SOL-8296", "nome": "Ana Solicitacao", "status": "ativo", "valor": 282.96, "descricao": "Registro sintético de solicitacao #1 (fábrica)", "origem": "synthetic", "projeto_id": "prj-d57e593486", "referencia": "REF-27296", "prioridade": "baixa"}, {"id": 2, "codigo": "SOL-5438", "nome": "Bruno Solicitacao", "status": "concluido", "valor": 144.38, "descricao": "Registro sintético de solicitacao #2 (fábrica)", "origem": "synthetic", "projeto_id": "prj-d57e593486", "referencia": "REF-63438", "prioridade": "media"}, {"id": 3, "codigo": "SOL-9567", "nome": "Carla Solicitacao", "status": "cancelado", "valor": 115.67, "descricao": "Registro sintético de solicitacao #3 (fábrica)", "origem": "synthetic", "projeto_id": "prj-d57e593486", "referencia": "REF-60567", "prioridade": "alta"}, {"id": 4, "codigo": "SOL-6888", "nome": "Diego Solicitacao", "status": "ativo", "valor": 198.88, "descricao": "Registro sintético de solicitacao #4 (fábrica)", "origem": "synthetic", "projeto_id": "prj-d57e593486", "referencia": "REF-68888", "prioridade": "alta"}, {"id": 5, "codigo": "SOL-1705", "nome": "Elena Solicitacao", "status": "pendente", "valor": 267.05, "descricao": "Registro sintético de solicitacao #5 (fábrica)", "origem": "synthetic", "projeto_id": "prj-d57e593486", "referencia": "REF-75705", "prioridade": "baixa"}, {"id": 6, "codigo": "SOL-7234", "nome": "Fábio Solicitacao", "status": "concluido", "valor": 102.34, "descricao": "Registro sintético de solicitacao #6 (fábrica)", "origem": "synthetic", "projeto_id": "prj-d57e593486", "referencia": "REF-59234", "prioridade": "baixa"}, {"id": 7, "codigo": "SOL-1536", "nome": "Gisele Solicitacao", "status": "ativo", "valor": 355.36, "descricao": "Registro sintético de solicitacao #7 (fábrica)", "origem": "synthetic", "projeto_id": "prj-d57e593486", "referencia": "REF-84536", "prioridade": "alta"}, {"id": 8, "codigo": "SOL-6869", "nome": "Hugo Solicitacao", "status": "pendente", "valor": 508.69, "descricao": "Registro sintético de solicitacao #8 (fábrica)", "origem": "synthetic", "projeto_id": "prj-d57e593486", "referencia": "REF-49869", "prioridade": "media"}], "aprovacao": [{"id": 1, "codigo": "APR-3203", "nome": "Ana Aprovacao", "status": "cancelado", "valor": 172.03, "descricao": "Registro sintético de aprovacao #1 (fábrica)", "origem": "synthetic", "projeto_id": "prj-d57e593486"}, {"id": 2, "codigo": "APR-3908", "nome": "Bruno Aprovacao", "status": "ativo", "valor": 439.08, "descricao": "Registro sintético de aprovacao #2 (fábrica)", "origem": "synthetic", "projeto_id": "prj-d57e593486"}, {"id": 3, "codigo": "APR-1106", "nome": "Carla Aprovacao", "status": "concluido", "valor": 171.06, "descricao": "Registro sintético de aprovacao #3 (fábrica)", "origem": "synthetic", "projeto_id": "prj-d57e593486"}, {"id": 4, "codigo": "APR-4867", "nome": "Diego Aprovacao", "status": "cancelado", "valor": 28.67, "descricao": "Registro sintético de aprovacao #4 (fábrica)", "origem": "synthetic", "projeto_id": "prj-d57e593486"}, {"id": 5, "codigo": "APR-1381", "nome": "Elena Aprovacao", "status": "pendente", "valor": 343.81, "descricao": "Registro sintético de aprovacao #5 (fábrica)", "origem": "synthetic", "projeto_id": "prj-d57e593486"}, {"id": 6, "codigo": "APR-4788", "nome": "Fábio Aprovacao", "status": "ativo", "valor": 417.88, "descricao": "Registro sintético de aprovacao #6 (fábrica)", "origem": "synthetic", "projeto_id": "prj-d57e593486"}, {"id": 7, "codigo": "APR-3449", "nome": "Gisele Aprovacao", "status": "pendente", "valor": 424.49, "descricao": "Registro sintético de aprovacao #7 (fábrica)", "origem": "synthetic", "projeto_id": "prj-d57e593486"}, {"id": 8, "codigo": "APR-5548", "nome": "Hugo Aprovacao", "status": "ativo", "valor": 155.48, "descricao": "Registro sintético de aprovacao #8 (fábrica)", "origem": "synthetic", "projeto_id": "prj-d57e593486"}], "anexo": [{"id": 1, "codigo": "ANE-8593", "nome": "Ana Anexo", "status": "pendente", "valor": 365.93, "descricao": "Registro sintético de anexo #1 (fábrica)", "origem": "synthetic", "projeto_id": "prj-d57e593486"}, {"id": 2, "codigo": "ANE-8005", "nome": "Bruno Anexo", "status": "pendente", "valor": 420.05, "descricao": "Registro sintético de anexo #2 (fábrica)", "origem": "synthetic", "projeto_id": "prj-d57e593486"}, {"id": 3, "codigo": "ANE-4498", "nome": "Carla Anexo", "status": "concluido", "valor": 64.98, "descricao": "Registro sintético de anexo #3 (fábrica)", "origem": "synthetic", "projeto_id": "prj-d57e593486"}, {"id": 4, "codigo": "ANE-5269", "nome": "Diego Anexo", "status": "pendente", "valor": 162.69, "descricao": "Registro sintético de anexo #4 (fábrica)", "origem": "synthetic", "projeto_id": "prj-d57e593486"}, {"id": 5, "codigo": "ANE-1605", "nome": "Elena Anexo", "status": "pendente", "valor": 26.05, "descricao": "Registro sintético de anexo #5 (fábrica)", "origem": "synthetic", "projeto_id": "prj-d57e593486"}, {"id": 6, "codigo": "ANE-9191", "nome": "Fábio Anexo", "status": "cancelado", "valor": 21.91, "descricao": "Registro sintético de anexo #6 (fábrica)", "origem": "synthetic", "projeto_id": "prj-d57e593486"}, {"id": 7, "codigo": "ANE-9249", "nome": "Gisele Anexo", "status": "pendente", "valor": 72.49, "descricao": "Registro sintético de anexo #7 (fábrica)", "origem": "synthetic", "projeto_id": "prj-d57e593486"}, {"id": 8, "codigo": "ANE-3534", "nome": "Hugo Anexo", "status": "concluido", "valor": 125.34, "descricao": "Registro sintético de anexo #8 (fábrica)", "origem": "synthetic", "projeto_id": "prj-d57e593486"}]}''')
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
