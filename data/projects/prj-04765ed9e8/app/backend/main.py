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

_SEED_EMBEDDED = json.loads(r'''{"colaborador": [{"id": 1, "codigo": "COL-6884", "nome": "Ana Colaborador", "status": "ativo", "valor": 228.84, "descricao": "Registro sintético de colaborador #1 (fábrica)", "origem": "synthetic", "projeto_id": "prj-04765ed9e8", "email": "ana.colaborador1@exemplo.local", "papel": "admin"}, {"id": 2, "codigo": "COL-4917", "nome": "Bruno Colaborador", "status": "pendente", "valor": 159.17, "descricao": "Registro sintético de colaborador #2 (fábrica)", "origem": "synthetic", "projeto_id": "prj-04765ed9e8", "email": "bruno.colaborador2@exemplo.local", "papel": "operador"}, {"id": 3, "codigo": "COL-6713", "nome": "Carla Colaborador", "status": "pendente", "valor": 137.13, "descricao": "Registro sintético de colaborador #3 (fábrica)", "origem": "synthetic", "projeto_id": "prj-04765ed9e8", "email": "carla.colaborador3@exemplo.local", "papel": "operador"}, {"id": 4, "codigo": "COL-6384", "nome": "Diego Colaborador", "status": "ativo", "valor": 143.84, "descricao": "Registro sintético de colaborador #4 (fábrica)", "origem": "synthetic", "projeto_id": "prj-04765ed9e8", "email": "diego.colaborador4@exemplo.local", "papel": "admin"}, {"id": 5, "codigo": "COL-3228", "nome": "Elena Colaborador", "status": "ativo", "valor": 132.28, "descricao": "Registro sintético de colaborador #5 (fábrica)", "origem": "synthetic", "projeto_id": "prj-04765ed9e8", "email": "elena.colaborador5@exemplo.local", "papel": "admin"}, {"id": 6, "codigo": "COL-4060", "nome": "Fábio Colaborador", "status": "ativo", "valor": 190.6, "descricao": "Registro sintético de colaborador #6 (fábrica)", "origem": "synthetic", "projeto_id": "prj-04765ed9e8", "email": "fábio.colaborador6@exemplo.local", "papel": "admin"}, {"id": 7, "codigo": "COL-4914", "nome": "Gisele Colaborador", "status": "concluido", "valor": 309.14, "descricao": "Registro sintético de colaborador #7 (fábrica)", "origem": "synthetic", "projeto_id": "prj-04765ed9e8", "email": "gisele.colaborador7@exemplo.local", "papel": "gestor"}, {"id": 8, "codigo": "COL-6545", "nome": "Hugo Colaborador", "status": "pendente", "valor": 25.45, "descricao": "Registro sintético de colaborador #8 (fábrica)", "origem": "synthetic", "projeto_id": "prj-04765ed9e8", "email": "hugo.colaborador8@exemplo.local", "papel": "operador"}], "solicitacao": [{"id": 1, "codigo": "SOL-1551", "nome": "Ana Solicitacao", "status": "cancelado", "valor": 375.51, "descricao": "Registro sintético de solicitacao #1 (fábrica)", "origem": "synthetic", "projeto_id": "prj-04765ed9e8", "referencia": "REF-36551", "prioridade": "alta"}, {"id": 2, "codigo": "SOL-8547", "nome": "Bruno Solicitacao", "status": "cancelado", "valor": 425.47, "descricao": "Registro sintético de solicitacao #2 (fábrica)", "origem": "synthetic", "projeto_id": "prj-04765ed9e8", "referencia": "REF-91547", "prioridade": "alta"}, {"id": 3, "codigo": "SOL-7343", "nome": "Carla Solicitacao", "status": "cancelado", "valor": 223.43, "descricao": "Registro sintético de solicitacao #3 (fábrica)", "origem": "synthetic", "projeto_id": "prj-04765ed9e8", "referencia": "REF-21343", "prioridade": "media"}, {"id": 4, "codigo": "SOL-8453", "nome": "Diego Solicitacao", "status": "pendente", "valor": 444.53, "descricao": "Registro sintético de solicitacao #4 (fábrica)", "origem": "synthetic", "projeto_id": "prj-04765ed9e8", "referencia": "REF-93453", "prioridade": "media"}, {"id": 5, "codigo": "SOL-4748", "nome": "Elena Solicitacao", "status": "ativo", "valor": 247.48, "descricao": "Registro sintético de solicitacao #5 (fábrica)", "origem": "synthetic", "projeto_id": "prj-04765ed9e8", "referencia": "REF-23748", "prioridade": "media"}, {"id": 6, "codigo": "SOL-8161", "nome": "Fábio Solicitacao", "status": "pendente", "valor": 111.61, "descricao": "Registro sintético de solicitacao #6 (fábrica)", "origem": "synthetic", "projeto_id": "prj-04765ed9e8", "referencia": "REF-60161", "prioridade": "baixa"}, {"id": 7, "codigo": "SOL-7367", "nome": "Gisele Solicitacao", "status": "cancelado", "valor": 73.67, "descricao": "Registro sintético de solicitacao #7 (fábrica)", "origem": "synthetic", "projeto_id": "prj-04765ed9e8", "referencia": "REF-06367", "prioridade": "media"}, {"id": 8, "codigo": "SOL-8607", "nome": "Hugo Solicitacao", "status": "cancelado", "valor": 416.07, "descricao": "Registro sintético de solicitacao #8 (fábrica)", "origem": "synthetic", "projeto_id": "prj-04765ed9e8", "referencia": "REF-90607", "prioridade": "alta"}], "aprovacao": [{"id": 1, "codigo": "APR-2405", "nome": "Ana Aprovacao", "status": "pendente", "valor": 144.05, "descricao": "Registro sintético de aprovacao #1 (fábrica)", "origem": "synthetic", "projeto_id": "prj-04765ed9e8"}, {"id": 2, "codigo": "APR-9565", "nome": "Bruno Aprovacao", "status": "pendente", "valor": 265.65, "descricao": "Registro sintético de aprovacao #2 (fábrica)", "origem": "synthetic", "projeto_id": "prj-04765ed9e8"}, {"id": 3, "codigo": "APR-8578", "nome": "Carla Aprovacao", "status": "concluido", "valor": 25.78, "descricao": "Registro sintético de aprovacao #3 (fábrica)", "origem": "synthetic", "projeto_id": "prj-04765ed9e8"}, {"id": 4, "codigo": "APR-1691", "nome": "Diego Aprovacao", "status": "cancelado", "valor": 36.91, "descricao": "Registro sintético de aprovacao #4 (fábrica)", "origem": "synthetic", "projeto_id": "prj-04765ed9e8"}, {"id": 5, "codigo": "APR-5138", "nome": "Elena Aprovacao", "status": "concluido", "valor": 441.38, "descricao": "Registro sintético de aprovacao #5 (fábrica)", "origem": "synthetic", "projeto_id": "prj-04765ed9e8"}, {"id": 6, "codigo": "APR-9901", "nome": "Fábio Aprovacao", "status": "pendente", "valor": 79.01, "descricao": "Registro sintético de aprovacao #6 (fábrica)", "origem": "synthetic", "projeto_id": "prj-04765ed9e8"}, {"id": 7, "codigo": "APR-4824", "nome": "Gisele Aprovacao", "status": "ativo", "valor": 478.24, "descricao": "Registro sintético de aprovacao #7 (fábrica)", "origem": "synthetic", "projeto_id": "prj-04765ed9e8"}, {"id": 8, "codigo": "APR-9924", "nome": "Hugo Aprovacao", "status": "ativo", "valor": 379.24, "descricao": "Registro sintético de aprovacao #8 (fábrica)", "origem": "synthetic", "projeto_id": "prj-04765ed9e8"}], "anexo": [{"id": 1, "codigo": "ANE-6110", "nome": "Ana Anexo", "status": "concluido", "valor": 221.1, "descricao": "Registro sintético de anexo #1 (fábrica)", "origem": "synthetic", "projeto_id": "prj-04765ed9e8"}, {"id": 2, "codigo": "ANE-8211", "nome": "Bruno Anexo", "status": "cancelado", "valor": 252.11, "descricao": "Registro sintético de anexo #2 (fábrica)", "origem": "synthetic", "projeto_id": "prj-04765ed9e8"}, {"id": 3, "codigo": "ANE-1557", "nome": "Carla Anexo", "status": "pendente", "valor": 225.57, "descricao": "Registro sintético de anexo #3 (fábrica)", "origem": "synthetic", "projeto_id": "prj-04765ed9e8"}, {"id": 4, "codigo": "ANE-1837", "nome": "Diego Anexo", "status": "pendente", "valor": 298.37, "descricao": "Registro sintético de anexo #4 (fábrica)", "origem": "synthetic", "projeto_id": "prj-04765ed9e8"}, {"id": 5, "codigo": "ANE-6446", "nome": "Elena Anexo", "status": "concluido", "valor": 254.46, "descricao": "Registro sintético de anexo #5 (fábrica)", "origem": "synthetic", "projeto_id": "prj-04765ed9e8"}, {"id": 6, "codigo": "ANE-3829", "nome": "Fábio Anexo", "status": "pendente", "valor": 98.29, "descricao": "Registro sintético de anexo #6 (fábrica)", "origem": "synthetic", "projeto_id": "prj-04765ed9e8"}, {"id": 7, "codigo": "ANE-9223", "nome": "Gisele Anexo", "status": "cancelado", "valor": 312.23, "descricao": "Registro sintético de anexo #7 (fábrica)", "origem": "synthetic", "projeto_id": "prj-04765ed9e8"}, {"id": 8, "codigo": "ANE-4108", "nome": "Hugo Anexo", "status": "ativo", "valor": 181.08, "descricao": "Registro sintético de anexo #8 (fábrica)", "origem": "synthetic", "projeto_id": "prj-04765ed9e8"}]}''')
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
