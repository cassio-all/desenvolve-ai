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

_SEED_EMBEDDED = json.loads(r'''{"colaborador": [{"id": 1, "codigo": "COL-5422", "nome": "Ana Colaborador", "status": "concluido", "valor": 424.22, "descricao": "Registro sintético de colaborador #1 (fábrica)", "origem": "synthetic", "projeto_id": "prj-8a7256637e", "email": "ana.colaborador1@exemplo.local", "papel": "gestor"}, {"id": 2, "codigo": "COL-5595", "nome": "Bruno Colaborador", "status": "cancelado", "valor": 55.95, "descricao": "Registro sintético de colaborador #2 (fábrica)", "origem": "synthetic", "projeto_id": "prj-8a7256637e", "email": "bruno.colaborador2@exemplo.local", "papel": "usuario"}, {"id": 3, "codigo": "COL-7077", "nome": "Carla Colaborador", "status": "pendente", "valor": 100.77, "descricao": "Registro sintético de colaborador #3 (fábrica)", "origem": "synthetic", "projeto_id": "prj-8a7256637e", "email": "carla.colaborador3@exemplo.local", "papel": "operador"}, {"id": 4, "codigo": "COL-6515", "nome": "Diego Colaborador", "status": "cancelado", "valor": 75.15, "descricao": "Registro sintético de colaborador #4 (fábrica)", "origem": "synthetic", "projeto_id": "prj-8a7256637e", "email": "diego.colaborador4@exemplo.local", "papel": "usuario"}, {"id": 5, "codigo": "COL-2129", "nome": "Elena Colaborador", "status": "pendente", "valor": 231.29, "descricao": "Registro sintético de colaborador #5 (fábrica)", "origem": "synthetic", "projeto_id": "prj-8a7256637e", "email": "elena.colaborador5@exemplo.local", "papel": "operador"}, {"id": 6, "codigo": "COL-7176", "nome": "Fábio Colaborador", "status": "ativo", "valor": 371.76, "descricao": "Registro sintético de colaborador #6 (fábrica)", "origem": "synthetic", "projeto_id": "prj-8a7256637e", "email": "fábio.colaborador6@exemplo.local", "papel": "admin"}, {"id": 7, "codigo": "COL-4591", "nome": "Gisele Colaborador", "status": "cancelado", "valor": 315.91, "descricao": "Registro sintético de colaborador #7 (fábrica)", "origem": "synthetic", "projeto_id": "prj-8a7256637e", "email": "gisele.colaborador7@exemplo.local", "papel": "usuario"}, {"id": 8, "codigo": "COL-4358", "nome": "Hugo Colaborador", "status": "concluido", "valor": 253.58, "descricao": "Registro sintético de colaborador #8 (fábrica)", "origem": "synthetic", "projeto_id": "prj-8a7256637e", "email": "hugo.colaborador8@exemplo.local", "papel": "gestor"}], "solicitacao": [{"id": 1, "codigo": "SOL-6758", "nome": "Ana Solicitacao", "status": "concluido", "valor": 327.58, "descricao": "Registro sintético de solicitacao #1 (fábrica)", "origem": "synthetic", "projeto_id": "prj-8a7256637e", "referencia": "REF-31758", "prioridade": "media"}, {"id": 2, "codigo": "SOL-1451", "nome": "Bruno Solicitacao", "status": "cancelado", "valor": 34.51, "descricao": "Registro sintético de solicitacao #2 (fábrica)", "origem": "synthetic", "projeto_id": "prj-8a7256637e", "referencia": "REF-02451", "prioridade": "media"}, {"id": 3, "codigo": "SOL-9990", "nome": "Carla Solicitacao", "status": "concluido", "valor": 189.9, "descricao": "Registro sintético de solicitacao #3 (fábrica)", "origem": "synthetic", "projeto_id": "prj-8a7256637e", "referencia": "REF-17990", "prioridade": "alta"}, {"id": 4, "codigo": "SOL-5204", "nome": "Diego Solicitacao", "status": "ativo", "valor": 52.04, "descricao": "Registro sintético de solicitacao #4 (fábrica)", "origem": "synthetic", "projeto_id": "prj-8a7256637e", "referencia": "REF-04204", "prioridade": "media"}, {"id": 5, "codigo": "SOL-8090", "nome": "Elena Solicitacao", "status": "concluido", "valor": 260.9, "descricao": "Registro sintético de solicitacao #5 (fábrica)", "origem": "synthetic", "projeto_id": "prj-8a7256637e", "referencia": "REF-25090", "prioridade": "media"}, {"id": 6, "codigo": "SOL-7420", "nome": "Fábio Solicitacao", "status": "ativo", "valor": 124.2, "descricao": "Registro sintético de solicitacao #6 (fábrica)", "origem": "synthetic", "projeto_id": "prj-8a7256637e", "referencia": "REF-11420", "prioridade": "baixa"}, {"id": 7, "codigo": "SOL-7918", "nome": "Gisele Solicitacao", "status": "concluido", "valor": 379.18, "descricao": "Registro sintético de solicitacao #7 (fábrica)", "origem": "synthetic", "projeto_id": "prj-8a7256637e", "referencia": "REF-36918", "prioridade": "baixa"}, {"id": 8, "codigo": "SOL-8604", "nome": "Hugo Solicitacao", "status": "ativo", "valor": 26.04, "descricao": "Registro sintético de solicitacao #8 (fábrica)", "origem": "synthetic", "projeto_id": "prj-8a7256637e", "referencia": "REF-51604", "prioridade": "alta"}], "aprovacao": [{"id": 1, "codigo": "APR-6586", "nome": "Ana Aprovacao", "status": "concluido", "valor": 375.86, "descricao": "Registro sintético de aprovacao #1 (fábrica)", "origem": "synthetic", "projeto_id": "prj-8a7256637e"}, {"id": 2, "codigo": "APR-5234", "nome": "Bruno Aprovacao", "status": "concluido", "valor": 102.34, "descricao": "Registro sintético de aprovacao #2 (fábrica)", "origem": "synthetic", "projeto_id": "prj-8a7256637e"}, {"id": 3, "codigo": "APR-6817", "nome": "Carla Aprovacao", "status": "pendente", "valor": 468.17, "descricao": "Registro sintético de aprovacao #3 (fábrica)", "origem": "synthetic", "projeto_id": "prj-8a7256637e"}, {"id": 4, "codigo": "APR-3471", "nome": "Diego Aprovacao", "status": "cancelado", "valor": 224.71, "descricao": "Registro sintético de aprovacao #4 (fábrica)", "origem": "synthetic", "projeto_id": "prj-8a7256637e"}, {"id": 5, "codigo": "APR-2953", "nome": "Elena Aprovacao", "status": "pendente", "valor": 419.53, "descricao": "Registro sintético de aprovacao #5 (fábrica)", "origem": "synthetic", "projeto_id": "prj-8a7256637e"}, {"id": 6, "codigo": "APR-7606", "nome": "Fábio Aprovacao", "status": "concluido", "valor": 116.06, "descricao": "Registro sintético de aprovacao #6 (fábrica)", "origem": "synthetic", "projeto_id": "prj-8a7256637e"}, {"id": 7, "codigo": "APR-4307", "nome": "Gisele Aprovacao", "status": "cancelado", "valor": 43.07, "descricao": "Registro sintético de aprovacao #7 (fábrica)", "origem": "synthetic", "projeto_id": "prj-8a7256637e"}, {"id": 8, "codigo": "APR-3012", "nome": "Hugo Aprovacao", "status": "ativo", "valor": 220.12, "descricao": "Registro sintético de aprovacao #8 (fábrica)", "origem": "synthetic", "projeto_id": "prj-8a7256637e"}], "anexo": [{"id": 1, "codigo": "ANE-6544", "nome": "Ana Anexo", "status": "ativo", "valor": 455.44, "descricao": "Registro sintético de anexo #1 (fábrica)", "origem": "synthetic", "projeto_id": "prj-8a7256637e"}, {"id": 2, "codigo": "ANE-7103", "nome": "Bruno Anexo", "status": "cancelado", "valor": 301.03, "descricao": "Registro sintético de anexo #2 (fábrica)", "origem": "synthetic", "projeto_id": "prj-8a7256637e"}, {"id": 3, "codigo": "ANE-6235", "nome": "Carla Anexo", "status": "cancelado", "valor": 32.35, "descricao": "Registro sintético de anexo #3 (fábrica)", "origem": "synthetic", "projeto_id": "prj-8a7256637e"}, {"id": 4, "codigo": "ANE-9998", "nome": "Diego Anexo", "status": "concluido", "valor": 209.98, "descricao": "Registro sintético de anexo #4 (fábrica)", "origem": "synthetic", "projeto_id": "prj-8a7256637e"}, {"id": 5, "codigo": "ANE-9858", "nome": "Elena Anexo", "status": "concluido", "valor": 308.58, "descricao": "Registro sintético de anexo #5 (fábrica)", "origem": "synthetic", "projeto_id": "prj-8a7256637e"}, {"id": 6, "codigo": "ANE-9327", "nome": "Fábio Anexo", "status": "cancelado", "valor": 23.27, "descricao": "Registro sintético de anexo #6 (fábrica)", "origem": "synthetic", "projeto_id": "prj-8a7256637e"}, {"id": 7, "codigo": "ANE-3134", "nome": "Gisele Anexo", "status": "concluido", "valor": 311.34, "descricao": "Registro sintético de anexo #7 (fábrica)", "origem": "synthetic", "projeto_id": "prj-8a7256637e"}, {"id": 8, "codigo": "ANE-6859", "nome": "Hugo Anexo", "status": "cancelado", "valor": 238.59, "descricao": "Registro sintético de anexo #8 (fábrica)", "origem": "synthetic", "projeto_id": "prj-8a7256637e"}]}''')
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
