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

_SEED_EMBEDDED = json.loads(r'''{"colaborador": [{"id": 1, "codigo": "COL-1040", "nome": "Ana Colaborador", "status": "ativo", "valor": 410.4, "descricao": "Registro sintético de colaborador #1 (fábrica)", "origem": "synthetic", "projeto_id": "prj-bfcf957097", "email": "ana.colaborador1@exemplo.local", "papel": "admin"}, {"id": 2, "codigo": "COL-7725", "nome": "Bruno Colaborador", "status": "pendente", "valor": 437.25, "descricao": "Registro sintético de colaborador #2 (fábrica)", "origem": "synthetic", "projeto_id": "prj-bfcf957097", "email": "bruno.colaborador2@exemplo.local", "papel": "operador"}, {"id": 3, "codigo": "COL-7416", "nome": "Carla Colaborador", "status": "ativo", "valor": 214.16, "descricao": "Registro sintético de colaborador #3 (fábrica)", "origem": "synthetic", "projeto_id": "prj-bfcf957097", "email": "carla.colaborador3@exemplo.local", "papel": "admin"}, {"id": 4, "codigo": "COL-1735", "nome": "Diego Colaborador", "status": "cancelado", "valor": 47.35, "descricao": "Registro sintético de colaborador #4 (fábrica)", "origem": "synthetic", "projeto_id": "prj-bfcf957097", "email": "diego.colaborador4@exemplo.local", "papel": "usuario"}, {"id": 5, "codigo": "COL-4112", "nome": "Elena Colaborador", "status": "ativo", "valor": 291.12, "descricao": "Registro sintético de colaborador #5 (fábrica)", "origem": "synthetic", "projeto_id": "prj-bfcf957097", "email": "elena.colaborador5@exemplo.local", "papel": "admin"}, {"id": 6, "codigo": "COL-2763", "nome": "Fábio Colaborador", "status": "cancelado", "valor": 257.63, "descricao": "Registro sintético de colaborador #6 (fábrica)", "origem": "synthetic", "projeto_id": "prj-bfcf957097", "email": "fábio.colaborador6@exemplo.local", "papel": "usuario"}, {"id": 7, "codigo": "COL-7753", "nome": "Gisele Colaborador", "status": "pendente", "valor": 107.53, "descricao": "Registro sintético de colaborador #7 (fábrica)", "origem": "synthetic", "projeto_id": "prj-bfcf957097", "email": "gisele.colaborador7@exemplo.local", "papel": "operador"}, {"id": 8, "codigo": "COL-7088", "nome": "Hugo Colaborador", "status": "ativo", "valor": 230.88, "descricao": "Registro sintético de colaborador #8 (fábrica)", "origem": "synthetic", "projeto_id": "prj-bfcf957097", "email": "hugo.colaborador8@exemplo.local", "papel": "admin"}], "solicitacao": [{"id": 1, "codigo": "SOL-1566", "nome": "Ana Solicitacao", "status": "concluido", "valor": 235.66, "descricao": "Registro sintético de solicitacao #1 (fábrica)", "origem": "synthetic", "projeto_id": "prj-bfcf957097", "referencia": "REF-22566", "prioridade": "alta"}, {"id": 2, "codigo": "SOL-5977", "nome": "Bruno Solicitacao", "status": "pendente", "valor": 489.77, "descricao": "Registro sintético de solicitacao #2 (fábrica)", "origem": "synthetic", "projeto_id": "prj-bfcf957097", "referencia": "REF-47977", "prioridade": "baixa"}, {"id": 3, "codigo": "SOL-7805", "nome": "Carla Solicitacao", "status": "pendente", "valor": 168.05, "descricao": "Registro sintético de solicitacao #3 (fábrica)", "origem": "synthetic", "projeto_id": "prj-bfcf957097", "referencia": "REF-65805", "prioridade": "media"}, {"id": 4, "codigo": "SOL-4927", "nome": "Diego Solicitacao", "status": "cancelado", "valor": 69.27, "descricao": "Registro sintético de solicitacao #4 (fábrica)", "origem": "synthetic", "projeto_id": "prj-bfcf957097", "referencia": "REF-05927", "prioridade": "baixa"}, {"id": 5, "codigo": "SOL-5405", "nome": "Elena Solicitacao", "status": "pendente", "valor": 204.05, "descricao": "Registro sintético de solicitacao #5 (fábrica)", "origem": "synthetic", "projeto_id": "prj-bfcf957097", "referencia": "REF-69405", "prioridade": "media"}, {"id": 6, "codigo": "SOL-2822", "nome": "Fábio Solicitacao", "status": "concluido", "valor": 58.22, "descricao": "Registro sintético de solicitacao #6 (fábrica)", "origem": "synthetic", "projeto_id": "prj-bfcf957097", "referencia": "REF-54822", "prioridade": "media"}, {"id": 7, "codigo": "SOL-7022", "nome": "Gisele Solicitacao", "status": "concluido", "valor": 320.22, "descricao": "Registro sintético de solicitacao #7 (fábrica)", "origem": "synthetic", "projeto_id": "prj-bfcf957097", "referencia": "REF-81022", "prioridade": "media"}, {"id": 8, "codigo": "SOL-2114", "nome": "Hugo Solicitacao", "status": "concluido", "valor": 461.14, "descricao": "Registro sintético de solicitacao #8 (fábrica)", "origem": "synthetic", "projeto_id": "prj-bfcf957097", "referencia": "REF-45114", "prioridade": "media"}], "aprovacao": [{"id": 1, "codigo": "APR-8463", "nome": "Ana Aprovacao", "status": "cancelado", "valor": 54.63, "descricao": "Registro sintético de aprovacao #1 (fábrica)", "origem": "synthetic", "projeto_id": "prj-bfcf957097"}, {"id": 2, "codigo": "APR-6541", "nome": "Bruno Aprovacao", "status": "pendente", "valor": 255.41, "descricao": "Registro sintético de aprovacao #2 (fábrica)", "origem": "synthetic", "projeto_id": "prj-bfcf957097"}, {"id": 3, "codigo": "APR-1315", "nome": "Carla Aprovacao", "status": "cancelado", "valor": 183.15, "descricao": "Registro sintético de aprovacao #3 (fábrica)", "origem": "synthetic", "projeto_id": "prj-bfcf957097"}, {"id": 4, "codigo": "APR-9415", "nome": "Diego Aprovacao", "status": "cancelado", "valor": 214.15, "descricao": "Registro sintético de aprovacao #4 (fábrica)", "origem": "synthetic", "projeto_id": "prj-bfcf957097"}, {"id": 5, "codigo": "APR-1045", "nome": "Elena Aprovacao", "status": "pendente", "valor": 430.45, "descricao": "Registro sintético de aprovacao #5 (fábrica)", "origem": "synthetic", "projeto_id": "prj-bfcf957097"}, {"id": 6, "codigo": "APR-2994", "nome": "Fábio Aprovacao", "status": "concluido", "valor": 369.94, "descricao": "Registro sintético de aprovacao #6 (fábrica)", "origem": "synthetic", "projeto_id": "prj-bfcf957097"}, {"id": 7, "codigo": "APR-8444", "nome": "Gisele Aprovacao", "status": "ativo", "valor": 64.44, "descricao": "Registro sintético de aprovacao #7 (fábrica)", "origem": "synthetic", "projeto_id": "prj-bfcf957097"}, {"id": 8, "codigo": "APR-6831", "nome": "Hugo Aprovacao", "status": "cancelado", "valor": 98.31, "descricao": "Registro sintético de aprovacao #8 (fábrica)", "origem": "synthetic", "projeto_id": "prj-bfcf957097"}], "anexo": [{"id": 1, "codigo": "ANE-7063", "nome": "Ana Anexo", "status": "cancelado", "valor": 120.63, "descricao": "Registro sintético de anexo #1 (fábrica)", "origem": "synthetic", "projeto_id": "prj-bfcf957097"}, {"id": 2, "codigo": "ANE-6775", "nome": "Bruno Anexo", "status": "cancelado", "valor": 67.75, "descricao": "Registro sintético de anexo #2 (fábrica)", "origem": "synthetic", "projeto_id": "prj-bfcf957097"}, {"id": 3, "codigo": "ANE-4778", "nome": "Carla Anexo", "status": "concluido", "valor": 507.78, "descricao": "Registro sintético de anexo #3 (fábrica)", "origem": "synthetic", "projeto_id": "prj-bfcf957097"}, {"id": 4, "codigo": "ANE-2025", "nome": "Diego Anexo", "status": "pendente", "valor": 150.25, "descricao": "Registro sintético de anexo #4 (fábrica)", "origem": "synthetic", "projeto_id": "prj-bfcf957097"}, {"id": 5, "codigo": "ANE-1890", "nome": "Elena Anexo", "status": "concluido", "valor": 428.9, "descricao": "Registro sintético de anexo #5 (fábrica)", "origem": "synthetic", "projeto_id": "prj-bfcf957097"}, {"id": 6, "codigo": "ANE-2801", "nome": "Fábio Anexo", "status": "pendente", "valor": 28.01, "descricao": "Registro sintético de anexo #6 (fábrica)", "origem": "synthetic", "projeto_id": "prj-bfcf957097"}, {"id": 7, "codigo": "ANE-1860", "nome": "Gisele Anexo", "status": "ativo", "valor": 108.6, "descricao": "Registro sintético de anexo #7 (fábrica)", "origem": "synthetic", "projeto_id": "prj-bfcf957097"}, {"id": 8, "codigo": "ANE-8420", "nome": "Hugo Anexo", "status": "ativo", "valor": 264.2, "descricao": "Registro sintético de anexo #8 (fábrica)", "origem": "synthetic", "projeto_id": "prj-bfcf957097"}]}''')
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
