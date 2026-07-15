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

_SEED_EMBEDDED = json.loads(r'''{"colaborador": [{"id": 1, "codigo": "COL-1178", "nome": "Ana Colaborador", "status": "concluido", "valor": 461.78, "descricao": "Registro sintético de colaborador #1 (fábrica)", "origem": "synthetic", "projeto_id": "prj-023c680cbf", "email": "ana.colaborador1@exemplo.local", "papel": "gestor"}, {"id": 2, "codigo": "COL-2108", "nome": "Bruno Colaborador", "status": "ativo", "valor": 301.08, "descricao": "Registro sintético de colaborador #2 (fábrica)", "origem": "synthetic", "projeto_id": "prj-023c680cbf", "email": "bruno.colaborador2@exemplo.local", "papel": "admin"}, {"id": 3, "codigo": "COL-8667", "nome": "Carla Colaborador", "status": "cancelado", "valor": 116.67, "descricao": "Registro sintético de colaborador #3 (fábrica)", "origem": "synthetic", "projeto_id": "prj-023c680cbf", "email": "carla.colaborador3@exemplo.local", "papel": "usuario"}, {"id": 4, "codigo": "COL-2520", "nome": "Diego Colaborador", "status": "ativo", "valor": 135.2, "descricao": "Registro sintético de colaborador #4 (fábrica)", "origem": "synthetic", "projeto_id": "prj-023c680cbf", "email": "diego.colaborador4@exemplo.local", "papel": "admin"}, {"id": 5, "codigo": "COL-2306", "nome": "Elena Colaborador", "status": "concluido", "valor": 23.06, "descricao": "Registro sintético de colaborador #5 (fábrica)", "origem": "synthetic", "projeto_id": "prj-023c680cbf", "email": "elena.colaborador5@exemplo.local", "papel": "gestor"}, {"id": 6, "codigo": "COL-5508", "nome": "Fábio Colaborador", "status": "ativo", "valor": 135.08, "descricao": "Registro sintético de colaborador #6 (fábrica)", "origem": "synthetic", "projeto_id": "prj-023c680cbf", "email": "fábio.colaborador6@exemplo.local", "papel": "admin"}, {"id": 7, "codigo": "COL-8734", "nome": "Gisele Colaborador", "status": "concluido", "valor": 107.34, "descricao": "Registro sintético de colaborador #7 (fábrica)", "origem": "synthetic", "projeto_id": "prj-023c680cbf", "email": "gisele.colaborador7@exemplo.local", "papel": "gestor"}, {"id": 8, "codigo": "COL-2261", "nome": "Hugo Colaborador", "status": "pendente", "valor": 152.61, "descricao": "Registro sintético de colaborador #8 (fábrica)", "origem": "synthetic", "projeto_id": "prj-023c680cbf", "email": "hugo.colaborador8@exemplo.local", "papel": "operador"}], "solicitacao": [{"id": 1, "codigo": "SOL-9891", "nome": "Ana Solicitacao", "status": "cancelado", "valor": 188.91, "descricao": "Registro sintético de solicitacao #1 (fábrica)", "origem": "synthetic", "projeto_id": "prj-023c680cbf", "referencia": "REF-67891", "prioridade": "alta"}, {"id": 2, "codigo": "SOL-6369", "nome": "Bruno Solicitacao", "status": "pendente", "valor": 313.69, "descricao": "Registro sintético de solicitacao #2 (fábrica)", "origem": "synthetic", "projeto_id": "prj-023c680cbf", "referencia": "REF-80369", "prioridade": "alta"}, {"id": 3, "codigo": "SOL-8098", "nome": "Carla Solicitacao", "status": "concluido", "valor": 110.98, "descricao": "Registro sintético de solicitacao #3 (fábrica)", "origem": "synthetic", "projeto_id": "prj-023c680cbf", "referencia": "REF-60098", "prioridade": "baixa"}, {"id": 4, "codigo": "SOL-9933", "nome": "Diego Solicitacao", "status": "pendente", "valor": 429.33, "descricao": "Registro sintético de solicitacao #4 (fábrica)", "origem": "synthetic", "projeto_id": "prj-023c680cbf", "referencia": "REF-91933", "prioridade": "alta"}, {"id": 5, "codigo": "SOL-7999", "nome": "Elena Solicitacao", "status": "cancelado", "valor": 479.99, "descricao": "Registro sintético de solicitacao #5 (fábrica)", "origem": "synthetic", "projeto_id": "prj-023c680cbf", "referencia": "REF-96999", "prioridade": "baixa"}, {"id": 6, "codigo": "SOL-9531", "nome": "Fábio Solicitacao", "status": "cancelado", "valor": 405.31, "descricao": "Registro sintético de solicitacao #6 (fábrica)", "origem": "synthetic", "projeto_id": "prj-023c680cbf", "referencia": "REF-39531", "prioridade": "alta"}, {"id": 7, "codigo": "SOL-6185", "nome": "Gisele Solicitacao", "status": "pendente", "valor": 241.85, "descricao": "Registro sintético de solicitacao #7 (fábrica)", "origem": "synthetic", "projeto_id": "prj-023c680cbf", "referencia": "REF-73185", "prioridade": "media"}, {"id": 8, "codigo": "SOL-5424", "nome": "Hugo Solicitacao", "status": "ativo", "valor": 484.24, "descricao": "Registro sintético de solicitacao #8 (fábrica)", "origem": "synthetic", "projeto_id": "prj-023c680cbf", "referencia": "REF-97424", "prioridade": "alta"}], "aprovacao": [{"id": 1, "codigo": "APR-8447", "nome": "Ana Aprovacao", "status": "cancelado", "valor": 134.47, "descricao": "Registro sintético de aprovacao #1 (fábrica)", "origem": "synthetic", "projeto_id": "prj-023c680cbf"}, {"id": 2, "codigo": "APR-1150", "nome": "Bruno Aprovacao", "status": "concluido", "valor": 151.5, "descricao": "Registro sintético de aprovacao #2 (fábrica)", "origem": "synthetic", "projeto_id": "prj-023c680cbf"}, {"id": 3, "codigo": "APR-9613", "nome": "Carla Aprovacao", "status": "pendente", "valor": 506.13, "descricao": "Registro sintético de aprovacao #3 (fábrica)", "origem": "synthetic", "projeto_id": "prj-023c680cbf"}, {"id": 4, "codigo": "APR-6948", "nome": "Diego Aprovacao", "status": "ativo", "valor": 439.48, "descricao": "Registro sintético de aprovacao #4 (fábrica)", "origem": "synthetic", "projeto_id": "prj-023c680cbf"}, {"id": 5, "codigo": "APR-7012", "nome": "Elena Aprovacao", "status": "ativo", "valor": 50.12, "descricao": "Registro sintético de aprovacao #5 (fábrica)", "origem": "synthetic", "projeto_id": "prj-023c680cbf"}, {"id": 6, "codigo": "APR-9437", "nome": "Fábio Aprovacao", "status": "pendente", "valor": 34.37, "descricao": "Registro sintético de aprovacao #6 (fábrica)", "origem": "synthetic", "projeto_id": "prj-023c680cbf"}, {"id": 7, "codigo": "APR-5895", "nome": "Gisele Aprovacao", "status": "cancelado", "valor": 418.95, "descricao": "Registro sintético de aprovacao #7 (fábrica)", "origem": "synthetic", "projeto_id": "prj-023c680cbf"}, {"id": 8, "codigo": "APR-5196", "nome": "Hugo Aprovacao", "status": "ativo", "valor": 41.96, "descricao": "Registro sintético de aprovacao #8 (fábrica)", "origem": "synthetic", "projeto_id": "prj-023c680cbf"}], "anexo": [{"id": 1, "codigo": "ANE-1416", "nome": "Ana Anexo", "status": "ativo", "valor": 14.16, "descricao": "Registro sintético de anexo #1 (fábrica)", "origem": "synthetic", "projeto_id": "prj-023c680cbf"}, {"id": 2, "codigo": "ANE-2551", "nome": "Bruno Anexo", "status": "cancelado", "valor": 175.51, "descricao": "Registro sintético de anexo #2 (fábrica)", "origem": "synthetic", "projeto_id": "prj-023c680cbf"}, {"id": 3, "codigo": "ANE-4138", "nome": "Carla Anexo", "status": "concluido", "valor": 101.38, "descricao": "Registro sintético de anexo #3 (fábrica)", "origem": "synthetic", "projeto_id": "prj-023c680cbf"}, {"id": 4, "codigo": "ANE-6037", "nome": "Diego Anexo", "status": "pendente", "valor": 170.37, "descricao": "Registro sintético de anexo #4 (fábrica)", "origem": "synthetic", "projeto_id": "prj-023c680cbf"}, {"id": 5, "codigo": "ANE-1244", "nome": "Elena Anexo", "status": "ativo", "valor": 452.44, "descricao": "Registro sintético de anexo #5 (fábrica)", "origem": "synthetic", "projeto_id": "prj-023c680cbf"}, {"id": 6, "codigo": "ANE-3901", "nome": "Fábio Anexo", "status": "pendente", "valor": 219.01, "descricao": "Registro sintético de anexo #6 (fábrica)", "origem": "synthetic", "projeto_id": "prj-023c680cbf"}, {"id": 7, "codigo": "ANE-6749", "nome": "Gisele Anexo", "status": "pendente", "valor": 107.49, "descricao": "Registro sintético de anexo #7 (fábrica)", "origem": "synthetic", "projeto_id": "prj-023c680cbf"}, {"id": 8, "codigo": "ANE-1182", "nome": "Hugo Anexo", "status": "concluido", "valor": 251.82, "descricao": "Registro sintético de anexo #8 (fábrica)", "origem": "synthetic", "projeto_id": "prj-023c680cbf"}]}''')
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
