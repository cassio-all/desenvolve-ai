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

_SEED_EMBEDDED = json.loads(r'''{"colaborador": [{"id": 1, "codigo": "COL-5523", "nome": "Ana Colaborador", "status": "cancelado", "valor": 365.23, "descricao": "Registro sintético de colaborador #1 (fábrica)", "origem": "synthetic", "projeto_id": "prj-bfad485ead", "email": "ana.colaborador1@exemplo.local", "papel": "usuario"}, {"id": 2, "codigo": "COL-1207", "nome": "Bruno Colaborador", "status": "cancelado", "valor": 282.07, "descricao": "Registro sintético de colaborador #2 (fábrica)", "origem": "synthetic", "projeto_id": "prj-bfad485ead", "email": "bruno.colaborador2@exemplo.local", "papel": "usuario"}, {"id": 3, "codigo": "COL-8539", "nome": "Carla Colaborador", "status": "cancelado", "valor": 445.39, "descricao": "Registro sintético de colaborador #3 (fábrica)", "origem": "synthetic", "projeto_id": "prj-bfad485ead", "email": "carla.colaborador3@exemplo.local", "papel": "usuario"}, {"id": 4, "codigo": "COL-5673", "nome": "Diego Colaborador", "status": "pendente", "valor": 386.73, "descricao": "Registro sintético de colaborador #4 (fábrica)", "origem": "synthetic", "projeto_id": "prj-bfad485ead", "email": "diego.colaborador4@exemplo.local", "papel": "operador"}, {"id": 5, "codigo": "COL-4109", "nome": "Elena Colaborador", "status": "pendente", "valor": 131.09, "descricao": "Registro sintético de colaborador #5 (fábrica)", "origem": "synthetic", "projeto_id": "prj-bfad485ead", "email": "elena.colaborador5@exemplo.local", "papel": "operador"}, {"id": 6, "codigo": "COL-1506", "nome": "Fábio Colaborador", "status": "concluido", "valor": 505.06, "descricao": "Registro sintético de colaborador #6 (fábrica)", "origem": "synthetic", "projeto_id": "prj-bfad485ead", "email": "fábio.colaborador6@exemplo.local", "papel": "gestor"}, {"id": 7, "codigo": "COL-2183", "nome": "Gisele Colaborador", "status": "cancelado", "valor": 81.83, "descricao": "Registro sintético de colaborador #7 (fábrica)", "origem": "synthetic", "projeto_id": "prj-bfad485ead", "email": "gisele.colaborador7@exemplo.local", "papel": "usuario"}, {"id": 8, "codigo": "COL-5912", "nome": "Hugo Colaborador", "status": "ativo", "valor": 319.12, "descricao": "Registro sintético de colaborador #8 (fábrica)", "origem": "synthetic", "projeto_id": "prj-bfad485ead", "email": "hugo.colaborador8@exemplo.local", "papel": "admin"}], "solicitacao": [{"id": 1, "codigo": "SOL-5889", "nome": "Ana Solicitacao", "status": "pendente", "valor": 218.89, "descricao": "Registro sintético de solicitacao #1 (fábrica)", "origem": "synthetic", "projeto_id": "prj-bfad485ead", "referencia": "REF-70889", "prioridade": "alta"}, {"id": 2, "codigo": "SOL-3283", "nome": "Bruno Solicitacao", "status": "cancelado", "valor": 342.83, "descricao": "Registro sintético de solicitacao #2 (fábrica)", "origem": "synthetic", "projeto_id": "prj-bfad485ead", "referencia": "REF-83283", "prioridade": "baixa"}, {"id": 3, "codigo": "SOL-7292", "nome": "Carla Solicitacao", "status": "ativo", "valor": 202.92, "descricao": "Registro sintético de solicitacao #3 (fábrica)", "origem": "synthetic", "projeto_id": "prj-bfad485ead", "referencia": "REF-69292", "prioridade": "media"}, {"id": 4, "codigo": "SOL-1884", "nome": "Diego Solicitacao", "status": "ativo", "valor": 458.84, "descricao": "Registro sintético de solicitacao #4 (fábrica)", "origem": "synthetic", "projeto_id": "prj-bfad485ead", "referencia": "REF-44884", "prioridade": "alta"}, {"id": 5, "codigo": "SOL-6475", "nome": "Elena Solicitacao", "status": "cancelado", "valor": 394.75, "descricao": "Registro sintético de solicitacao #5 (fábrica)", "origem": "synthetic", "projeto_id": "prj-bfad485ead", "referencia": "REF-38475", "prioridade": "baixa"}, {"id": 6, "codigo": "SOL-6342", "nome": "Fábio Solicitacao", "status": "concluido", "valor": 303.42, "descricao": "Registro sintético de solicitacao #6 (fábrica)", "origem": "synthetic", "projeto_id": "prj-bfad485ead", "referencia": "REF-79342", "prioridade": "alta"}, {"id": 7, "codigo": "SOL-9879", "nome": "Gisele Solicitacao", "status": "cancelado", "valor": 468.79, "descricao": "Registro sintético de solicitacao #7 (fábrica)", "origem": "synthetic", "projeto_id": "prj-bfad485ead", "referencia": "REF-95879", "prioridade": "alta"}, {"id": 8, "codigo": "SOL-4768", "nome": "Hugo Solicitacao", "status": "ativo", "valor": 247.68, "descricao": "Registro sintético de solicitacao #8 (fábrica)", "origem": "synthetic", "projeto_id": "prj-bfad485ead", "referencia": "REF-23768", "prioridade": "baixa"}], "aprovacao": [{"id": 1, "codigo": "APR-8401", "nome": "Ana Aprovacao", "status": "pendente", "valor": 14.01, "descricao": "Registro sintético de aprovacao #1 (fábrica)", "origem": "synthetic", "projeto_id": "prj-bfad485ead"}, {"id": 2, "codigo": "APR-7633", "nome": "Bruno Aprovacao", "status": "pendente", "valor": 376.33, "descricao": "Registro sintético de aprovacao #2 (fábrica)", "origem": "synthetic", "projeto_id": "prj-bfad485ead"}, {"id": 3, "codigo": "APR-3745", "nome": "Carla Aprovacao", "status": "pendente", "valor": 187.45, "descricao": "Registro sintético de aprovacao #3 (fábrica)", "origem": "synthetic", "projeto_id": "prj-bfad485ead"}, {"id": 4, "codigo": "APR-9935", "nome": "Diego Aprovacao", "status": "cancelado", "valor": 259.35, "descricao": "Registro sintético de aprovacao #4 (fábrica)", "origem": "synthetic", "projeto_id": "prj-bfad485ead"}, {"id": 5, "codigo": "APR-7920", "nome": "Elena Aprovacao", "status": "ativo", "valor": 379.2, "descricao": "Registro sintético de aprovacao #5 (fábrica)", "origem": "synthetic", "projeto_id": "prj-bfad485ead"}, {"id": 6, "codigo": "APR-4773", "nome": "Fábio Aprovacao", "status": "pendente", "valor": 187.73, "descricao": "Registro sintético de aprovacao #6 (fábrica)", "origem": "synthetic", "projeto_id": "prj-bfad485ead"}, {"id": 7, "codigo": "APR-8364", "nome": "Gisele Aprovacao", "status": "ativo", "valor": 293.64, "descricao": "Registro sintético de aprovacao #7 (fábrica)", "origem": "synthetic", "projeto_id": "prj-bfad485ead"}, {"id": 8, "codigo": "APR-8235", "nome": "Hugo Aprovacao", "status": "cancelado", "valor": 312.35, "descricao": "Registro sintético de aprovacao #8 (fábrica)", "origem": "synthetic", "projeto_id": "prj-bfad485ead"}], "anexo": [{"id": 1, "codigo": "ANE-3628", "nome": "Ana Anexo", "status": "ativo", "valor": 486.28, "descricao": "Registro sintético de anexo #1 (fábrica)", "origem": "synthetic", "projeto_id": "prj-bfad485ead"}, {"id": 2, "codigo": "ANE-8422", "nome": "Bruno Anexo", "status": "concluido", "valor": 194.22, "descricao": "Registro sintético de anexo #2 (fábrica)", "origem": "synthetic", "projeto_id": "prj-bfad485ead"}, {"id": 3, "codigo": "ANE-5347", "nome": "Carla Anexo", "status": "cancelado", "valor": 33.47, "descricao": "Registro sintético de anexo #3 (fábrica)", "origem": "synthetic", "projeto_id": "prj-bfad485ead"}, {"id": 4, "codigo": "ANE-6498", "nome": "Diego Anexo", "status": "concluido", "valor": 114.98, "descricao": "Registro sintético de anexo #4 (fábrica)", "origem": "synthetic", "projeto_id": "prj-bfad485ead"}, {"id": 5, "codigo": "ANE-3015", "nome": "Elena Anexo", "status": "cancelado", "valor": 360.15, "descricao": "Registro sintético de anexo #5 (fábrica)", "origem": "synthetic", "projeto_id": "prj-bfad485ead"}, {"id": 6, "codigo": "ANE-3946", "nome": "Fábio Anexo", "status": "concluido", "valor": 69.46, "descricao": "Registro sintético de anexo #6 (fábrica)", "origem": "synthetic", "projeto_id": "prj-bfad485ead"}, {"id": 7, "codigo": "ANE-8274", "nome": "Gisele Anexo", "status": "concluido", "valor": 242.74, "descricao": "Registro sintético de anexo #7 (fábrica)", "origem": "synthetic", "projeto_id": "prj-bfad485ead"}, {"id": 8, "codigo": "ANE-3474", "nome": "Hugo Anexo", "status": "concluido", "valor": 304.74, "descricao": "Registro sintético de anexo #8 (fábrica)", "origem": "synthetic", "projeto_id": "prj-bfad485ead"}]}''')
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
