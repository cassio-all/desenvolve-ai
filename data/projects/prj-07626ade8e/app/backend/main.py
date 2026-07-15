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

_SEED_EMBEDDED = json.loads(r'''{"colaborador": [{"id": 1, "codigo": "COL-5862", "nome": "Ana Colaborador", "status": "concluido", "valor": 168.62, "descricao": "Registro sintético de colaborador #1 (fábrica)", "origem": "synthetic", "projeto_id": "prj-07626ade8e", "email": "ana.colaborador1@exemplo.local", "papel": "gestor"}, {"id": 2, "codigo": "COL-8999", "nome": "Bruno Colaborador", "status": "cancelado", "valor": 249.99, "descricao": "Registro sintético de colaborador #2 (fábrica)", "origem": "synthetic", "projeto_id": "prj-07626ade8e", "email": "bruno.colaborador2@exemplo.local", "papel": "usuario"}, {"id": 3, "codigo": "COL-1247", "nome": "Carla Colaborador", "status": "cancelado", "valor": 392.47, "descricao": "Registro sintético de colaborador #3 (fábrica)", "origem": "synthetic", "projeto_id": "prj-07626ade8e", "email": "carla.colaborador3@exemplo.local", "papel": "usuario"}, {"id": 4, "codigo": "COL-8119", "nome": "Diego Colaborador", "status": "cancelado", "valor": 61.19, "descricao": "Registro sintético de colaborador #4 (fábrica)", "origem": "synthetic", "projeto_id": "prj-07626ade8e", "email": "diego.colaborador4@exemplo.local", "papel": "usuario"}, {"id": 5, "codigo": "COL-5857", "nome": "Elena Colaborador", "status": "pendente", "valor": 388.57, "descricao": "Registro sintético de colaborador #5 (fábrica)", "origem": "synthetic", "projeto_id": "prj-07626ade8e", "email": "elena.colaborador5@exemplo.local", "papel": "operador"}, {"id": 6, "codigo": "COL-6106", "nome": "Fábio Colaborador", "status": "concluido", "valor": 181.06, "descricao": "Registro sintético de colaborador #6 (fábrica)", "origem": "synthetic", "projeto_id": "prj-07626ade8e", "email": "fábio.colaborador6@exemplo.local", "papel": "gestor"}, {"id": 7, "codigo": "COL-8651", "nome": "Gisele Colaborador", "status": "cancelado", "valor": 226.51, "descricao": "Registro sintético de colaborador #7 (fábrica)", "origem": "synthetic", "projeto_id": "prj-07626ade8e", "email": "gisele.colaborador7@exemplo.local", "papel": "usuario"}, {"id": 8, "codigo": "COL-1447", "nome": "Hugo Colaborador", "status": "cancelado", "valor": 104.47, "descricao": "Registro sintético de colaborador #8 (fábrica)", "origem": "synthetic", "projeto_id": "prj-07626ade8e", "email": "hugo.colaborador8@exemplo.local", "papel": "usuario"}], "solicitacao": [{"id": 1, "codigo": "SOL-2764", "nome": "Ana Solicitacao", "status": "ativo", "valor": 317.64, "descricao": "Registro sintético de solicitacao #1 (fábrica)", "origem": "synthetic", "projeto_id": "prj-07626ade8e", "referencia": "REF-80764", "prioridade": "baixa"}, {"id": 2, "codigo": "SOL-1313", "nome": "Bruno Solicitacao", "status": "pendente", "valor": 253.13, "descricao": "Registro sintético de solicitacao #2 (fábrica)", "origem": "synthetic", "projeto_id": "prj-07626ade8e", "referencia": "REF-24313", "prioridade": "media"}, {"id": 3, "codigo": "SOL-7648", "nome": "Carla Solicitacao", "status": "ativo", "valor": 426.48, "descricao": "Registro sintético de solicitacao #3 (fábrica)", "origem": "synthetic", "projeto_id": "prj-07626ade8e", "referencia": "REF-91648", "prioridade": "baixa"}, {"id": 4, "codigo": "SOL-5995", "nome": "Diego Solicitacao", "status": "cancelado", "valor": 459.95, "descricao": "Registro sintético de solicitacao #4 (fábrica)", "origem": "synthetic", "projeto_id": "prj-07626ade8e", "referencia": "REF-44995", "prioridade": "baixa"}, {"id": 5, "codigo": "SOL-1565", "nome": "Elena Solicitacao", "status": "pendente", "valor": 195.65, "descricao": "Registro sintético de solicitacao #5 (fábrica)", "origem": "synthetic", "projeto_id": "prj-07626ade8e", "referencia": "REF-68565", "prioridade": "media"}, {"id": 6, "codigo": "SOL-4905", "nome": "Fábio Solicitacao", "status": "pendente", "valor": 339.05, "descricao": "Registro sintético de solicitacao #6 (fábrica)", "origem": "synthetic", "projeto_id": "prj-07626ade8e", "referencia": "REF-32905", "prioridade": "alta"}, {"id": 7, "codigo": "SOL-9310", "nome": "Gisele Solicitacao", "status": "concluido", "valor": 273.1, "descricao": "Registro sintético de solicitacao #7 (fábrica)", "origem": "synthetic", "projeto_id": "prj-07626ade8e", "referencia": "REF-26310", "prioridade": "baixa"}, {"id": 8, "codigo": "SOL-5207", "nome": "Hugo Solicitacao", "status": "cancelado", "valor": 412.07, "descricao": "Registro sintético de solicitacao #8 (fábrica)", "origem": "synthetic", "projeto_id": "prj-07626ade8e", "referencia": "REF-90207", "prioridade": "media"}], "aprovacao": [{"id": 1, "codigo": "APR-9685", "nome": "Ana Aprovacao", "status": "pendente", "valor": 386.85, "descricao": "Registro sintético de aprovacao #1 (fábrica)", "origem": "synthetic", "projeto_id": "prj-07626ade8e"}, {"id": 2, "codigo": "APR-6858", "nome": "Bruno Aprovacao", "status": "concluido", "valor": 508.58, "descricao": "Registro sintético de aprovacao #2 (fábrica)", "origem": "synthetic", "projeto_id": "prj-07626ade8e"}, {"id": 3, "codigo": "APR-7059", "nome": "Carla Aprovacao", "status": "cancelado", "valor": 240.59, "descricao": "Registro sintético de aprovacao #3 (fábrica)", "origem": "synthetic", "projeto_id": "prj-07626ade8e"}, {"id": 4, "codigo": "APR-6021", "nome": "Diego Aprovacao", "status": "pendente", "valor": 330.21, "descricao": "Registro sintético de aprovacao #4 (fábrica)", "origem": "synthetic", "projeto_id": "prj-07626ade8e"}, {"id": 5, "codigo": "APR-2602", "nome": "Elena Aprovacao", "status": "concluido", "valor": 186.02, "descricao": "Registro sintético de aprovacao #5 (fábrica)", "origem": "synthetic", "projeto_id": "prj-07626ade8e"}, {"id": 6, "codigo": "APR-2940", "nome": "Fábio Aprovacao", "status": "ativo", "valor": 319.4, "descricao": "Registro sintético de aprovacao #6 (fábrica)", "origem": "synthetic", "projeto_id": "prj-07626ade8e"}, {"id": 7, "codigo": "APR-7922", "nome": "Gisele Aprovacao", "status": "concluido", "valor": 109.22, "descricao": "Registro sintético de aprovacao #7 (fábrica)", "origem": "synthetic", "projeto_id": "prj-07626ade8e"}, {"id": 8, "codigo": "APR-4275", "nome": "Hugo Aprovacao", "status": "cancelado", "valor": 232.75, "descricao": "Registro sintético de aprovacao #8 (fábrica)", "origem": "synthetic", "projeto_id": "prj-07626ade8e"}], "anexo": [{"id": 1, "codigo": "ANE-7679", "nome": "Ana Anexo", "status": "cancelado", "valor": 46.79, "descricao": "Registro sintético de anexo #1 (fábrica)", "origem": "synthetic", "projeto_id": "prj-07626ade8e"}, {"id": 2, "codigo": "ANE-3588", "nome": "Bruno Anexo", "status": "ativo", "valor": 475.88, "descricao": "Registro sintético de anexo #2 (fábrica)", "origem": "synthetic", "projeto_id": "prj-07626ade8e"}, {"id": 3, "codigo": "ANE-2692", "nome": "Carla Anexo", "status": "ativo", "valor": 236.92, "descricao": "Registro sintético de anexo #3 (fábrica)", "origem": "synthetic", "projeto_id": "prj-07626ade8e"}, {"id": 4, "codigo": "ANE-8650", "nome": "Diego Anexo", "status": "concluido", "valor": 116.5, "descricao": "Registro sintético de anexo #4 (fábrica)", "origem": "synthetic", "projeto_id": "prj-07626ade8e"}, {"id": 5, "codigo": "ANE-5636", "nome": "Elena Anexo", "status": "ativo", "valor": 286.36, "descricao": "Registro sintético de anexo #5 (fábrica)", "origem": "synthetic", "projeto_id": "prj-07626ade8e"}, {"id": 6, "codigo": "ANE-3985", "nome": "Fábio Anexo", "status": "pendente", "valor": 449.85, "descricao": "Registro sintético de anexo #6 (fábrica)", "origem": "synthetic", "projeto_id": "prj-07626ade8e"}, {"id": 7, "codigo": "ANE-7755", "nome": "Gisele Anexo", "status": "cancelado", "valor": 207.55, "descricao": "Registro sintético de anexo #7 (fábrica)", "origem": "synthetic", "projeto_id": "prj-07626ade8e"}, {"id": 8, "codigo": "ANE-3934", "nome": "Hugo Anexo", "status": "concluido", "valor": 19.34, "descricao": "Registro sintético de anexo #8 (fábrica)", "origem": "synthetic", "projeto_id": "prj-07626ade8e"}]}''')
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
