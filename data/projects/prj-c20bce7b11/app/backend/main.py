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

_SEED_EMBEDDED = json.loads(r'''{"colaborador": [{"id": 1, "codigo": "COL-9156", "nome": "Ana Colaborador", "status": "ativo", "valor": 261.56, "descricao": "Registro sintético de colaborador #1 (fábrica)", "origem": "synthetic", "projeto_id": "prj-c20bce7b11", "email": "ana.colaborador1@exemplo.local", "papel": "admin"}, {"id": 2, "codigo": "COL-5255", "nome": "Bruno Colaborador", "status": "cancelado", "valor": 162.55, "descricao": "Registro sintético de colaborador #2 (fábrica)", "origem": "synthetic", "projeto_id": "prj-c20bce7b11", "email": "bruno.colaborador2@exemplo.local", "papel": "usuario"}, {"id": 3, "codigo": "COL-6933", "nome": "Carla Colaborador", "status": "pendente", "valor": 419.33, "descricao": "Registro sintético de colaborador #3 (fábrica)", "origem": "synthetic", "projeto_id": "prj-c20bce7b11", "email": "carla.colaborador3@exemplo.local", "papel": "operador"}, {"id": 4, "codigo": "COL-9061", "nome": "Diego Colaborador", "status": "pendente", "valor": 170.61, "descricao": "Registro sintético de colaborador #4 (fábrica)", "origem": "synthetic", "projeto_id": "prj-c20bce7b11", "email": "diego.colaborador4@exemplo.local", "papel": "operador"}, {"id": 5, "codigo": "COL-4018", "nome": "Elena Colaborador", "status": "concluido", "valor": 350.18, "descricao": "Registro sintético de colaborador #5 (fábrica)", "origem": "synthetic", "projeto_id": "prj-c20bce7b11", "email": "elena.colaborador5@exemplo.local", "papel": "gestor"}, {"id": 6, "codigo": "COL-6211", "nome": "Fábio Colaborador", "status": "cancelado", "valor": 172.11, "descricao": "Registro sintético de colaborador #6 (fábrica)", "origem": "synthetic", "projeto_id": "prj-c20bce7b11", "email": "fábio.colaborador6@exemplo.local", "papel": "usuario"}, {"id": 7, "codigo": "COL-1453", "nome": "Gisele Colaborador", "status": "pendente", "valor": 414.53, "descricao": "Registro sintético de colaborador #7 (fábrica)", "origem": "synthetic", "projeto_id": "prj-c20bce7b11", "email": "gisele.colaborador7@exemplo.local", "papel": "operador"}, {"id": 8, "codigo": "COL-9181", "nome": "Hugo Colaborador", "status": "pendente", "valor": 161.81, "descricao": "Registro sintético de colaborador #8 (fábrica)", "origem": "synthetic", "projeto_id": "prj-c20bce7b11", "email": "hugo.colaborador8@exemplo.local", "papel": "operador"}], "solicitacao": [{"id": 1, "codigo": "SOL-5594", "nome": "Ana Solicitacao", "status": "concluido", "valor": 255.94, "descricao": "Registro sintético de solicitacao #1 (fábrica)", "origem": "synthetic", "projeto_id": "prj-c20bce7b11", "referencia": "REF-74594", "prioridade": "media"}, {"id": 2, "codigo": "SOL-8684", "nome": "Bruno Solicitacao", "status": "ativo", "valor": 466.84, "descricao": "Registro sintético de solicitacao #2 (fábrica)", "origem": "synthetic", "projeto_id": "prj-c20bce7b11", "referencia": "REF-45684", "prioridade": "media"}, {"id": 3, "codigo": "SOL-8405", "nome": "Carla Solicitacao", "status": "pendente", "valor": 444.05, "descricao": "Registro sintético de solicitacao #3 (fábrica)", "origem": "synthetic", "projeto_id": "prj-c20bce7b11", "referencia": "REF-43405", "prioridade": "media"}, {"id": 4, "codigo": "SOL-7250", "nome": "Diego Solicitacao", "status": "concluido", "valor": 372.5, "descricao": "Registro sintético de solicitacao #4 (fábrica)", "origem": "synthetic", "projeto_id": "prj-c20bce7b11", "referencia": "REF-86250", "prioridade": "media"}, {"id": 5, "codigo": "SOL-3152", "nome": "Elena Solicitacao", "status": "ativo", "valor": 501.52, "descricao": "Registro sintético de solicitacao #5 (fábrica)", "origem": "synthetic", "projeto_id": "prj-c20bce7b11", "referencia": "REF-49152", "prioridade": "media"}, {"id": 6, "codigo": "SOL-2969", "nome": "Fábio Solicitacao", "status": "pendente", "valor": 19.69, "descricao": "Registro sintético de solicitacao #6 (fábrica)", "origem": "synthetic", "projeto_id": "prj-c20bce7b11", "referencia": "REF-50969", "prioridade": "media"}, {"id": 7, "codigo": "SOL-4375", "nome": "Gisele Solicitacao", "status": "cancelado", "valor": 243.75, "descricao": "Registro sintético de solicitacao #7 (fábrica)", "origem": "synthetic", "projeto_id": "prj-c20bce7b11", "referencia": "REF-23375", "prioridade": "baixa"}, {"id": 8, "codigo": "SOL-6417", "nome": "Hugo Solicitacao", "status": "pendente", "valor": 414.17, "descricao": "Registro sintético de solicitacao #8 (fábrica)", "origem": "synthetic", "projeto_id": "prj-c20bce7b11", "referencia": "REF-40417", "prioridade": "alta"}], "aprovacao": [{"id": 1, "codigo": "APR-4759", "nome": "Ana Aprovacao", "status": "cancelado", "valor": 387.59, "descricao": "Registro sintético de aprovacao #1 (fábrica)", "origem": "synthetic", "projeto_id": "prj-c20bce7b11"}, {"id": 2, "codigo": "APR-5343", "nome": "Bruno Aprovacao", "status": "cancelado", "valor": 393.43, "descricao": "Registro sintético de aprovacao #2 (fábrica)", "origem": "synthetic", "projeto_id": "prj-c20bce7b11"}, {"id": 3, "codigo": "APR-4013", "nome": "Carla Aprovacao", "status": "pendente", "valor": 90.13, "descricao": "Registro sintético de aprovacao #3 (fábrica)", "origem": "synthetic", "projeto_id": "prj-c20bce7b11"}, {"id": 4, "codigo": "APR-4859", "nome": "Diego Aprovacao", "status": "cancelado", "valor": 508.59, "descricao": "Registro sintético de aprovacao #4 (fábrica)", "origem": "synthetic", "projeto_id": "prj-c20bce7b11"}, {"id": 5, "codigo": "APR-3609", "nome": "Elena Aprovacao", "status": "pendente", "valor": 146.09, "descricao": "Registro sintético de aprovacao #5 (fábrica)", "origem": "synthetic", "projeto_id": "prj-c20bce7b11"}, {"id": 6, "codigo": "APR-6362", "nome": "Fábio Aprovacao", "status": "concluido", "valor": 173.62, "descricao": "Registro sintético de aprovacao #6 (fábrica)", "origem": "synthetic", "projeto_id": "prj-c20bce7b11"}, {"id": 7, "codigo": "APR-1755", "nome": "Gisele Aprovacao", "status": "cancelado", "valor": 87.55, "descricao": "Registro sintético de aprovacao #7 (fábrica)", "origem": "synthetic", "projeto_id": "prj-c20bce7b11"}, {"id": 8, "codigo": "APR-7488", "nome": "Hugo Aprovacao", "status": "ativo", "valor": 224.88, "descricao": "Registro sintético de aprovacao #8 (fábrica)", "origem": "synthetic", "projeto_id": "prj-c20bce7b11"}], "anexo": [{"id": 1, "codigo": "ANE-5984", "nome": "Ana Anexo", "status": "ativo", "valor": 329.84, "descricao": "Registro sintético de anexo #1 (fábrica)", "origem": "synthetic", "projeto_id": "prj-c20bce7b11"}, {"id": 2, "codigo": "ANE-3839", "nome": "Bruno Anexo", "status": "cancelado", "valor": 398.39, "descricao": "Registro sintético de anexo #2 (fábrica)", "origem": "synthetic", "projeto_id": "prj-c20bce7b11"}, {"id": 3, "codigo": "ANE-6864", "nome": "Carla Anexo", "status": "ativo", "valor": 158.64, "descricao": "Registro sintético de anexo #3 (fábrica)", "origem": "synthetic", "projeto_id": "prj-c20bce7b11"}, {"id": 4, "codigo": "ANE-3207", "nome": "Diego Anexo", "status": "cancelado", "valor": 352.07, "descricao": "Registro sintético de anexo #4 (fábrica)", "origem": "synthetic", "projeto_id": "prj-c20bce7b11"}, {"id": 5, "codigo": "ANE-3491", "nome": "Elena Anexo", "status": "cancelado", "valor": 134.91, "descricao": "Registro sintético de anexo #5 (fábrica)", "origem": "synthetic", "projeto_id": "prj-c20bce7b11"}, {"id": 6, "codigo": "ANE-1547", "nome": "Fábio Anexo", "status": "cancelado", "valor": 35.47, "descricao": "Registro sintético de anexo #6 (fábrica)", "origem": "synthetic", "projeto_id": "prj-c20bce7b11"}, {"id": 7, "codigo": "ANE-5586", "nome": "Gisele Anexo", "status": "concluido", "valor": 465.86, "descricao": "Registro sintético de anexo #7 (fábrica)", "origem": "synthetic", "projeto_id": "prj-c20bce7b11"}, {"id": 8, "codigo": "ANE-1045", "nome": "Hugo Anexo", "status": "pendente", "valor": 260.45, "descricao": "Registro sintético de anexo #8 (fábrica)", "origem": "synthetic", "projeto_id": "prj-c20bce7b11"}]}''')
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
