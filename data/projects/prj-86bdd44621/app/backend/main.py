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

_SEED_EMBEDDED = json.loads(r'''{"solicitante": [{"id": 1, "codigo": "SOL-8097", "nome": "Ana Solicitante", "status": "pendente", "valor": 300.97, "descricao": "Registro sintético de solicitante #1 (fábrica)", "origem": "synthetic", "projeto_id": "prj-86bdd44621", "email": "ana.solicitante1@exemplo.local", "papel": "operador"}, {"id": 2, "codigo": "SOL-1548", "nome": "Bruno Solicitante", "status": "ativo", "valor": 305.48, "descricao": "Registro sintético de solicitante #2 (fábrica)", "origem": "synthetic", "projeto_id": "prj-86bdd44621", "email": "bruno.solicitante2@exemplo.local", "papel": "admin"}, {"id": 3, "codigo": "SOL-7704", "nome": "Carla Solicitante", "status": "ativo", "valor": 467.04, "descricao": "Registro sintético de solicitante #3 (fábrica)", "origem": "synthetic", "projeto_id": "prj-86bdd44621", "email": "carla.solicitante3@exemplo.local", "papel": "admin"}, {"id": 4, "codigo": "SOL-5514", "nome": "Diego Solicitante", "status": "concluido", "valor": 265.14, "descricao": "Registro sintético de solicitante #4 (fábrica)", "origem": "synthetic", "projeto_id": "prj-86bdd44621", "email": "diego.solicitante4@exemplo.local", "papel": "gestor"}, {"id": 5, "codigo": "SOL-3336", "nome": "Elena Solicitante", "status": "ativo", "valor": 93.36, "descricao": "Registro sintético de solicitante #5 (fábrica)", "origem": "synthetic", "projeto_id": "prj-86bdd44621", "email": "elena.solicitante5@exemplo.local", "papel": "admin"}, {"id": 6, "codigo": "SOL-1328", "nome": "Fábio Solicitante", "status": "ativo", "valor": 323.28, "descricao": "Registro sintético de solicitante #6 (fábrica)", "origem": "synthetic", "projeto_id": "prj-86bdd44621", "email": "fábio.solicitante6@exemplo.local", "papel": "admin"}, {"id": 7, "codigo": "SOL-8004", "nome": "Gisele Solicitante", "status": "ativo", "valor": 210.04, "descricao": "Registro sintético de solicitante #7 (fábrica)", "origem": "synthetic", "projeto_id": "prj-86bdd44621", "email": "gisele.solicitante7@exemplo.local", "papel": "admin"}, {"id": 8, "codigo": "SOL-3890", "nome": "Hugo Solicitante", "status": "concluido", "valor": 58.9, "descricao": "Registro sintético de solicitante #8 (fábrica)", "origem": "synthetic", "projeto_id": "prj-86bdd44621", "email": "hugo.solicitante8@exemplo.local", "papel": "gestor"}], "ticket": [{"id": 1, "codigo": "TIC-1758", "nome": "Ana Ticket", "status": "concluido", "valor": 357.58, "descricao": "Registro sintético de ticket #1 (fábrica)", "origem": "synthetic", "projeto_id": "prj-86bdd44621", "referencia": "REF-34758", "prioridade": "alta"}, {"id": 2, "codigo": "TIC-6995", "nome": "Bruno Ticket", "status": "cancelado", "valor": 219.95, "descricao": "Registro sintético de ticket #2 (fábrica)", "origem": "synthetic", "projeto_id": "prj-86bdd44621", "referencia": "REF-20995", "prioridade": "media"}, {"id": 3, "codigo": "TIC-5607", "nome": "Carla Ticket", "status": "cancelado", "valor": 286.07, "descricao": "Registro sintético de ticket #3 (fábrica)", "origem": "synthetic", "projeto_id": "prj-86bdd44621", "referencia": "REF-77607", "prioridade": "alta"}, {"id": 4, "codigo": "TIC-5125", "nome": "Diego Ticket", "status": "pendente", "valor": 111.25, "descricao": "Registro sintético de ticket #4 (fábrica)", "origem": "synthetic", "projeto_id": "prj-86bdd44621", "referencia": "REF-60125", "prioridade": "baixa"}, {"id": 5, "codigo": "TIC-7147", "nome": "Elena Ticket", "status": "cancelado", "valor": 181.47, "descricao": "Registro sintético de ticket #5 (fábrica)", "origem": "synthetic", "projeto_id": "prj-86bdd44621", "referencia": "REF-17147", "prioridade": "baixa"}, {"id": 6, "codigo": "TIC-9058", "nome": "Fábio Ticket", "status": "concluido", "valor": 250.58, "descricao": "Registro sintético de ticket #6 (fábrica)", "origem": "synthetic", "projeto_id": "prj-86bdd44621", "referencia": "REF-24058", "prioridade": "baixa"}, {"id": 7, "codigo": "TIC-7636", "nome": "Gisele Ticket", "status": "ativo", "valor": 456.36, "descricao": "Registro sintético de ticket #7 (fábrica)", "origem": "synthetic", "projeto_id": "prj-86bdd44621", "referencia": "REF-44636", "prioridade": "baixa"}, {"id": 8, "codigo": "TIC-3009", "nome": "Hugo Ticket", "status": "pendente", "valor": 70.09, "descricao": "Registro sintético de ticket #8 (fábrica)", "origem": "synthetic", "projeto_id": "prj-86bdd44621", "referencia": "REF-56009", "prioridade": "alta"}], "comentario": [{"id": 1, "codigo": "COM-5688", "nome": "Ana Comentario", "status": "ativo", "valor": 396.88, "descricao": "Registro sintético de comentario #1 (fábrica)", "origem": "synthetic", "projeto_id": "prj-86bdd44621"}, {"id": 2, "codigo": "COM-8784", "nome": "Bruno Comentario", "status": "ativo", "valor": 367.84, "descricao": "Registro sintético de comentario #2 (fábrica)", "origem": "synthetic", "projeto_id": "prj-86bdd44621"}, {"id": 3, "codigo": "COM-7940", "nome": "Carla Comentario", "status": "ativo", "valor": 389.4, "descricao": "Registro sintético de comentario #3 (fábrica)", "origem": "synthetic", "projeto_id": "prj-86bdd44621"}, {"id": 4, "codigo": "COM-6620", "nome": "Diego Comentario", "status": "ativo", "valor": 126.2, "descricao": "Registro sintético de comentario #4 (fábrica)", "origem": "synthetic", "projeto_id": "prj-86bdd44621"}, {"id": 5, "codigo": "COM-2474", "nome": "Elena Comentario", "status": "concluido", "valor": 134.74, "descricao": "Registro sintético de comentario #5 (fábrica)", "origem": "synthetic", "projeto_id": "prj-86bdd44621"}, {"id": 6, "codigo": "COM-9710", "nome": "Fábio Comentario", "status": "concluido", "valor": 137.1, "descricao": "Registro sintético de comentario #6 (fábrica)", "origem": "synthetic", "projeto_id": "prj-86bdd44621"}, {"id": 7, "codigo": "COM-7138", "nome": "Gisele Comentario", "status": "concluido", "valor": 411.38, "descricao": "Registro sintético de comentario #7 (fábrica)", "origem": "synthetic", "projeto_id": "prj-86bdd44621"}, {"id": 8, "codigo": "COM-5322", "nome": "Hugo Comentario", "status": "concluido", "valor": 443.22, "descricao": "Registro sintético de comentario #8 (fábrica)", "origem": "synthetic", "projeto_id": "prj-86bdd44621"}], "sla": [{"id": 1, "codigo": "SLA-2689", "nome": "Ana Sla", "status": "pendente", "valor": 266.89, "descricao": "Registro sintético de sla #1 (fábrica)", "origem": "synthetic", "projeto_id": "prj-86bdd44621"}, {"id": 2, "codigo": "SLA-9437", "nome": "Bruno Sla", "status": "pendente", "valor": 154.37, "descricao": "Registro sintético de sla #2 (fábrica)", "origem": "synthetic", "projeto_id": "prj-86bdd44621"}, {"id": 3, "codigo": "SLA-1261", "nome": "Carla Sla", "status": "pendente", "valor": 192.61, "descricao": "Registro sintético de sla #3 (fábrica)", "origem": "synthetic", "projeto_id": "prj-86bdd44621"}, {"id": 4, "codigo": "SLA-1747", "nome": "Diego Sla", "status": "cancelado", "valor": 407.47, "descricao": "Registro sintético de sla #4 (fábrica)", "origem": "synthetic", "projeto_id": "prj-86bdd44621"}, {"id": 5, "codigo": "SLA-3298", "nome": "Elena Sla", "status": "concluido", "valor": 222.98, "descricao": "Registro sintético de sla #5 (fábrica)", "origem": "synthetic", "projeto_id": "prj-86bdd44621"}, {"id": 6, "codigo": "SLA-1491", "nome": "Fábio Sla", "status": "cancelado", "valor": 204.91, "descricao": "Registro sintético de sla #6 (fábrica)", "origem": "synthetic", "projeto_id": "prj-86bdd44621"}, {"id": 7, "codigo": "SLA-3342", "nome": "Gisele Sla", "status": "concluido", "valor": 203.42, "descricao": "Registro sintético de sla #7 (fábrica)", "origem": "synthetic", "projeto_id": "prj-86bdd44621"}, {"id": 8, "codigo": "SLA-1019", "nome": "Hugo Sla", "status": "cancelado", "valor": 440.19, "descricao": "Registro sintético de sla #8 (fábrica)", "origem": "synthetic", "projeto_id": "prj-86bdd44621"}]}''')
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
