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

_SEED_EMBEDDED = json.loads(r'''{"colaborador": [{"id": 1, "codigo": "COL-4229", "nome": "Ana Colaborador", "status": "pendente", "valor": 462.29, "descricao": "Registro sintético de colaborador #1 (fábrica)", "origem": "synthetic", "projeto_id": "prj-4120e767e5", "email": "ana.colaborador1@exemplo.local", "papel": "operador"}, {"id": 2, "codigo": "COL-1580", "nome": "Bruno Colaborador", "status": "ativo", "valor": 125.8, "descricao": "Registro sintético de colaborador #2 (fábrica)", "origem": "synthetic", "projeto_id": "prj-4120e767e5", "email": "bruno.colaborador2@exemplo.local", "papel": "admin"}, {"id": 3, "codigo": "COL-8592", "nome": "Carla Colaborador", "status": "ativo", "valor": 485.92, "descricao": "Registro sintético de colaborador #3 (fábrica)", "origem": "synthetic", "projeto_id": "prj-4120e767e5", "email": "carla.colaborador3@exemplo.local", "papel": "admin"}, {"id": 4, "codigo": "COL-7253", "nome": "Diego Colaborador", "status": "pendente", "valor": 322.53, "descricao": "Registro sintético de colaborador #4 (fábrica)", "origem": "synthetic", "projeto_id": "prj-4120e767e5", "email": "diego.colaborador4@exemplo.local", "papel": "operador"}, {"id": 5, "codigo": "COL-8349", "nome": "Elena Colaborador", "status": "pendente", "valor": 473.49, "descricao": "Registro sintético de colaborador #5 (fábrica)", "origem": "synthetic", "projeto_id": "prj-4120e767e5", "email": "elena.colaborador5@exemplo.local", "papel": "operador"}, {"id": 6, "codigo": "COL-4790", "nome": "Fábio Colaborador", "status": "concluido", "valor": 17.9, "descricao": "Registro sintético de colaborador #6 (fábrica)", "origem": "synthetic", "projeto_id": "prj-4120e767e5", "email": "fábio.colaborador6@exemplo.local", "papel": "gestor"}, {"id": 7, "codigo": "COL-7034", "nome": "Gisele Colaborador", "status": "concluido", "valor": 330.34, "descricao": "Registro sintético de colaborador #7 (fábrica)", "origem": "synthetic", "projeto_id": "prj-4120e767e5", "email": "gisele.colaborador7@exemplo.local", "papel": "gestor"}, {"id": 8, "codigo": "COL-4092", "nome": "Hugo Colaborador", "status": "ativo", "valor": 80.92, "descricao": "Registro sintético de colaborador #8 (fábrica)", "origem": "synthetic", "projeto_id": "prj-4120e767e5", "email": "hugo.colaborador8@exemplo.local", "papel": "admin"}], "solicitacao": [{"id": 1, "codigo": "SOL-9943", "nome": "Ana Solicitacao", "status": "cancelado", "valor": 449.43, "descricao": "Registro sintético de solicitacao #1 (fábrica)", "origem": "synthetic", "projeto_id": "prj-4120e767e5", "referencia": "REF-43943", "prioridade": "baixa"}, {"id": 2, "codigo": "SOL-7456", "nome": "Bruno Solicitacao", "status": "ativo", "valor": 194.56, "descricao": "Registro sintético de solicitacao #2 (fábrica)", "origem": "synthetic", "projeto_id": "prj-4120e767e5", "referencia": "REF-68456", "prioridade": "baixa"}, {"id": 3, "codigo": "SOL-3006", "nome": "Carla Solicitacao", "status": "concluido", "valor": 120.06, "descricao": "Registro sintético de solicitacao #3 (fábrica)", "origem": "synthetic", "projeto_id": "prj-4120e767e5", "referencia": "REF-61006", "prioridade": "alta"}, {"id": 4, "codigo": "SOL-3393", "nome": "Diego Solicitacao", "status": "pendente", "valor": 13.93, "descricao": "Registro sintético de solicitacao #4 (fábrica)", "origem": "synthetic", "projeto_id": "prj-4120e767e5", "referencia": "REF-50393", "prioridade": "alta"}, {"id": 5, "codigo": "SOL-3129", "nome": "Elena Solicitacao", "status": "pendente", "valor": 61.29, "descricao": "Registro sintético de solicitacao #5 (fábrica)", "origem": "synthetic", "projeto_id": "prj-4120e767e5", "referencia": "REF-05129", "prioridade": "alta"}, {"id": 6, "codigo": "SOL-2018", "nome": "Fábio Solicitacao", "status": "concluido", "valor": 300.18, "descricao": "Registro sintético de solicitacao #6 (fábrica)", "origem": "synthetic", "projeto_id": "prj-4120e767e5", "referencia": "REF-29018", "prioridade": "media"}, {"id": 7, "codigo": "SOL-9406", "nome": "Gisele Solicitacao", "status": "concluido", "valor": 414.06, "descricao": "Registro sintético de solicitacao #7 (fábrica)", "origem": "synthetic", "projeto_id": "prj-4120e767e5", "referencia": "REF-90406", "prioridade": "baixa"}, {"id": 8, "codigo": "SOL-7835", "nome": "Hugo Solicitacao", "status": "cancelado", "valor": 358.35, "descricao": "Registro sintético de solicitacao #8 (fábrica)", "origem": "synthetic", "projeto_id": "prj-4120e767e5", "referencia": "REF-34835", "prioridade": "media"}], "aprovacao": [{"id": 1, "codigo": "APR-7262", "nome": "Ana Aprovacao", "status": "concluido", "valor": 232.62, "descricao": "Registro sintético de aprovacao #1 (fábrica)", "origem": "synthetic", "projeto_id": "prj-4120e767e5"}, {"id": 2, "codigo": "APR-4873", "nome": "Bruno Aprovacao", "status": "pendente", "valor": 98.73, "descricao": "Registro sintético de aprovacao #2 (fábrica)", "origem": "synthetic", "projeto_id": "prj-4120e767e5"}, {"id": 3, "codigo": "APR-6293", "nome": "Carla Aprovacao", "status": "pendente", "valor": 162.93, "descricao": "Registro sintético de aprovacao #3 (fábrica)", "origem": "synthetic", "projeto_id": "prj-4120e767e5"}, {"id": 4, "codigo": "APR-3237", "nome": "Diego Aprovacao", "status": "pendente", "valor": 72.37, "descricao": "Registro sintético de aprovacao #4 (fábrica)", "origem": "synthetic", "projeto_id": "prj-4120e767e5"}, {"id": 5, "codigo": "APR-9345", "nome": "Elena Aprovacao", "status": "pendente", "valor": 243.45, "descricao": "Registro sintético de aprovacao #5 (fábrica)", "origem": "synthetic", "projeto_id": "prj-4120e767e5"}, {"id": 6, "codigo": "APR-8337", "nome": "Fábio Aprovacao", "status": "pendente", "valor": 273.37, "descricao": "Registro sintético de aprovacao #6 (fábrica)", "origem": "synthetic", "projeto_id": "prj-4120e767e5"}, {"id": 7, "codigo": "APR-9078", "nome": "Gisele Aprovacao", "status": "concluido", "valor": 170.78, "descricao": "Registro sintético de aprovacao #7 (fábrica)", "origem": "synthetic", "projeto_id": "prj-4120e767e5"}, {"id": 8, "codigo": "APR-5708", "nome": "Hugo Aprovacao", "status": "ativo", "valor": 377.08, "descricao": "Registro sintético de aprovacao #8 (fábrica)", "origem": "synthetic", "projeto_id": "prj-4120e767e5"}], "anexo": [{"id": 1, "codigo": "ANE-3792", "nome": "Ana Anexo", "status": "ativo", "valor": 307.92, "descricao": "Registro sintético de anexo #1 (fábrica)", "origem": "synthetic", "projeto_id": "prj-4120e767e5"}, {"id": 2, "codigo": "ANE-1652", "nome": "Bruno Anexo", "status": "ativo", "valor": 16.52, "descricao": "Registro sintético de anexo #2 (fábrica)", "origem": "synthetic", "projeto_id": "prj-4120e767e5"}, {"id": 3, "codigo": "ANE-1162", "nome": "Carla Anexo", "status": "concluido", "valor": 481.62, "descricao": "Registro sintético de anexo #3 (fábrica)", "origem": "synthetic", "projeto_id": "prj-4120e767e5"}, {"id": 4, "codigo": "ANE-2808", "nome": "Diego Anexo", "status": "ativo", "valor": 188.08, "descricao": "Registro sintético de anexo #4 (fábrica)", "origem": "synthetic", "projeto_id": "prj-4120e767e5"}, {"id": 5, "codigo": "ANE-9247", "nome": "Elena Anexo", "status": "cancelado", "valor": 132.47, "descricao": "Registro sintético de anexo #5 (fábrica)", "origem": "synthetic", "projeto_id": "prj-4120e767e5"}, {"id": 6, "codigo": "ANE-1351", "nome": "Fábio Anexo", "status": "cancelado", "valor": 433.51, "descricao": "Registro sintético de anexo #6 (fábrica)", "origem": "synthetic", "projeto_id": "prj-4120e767e5"}, {"id": 7, "codigo": "ANE-6415", "nome": "Gisele Anexo", "status": "cancelado", "valor": 84.15, "descricao": "Registro sintético de anexo #7 (fábrica)", "origem": "synthetic", "projeto_id": "prj-4120e767e5"}, {"id": 8, "codigo": "ANE-2733", "nome": "Hugo Anexo", "status": "pendente", "valor": 77.33, "descricao": "Registro sintético de anexo #8 (fábrica)", "origem": "synthetic", "projeto_id": "prj-4120e767e5"}]}''')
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
