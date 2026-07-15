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

_SEED_EMBEDDED = json.loads(r'''{"colaborador": [{"id": 1, "codigo": "COL-5554", "nome": "Ana Colaborador", "status": "concluido", "valor": 445.54, "descricao": "Registro sintético de colaborador #1 (fábrica)", "origem": "synthetic", "projeto_id": "prj-5c1dfffb7a", "email": "ana.colaborador1@exemplo.local", "papel": "gestor"}, {"id": 2, "codigo": "COL-3077", "nome": "Bruno Colaborador", "status": "pendente", "valor": 360.77, "descricao": "Registro sintético de colaborador #2 (fábrica)", "origem": "synthetic", "projeto_id": "prj-5c1dfffb7a", "email": "bruno.colaborador2@exemplo.local", "papel": "operador"}, {"id": 3, "codigo": "COL-3661", "nome": "Carla Colaborador", "status": "pendente", "valor": 356.61, "descricao": "Registro sintético de colaborador #3 (fábrica)", "origem": "synthetic", "projeto_id": "prj-5c1dfffb7a", "email": "carla.colaborador3@exemplo.local", "papel": "operador"}, {"id": 4, "codigo": "COL-3588", "nome": "Diego Colaborador", "status": "ativo", "valor": 125.88, "descricao": "Registro sintético de colaborador #4 (fábrica)", "origem": "synthetic", "projeto_id": "prj-5c1dfffb7a", "email": "diego.colaborador4@exemplo.local", "papel": "admin"}, {"id": 5, "codigo": "COL-1195", "nome": "Elena Colaborador", "status": "cancelado", "valor": 391.95, "descricao": "Registro sintético de colaborador #5 (fábrica)", "origem": "synthetic", "projeto_id": "prj-5c1dfffb7a", "email": "elena.colaborador5@exemplo.local", "papel": "usuario"}, {"id": 6, "codigo": "COL-8197", "nome": "Fábio Colaborador", "status": "pendente", "valor": 141.97, "descricao": "Registro sintético de colaborador #6 (fábrica)", "origem": "synthetic", "projeto_id": "prj-5c1dfffb7a", "email": "fábio.colaborador6@exemplo.local", "papel": "operador"}, {"id": 7, "codigo": "COL-6897", "nome": "Gisele Colaborador", "status": "pendente", "valor": 478.97, "descricao": "Registro sintético de colaborador #7 (fábrica)", "origem": "synthetic", "projeto_id": "prj-5c1dfffb7a", "email": "gisele.colaborador7@exemplo.local", "papel": "operador"}, {"id": 8, "codigo": "COL-3787", "nome": "Hugo Colaborador", "status": "cancelado", "valor": 207.87, "descricao": "Registro sintético de colaborador #8 (fábrica)", "origem": "synthetic", "projeto_id": "prj-5c1dfffb7a", "email": "hugo.colaborador8@exemplo.local", "papel": "usuario"}], "solicitacao": [{"id": 1, "codigo": "SOL-1132", "nome": "Ana Solicitacao", "status": "ativo", "valor": 31.32, "descricao": "Registro sintético de solicitacao #1 (fábrica)", "origem": "synthetic", "projeto_id": "prj-5c1dfffb7a", "referencia": "REF-02132", "prioridade": "baixa"}, {"id": 2, "codigo": "SOL-1919", "nome": "Bruno Solicitacao", "status": "cancelado", "valor": 109.19, "descricao": "Registro sintético de solicitacao #2 (fábrica)", "origem": "synthetic", "projeto_id": "prj-5c1dfffb7a", "referencia": "REF-09919", "prioridade": "media"}, {"id": 3, "codigo": "SOL-6867", "nome": "Carla Solicitacao", "status": "cancelado", "valor": 428.67, "descricao": "Registro sintético de solicitacao #3 (fábrica)", "origem": "synthetic", "projeto_id": "prj-5c1dfffb7a", "referencia": "REF-91867", "prioridade": "alta"}, {"id": 4, "codigo": "SOL-6083", "nome": "Diego Solicitacao", "status": "cancelado", "valor": 30.83, "descricao": "Registro sintético de solicitacao #4 (fábrica)", "origem": "synthetic", "projeto_id": "prj-5c1dfffb7a", "referencia": "REF-52083", "prioridade": "media"}, {"id": 5, "codigo": "SOL-9160", "nome": "Elena Solicitacao", "status": "ativo", "valor": 41.6, "descricao": "Registro sintético de solicitacao #5 (fábrica)", "origem": "synthetic", "projeto_id": "prj-5c1dfffb7a", "referencia": "REF-03160", "prioridade": "baixa"}, {"id": 6, "codigo": "SOL-9951", "nome": "Fábio Solicitacao", "status": "cancelado", "valor": 469.51, "descricao": "Registro sintético de solicitacao #6 (fábrica)", "origem": "synthetic", "projeto_id": "prj-5c1dfffb7a", "referencia": "REF-45951", "prioridade": "alta"}, {"id": 7, "codigo": "SOL-2211", "nome": "Gisele Solicitacao", "status": "cancelado", "valor": 92.11, "descricao": "Registro sintético de solicitacao #7 (fábrica)", "origem": "synthetic", "projeto_id": "prj-5c1dfffb7a", "referencia": "REF-58211", "prioridade": "alta"}, {"id": 8, "codigo": "SOL-9807", "nome": "Hugo Solicitacao", "status": "cancelado", "valor": 18.07, "descricao": "Registro sintético de solicitacao #8 (fábrica)", "origem": "synthetic", "projeto_id": "prj-5c1dfffb7a", "referencia": "REF-50807", "prioridade": "alta"}], "aprovacao": [{"id": 1, "codigo": "APR-5539", "nome": "Ana Aprovacao", "status": "cancelado", "valor": 305.39, "descricao": "Registro sintético de aprovacao #1 (fábrica)", "origem": "synthetic", "projeto_id": "prj-5c1dfffb7a"}, {"id": 2, "codigo": "APR-2671", "nome": "Bruno Aprovacao", "status": "cancelado", "valor": 456.71, "descricao": "Registro sintético de aprovacao #2 (fábrica)", "origem": "synthetic", "projeto_id": "prj-5c1dfffb7a"}, {"id": 3, "codigo": "APR-3830", "nome": "Carla Aprovacao", "status": "concluido", "valor": 188.3, "descricao": "Registro sintético de aprovacao #3 (fábrica)", "origem": "synthetic", "projeto_id": "prj-5c1dfffb7a"}, {"id": 4, "codigo": "APR-5610", "nome": "Diego Aprovacao", "status": "concluido", "valor": 266.1, "descricao": "Registro sintético de aprovacao #4 (fábrica)", "origem": "synthetic", "projeto_id": "prj-5c1dfffb7a"}, {"id": 5, "codigo": "APR-9428", "nome": "Elena Aprovacao", "status": "ativo", "valor": 454.28, "descricao": "Registro sintético de aprovacao #5 (fábrica)", "origem": "synthetic", "projeto_id": "prj-5c1dfffb7a"}, {"id": 6, "codigo": "APR-1065", "nome": "Fábio Aprovacao", "status": "pendente", "valor": 220.65, "descricao": "Registro sintético de aprovacao #6 (fábrica)", "origem": "synthetic", "projeto_id": "prj-5c1dfffb7a"}, {"id": 7, "codigo": "APR-5460", "nome": "Gisele Aprovacao", "status": "ativo", "valor": 484.6, "descricao": "Registro sintético de aprovacao #7 (fábrica)", "origem": "synthetic", "projeto_id": "prj-5c1dfffb7a"}, {"id": 8, "codigo": "APR-1425", "nome": "Hugo Aprovacao", "status": "pendente", "valor": 454.25, "descricao": "Registro sintético de aprovacao #8 (fábrica)", "origem": "synthetic", "projeto_id": "prj-5c1dfffb7a"}], "anexo": [{"id": 1, "codigo": "ANE-3935", "nome": "Ana Anexo", "status": "cancelado", "valor": 429.35, "descricao": "Registro sintético de anexo #1 (fábrica)", "origem": "synthetic", "projeto_id": "prj-5c1dfffb7a"}, {"id": 2, "codigo": "ANE-9868", "nome": "Bruno Anexo", "status": "ativo", "valor": 248.68, "descricao": "Registro sintético de anexo #2 (fábrica)", "origem": "synthetic", "projeto_id": "prj-5c1dfffb7a"}, {"id": 3, "codigo": "ANE-9610", "nome": "Carla Anexo", "status": "concluido", "valor": 76.1, "descricao": "Registro sintético de anexo #3 (fábrica)", "origem": "synthetic", "projeto_id": "prj-5c1dfffb7a"}, {"id": 4, "codigo": "ANE-4038", "nome": "Diego Anexo", "status": "concluido", "valor": 370.38, "descricao": "Registro sintético de anexo #4 (fábrica)", "origem": "synthetic", "projeto_id": "prj-5c1dfffb7a"}, {"id": 5, "codigo": "ANE-5362", "nome": "Elena Anexo", "status": "concluido", "valor": 323.62, "descricao": "Registro sintético de anexo #5 (fábrica)", "origem": "synthetic", "projeto_id": "prj-5c1dfffb7a"}, {"id": 6, "codigo": "ANE-4728", "nome": "Fábio Anexo", "status": "ativo", "valor": 307.28, "descricao": "Registro sintético de anexo #6 (fábrica)", "origem": "synthetic", "projeto_id": "prj-5c1dfffb7a"}, {"id": 7, "codigo": "ANE-4666", "nome": "Gisele Anexo", "status": "concluido", "valor": 346.66, "descricao": "Registro sintético de anexo #7 (fábrica)", "origem": "synthetic", "projeto_id": "prj-5c1dfffb7a"}, {"id": 8, "codigo": "ANE-5190", "nome": "Hugo Anexo", "status": "concluido", "valor": 131.9, "descricao": "Registro sintético de anexo #8 (fábrica)", "origem": "synthetic", "projeto_id": "prj-5c1dfffb7a"}]}''')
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
