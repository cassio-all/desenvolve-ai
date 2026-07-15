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

_SEED_EMBEDDED = json.loads(r'''{"colaborador": [{"id": 1, "codigo": "COL-3482", "nome": "Ana Colaborador", "status": "concluido", "valor": 444.82, "descricao": "Registro sintético de colaborador #1 (fábrica)", "origem": "synthetic", "projeto_id": "prj-192c09c858", "email": "ana.colaborador1@exemplo.local", "papel": "gestor"}, {"id": 2, "codigo": "COL-1876", "nome": "Bruno Colaborador", "status": "ativo", "valor": 78.76, "descricao": "Registro sintético de colaborador #2 (fábrica)", "origem": "synthetic", "projeto_id": "prj-192c09c858", "email": "bruno.colaborador2@exemplo.local", "papel": "admin"}, {"id": 3, "codigo": "COL-2609", "nome": "Carla Colaborador", "status": "pendente", "valor": 76.09, "descricao": "Registro sintético de colaborador #3 (fábrica)", "origem": "synthetic", "projeto_id": "prj-192c09c858", "email": "carla.colaborador3@exemplo.local", "papel": "operador"}, {"id": 4, "codigo": "COL-3451", "nome": "Diego Colaborador", "status": "cancelado", "valor": 144.51, "descricao": "Registro sintético de colaborador #4 (fábrica)", "origem": "synthetic", "projeto_id": "prj-192c09c858", "email": "diego.colaborador4@exemplo.local", "papel": "usuario"}, {"id": 5, "codigo": "COL-2917", "nome": "Elena Colaborador", "status": "pendente", "valor": 269.17, "descricao": "Registro sintético de colaborador #5 (fábrica)", "origem": "synthetic", "projeto_id": "prj-192c09c858", "email": "elena.colaborador5@exemplo.local", "papel": "operador"}, {"id": 6, "codigo": "COL-5299", "nome": "Fábio Colaborador", "status": "cancelado", "valor": 252.99, "descricao": "Registro sintético de colaborador #6 (fábrica)", "origem": "synthetic", "projeto_id": "prj-192c09c858", "email": "fábio.colaborador6@exemplo.local", "papel": "usuario"}, {"id": 7, "codigo": "COL-5948", "nome": "Gisele Colaborador", "status": "ativo", "valor": 469.48, "descricao": "Registro sintético de colaborador #7 (fábrica)", "origem": "synthetic", "projeto_id": "prj-192c09c858", "email": "gisele.colaborador7@exemplo.local", "papel": "admin"}, {"id": 8, "codigo": "COL-4402", "nome": "Hugo Colaborador", "status": "concluido", "valor": 504.02, "descricao": "Registro sintético de colaborador #8 (fábrica)", "origem": "synthetic", "projeto_id": "prj-192c09c858", "email": "hugo.colaborador8@exemplo.local", "papel": "gestor"}], "solicitacao": [{"id": 1, "codigo": "SOL-7951", "nome": "Ana Solicitacao", "status": "cancelado", "valor": 89.51, "descricao": "Registro sintético de solicitacao #1 (fábrica)", "origem": "synthetic", "projeto_id": "prj-192c09c858", "referencia": "REF-07951", "prioridade": "baixa"}, {"id": 2, "codigo": "SOL-2982", "nome": "Bruno Solicitacao", "status": "concluido", "valor": 159.82, "descricao": "Registro sintético de solicitacao #2 (fábrica)", "origem": "synthetic", "projeto_id": "prj-192c09c858", "referencia": "REF-64982", "prioridade": "alta"}, {"id": 3, "codigo": "SOL-6409", "nome": "Carla Solicitacao", "status": "pendente", "valor": 104.09, "descricao": "Registro sintético de solicitacao #3 (fábrica)", "origem": "synthetic", "projeto_id": "prj-192c09c858", "referencia": "REF-09409", "prioridade": "baixa"}, {"id": 4, "codigo": "SOL-7407", "nome": "Diego Solicitacao", "status": "cancelado", "valor": 34.07, "descricao": "Registro sintético de solicitacao #4 (fábrica)", "origem": "synthetic", "projeto_id": "prj-192c09c858", "referencia": "REF-02407", "prioridade": "alta"}, {"id": 5, "codigo": "SOL-9734", "nome": "Elena Solicitacao", "status": "concluido", "valor": 197.34, "descricao": "Registro sintético de solicitacao #5 (fábrica)", "origem": "synthetic", "projeto_id": "prj-192c09c858", "referencia": "REF-18734", "prioridade": "media"}, {"id": 6, "codigo": "SOL-4594", "nome": "Fábio Solicitacao", "status": "concluido", "valor": 375.94, "descricao": "Registro sintético de solicitacao #6 (fábrica)", "origem": "synthetic", "projeto_id": "prj-192c09c858", "referencia": "REF-36594", "prioridade": "baixa"}, {"id": 7, "codigo": "SOL-6565", "nome": "Gisele Solicitacao", "status": "pendente", "valor": 365.65, "descricao": "Registro sintético de solicitacao #7 (fábrica)", "origem": "synthetic", "projeto_id": "prj-192c09c858", "referencia": "REF-35565", "prioridade": "baixa"}, {"id": 8, "codigo": "SOL-7023", "nome": "Hugo Solicitacao", "status": "cancelado", "valor": 60.23, "descricao": "Registro sintético de solicitacao #8 (fábrica)", "origem": "synthetic", "projeto_id": "prj-192c09c858", "referencia": "REF-05023", "prioridade": "alta"}], "aprovacao": [{"id": 1, "codigo": "APR-1515", "nome": "Ana Aprovacao", "status": "cancelado", "valor": 485.15, "descricao": "Registro sintético de aprovacao #1 (fábrica)", "origem": "synthetic", "projeto_id": "prj-192c09c858"}, {"id": 2, "codigo": "APR-8289", "nome": "Bruno Aprovacao", "status": "pendente", "valor": 272.89, "descricao": "Registro sintético de aprovacao #2 (fábrica)", "origem": "synthetic", "projeto_id": "prj-192c09c858"}, {"id": 3, "codigo": "APR-1174", "nome": "Carla Aprovacao", "status": "concluido", "valor": 31.74, "descricao": "Registro sintético de aprovacao #3 (fábrica)", "origem": "synthetic", "projeto_id": "prj-192c09c858"}, {"id": 4, "codigo": "APR-6516", "nome": "Diego Aprovacao", "status": "ativo", "valor": 475.16, "descricao": "Registro sintético de aprovacao #4 (fábrica)", "origem": "synthetic", "projeto_id": "prj-192c09c858"}, {"id": 5, "codigo": "APR-6570", "nome": "Elena Aprovacao", "status": "concluido", "valor": 85.7, "descricao": "Registro sintético de aprovacao #5 (fábrica)", "origem": "synthetic", "projeto_id": "prj-192c09c858"}, {"id": 6, "codigo": "APR-7685", "nome": "Fábio Aprovacao", "status": "pendente", "valor": 466.85, "descricao": "Registro sintético de aprovacao #6 (fábrica)", "origem": "synthetic", "projeto_id": "prj-192c09c858"}, {"id": 7, "codigo": "APR-5907", "nome": "Gisele Aprovacao", "status": "cancelado", "valor": 339.07, "descricao": "Registro sintético de aprovacao #7 (fábrica)", "origem": "synthetic", "projeto_id": "prj-192c09c858"}, {"id": 8, "codigo": "APR-2295", "nome": "Hugo Aprovacao", "status": "cancelado", "valor": 102.95, "descricao": "Registro sintético de aprovacao #8 (fábrica)", "origem": "synthetic", "projeto_id": "prj-192c09c858"}], "anexo": [{"id": 1, "codigo": "ANE-1198", "nome": "Ana Anexo", "status": "concluido", "valor": 331.98, "descricao": "Registro sintético de anexo #1 (fábrica)", "origem": "synthetic", "projeto_id": "prj-192c09c858"}, {"id": 2, "codigo": "ANE-1809", "nome": "Bruno Anexo", "status": "pendente", "valor": 458.09, "descricao": "Registro sintético de anexo #2 (fábrica)", "origem": "synthetic", "projeto_id": "prj-192c09c858"}, {"id": 3, "codigo": "ANE-5984", "nome": "Carla Anexo", "status": "ativo", "valor": 469.84, "descricao": "Registro sintético de anexo #3 (fábrica)", "origem": "synthetic", "projeto_id": "prj-192c09c858"}, {"id": 4, "codigo": "ANE-5599", "nome": "Diego Anexo", "status": "cancelado", "valor": 65.99, "descricao": "Registro sintético de anexo #4 (fábrica)", "origem": "synthetic", "projeto_id": "prj-192c09c858"}, {"id": 5, "codigo": "ANE-6001", "nome": "Elena Anexo", "status": "pendente", "valor": 320.01, "descricao": "Registro sintético de anexo #5 (fábrica)", "origem": "synthetic", "projeto_id": "prj-192c09c858"}, {"id": 6, "codigo": "ANE-5061", "nome": "Fábio Anexo", "status": "pendente", "valor": 210.61, "descricao": "Registro sintético de anexo #6 (fábrica)", "origem": "synthetic", "projeto_id": "prj-192c09c858"}, {"id": 7, "codigo": "ANE-6696", "nome": "Gisele Anexo", "status": "ativo", "valor": 476.96, "descricao": "Registro sintético de anexo #7 (fábrica)", "origem": "synthetic", "projeto_id": "prj-192c09c858"}, {"id": 8, "codigo": "ANE-2955", "nome": "Hugo Anexo", "status": "cancelado", "valor": 419.55, "descricao": "Registro sintético de anexo #8 (fábrica)", "origem": "synthetic", "projeto_id": "prj-192c09c858"}]}''')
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
