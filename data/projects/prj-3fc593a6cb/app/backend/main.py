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

_SEED_EMBEDDED = json.loads(r'''{"colaborador": [{"id": 1, "codigo": "COL-7404", "nome": "Ana Colaborador", "status": "ativo", "valor": 394.04, "descricao": "Registro sintético de colaborador #1 (fábrica)", "origem": "synthetic", "projeto_id": "prj-3fc593a6cb", "email": "ana.colaborador1@exemplo.local", "papel": "admin"}, {"id": 2, "codigo": "COL-5781", "nome": "Bruno Colaborador", "status": "pendente", "valor": 167.81, "descricao": "Registro sintético de colaborador #2 (fábrica)", "origem": "synthetic", "projeto_id": "prj-3fc593a6cb", "email": "bruno.colaborador2@exemplo.local", "papel": "operador"}, {"id": 3, "codigo": "COL-1039", "nome": "Carla Colaborador", "status": "cancelado", "valor": 280.39, "descricao": "Registro sintético de colaborador #3 (fábrica)", "origem": "synthetic", "projeto_id": "prj-3fc593a6cb", "email": "carla.colaborador3@exemplo.local", "papel": "usuario"}, {"id": 4, "codigo": "COL-4679", "nome": "Diego Colaborador", "status": "cancelado", "valor": 236.79, "descricao": "Registro sintético de colaborador #4 (fábrica)", "origem": "synthetic", "projeto_id": "prj-3fc593a6cb", "email": "diego.colaborador4@exemplo.local", "papel": "usuario"}, {"id": 5, "codigo": "COL-2451", "nome": "Elena Colaborador", "status": "cancelado", "valor": 424.51, "descricao": "Registro sintético de colaborador #5 (fábrica)", "origem": "synthetic", "projeto_id": "prj-3fc593a6cb", "email": "elena.colaborador5@exemplo.local", "papel": "usuario"}, {"id": 6, "codigo": "COL-1860", "nome": "Fábio Colaborador", "status": "ativo", "valor": 98.6, "descricao": "Registro sintético de colaborador #6 (fábrica)", "origem": "synthetic", "projeto_id": "prj-3fc593a6cb", "email": "fábio.colaborador6@exemplo.local", "papel": "admin"}, {"id": 7, "codigo": "COL-2774", "nome": "Gisele Colaborador", "status": "concluido", "valor": 247.74, "descricao": "Registro sintético de colaborador #7 (fábrica)", "origem": "synthetic", "projeto_id": "prj-3fc593a6cb", "email": "gisele.colaborador7@exemplo.local", "papel": "gestor"}, {"id": 8, "codigo": "COL-3500", "nome": "Hugo Colaborador", "status": "ativo", "valor": 275.0, "descricao": "Registro sintético de colaborador #8 (fábrica)", "origem": "synthetic", "projeto_id": "prj-3fc593a6cb", "email": "hugo.colaborador8@exemplo.local", "papel": "admin"}], "solicitacao": [{"id": 1, "codigo": "SOL-7509", "nome": "Ana Solicitacao", "status": "pendente", "valor": 415.09, "descricao": "Registro sintético de solicitacao #1 (fábrica)", "origem": "synthetic", "projeto_id": "prj-3fc593a6cb", "referencia": "REF-90509", "prioridade": "alta"}, {"id": 2, "codigo": "SOL-2628", "nome": "Bruno Solicitacao", "status": "ativo", "valor": 96.28, "descricao": "Registro sintético de solicitacao #2 (fábrica)", "origem": "synthetic", "projeto_id": "prj-3fc593a6cb", "referencia": "REF-08628", "prioridade": "alta"}, {"id": 3, "codigo": "SOL-7180", "nome": "Carla Solicitacao", "status": "ativo", "valor": 371.8, "descricao": "Registro sintético de solicitacao #3 (fábrica)", "origem": "synthetic", "projeto_id": "prj-3fc593a6cb", "referencia": "REF-86180", "prioridade": "baixa"}, {"id": 4, "codigo": "SOL-3216", "nome": "Diego Solicitacao", "status": "ativo", "valor": 252.16, "descricao": "Registro sintético de solicitacao #4 (fábrica)", "origem": "synthetic", "projeto_id": "prj-3fc593a6cb", "referencia": "REF-24216", "prioridade": "alta"}, {"id": 5, "codigo": "SOL-8166", "nome": "Elena Solicitacao", "status": "concluido", "valor": 41.66, "descricao": "Registro sintético de solicitacao #5 (fábrica)", "origem": "synthetic", "projeto_id": "prj-3fc593a6cb", "referencia": "REF-03166", "prioridade": "alta"}, {"id": 6, "codigo": "SOL-8472", "nome": "Fábio Solicitacao", "status": "ativo", "valor": 184.72, "descricao": "Registro sintético de solicitacao #6 (fábrica)", "origem": "synthetic", "projeto_id": "prj-3fc593a6cb", "referencia": "REF-17472", "prioridade": "alta"}, {"id": 7, "codigo": "SOL-2974", "nome": "Gisele Solicitacao", "status": "concluido", "valor": 259.74, "descricao": "Registro sintético de solicitacao #7 (fábrica)", "origem": "synthetic", "projeto_id": "prj-3fc593a6cb", "referencia": "REF-74974", "prioridade": "baixa"}, {"id": 8, "codigo": "SOL-6928", "nome": "Hugo Solicitacao", "status": "ativo", "valor": 69.28, "descricao": "Registro sintético de solicitacao #8 (fábrica)", "origem": "synthetic", "projeto_id": "prj-3fc593a6cb", "referencia": "REF-05928", "prioridade": "baixa"}], "aprovacao": [{"id": 1, "codigo": "APR-1325", "nome": "Ana Aprovacao", "status": "pendente", "valor": 183.25, "descricao": "Registro sintético de aprovacao #1 (fábrica)", "origem": "synthetic", "projeto_id": "prj-3fc593a6cb"}, {"id": 2, "codigo": "APR-9124", "nome": "Bruno Aprovacao", "status": "ativo", "valor": 321.24, "descricao": "Registro sintético de aprovacao #2 (fábrica)", "origem": "synthetic", "projeto_id": "prj-3fc593a6cb"}, {"id": 3, "codigo": "APR-9282", "nome": "Carla Aprovacao", "status": "concluido", "valor": 72.82, "descricao": "Registro sintético de aprovacao #3 (fábrica)", "origem": "synthetic", "projeto_id": "prj-3fc593a6cb"}, {"id": 4, "codigo": "APR-3584", "nome": "Diego Aprovacao", "status": "ativo", "valor": 95.84, "descricao": "Registro sintético de aprovacao #4 (fábrica)", "origem": "synthetic", "projeto_id": "prj-3fc593a6cb"}, {"id": 5, "codigo": "APR-9644", "nome": "Elena Aprovacao", "status": "ativo", "valor": 76.44, "descricao": "Registro sintético de aprovacao #5 (fábrica)", "origem": "synthetic", "projeto_id": "prj-3fc593a6cb"}, {"id": 6, "codigo": "APR-2840", "nome": "Fábio Aprovacao", "status": "ativo", "valor": 168.4, "descricao": "Registro sintético de aprovacao #6 (fábrica)", "origem": "synthetic", "projeto_id": "prj-3fc593a6cb"}, {"id": 7, "codigo": "APR-3455", "nome": "Gisele Aprovacao", "status": "cancelado", "valor": 44.55, "descricao": "Registro sintético de aprovacao #7 (fábrica)", "origem": "synthetic", "projeto_id": "prj-3fc593a6cb"}, {"id": 8, "codigo": "APR-8955", "nome": "Hugo Aprovacao", "status": "cancelado", "valor": 439.55, "descricao": "Registro sintético de aprovacao #8 (fábrica)", "origem": "synthetic", "projeto_id": "prj-3fc593a6cb"}], "anexo": [{"id": 1, "codigo": "ANE-2471", "nome": "Ana Anexo", "status": "cancelado", "valor": 284.71, "descricao": "Registro sintético de anexo #1 (fábrica)", "origem": "synthetic", "projeto_id": "prj-3fc593a6cb"}, {"id": 2, "codigo": "ANE-3887", "nome": "Bruno Anexo", "status": "cancelado", "valor": 198.87, "descricao": "Registro sintético de anexo #2 (fábrica)", "origem": "synthetic", "projeto_id": "prj-3fc593a6cb"}, {"id": 3, "codigo": "ANE-4755", "nome": "Carla Anexo", "status": "cancelado", "valor": 277.55, "descricao": "Registro sintético de anexo #3 (fábrica)", "origem": "synthetic", "projeto_id": "prj-3fc593a6cb"}, {"id": 4, "codigo": "ANE-4015", "nome": "Diego Anexo", "status": "cancelado", "valor": 260.15, "descricao": "Registro sintético de anexo #4 (fábrica)", "origem": "synthetic", "projeto_id": "prj-3fc593a6cb"}, {"id": 5, "codigo": "ANE-9955", "nome": "Elena Anexo", "status": "cancelado", "valor": 199.55, "descricao": "Registro sintético de anexo #5 (fábrica)", "origem": "synthetic", "projeto_id": "prj-3fc593a6cb"}, {"id": 6, "codigo": "ANE-3032", "nome": "Fábio Anexo", "status": "ativo", "valor": 130.32, "descricao": "Registro sintético de anexo #6 (fábrica)", "origem": "synthetic", "projeto_id": "prj-3fc593a6cb"}, {"id": 7, "codigo": "ANE-6393", "nome": "Gisele Anexo", "status": "pendente", "valor": 143.93, "descricao": "Registro sintético de anexo #7 (fábrica)", "origem": "synthetic", "projeto_id": "prj-3fc593a6cb"}, {"id": 8, "codigo": "ANE-5941", "nome": "Hugo Anexo", "status": "pendente", "valor": 279.41, "descricao": "Registro sintético de anexo #8 (fábrica)", "origem": "synthetic", "projeto_id": "prj-3fc593a6cb"}]}''')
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
