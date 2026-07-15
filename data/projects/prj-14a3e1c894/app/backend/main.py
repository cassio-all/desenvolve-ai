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

_SEED_EMBEDDED = json.loads(r'''{"colaborador": [{"id": 1, "codigo": "COL-4723", "nome": "Ana Colaborador", "status": "cancelado", "valor": 507.23, "descricao": "Registro sintético de colaborador #1 (fábrica)", "origem": "synthetic", "projeto_id": "prj-14a3e1c894", "email": "ana.colaborador1@exemplo.local", "papel": "usuario"}, {"id": 2, "codigo": "COL-2291", "nome": "Bruno Colaborador", "status": "cancelado", "valor": 352.91, "descricao": "Registro sintético de colaborador #2 (fábrica)", "origem": "synthetic", "projeto_id": "prj-14a3e1c894", "email": "bruno.colaborador2@exemplo.local", "papel": "usuario"}, {"id": 3, "codigo": "COL-4759", "nome": "Carla Colaborador", "status": "cancelado", "valor": 457.59, "descricao": "Registro sintético de colaborador #3 (fábrica)", "origem": "synthetic", "projeto_id": "prj-14a3e1c894", "email": "carla.colaborador3@exemplo.local", "papel": "usuario"}, {"id": 4, "codigo": "COL-7120", "nome": "Diego Colaborador", "status": "ativo", "valor": 391.2, "descricao": "Registro sintético de colaborador #4 (fábrica)", "origem": "synthetic", "projeto_id": "prj-14a3e1c894", "email": "diego.colaborador4@exemplo.local", "papel": "admin"}, {"id": 5, "codigo": "COL-2411", "nome": "Elena Colaborador", "status": "cancelado", "valor": 284.11, "descricao": "Registro sintético de colaborador #5 (fábrica)", "origem": "synthetic", "projeto_id": "prj-14a3e1c894", "email": "elena.colaborador5@exemplo.local", "papel": "usuario"}, {"id": 6, "codigo": "COL-2274", "nome": "Fábio Colaborador", "status": "concluido", "valor": 152.74, "descricao": "Registro sintético de colaborador #6 (fábrica)", "origem": "synthetic", "projeto_id": "prj-14a3e1c894", "email": "fábio.colaborador6@exemplo.local", "papel": "gestor"}, {"id": 7, "codigo": "COL-7160", "nome": "Gisele Colaborador", "status": "ativo", "valor": 241.6, "descricao": "Registro sintético de colaborador #7 (fábrica)", "origem": "synthetic", "projeto_id": "prj-14a3e1c894", "email": "gisele.colaborador7@exemplo.local", "papel": "admin"}, {"id": 8, "codigo": "COL-1669", "nome": "Hugo Colaborador", "status": "pendente", "valor": 486.69, "descricao": "Registro sintético de colaborador #8 (fábrica)", "origem": "synthetic", "projeto_id": "prj-14a3e1c894", "email": "hugo.colaborador8@exemplo.local", "papel": "operador"}], "solicitacao": [{"id": 1, "codigo": "SOL-4562", "nome": "Ana Solicitacao", "status": "concluido", "valor": 85.62, "descricao": "Registro sintético de solicitacao #1 (fábrica)", "origem": "synthetic", "projeto_id": "prj-14a3e1c894", "referencia": "REF-57562", "prioridade": "media"}, {"id": 2, "codigo": "SOL-5355", "nome": "Bruno Solicitacao", "status": "cancelado", "valor": 183.55, "descricao": "Registro sintético de solicitacao #2 (fábrica)", "origem": "synthetic", "projeto_id": "prj-14a3e1c894", "referencia": "REF-17355", "prioridade": "alta"}, {"id": 3, "codigo": "SOL-9596", "nome": "Carla Solicitacao", "status": "ativo", "valor": 195.96, "descricao": "Registro sintético de solicitacao #3 (fábrica)", "origem": "synthetic", "projeto_id": "prj-14a3e1c894", "referencia": "REF-18596", "prioridade": "media"}, {"id": 4, "codigo": "SOL-7814", "nome": "Diego Solicitacao", "status": "concluido", "valor": 398.14, "descricao": "Registro sintético de solicitacao #4 (fábrica)", "origem": "synthetic", "projeto_id": "prj-14a3e1c894", "referencia": "REF-88814", "prioridade": "media"}, {"id": 5, "codigo": "SOL-9198", "nome": "Elena Solicitacao", "status": "concluido", "valor": 491.98, "descricao": "Registro sintético de solicitacao #5 (fábrica)", "origem": "synthetic", "projeto_id": "prj-14a3e1c894", "referencia": "REF-98198", "prioridade": "alta"}, {"id": 6, "codigo": "SOL-6387", "nome": "Fábio Solicitacao", "status": "cancelado", "valor": 323.87, "descricao": "Registro sintético de solicitacao #6 (fábrica)", "origem": "synthetic", "projeto_id": "prj-14a3e1c894", "referencia": "REF-31387", "prioridade": "alta"}, {"id": 7, "codigo": "SOL-1541", "nome": "Gisele Solicitacao", "status": "pendente", "valor": 65.41, "descricao": "Registro sintético de solicitacao #7 (fábrica)", "origem": "synthetic", "projeto_id": "prj-14a3e1c894", "referencia": "REF-55541", "prioridade": "media"}, {"id": 8, "codigo": "SOL-2534", "nome": "Hugo Solicitacao", "status": "concluido", "valor": 425.34, "descricao": "Registro sintético de solicitacao #8 (fábrica)", "origem": "synthetic", "projeto_id": "prj-14a3e1c894", "referencia": "REF-91534", "prioridade": "media"}], "aprovacao": [{"id": 1, "codigo": "APR-1016", "nome": "Ana Aprovacao", "status": "ativo", "valor": 100.16, "descricao": "Registro sintético de aprovacao #1 (fábrica)", "origem": "synthetic", "projeto_id": "prj-14a3e1c894"}, {"id": 2, "codigo": "APR-7211", "nome": "Bruno Aprovacao", "status": "cancelado", "valor": 322.11, "descricao": "Registro sintético de aprovacao #2 (fábrica)", "origem": "synthetic", "projeto_id": "prj-14a3e1c894"}, {"id": 3, "codigo": "APR-4726", "nome": "Carla Aprovacao", "status": "concluido", "valor": 307.26, "descricao": "Registro sintético de aprovacao #3 (fábrica)", "origem": "synthetic", "projeto_id": "prj-14a3e1c894"}, {"id": 4, "codigo": "APR-4848", "nome": "Diego Aprovacao", "status": "ativo", "valor": 408.48, "descricao": "Registro sintético de aprovacao #4 (fábrica)", "origem": "synthetic", "projeto_id": "prj-14a3e1c894"}, {"id": 5, "codigo": "APR-1366", "nome": "Elena Aprovacao", "status": "concluido", "valor": 83.66, "descricao": "Registro sintético de aprovacao #5 (fábrica)", "origem": "synthetic", "projeto_id": "prj-14a3e1c894"}, {"id": 6, "codigo": "APR-7665", "nome": "Fábio Aprovacao", "status": "pendente", "valor": 426.65, "descricao": "Registro sintético de aprovacao #6 (fábrica)", "origem": "synthetic", "projeto_id": "prj-14a3e1c894"}, {"id": 7, "codigo": "APR-3006", "nome": "Gisele Aprovacao", "status": "concluido", "valor": 370.06, "descricao": "Registro sintético de aprovacao #7 (fábrica)", "origem": "synthetic", "projeto_id": "prj-14a3e1c894"}, {"id": 8, "codigo": "APR-5840", "nome": "Hugo Aprovacao", "status": "ativo", "valor": 28.4, "descricao": "Registro sintético de aprovacao #8 (fábrica)", "origem": "synthetic", "projeto_id": "prj-14a3e1c894"}], "anexo": [{"id": 1, "codigo": "ANE-1888", "nome": "Ana Anexo", "status": "ativo", "valor": 228.88, "descricao": "Registro sintético de anexo #1 (fábrica)", "origem": "synthetic", "projeto_id": "prj-14a3e1c894"}, {"id": 2, "codigo": "ANE-3209", "nome": "Bruno Anexo", "status": "pendente", "valor": 52.09, "descricao": "Registro sintético de anexo #2 (fábrica)", "origem": "synthetic", "projeto_id": "prj-14a3e1c894"}, {"id": 3, "codigo": "ANE-4700", "nome": "Carla Anexo", "status": "ativo", "valor": 377.0, "descricao": "Registro sintético de anexo #3 (fábrica)", "origem": "synthetic", "projeto_id": "prj-14a3e1c894"}, {"id": 4, "codigo": "ANE-2484", "nome": "Diego Anexo", "status": "ativo", "valor": 384.84, "descricao": "Registro sintético de anexo #4 (fábrica)", "origem": "synthetic", "projeto_id": "prj-14a3e1c894"}, {"id": 5, "codigo": "ANE-7910", "nome": "Elena Anexo", "status": "concluido", "valor": 129.1, "descricao": "Registro sintético de anexo #5 (fábrica)", "origem": "synthetic", "projeto_id": "prj-14a3e1c894"}, {"id": 6, "codigo": "ANE-7520", "nome": "Fábio Anexo", "status": "ativo", "valor": 35.2, "descricao": "Registro sintético de anexo #6 (fábrica)", "origem": "synthetic", "projeto_id": "prj-14a3e1c894"}, {"id": 7, "codigo": "ANE-5216", "nome": "Gisele Anexo", "status": "ativo", "valor": 112.16, "descricao": "Registro sintético de anexo #7 (fábrica)", "origem": "synthetic", "projeto_id": "prj-14a3e1c894"}, {"id": 8, "codigo": "ANE-2339", "nome": "Hugo Anexo", "status": "cancelado", "valor": 103.39, "descricao": "Registro sintético de anexo #8 (fábrica)", "origem": "synthetic", "projeto_id": "prj-14a3e1c894"}]}''')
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
