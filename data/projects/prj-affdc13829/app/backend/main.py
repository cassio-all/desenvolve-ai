"""Backend gerado por projeto (FastAPI) — CRUD do domínio sobre o seed.

Implementa o contrato: list/create/get/update/delete por entidade, com validação das
regras de negócio (obrigatórios, valor > 0) e erros em application/problem+json.
"""
from __future__ import annotations

import json
from pathlib import Path

from fastapi import FastAPI, Response
from fastapi.responses import JSONResponse

app = FastAPI(title='CareerMatch AI')

_SEED_EMBEDDED = json.loads(r'''{"solicitante": [{"id": 1, "codigo": "SOL-6581", "nome": "Ana Solicitante", "status": "pendente", "valor": 35.81, "descricao": "Registro sintético de solicitante #1 (fábrica)", "origem": "synthetic", "projeto_id": "prj-affdc13829", "email": "ana.solicitante1@exemplo.local", "papel": "operador"}, {"id": 2, "codigo": "SOL-7880", "nome": "Bruno Solicitante", "status": "ativo", "valor": 208.8, "descricao": "Registro sintético de solicitante #2 (fábrica)", "origem": "synthetic", "projeto_id": "prj-affdc13829", "email": "bruno.solicitante2@exemplo.local", "papel": "admin"}, {"id": 3, "codigo": "SOL-3845", "nome": "Carla Solicitante", "status": "pendente", "valor": 378.45, "descricao": "Registro sintético de solicitante #3 (fábrica)", "origem": "synthetic", "projeto_id": "prj-affdc13829", "email": "carla.solicitante3@exemplo.local", "papel": "operador"}, {"id": 4, "codigo": "SOL-6849", "nome": "Diego Solicitante", "status": "pendente", "valor": 358.49, "descricao": "Registro sintético de solicitante #4 (fábrica)", "origem": "synthetic", "projeto_id": "prj-affdc13829", "email": "diego.solicitante4@exemplo.local", "papel": "operador"}, {"id": 5, "codigo": "SOL-6226", "nome": "Elena Solicitante", "status": "concluido", "valor": 382.26, "descricao": "Registro sintético de solicitante #5 (fábrica)", "origem": "synthetic", "projeto_id": "prj-affdc13829", "email": "elena.solicitante5@exemplo.local", "papel": "gestor"}, {"id": 6, "codigo": "SOL-5346", "nome": "Fábio Solicitante", "status": "concluido", "valor": 43.46, "descricao": "Registro sintético de solicitante #6 (fábrica)", "origem": "synthetic", "projeto_id": "prj-affdc13829", "email": "fábio.solicitante6@exemplo.local", "papel": "gestor"}, {"id": 7, "codigo": "SOL-1991", "nome": "Gisele Solicitante", "status": "cancelado", "valor": 289.91, "descricao": "Registro sintético de solicitante #7 (fábrica)", "origem": "synthetic", "projeto_id": "prj-affdc13829", "email": "gisele.solicitante7@exemplo.local", "papel": "usuario"}, {"id": 8, "codigo": "SOL-1166", "nome": "Hugo Solicitante", "status": "concluido", "valor": 81.66, "descricao": "Registro sintético de solicitante #8 (fábrica)", "origem": "synthetic", "projeto_id": "prj-affdc13829", "email": "hugo.solicitante8@exemplo.local", "papel": "gestor"}], "ticket": [{"id": 1, "codigo": "TIC-3415", "nome": "Ana Ticket", "status": "cancelado", "valor": 474.15, "descricao": "Registro sintético de ticket #1 (fábrica)", "origem": "synthetic", "projeto_id": "prj-affdc13829", "referencia": "REF-46415", "prioridade": "baixa"}, {"id": 2, "codigo": "TIC-4342", "nome": "Bruno Ticket", "status": "concluido", "valor": 373.42, "descricao": "Registro sintético de ticket #2 (fábrica)", "origem": "synthetic", "projeto_id": "prj-affdc13829", "referencia": "REF-86342", "prioridade": "baixa"}, {"id": 3, "codigo": "TIC-8911", "nome": "Carla Ticket", "status": "cancelado", "valor": 399.11, "descricao": "Registro sintético de ticket #3 (fábrica)", "origem": "synthetic", "projeto_id": "prj-affdc13829", "referencia": "REF-38911", "prioridade": "baixa"}, {"id": 4, "codigo": "TIC-8412", "nome": "Diego Ticket", "status": "ativo", "valor": 414.12, "descricao": "Registro sintético de ticket #4 (fábrica)", "origem": "synthetic", "projeto_id": "prj-affdc13829", "referencia": "REF-90412", "prioridade": "alta"}, {"id": 5, "codigo": "TIC-9722", "nome": "Elena Ticket", "status": "concluido", "valor": 37.22, "descricao": "Registro sintético de ticket #5 (fábrica)", "origem": "synthetic", "projeto_id": "prj-affdc13829", "referencia": "REF-52722", "prioridade": "media"}, {"id": 6, "codigo": "TIC-1471", "nome": "Fábio Ticket", "status": "cancelado", "valor": 364.71, "descricao": "Registro sintético de ticket #6 (fábrica)", "origem": "synthetic", "projeto_id": "prj-affdc13829", "referencia": "REF-85471", "prioridade": "baixa"}, {"id": 7, "codigo": "TIC-8829", "nome": "Gisele Ticket", "status": "pendente", "valor": 248.29, "descricao": "Registro sintético de ticket #7 (fábrica)", "origem": "synthetic", "projeto_id": "prj-affdc13829", "referencia": "REF-73829", "prioridade": "alta"}, {"id": 8, "codigo": "TIC-9290", "nome": "Hugo Ticket", "status": "concluido", "valor": 52.9, "descricao": "Registro sintético de ticket #8 (fábrica)", "origem": "synthetic", "projeto_id": "prj-affdc13829", "referencia": "REF-04290", "prioridade": "media"}], "comentario": [{"id": 1, "codigo": "COM-7020", "nome": "Ana Comentario", "status": "ativo", "valor": 410.2, "descricao": "Registro sintético de comentario #1 (fábrica)", "origem": "synthetic", "projeto_id": "prj-affdc13829"}, {"id": 2, "codigo": "COM-2715", "nome": "Bruno Comentario", "status": "cancelado", "valor": 217.15, "descricao": "Registro sintético de comentario #2 (fábrica)", "origem": "synthetic", "projeto_id": "prj-affdc13829"}, {"id": 3, "codigo": "COM-4147", "nome": "Carla Comentario", "status": "cancelado", "valor": 11.47, "descricao": "Registro sintético de comentario #3 (fábrica)", "origem": "synthetic", "projeto_id": "prj-affdc13829"}, {"id": 4, "codigo": "COM-2569", "nome": "Diego Comentario", "status": "pendente", "valor": 35.69, "descricao": "Registro sintético de comentario #4 (fábrica)", "origem": "synthetic", "projeto_id": "prj-affdc13829"}, {"id": 5, "codigo": "COM-8446", "nome": "Elena Comentario", "status": "concluido", "valor": 224.46, "descricao": "Registro sintético de comentario #5 (fábrica)", "origem": "synthetic", "projeto_id": "prj-affdc13829"}, {"id": 6, "codigo": "COM-1678", "nome": "Fábio Comentario", "status": "concluido", "valor": 386.78, "descricao": "Registro sintético de comentario #6 (fábrica)", "origem": "synthetic", "projeto_id": "prj-affdc13829"}, {"id": 7, "codigo": "COM-1093", "nome": "Gisele Comentario", "status": "pendente", "valor": 200.93, "descricao": "Registro sintético de comentario #7 (fábrica)", "origem": "synthetic", "projeto_id": "prj-affdc13829"}, {"id": 8, "codigo": "COM-4089", "nome": "Hugo Comentario", "status": "pendente", "valor": 250.89, "descricao": "Registro sintético de comentario #8 (fábrica)", "origem": "synthetic", "projeto_id": "prj-affdc13829"}], "sla": [{"id": 1, "codigo": "SLA-1039", "nome": "Ana Sla", "status": "cancelado", "valor": 500.39, "descricao": "Registro sintético de sla #1 (fábrica)", "origem": "synthetic", "projeto_id": "prj-affdc13829"}, {"id": 2, "codigo": "SLA-5239", "nome": "Bruno Sla", "status": "cancelado", "valor": 242.39, "descricao": "Registro sintético de sla #2 (fábrica)", "origem": "synthetic", "projeto_id": "prj-affdc13829"}, {"id": 3, "codigo": "SLA-8250", "nome": "Carla Sla", "status": "concluido", "valor": 52.5, "descricao": "Registro sintético de sla #3 (fábrica)", "origem": "synthetic", "projeto_id": "prj-affdc13829"}, {"id": 4, "codigo": "SLA-5396", "nome": "Diego Sla", "status": "ativo", "valor": 233.96, "descricao": "Registro sintético de sla #4 (fábrica)", "origem": "synthetic", "projeto_id": "prj-affdc13829"}, {"id": 5, "codigo": "SLA-9473", "nome": "Elena Sla", "status": "pendente", "valor": 84.73, "descricao": "Registro sintético de sla #5 (fábrica)", "origem": "synthetic", "projeto_id": "prj-affdc13829"}, {"id": 6, "codigo": "SLA-1025", "nome": "Fábio Sla", "status": "pendente", "valor": 320.25, "descricao": "Registro sintético de sla #6 (fábrica)", "origem": "synthetic", "projeto_id": "prj-affdc13829"}, {"id": 7, "codigo": "SLA-1867", "nome": "Gisele Sla", "status": "cancelado", "valor": 38.67, "descricao": "Registro sintético de sla #7 (fábrica)", "origem": "synthetic", "projeto_id": "prj-affdc13829"}, {"id": 8, "codigo": "SLA-1767", "nome": "Hugo Sla", "status": "cancelado", "valor": 437.67, "descricao": "Registro sintético de sla #8 (fábrica)", "origem": "synthetic", "projeto_id": "prj-affdc13829"}]}''')
_VALIDATION = json.loads(r'''{"solicitante": {"required": ["nome", "valor", "email"], "positive": ["valor"]}, "ticket": {"required": ["nome", "valor"], "positive": ["valor"]}, "comentario": {"required": ["nome", "valor"], "positive": ["valor"]}, "sla": {"required": ["nome", "valor"], "positive": ["valor"]}}''')
ENTITY_SLUGS = json.loads(r'''[["solicitante", "solicitante"], ["ticket", "ticket"], ["comentario", "comentario"], ["sla", "sla"]]''')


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
