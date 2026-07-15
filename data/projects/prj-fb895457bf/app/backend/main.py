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

_SEED_EMBEDDED = json.loads(r'''{"colaborador": [{"id": 1, "codigo": "COL-3415", "nome": "Ana Colaborador", "status": "cancelado", "valor": 314.15, "descricao": "Registro sintético de colaborador #1 (fábrica)", "origem": "synthetic", "projeto_id": "prj-fb895457bf", "email": "ana.colaborador1@exemplo.local", "papel": "usuario"}, {"id": 2, "codigo": "COL-2875", "nome": "Bruno Colaborador", "status": "cancelado", "valor": 258.75, "descricao": "Registro sintético de colaborador #2 (fábrica)", "origem": "synthetic", "projeto_id": "prj-fb895457bf", "email": "bruno.colaborador2@exemplo.local", "papel": "usuario"}, {"id": 3, "codigo": "COL-1148", "nome": "Carla Colaborador", "status": "ativo", "valor": 151.48, "descricao": "Registro sintético de colaborador #3 (fábrica)", "origem": "synthetic", "projeto_id": "prj-fb895457bf", "email": "carla.colaborador3@exemplo.local", "papel": "admin"}, {"id": 4, "codigo": "COL-8359", "nome": "Diego Colaborador", "status": "cancelado", "valor": 343.59, "descricao": "Registro sintético de colaborador #4 (fábrica)", "origem": "synthetic", "projeto_id": "prj-fb895457bf", "email": "diego.colaborador4@exemplo.local", "papel": "usuario"}, {"id": 5, "codigo": "COL-9883", "nome": "Elena Colaborador", "status": "cancelado", "valor": 498.83, "descricao": "Registro sintético de colaborador #5 (fábrica)", "origem": "synthetic", "projeto_id": "prj-fb895457bf", "email": "elena.colaborador5@exemplo.local", "papel": "usuario"}, {"id": 6, "codigo": "COL-5880", "nome": "Fábio Colaborador", "status": "ativo", "valor": 68.8, "descricao": "Registro sintético de colaborador #6 (fábrica)", "origem": "synthetic", "projeto_id": "prj-fb895457bf", "email": "fábio.colaborador6@exemplo.local", "papel": "admin"}, {"id": 7, "codigo": "COL-6833", "nome": "Gisele Colaborador", "status": "pendente", "valor": 208.33, "descricao": "Registro sintético de colaborador #7 (fábrica)", "origem": "synthetic", "projeto_id": "prj-fb895457bf", "email": "gisele.colaborador7@exemplo.local", "papel": "operador"}, {"id": 8, "codigo": "COL-7474", "nome": "Hugo Colaborador", "status": "concluido", "valor": 454.74, "descricao": "Registro sintético de colaborador #8 (fábrica)", "origem": "synthetic", "projeto_id": "prj-fb895457bf", "email": "hugo.colaborador8@exemplo.local", "papel": "gestor"}], "solicitacao": [{"id": 1, "codigo": "SOL-4161", "nome": "Ana Solicitacao", "status": "pendente", "valor": 171.61, "descricao": "Registro sintético de solicitacao #1 (fábrica)", "origem": "synthetic", "projeto_id": "prj-fb895457bf", "referencia": "REF-66161", "prioridade": "alta"}, {"id": 2, "codigo": "SOL-9437", "nome": "Bruno Solicitacao", "status": "pendente", "valor": 124.37, "descricao": "Registro sintético de solicitacao #2 (fábrica)", "origem": "synthetic", "projeto_id": "prj-fb895457bf", "referencia": "REF-61437", "prioridade": "media"}, {"id": 3, "codigo": "SOL-5481", "nome": "Carla Solicitacao", "status": "pendente", "valor": 484.81, "descricao": "Registro sintético de solicitacao #3 (fábrica)", "origem": "synthetic", "projeto_id": "prj-fb895457bf", "referencia": "REF-47481", "prioridade": "alta"}, {"id": 4, "codigo": "SOL-5006", "nome": "Diego Solicitacao", "status": "concluido", "valor": 80.06, "descricao": "Registro sintético de solicitacao #4 (fábrica)", "origem": "synthetic", "projeto_id": "prj-fb895457bf", "referencia": "REF-07006", "prioridade": "media"}, {"id": 5, "codigo": "SOL-4804", "nome": "Elena Solicitacao", "status": "ativo", "valor": 88.04, "descricao": "Registro sintético de solicitacao #5 (fábrica)", "origem": "synthetic", "projeto_id": "prj-fb895457bf", "referencia": "REF-57804", "prioridade": "baixa"}, {"id": 6, "codigo": "SOL-5283", "nome": "Fábio Solicitacao", "status": "cancelado", "valor": 292.83, "descricao": "Registro sintético de solicitacao #6 (fábrica)", "origem": "synthetic", "projeto_id": "prj-fb895457bf", "referencia": "REF-28283", "prioridade": "alta"}, {"id": 7, "codigo": "SOL-8974", "nome": "Gisele Solicitacao", "status": "concluido", "valor": 309.74, "descricao": "Registro sintético de solicitacao #7 (fábrica)", "origem": "synthetic", "projeto_id": "prj-fb895457bf", "referencia": "REF-29974", "prioridade": "baixa"}, {"id": 8, "codigo": "SOL-8291", "nome": "Hugo Solicitacao", "status": "cancelado", "valor": 342.91, "descricao": "Registro sintético de solicitacao #8 (fábrica)", "origem": "synthetic", "projeto_id": "prj-fb895457bf", "referencia": "REF-83291", "prioridade": "media"}], "aprovacao": [{"id": 1, "codigo": "APR-3950", "nome": "Ana Aprovacao", "status": "concluido", "valor": 499.5, "descricao": "Registro sintético de aprovacao #1 (fábrica)", "origem": "synthetic", "projeto_id": "prj-fb895457bf"}, {"id": 2, "codigo": "APR-1854", "nome": "Bruno Aprovacao", "status": "concluido", "valor": 38.54, "descricao": "Registro sintético de aprovacao #2 (fábrica)", "origem": "synthetic", "projeto_id": "prj-fb895457bf"}, {"id": 3, "codigo": "APR-9159", "nome": "Carla Aprovacao", "status": "cancelado", "valor": 161.59, "descricao": "Registro sintético de aprovacao #3 (fábrica)", "origem": "synthetic", "projeto_id": "prj-fb895457bf"}, {"id": 4, "codigo": "APR-8345", "nome": "Diego Aprovacao", "status": "pendente", "valor": 383.45, "descricao": "Registro sintético de aprovacao #4 (fábrica)", "origem": "synthetic", "projeto_id": "prj-fb895457bf"}, {"id": 5, "codigo": "APR-8637", "nome": "Elena Aprovacao", "status": "pendente", "valor": 36.37, "descricao": "Registro sintético de aprovacao #5 (fábrica)", "origem": "synthetic", "projeto_id": "prj-fb895457bf"}, {"id": 6, "codigo": "APR-4254", "nome": "Fábio Aprovacao", "status": "concluido", "valor": 472.54, "descricao": "Registro sintético de aprovacao #6 (fábrica)", "origem": "synthetic", "projeto_id": "prj-fb895457bf"}, {"id": 7, "codigo": "APR-3148", "nome": "Gisele Aprovacao", "status": "ativo", "valor": 181.48, "descricao": "Registro sintético de aprovacao #7 (fábrica)", "origem": "synthetic", "projeto_id": "prj-fb895457bf"}, {"id": 8, "codigo": "APR-4487", "nome": "Hugo Aprovacao", "status": "cancelado", "valor": 164.87, "descricao": "Registro sintético de aprovacao #8 (fábrica)", "origem": "synthetic", "projeto_id": "prj-fb895457bf"}], "anexo": [{"id": 1, "codigo": "ANE-7359", "nome": "Ana Anexo", "status": "cancelado", "valor": 213.59, "descricao": "Registro sintético de anexo #1 (fábrica)", "origem": "synthetic", "projeto_id": "prj-fb895457bf"}, {"id": 2, "codigo": "ANE-6584", "nome": "Bruno Anexo", "status": "ativo", "valor": 265.84, "descricao": "Registro sintético de anexo #2 (fábrica)", "origem": "synthetic", "projeto_id": "prj-fb895457bf"}, {"id": 3, "codigo": "ANE-2953", "nome": "Carla Anexo", "status": "pendente", "valor": 29.53, "descricao": "Registro sintético de anexo #3 (fábrica)", "origem": "synthetic", "projeto_id": "prj-fb895457bf"}, {"id": 4, "codigo": "ANE-4146", "nome": "Diego Anexo", "status": "concluido", "valor": 371.46, "descricao": "Registro sintético de anexo #4 (fábrica)", "origem": "synthetic", "projeto_id": "prj-fb895457bf"}, {"id": 5, "codigo": "ANE-6152", "nome": "Elena Anexo", "status": "ativo", "valor": 481.52, "descricao": "Registro sintético de anexo #5 (fábrica)", "origem": "synthetic", "projeto_id": "prj-fb895457bf"}, {"id": 6, "codigo": "ANE-9388", "nome": "Fábio Anexo", "status": "ativo", "valor": 293.88, "descricao": "Registro sintético de anexo #6 (fábrica)", "origem": "synthetic", "projeto_id": "prj-fb895457bf"}, {"id": 7, "codigo": "ANE-9661", "nome": "Gisele Anexo", "status": "pendente", "valor": 386.61, "descricao": "Registro sintético de anexo #7 (fábrica)", "origem": "synthetic", "projeto_id": "prj-fb895457bf"}, {"id": 8, "codigo": "ANE-7083", "nome": "Hugo Anexo", "status": "cancelado", "valor": 470.83, "descricao": "Registro sintético de anexo #8 (fábrica)", "origem": "synthetic", "projeto_id": "prj-fb895457bf"}]}''')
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
