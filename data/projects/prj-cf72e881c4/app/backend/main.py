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

_SEED_EMBEDDED = json.loads(r'''{"colaborador": [{"id": 1, "codigo": "COL-1089", "nome": "Ana Colaborador", "status": "pendente", "valor": 430.89, "descricao": "Registro sintético de colaborador #1 (fábrica)", "origem": "synthetic", "projeto_id": "prj-cf72e881c4", "email": "ana.colaborador1@exemplo.local", "papel": "operador"}, {"id": 2, "codigo": "COL-4473", "nome": "Bruno Colaborador", "status": "pendente", "valor": 344.73, "descricao": "Registro sintético de colaborador #2 (fábrica)", "origem": "synthetic", "projeto_id": "prj-cf72e881c4", "email": "bruno.colaborador2@exemplo.local", "papel": "operador"}, {"id": 3, "codigo": "COL-9296", "nome": "Carla Colaborador", "status": "ativo", "valor": 442.96, "descricao": "Registro sintético de colaborador #3 (fábrica)", "origem": "synthetic", "projeto_id": "prj-cf72e881c4", "email": "carla.colaborador3@exemplo.local", "papel": "admin"}, {"id": 4, "codigo": "COL-5340", "nome": "Diego Colaborador", "status": "ativo", "valor": 33.4, "descricao": "Registro sintético de colaborador #4 (fábrica)", "origem": "synthetic", "projeto_id": "prj-cf72e881c4", "email": "diego.colaborador4@exemplo.local", "papel": "admin"}, {"id": 5, "codigo": "COL-6908", "nome": "Elena Colaborador", "status": "ativo", "valor": 449.08, "descricao": "Registro sintético de colaborador #5 (fábrica)", "origem": "synthetic", "projeto_id": "prj-cf72e881c4", "email": "elena.colaborador5@exemplo.local", "papel": "admin"}, {"id": 6, "codigo": "COL-6698", "nome": "Fábio Colaborador", "status": "concluido", "valor": 206.98, "descricao": "Registro sintético de colaborador #6 (fábrica)", "origem": "synthetic", "projeto_id": "prj-cf72e881c4", "email": "fábio.colaborador6@exemplo.local", "papel": "gestor"}, {"id": 7, "codigo": "COL-9892", "nome": "Gisele Colaborador", "status": "ativo", "valor": 208.92, "descricao": "Registro sintético de colaborador #7 (fábrica)", "origem": "synthetic", "projeto_id": "prj-cf72e881c4", "email": "gisele.colaborador7@exemplo.local", "papel": "admin"}, {"id": 8, "codigo": "COL-5790", "nome": "Hugo Colaborador", "status": "concluido", "valor": 497.9, "descricao": "Registro sintético de colaborador #8 (fábrica)", "origem": "synthetic", "projeto_id": "prj-cf72e881c4", "email": "hugo.colaborador8@exemplo.local", "papel": "gestor"}], "solicitacao": [{"id": 1, "codigo": "SOL-6891", "nome": "Ana Solicitacao", "status": "cancelado", "valor": 238.91, "descricao": "Registro sintético de solicitacao #1 (fábrica)", "origem": "synthetic", "projeto_id": "prj-cf72e881c4", "referencia": "REF-22891", "prioridade": "alta"}, {"id": 2, "codigo": "SOL-9276", "nome": "Bruno Solicitacao", "status": "ativo", "valor": 492.76, "descricao": "Registro sintético de solicitacao #2 (fábrica)", "origem": "synthetic", "projeto_id": "prj-cf72e881c4", "referencia": "REF-98276", "prioridade": "alta"}, {"id": 3, "codigo": "SOL-2104", "nome": "Carla Solicitacao", "status": "ativo", "valor": 231.04, "descricao": "Registro sintético de solicitacao #3 (fábrica)", "origem": "synthetic", "projeto_id": "prj-cf72e881c4", "referencia": "REF-22104", "prioridade": "baixa"}, {"id": 4, "codigo": "SOL-5932", "nome": "Diego Solicitacao", "status": "ativo", "valor": 439.32, "descricao": "Registro sintético de solicitacao #4 (fábrica)", "origem": "synthetic", "projeto_id": "prj-cf72e881c4", "referencia": "REF-42932", "prioridade": "baixa"}, {"id": 5, "codigo": "SOL-1927", "nome": "Elena Solicitacao", "status": "cancelado", "valor": 509.27, "descricao": "Registro sintético de solicitacao #5 (fábrica)", "origem": "synthetic", "projeto_id": "prj-cf72e881c4", "referencia": "REF-49927", "prioridade": "baixa"}, {"id": 6, "codigo": "SOL-9292", "nome": "Fábio Solicitacao", "status": "ativo", "valor": 252.92, "descricao": "Registro sintético de solicitacao #6 (fábrica)", "origem": "synthetic", "projeto_id": "prj-cf72e881c4", "referencia": "REF-24292", "prioridade": "baixa"}, {"id": 7, "codigo": "SOL-6462", "nome": "Gisele Solicitacao", "status": "concluido", "valor": 74.62, "descricao": "Registro sintético de solicitacao #7 (fábrica)", "origem": "synthetic", "projeto_id": "prj-cf72e881c4", "referencia": "REF-56462", "prioridade": "alta"}, {"id": 8, "codigo": "SOL-4836", "nome": "Hugo Solicitacao", "status": "ativo", "valor": 168.36, "descricao": "Registro sintético de solicitacao #8 (fábrica)", "origem": "synthetic", "projeto_id": "prj-cf72e881c4", "referencia": "REF-65836", "prioridade": "alta"}], "aprovacao": [{"id": 1, "codigo": "APR-5380", "nome": "Ana Aprovacao", "status": "ativo", "valor": 43.8, "descricao": "Registro sintético de aprovacao #1 (fábrica)", "origem": "synthetic", "projeto_id": "prj-cf72e881c4"}, {"id": 2, "codigo": "APR-6863", "nome": "Bruno Aprovacao", "status": "cancelado", "valor": 328.63, "descricao": "Registro sintético de aprovacao #2 (fábrica)", "origem": "synthetic", "projeto_id": "prj-cf72e881c4"}, {"id": 3, "codigo": "APR-7363", "nome": "Carla Aprovacao", "status": "cancelado", "valor": 493.63, "descricao": "Registro sintético de aprovacao #3 (fábrica)", "origem": "synthetic", "projeto_id": "prj-cf72e881c4"}, {"id": 4, "codigo": "APR-5323", "nome": "Diego Aprovacao", "status": "cancelado", "valor": 383.23, "descricao": "Registro sintético de aprovacao #4 (fábrica)", "origem": "synthetic", "projeto_id": "prj-cf72e881c4"}, {"id": 5, "codigo": "APR-3101", "nome": "Elena Aprovacao", "status": "pendente", "valor": 351.01, "descricao": "Registro sintético de aprovacao #5 (fábrica)", "origem": "synthetic", "projeto_id": "prj-cf72e881c4"}, {"id": 6, "codigo": "APR-3759", "nome": "Fábio Aprovacao", "status": "cancelado", "valor": 287.59, "descricao": "Registro sintético de aprovacao #6 (fábrica)", "origem": "synthetic", "projeto_id": "prj-cf72e881c4"}, {"id": 7, "codigo": "APR-3675", "nome": "Gisele Aprovacao", "status": "cancelado", "valor": 276.75, "descricao": "Registro sintético de aprovacao #7 (fábrica)", "origem": "synthetic", "projeto_id": "prj-cf72e881c4"}, {"id": 8, "codigo": "APR-1279", "nome": "Hugo Aprovacao", "status": "cancelado", "valor": 122.79, "descricao": "Registro sintético de aprovacao #8 (fábrica)", "origem": "synthetic", "projeto_id": "prj-cf72e881c4"}], "anexo": [{"id": 1, "codigo": "ANE-7028", "nome": "Ana Anexo", "status": "ativo", "valor": 170.28, "descricao": "Registro sintético de anexo #1 (fábrica)", "origem": "synthetic", "projeto_id": "prj-cf72e881c4"}, {"id": 2, "codigo": "ANE-9443", "nome": "Bruno Anexo", "status": "cancelado", "valor": 394.43, "descricao": "Registro sintético de anexo #2 (fábrica)", "origem": "synthetic", "projeto_id": "prj-cf72e881c4"}, {"id": 3, "codigo": "ANE-7967", "nome": "Carla Anexo", "status": "cancelado", "valor": 459.67, "descricao": "Registro sintético de anexo #3 (fábrica)", "origem": "synthetic", "projeto_id": "prj-cf72e881c4"}, {"id": 4, "codigo": "ANE-8071", "nome": "Diego Anexo", "status": "cancelado", "valor": 220.71, "descricao": "Registro sintético de anexo #4 (fábrica)", "origem": "synthetic", "projeto_id": "prj-cf72e881c4"}, {"id": 5, "codigo": "ANE-3273", "nome": "Elena Anexo", "status": "pendente", "valor": 162.73, "descricao": "Registro sintético de anexo #5 (fábrica)", "origem": "synthetic", "projeto_id": "prj-cf72e881c4"}, {"id": 6, "codigo": "ANE-2894", "nome": "Fábio Anexo", "status": "concluido", "valor": 428.94, "descricao": "Registro sintético de anexo #6 (fábrica)", "origem": "synthetic", "projeto_id": "prj-cf72e881c4"}, {"id": 7, "codigo": "ANE-9917", "nome": "Gisele Anexo", "status": "pendente", "valor": 239.17, "descricao": "Registro sintético de anexo #7 (fábrica)", "origem": "synthetic", "projeto_id": "prj-cf72e881c4"}, {"id": 8, "codigo": "ANE-3483", "nome": "Hugo Anexo", "status": "cancelado", "valor": 154.83, "descricao": "Registro sintético de anexo #8 (fábrica)", "origem": "synthetic", "projeto_id": "prj-cf72e881c4"}]}''')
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
