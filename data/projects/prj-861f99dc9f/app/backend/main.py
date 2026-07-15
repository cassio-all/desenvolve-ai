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

_SEED_EMBEDDED = json.loads(r'''{"colaborador": [{"id": 1, "codigo": "COL-8382", "nome": "Ana Colaborador", "status": "concluido", "valor": 133.82, "descricao": "Registro sintético de colaborador #1 (fábrica)", "origem": "synthetic", "projeto_id": "prj-861f99dc9f", "email": "ana.colaborador1@exemplo.local", "papel": "gestor"}, {"id": 2, "codigo": "COL-3414", "nome": "Bruno Colaborador", "status": "concluido", "valor": 394.14, "descricao": "Registro sintético de colaborador #2 (fábrica)", "origem": "synthetic", "projeto_id": "prj-861f99dc9f", "email": "bruno.colaborador2@exemplo.local", "papel": "gestor"}, {"id": 3, "codigo": "COL-2500", "nome": "Carla Colaborador", "status": "ativo", "valor": 105.0, "descricao": "Registro sintético de colaborador #3 (fábrica)", "origem": "synthetic", "projeto_id": "prj-861f99dc9f", "email": "carla.colaborador3@exemplo.local", "papel": "admin"}, {"id": 4, "codigo": "COL-3739", "nome": "Diego Colaborador", "status": "cancelado", "valor": 27.39, "descricao": "Registro sintético de colaborador #4 (fábrica)", "origem": "synthetic", "projeto_id": "prj-861f99dc9f", "email": "diego.colaborador4@exemplo.local", "papel": "usuario"}, {"id": 5, "codigo": "COL-7800", "nome": "Elena Colaborador", "status": "ativo", "valor": 388.0, "descricao": "Registro sintético de colaborador #5 (fábrica)", "origem": "synthetic", "projeto_id": "prj-861f99dc9f", "email": "elena.colaborador5@exemplo.local", "papel": "admin"}, {"id": 6, "codigo": "COL-5901", "nome": "Fábio Colaborador", "status": "pendente", "valor": 269.01, "descricao": "Registro sintético de colaborador #6 (fábrica)", "origem": "synthetic", "projeto_id": "prj-861f99dc9f", "email": "fábio.colaborador6@exemplo.local", "papel": "operador"}, {"id": 7, "codigo": "COL-3032", "nome": "Gisele Colaborador", "status": "ativo", "valor": 220.32, "descricao": "Registro sintético de colaborador #7 (fábrica)", "origem": "synthetic", "projeto_id": "prj-861f99dc9f", "email": "gisele.colaborador7@exemplo.local", "papel": "admin"}, {"id": 8, "codigo": "COL-9049", "nome": "Hugo Colaborador", "status": "pendente", "valor": 10.49, "descricao": "Registro sintético de colaborador #8 (fábrica)", "origem": "synthetic", "projeto_id": "prj-861f99dc9f", "email": "hugo.colaborador8@exemplo.local", "papel": "operador"}], "solicitacao": [{"id": 1, "codigo": "SOL-1599", "nome": "Ana Solicitacao", "status": "cancelado", "valor": 125.99, "descricao": "Registro sintético de solicitacao #1 (fábrica)", "origem": "synthetic", "projeto_id": "prj-861f99dc9f", "referencia": "REF-11599", "prioridade": "alta"}, {"id": 2, "codigo": "SOL-7950", "nome": "Bruno Solicitacao", "status": "concluido", "valor": 489.5, "descricao": "Registro sintético de solicitacao #2 (fábrica)", "origem": "synthetic", "projeto_id": "prj-861f99dc9f", "referencia": "REF-97950", "prioridade": "alta"}, {"id": 3, "codigo": "SOL-8255", "nome": "Carla Solicitacao", "status": "cancelado", "valor": 412.55, "descricao": "Registro sintético de solicitacao #3 (fábrica)", "origem": "synthetic", "projeto_id": "prj-861f99dc9f", "referencia": "REF-40255", "prioridade": "media"}, {"id": 4, "codigo": "SOL-6338", "nome": "Diego Solicitacao", "status": "concluido", "valor": 233.38, "descricao": "Registro sintético de solicitacao #4 (fábrica)", "origem": "synthetic", "projeto_id": "prj-861f99dc9f", "referencia": "REF-22338", "prioridade": "media"}, {"id": 5, "codigo": "SOL-6683", "nome": "Elena Solicitacao", "status": "cancelado", "valor": 406.83, "descricao": "Registro sintético de solicitacao #5 (fábrica)", "origem": "synthetic", "projeto_id": "prj-861f99dc9f", "referencia": "REF-39683", "prioridade": "media"}, {"id": 6, "codigo": "SOL-3906", "nome": "Fábio Solicitacao", "status": "concluido", "valor": 459.06, "descricao": "Registro sintético de solicitacao #6 (fábrica)", "origem": "synthetic", "projeto_id": "prj-861f99dc9f", "referencia": "REF-44906", "prioridade": "alta"}, {"id": 7, "codigo": "SOL-9058", "nome": "Gisele Solicitacao", "status": "concluido", "valor": 10.58, "descricao": "Registro sintético de solicitacao #7 (fábrica)", "origem": "synthetic", "projeto_id": "prj-861f99dc9f", "referencia": "REF-00058", "prioridade": "baixa"}, {"id": 8, "codigo": "SOL-8665", "nome": "Hugo Solicitacao", "status": "pendente", "valor": 246.65, "descricao": "Registro sintético de solicitacao #8 (fábrica)", "origem": "synthetic", "projeto_id": "prj-861f99dc9f", "referencia": "REF-73665", "prioridade": "baixa"}], "aprovacao": [{"id": 1, "codigo": "APR-9116", "nome": "Ana Aprovacao", "status": "ativo", "valor": 151.16, "descricao": "Registro sintético de aprovacao #1 (fábrica)", "origem": "synthetic", "projeto_id": "prj-861f99dc9f"}, {"id": 2, "codigo": "APR-3281", "nome": "Bruno Aprovacao", "status": "pendente", "valor": 72.81, "descricao": "Registro sintético de aprovacao #2 (fábrica)", "origem": "synthetic", "projeto_id": "prj-861f99dc9f"}, {"id": 3, "codigo": "APR-4284", "nome": "Carla Aprovacao", "status": "ativo", "valor": 192.84, "descricao": "Registro sintético de aprovacao #3 (fábrica)", "origem": "synthetic", "projeto_id": "prj-861f99dc9f"}, {"id": 4, "codigo": "APR-2965", "nome": "Diego Aprovacao", "status": "pendente", "valor": 179.65, "descricao": "Registro sintético de aprovacao #4 (fábrica)", "origem": "synthetic", "projeto_id": "prj-861f99dc9f"}, {"id": 5, "codigo": "APR-4595", "nome": "Elena Aprovacao", "status": "cancelado", "valor": 435.95, "descricao": "Registro sintético de aprovacao #5 (fábrica)", "origem": "synthetic", "projeto_id": "prj-861f99dc9f"}, {"id": 6, "codigo": "APR-2514", "nome": "Fábio Aprovacao", "status": "concluido", "valor": 305.14, "descricao": "Registro sintético de aprovacao #6 (fábrica)", "origem": "synthetic", "projeto_id": "prj-861f99dc9f"}, {"id": 7, "codigo": "APR-5658", "nome": "Gisele Aprovacao", "status": "concluido", "valor": 356.58, "descricao": "Registro sintético de aprovacao #7 (fábrica)", "origem": "synthetic", "projeto_id": "prj-861f99dc9f"}, {"id": 8, "codigo": "APR-1346", "nome": "Hugo Aprovacao", "status": "concluido", "valor": 413.46, "descricao": "Registro sintético de aprovacao #8 (fábrica)", "origem": "synthetic", "projeto_id": "prj-861f99dc9f"}], "anexo": [{"id": 1, "codigo": "ANE-4030", "nome": "Ana Anexo", "status": "concluido", "valor": 10.3, "descricao": "Registro sintético de anexo #1 (fábrica)", "origem": "synthetic", "projeto_id": "prj-861f99dc9f"}, {"id": 2, "codigo": "ANE-2556", "nome": "Bruno Anexo", "status": "ativo", "valor": 15.56, "descricao": "Registro sintético de anexo #2 (fábrica)", "origem": "synthetic", "projeto_id": "prj-861f99dc9f"}, {"id": 3, "codigo": "ANE-7273", "nome": "Carla Anexo", "status": "pendente", "valor": 432.73, "descricao": "Registro sintético de anexo #3 (fábrica)", "origem": "synthetic", "projeto_id": "prj-861f99dc9f"}, {"id": 4, "codigo": "ANE-1205", "nome": "Diego Anexo", "status": "pendente", "valor": 32.05, "descricao": "Registro sintético de anexo #4 (fábrica)", "origem": "synthetic", "projeto_id": "prj-861f99dc9f"}, {"id": 5, "codigo": "ANE-5929", "nome": "Elena Anexo", "status": "pendente", "valor": 439.29, "descricao": "Registro sintético de anexo #5 (fábrica)", "origem": "synthetic", "projeto_id": "prj-861f99dc9f"}, {"id": 6, "codigo": "ANE-8699", "nome": "Fábio Anexo", "status": "cancelado", "valor": 156.99, "descricao": "Registro sintético de anexo #6 (fábrica)", "origem": "synthetic", "projeto_id": "prj-861f99dc9f"}, {"id": 7, "codigo": "ANE-1266", "nome": "Gisele Anexo", "status": "concluido", "valor": 302.66, "descricao": "Registro sintético de anexo #7 (fábrica)", "origem": "synthetic", "projeto_id": "prj-861f99dc9f"}, {"id": 8, "codigo": "ANE-2280", "nome": "Hugo Anexo", "status": "ativo", "valor": 52.8, "descricao": "Registro sintético de anexo #8 (fábrica)", "origem": "synthetic", "projeto_id": "prj-861f99dc9f"}]}''')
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
