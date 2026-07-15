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

_SEED_EMBEDDED = json.loads(r'''{"colaborador": [{"id": 1, "codigo": "COL-1189", "nome": "Ana Colaborador", "status": "pendente", "valor": 121.89, "descricao": "Registro sintético de colaborador #1 (fábrica)", "origem": "synthetic", "projeto_id": "prj-fac128fbc5", "email": "ana.colaborador1@exemplo.local", "papel": "operador"}, {"id": 2, "codigo": "COL-1029", "nome": "Bruno Colaborador", "status": "pendente", "valor": 280.29, "descricao": "Registro sintético de colaborador #2 (fábrica)", "origem": "synthetic", "projeto_id": "prj-fac128fbc5", "email": "bruno.colaborador2@exemplo.local", "papel": "operador"}, {"id": 3, "codigo": "COL-7059", "nome": "Carla Colaborador", "status": "cancelado", "valor": 500.59, "descricao": "Registro sintético de colaborador #3 (fábrica)", "origem": "synthetic", "projeto_id": "prj-fac128fbc5", "email": "carla.colaborador3@exemplo.local", "papel": "usuario"}, {"id": 4, "codigo": "COL-2827", "nome": "Diego Colaborador", "status": "cancelado", "valor": 58.27, "descricao": "Registro sintético de colaborador #4 (fábrica)", "origem": "synthetic", "projeto_id": "prj-fac128fbc5", "email": "diego.colaborador4@exemplo.local", "papel": "usuario"}, {"id": 5, "codigo": "COL-6959", "nome": "Elena Colaborador", "status": "cancelado", "valor": 239.59, "descricao": "Registro sintético de colaborador #5 (fábrica)", "origem": "synthetic", "projeto_id": "prj-fac128fbc5", "email": "elena.colaborador5@exemplo.local", "papel": "usuario"}, {"id": 6, "codigo": "COL-2219", "nome": "Fábio Colaborador", "status": "cancelado", "valor": 212.19, "descricao": "Registro sintético de colaborador #6 (fábrica)", "origem": "synthetic", "projeto_id": "prj-fac128fbc5", "email": "fábio.colaborador6@exemplo.local", "papel": "usuario"}, {"id": 7, "codigo": "COL-1001", "nome": "Gisele Colaborador", "status": "pendente", "valor": 220.01, "descricao": "Registro sintético de colaborador #7 (fábrica)", "origem": "synthetic", "projeto_id": "prj-fac128fbc5", "email": "gisele.colaborador7@exemplo.local", "papel": "operador"}, {"id": 8, "codigo": "COL-3275", "nome": "Hugo Colaborador", "status": "cancelado", "valor": 322.75, "descricao": "Registro sintético de colaborador #8 (fábrica)", "origem": "synthetic", "projeto_id": "prj-fac128fbc5", "email": "hugo.colaborador8@exemplo.local", "papel": "usuario"}], "solicitacao": [{"id": 1, "codigo": "SOL-7640", "nome": "Ana Solicitacao", "status": "ativo", "valor": 326.4, "descricao": "Registro sintético de solicitacao #1 (fábrica)", "origem": "synthetic", "projeto_id": "prj-fac128fbc5", "referencia": "REF-81640", "prioridade": "media"}, {"id": 2, "codigo": "SOL-5055", "nome": "Bruno Solicitacao", "status": "cancelado", "valor": 20.55, "descricao": "Registro sintético de solicitacao #2 (fábrica)", "origem": "synthetic", "projeto_id": "prj-fac128fbc5", "referencia": "REF-51055", "prioridade": "alta"}, {"id": 3, "codigo": "SOL-9989", "nome": "Carla Solicitacao", "status": "pendente", "valor": 89.89, "descricao": "Registro sintético de solicitacao #3 (fábrica)", "origem": "synthetic", "projeto_id": "prj-fac128fbc5", "referencia": "REF-07989", "prioridade": "media"}, {"id": 4, "codigo": "SOL-2352", "nome": "Diego Solicitacao", "status": "ativo", "valor": 13.52, "descricao": "Registro sintético de solicitacao #4 (fábrica)", "origem": "synthetic", "projeto_id": "prj-fac128fbc5", "referencia": "REF-50352", "prioridade": "alta"}, {"id": 5, "codigo": "SOL-3554", "nome": "Elena Solicitacao", "status": "concluido", "valor": 265.54, "descricao": "Registro sintético de solicitacao #5 (fábrica)", "origem": "synthetic", "projeto_id": "prj-fac128fbc5", "referencia": "REF-25554", "prioridade": "media"}, {"id": 6, "codigo": "SOL-8048", "nome": "Fábio Solicitacao", "status": "ativo", "valor": 330.48, "descricao": "Registro sintético de solicitacao #6 (fábrica)", "origem": "synthetic", "projeto_id": "prj-fac128fbc5", "referencia": "REF-82048", "prioridade": "media"}, {"id": 7, "codigo": "SOL-3340", "nome": "Gisele Solicitacao", "status": "ativo", "valor": 283.4, "descricao": "Registro sintético de solicitacao #7 (fábrica)", "origem": "synthetic", "projeto_id": "prj-fac128fbc5", "referencia": "REF-27340", "prioridade": "baixa"}, {"id": 8, "codigo": "SOL-7830", "nome": "Hugo Solicitacao", "status": "concluido", "valor": 58.3, "descricao": "Registro sintético de solicitacao #8 (fábrica)", "origem": "synthetic", "projeto_id": "prj-fac128fbc5", "referencia": "REF-54830", "prioridade": "alta"}], "aprovacao": [{"id": 1, "codigo": "APR-4581", "nome": "Ana Aprovacao", "status": "pendente", "valor": 325.81, "descricao": "Registro sintético de aprovacao #1 (fábrica)", "origem": "synthetic", "projeto_id": "prj-fac128fbc5"}, {"id": 2, "codigo": "APR-4950", "nome": "Bruno Aprovacao", "status": "concluido", "valor": 169.5, "descricao": "Registro sintético de aprovacao #2 (fábrica)", "origem": "synthetic", "projeto_id": "prj-fac128fbc5"}, {"id": 3, "codigo": "APR-6403", "nome": "Carla Aprovacao", "status": "cancelado", "valor": 64.03, "descricao": "Registro sintético de aprovacao #3 (fábrica)", "origem": "synthetic", "projeto_id": "prj-fac128fbc5"}, {"id": 4, "codigo": "APR-3773", "nome": "Diego Aprovacao", "status": "pendente", "valor": 347.73, "descricao": "Registro sintético de aprovacao #4 (fábrica)", "origem": "synthetic", "projeto_id": "prj-fac128fbc5"}, {"id": 5, "codigo": "APR-4080", "nome": "Elena Aprovacao", "status": "ativo", "valor": 220.8, "descricao": "Registro sintético de aprovacao #5 (fábrica)", "origem": "synthetic", "projeto_id": "prj-fac128fbc5"}, {"id": 6, "codigo": "APR-6466", "nome": "Fábio Aprovacao", "status": "concluido", "valor": 144.66, "descricao": "Registro sintético de aprovacao #6 (fábrica)", "origem": "synthetic", "projeto_id": "prj-fac128fbc5"}, {"id": 7, "codigo": "APR-1949", "nome": "Gisele Aprovacao", "status": "pendente", "valor": 309.49, "descricao": "Registro sintético de aprovacao #7 (fábrica)", "origem": "synthetic", "projeto_id": "prj-fac128fbc5"}, {"id": 8, "codigo": "APR-5781", "nome": "Hugo Aprovacao", "status": "pendente", "valor": 57.81, "descricao": "Registro sintético de aprovacao #8 (fábrica)", "origem": "synthetic", "projeto_id": "prj-fac128fbc5"}], "anexo": [{"id": 1, "codigo": "ANE-3079", "nome": "Ana Anexo", "status": "cancelado", "valor": 490.79, "descricao": "Registro sintético de anexo #1 (fábrica)", "origem": "synthetic", "projeto_id": "prj-fac128fbc5"}, {"id": 2, "codigo": "ANE-8648", "nome": "Bruno Anexo", "status": "ativo", "valor": 56.48, "descricao": "Registro sintético de anexo #2 (fábrica)", "origem": "synthetic", "projeto_id": "prj-fac128fbc5"}, {"id": 3, "codigo": "ANE-5638", "nome": "Carla Anexo", "status": "concluido", "valor": 366.38, "descricao": "Registro sintético de anexo #3 (fábrica)", "origem": "synthetic", "projeto_id": "prj-fac128fbc5"}, {"id": 4, "codigo": "ANE-8038", "nome": "Diego Anexo", "status": "concluido", "valor": 440.38, "descricao": "Registro sintético de anexo #4 (fábrica)", "origem": "synthetic", "projeto_id": "prj-fac128fbc5"}, {"id": 5, "codigo": "ANE-8185", "nome": "Elena Anexo", "status": "pendente", "valor": 241.85, "descricao": "Registro sintético de anexo #5 (fábrica)", "origem": "synthetic", "projeto_id": "prj-fac128fbc5"}, {"id": 6, "codigo": "ANE-7690", "nome": "Fábio Anexo", "status": "concluido", "valor": 266.9, "descricao": "Registro sintético de anexo #6 (fábrica)", "origem": "synthetic", "projeto_id": "prj-fac128fbc5"}, {"id": 7, "codigo": "ANE-8538", "nome": "Gisele Anexo", "status": "concluido", "valor": 405.38, "descricao": "Registro sintético de anexo #7 (fábrica)", "origem": "synthetic", "projeto_id": "prj-fac128fbc5"}, {"id": 8, "codigo": "ANE-8258", "nome": "Hugo Anexo", "status": "concluido", "valor": 102.58, "descricao": "Registro sintético de anexo #8 (fábrica)", "origem": "synthetic", "projeto_id": "prj-fac128fbc5"}]}''')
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
