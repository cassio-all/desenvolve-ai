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

_SEED_EMBEDDED = json.loads(r'''{"colaborador": [{"id": 1, "codigo": "COL-5589", "nome": "Ana Colaborador", "status": "pendente", "valor": 405.89, "descricao": "Registro sintético de colaborador #1 (fábrica)", "origem": "synthetic", "projeto_id": "prj-f909f34f62", "email": "ana.colaborador1@exemplo.local", "papel": "operador"}, {"id": 2, "codigo": "COL-1573", "nome": "Bruno Colaborador", "status": "pendente", "valor": 305.73, "descricao": "Registro sintético de colaborador #2 (fábrica)", "origem": "synthetic", "projeto_id": "prj-f909f34f62", "email": "bruno.colaborador2@exemplo.local", "papel": "operador"}, {"id": 3, "codigo": "COL-9789", "nome": "Carla Colaborador", "status": "pendente", "valor": 307.89, "descricao": "Registro sintético de colaborador #3 (fábrica)", "origem": "synthetic", "projeto_id": "prj-f909f34f62", "email": "carla.colaborador3@exemplo.local", "papel": "operador"}, {"id": 4, "codigo": "COL-8982", "nome": "Diego Colaborador", "status": "concluido", "valor": 319.82, "descricao": "Registro sintético de colaborador #4 (fábrica)", "origem": "synthetic", "projeto_id": "prj-f909f34f62", "email": "diego.colaborador4@exemplo.local", "papel": "gestor"}, {"id": 5, "codigo": "COL-8752", "nome": "Elena Colaborador", "status": "ativo", "valor": 307.52, "descricao": "Registro sintético de colaborador #5 (fábrica)", "origem": "synthetic", "projeto_id": "prj-f909f34f62", "email": "elena.colaborador5@exemplo.local", "papel": "admin"}, {"id": 6, "codigo": "COL-4767", "nome": "Fábio Colaborador", "status": "cancelado", "valor": 17.67, "descricao": "Registro sintético de colaborador #6 (fábrica)", "origem": "synthetic", "projeto_id": "prj-f909f34f62", "email": "fábio.colaborador6@exemplo.local", "papel": "usuario"}, {"id": 7, "codigo": "COL-7955", "nome": "Gisele Colaborador", "status": "cancelado", "valor": 99.55, "descricao": "Registro sintético de colaborador #7 (fábrica)", "origem": "synthetic", "projeto_id": "prj-f909f34f62", "email": "gisele.colaborador7@exemplo.local", "papel": "usuario"}, {"id": 8, "codigo": "COL-9765", "nome": "Hugo Colaborador", "status": "pendente", "valor": 437.65, "descricao": "Registro sintético de colaborador #8 (fábrica)", "origem": "synthetic", "projeto_id": "prj-f909f34f62", "email": "hugo.colaborador8@exemplo.local", "papel": "operador"}], "solicitacao": [{"id": 1, "codigo": "SOL-1518", "nome": "Ana Solicitacao", "status": "concluido", "valor": 175.18, "descricao": "Registro sintético de solicitacao #1 (fábrica)", "origem": "synthetic", "projeto_id": "prj-f909f34f62", "referencia": "REF-66518", "prioridade": "alta"}, {"id": 2, "codigo": "SOL-5614", "nome": "Bruno Solicitacao", "status": "concluido", "valor": 496.14, "descricao": "Registro sintético de solicitacao #2 (fábrica)", "origem": "synthetic", "projeto_id": "prj-f909f34f62", "referencia": "REF-98614", "prioridade": "baixa"}, {"id": 3, "codigo": "SOL-3589", "nome": "Carla Solicitacao", "status": "pendente", "valor": 415.89, "descricao": "Registro sintético de solicitacao #3 (fábrica)", "origem": "synthetic", "projeto_id": "prj-f909f34f62", "referencia": "REF-40589", "prioridade": "baixa"}, {"id": 4, "codigo": "SOL-8195", "nome": "Diego Solicitacao", "status": "cancelado", "valor": 501.95, "descricao": "Registro sintético de solicitacao #4 (fábrica)", "origem": "synthetic", "projeto_id": "prj-f909f34f62", "referencia": "REF-99195", "prioridade": "media"}, {"id": 5, "codigo": "SOL-5501", "nome": "Elena Solicitacao", "status": "pendente", "valor": 295.01, "descricao": "Registro sintético de solicitacao #5 (fábrica)", "origem": "synthetic", "projeto_id": "prj-f909f34f62", "referencia": "REF-28501", "prioridade": "media"}, {"id": 6, "codigo": "SOL-8048", "nome": "Fábio Solicitacao", "status": "ativo", "valor": 220.48, "descricao": "Registro sintético de solicitacao #6 (fábrica)", "origem": "synthetic", "projeto_id": "prj-f909f34f62", "referencia": "REF-71048", "prioridade": "media"}, {"id": 7, "codigo": "SOL-8585", "nome": "Gisele Solicitacao", "status": "pendente", "valor": 175.85, "descricao": "Registro sintético de solicitacao #7 (fábrica)", "origem": "synthetic", "projeto_id": "prj-f909f34f62", "referencia": "REF-16585", "prioridade": "media"}, {"id": 8, "codigo": "SOL-3653", "nome": "Hugo Solicitacao", "status": "pendente", "valor": 286.53, "descricao": "Registro sintético de solicitacao #8 (fábrica)", "origem": "synthetic", "projeto_id": "prj-f909f34f62", "referencia": "REF-27653", "prioridade": "media"}], "aprovacao": [{"id": 1, "codigo": "APR-2599", "nome": "Ana Aprovacao", "status": "cancelado", "valor": 225.99, "descricao": "Registro sintético de aprovacao #1 (fábrica)", "origem": "synthetic", "projeto_id": "prj-f909f34f62"}, {"id": 2, "codigo": "APR-5613", "nome": "Bruno Aprovacao", "status": "pendente", "valor": 96.13, "descricao": "Registro sintético de aprovacao #2 (fábrica)", "origem": "synthetic", "projeto_id": "prj-f909f34f62"}, {"id": 3, "codigo": "APR-3727", "nome": "Carla Aprovacao", "status": "cancelado", "valor": 477.27, "descricao": "Registro sintético de aprovacao #3 (fábrica)", "origem": "synthetic", "projeto_id": "prj-f909f34f62"}, {"id": 4, "codigo": "APR-6520", "nome": "Diego Aprovacao", "status": "ativo", "valor": 415.2, "descricao": "Registro sintético de aprovacao #4 (fábrica)", "origem": "synthetic", "projeto_id": "prj-f909f34f62"}, {"id": 5, "codigo": "APR-4352", "nome": "Elena Aprovacao", "status": "ativo", "valor": 493.52, "descricao": "Registro sintético de aprovacao #5 (fábrica)", "origem": "synthetic", "projeto_id": "prj-f909f34f62"}, {"id": 6, "codigo": "APR-1140", "nome": "Fábio Aprovacao", "status": "ativo", "valor": 61.4, "descricao": "Registro sintético de aprovacao #6 (fábrica)", "origem": "synthetic", "projeto_id": "prj-f909f34f62"}, {"id": 7, "codigo": "APR-4721", "nome": "Gisele Aprovacao", "status": "pendente", "valor": 47.21, "descricao": "Registro sintético de aprovacao #7 (fábrica)", "origem": "synthetic", "projeto_id": "prj-f909f34f62"}, {"id": 8, "codigo": "APR-4826", "nome": "Hugo Aprovacao", "status": "concluido", "valor": 448.26, "descricao": "Registro sintético de aprovacao #8 (fábrica)", "origem": "synthetic", "projeto_id": "prj-f909f34f62"}], "anexo": [{"id": 1, "codigo": "ANE-5746", "nome": "Ana Anexo", "status": "concluido", "valor": 47.46, "descricao": "Registro sintético de anexo #1 (fábrica)", "origem": "synthetic", "projeto_id": "prj-f909f34f62"}, {"id": 2, "codigo": "ANE-1550", "nome": "Bruno Anexo", "status": "concluido", "valor": 65.5, "descricao": "Registro sintético de anexo #2 (fábrica)", "origem": "synthetic", "projeto_id": "prj-f909f34f62"}, {"id": 3, "codigo": "ANE-6029", "nome": "Carla Anexo", "status": "pendente", "valor": 290.29, "descricao": "Registro sintético de anexo #3 (fábrica)", "origem": "synthetic", "projeto_id": "prj-f909f34f62"}, {"id": 4, "codigo": "ANE-2706", "nome": "Diego Anexo", "status": "concluido", "valor": 337.06, "descricao": "Registro sintético de anexo #4 (fábrica)", "origem": "synthetic", "projeto_id": "prj-f909f34f62"}, {"id": 5, "codigo": "ANE-9426", "nome": "Elena Anexo", "status": "concluido", "valor": 424.26, "descricao": "Registro sintético de anexo #5 (fábrica)", "origem": "synthetic", "projeto_id": "prj-f909f34f62"}, {"id": 6, "codigo": "ANE-2312", "nome": "Fábio Anexo", "status": "ativo", "valor": 93.12, "descricao": "Registro sintético de anexo #6 (fábrica)", "origem": "synthetic", "projeto_id": "prj-f909f34f62"}, {"id": 7, "codigo": "ANE-5651", "nome": "Gisele Anexo", "status": "cancelado", "valor": 236.51, "descricao": "Registro sintético de anexo #7 (fábrica)", "origem": "synthetic", "projeto_id": "prj-f909f34f62"}, {"id": 8, "codigo": "ANE-7379", "nome": "Hugo Anexo", "status": "cancelado", "valor": 63.79, "descricao": "Registro sintético de anexo #8 (fábrica)", "origem": "synthetic", "projeto_id": "prj-f909f34f62"}]}''')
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
