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

_SEED_EMBEDDED = json.loads(r'''{"colaborador": [{"id": 1, "codigo": "COL-4149", "nome": "Ana Colaborador", "status": "pendente", "valor": 481.49, "descricao": "Registro sintético de colaborador #1 (fábrica)", "origem": "synthetic", "projeto_id": "prj-f8b5c4dab0", "email": "ana.colaborador1@exemplo.local", "papel": "operador"}, {"id": 2, "codigo": "COL-6855", "nome": "Bruno Colaborador", "status": "cancelado", "valor": 238.55, "descricao": "Registro sintético de colaborador #2 (fábrica)", "origem": "synthetic", "projeto_id": "prj-f8b5c4dab0", "email": "bruno.colaborador2@exemplo.local", "papel": "usuario"}, {"id": 3, "codigo": "COL-5975", "nome": "Carla Colaborador", "status": "cancelado", "valor": 109.75, "descricao": "Registro sintético de colaborador #3 (fábrica)", "origem": "synthetic", "projeto_id": "prj-f8b5c4dab0", "email": "carla.colaborador3@exemplo.local", "papel": "usuario"}, {"id": 4, "codigo": "COL-7447", "nome": "Diego Colaborador", "status": "cancelado", "valor": 324.47, "descricao": "Registro sintético de colaborador #4 (fábrica)", "origem": "synthetic", "projeto_id": "prj-f8b5c4dab0", "email": "diego.colaborador4@exemplo.local", "papel": "usuario"}, {"id": 5, "codigo": "COL-5889", "nome": "Elena Colaborador", "status": "pendente", "valor": 128.89, "descricao": "Registro sintético de colaborador #5 (fábrica)", "origem": "synthetic", "projeto_id": "prj-f8b5c4dab0", "email": "elena.colaborador5@exemplo.local", "papel": "operador"}, {"id": 6, "codigo": "COL-5799", "nome": "Fábio Colaborador", "status": "cancelado", "valor": 117.99, "descricao": "Registro sintético de colaborador #6 (fábrica)", "origem": "synthetic", "projeto_id": "prj-f8b5c4dab0", "email": "fábio.colaborador6@exemplo.local", "papel": "usuario"}, {"id": 7, "codigo": "COL-5050", "nome": "Gisele Colaborador", "status": "concluido", "valor": 180.5, "descricao": "Registro sintético de colaborador #7 (fábrica)", "origem": "synthetic", "projeto_id": "prj-f8b5c4dab0", "email": "gisele.colaborador7@exemplo.local", "papel": "gestor"}, {"id": 8, "codigo": "COL-4141", "nome": "Hugo Colaborador", "status": "pendente", "valor": 131.41, "descricao": "Registro sintético de colaborador #8 (fábrica)", "origem": "synthetic", "projeto_id": "prj-f8b5c4dab0", "email": "hugo.colaborador8@exemplo.local", "papel": "operador"}], "solicitacao": [{"id": 1, "codigo": "SOL-2517", "nome": "Ana Solicitacao", "status": "pendente", "valor": 185.17, "descricao": "Registro sintético de solicitacao #1 (fábrica)", "origem": "synthetic", "projeto_id": "prj-f8b5c4dab0", "referencia": "REF-67517", "prioridade": "alta"}, {"id": 2, "codigo": "SOL-6764", "nome": "Bruno Solicitacao", "status": "ativo", "valor": 237.64, "descricao": "Registro sintético de solicitacao #2 (fábrica)", "origem": "synthetic", "projeto_id": "prj-f8b5c4dab0", "referencia": "REF-72764", "prioridade": "media"}, {"id": 3, "codigo": "SOL-5774", "nome": "Carla Solicitacao", "status": "concluido", "valor": 337.74, "descricao": "Registro sintético de solicitacao #3 (fábrica)", "origem": "synthetic", "projeto_id": "prj-f8b5c4dab0", "referencia": "REF-32774", "prioridade": "media"}, {"id": 4, "codigo": "SOL-3615", "nome": "Diego Solicitacao", "status": "cancelado", "valor": 456.15, "descricao": "Registro sintético de solicitacao #4 (fábrica)", "origem": "synthetic", "projeto_id": "prj-f8b5c4dab0", "referencia": "REF-44615", "prioridade": "alta"}, {"id": 5, "codigo": "SOL-1588", "nome": "Elena Solicitacao", "status": "ativo", "valor": 405.88, "descricao": "Registro sintético de solicitacao #5 (fábrica)", "origem": "synthetic", "projeto_id": "prj-f8b5c4dab0", "referencia": "REF-39588", "prioridade": "baixa"}, {"id": 6, "codigo": "SOL-4214", "nome": "Fábio Solicitacao", "status": "concluido", "valor": 52.14, "descricao": "Registro sintético de solicitacao #6 (fábrica)", "origem": "synthetic", "projeto_id": "prj-f8b5c4dab0", "referencia": "REF-54214", "prioridade": "media"}, {"id": 7, "codigo": "SOL-7455", "nome": "Gisele Solicitacao", "status": "cancelado", "valor": 294.55, "descricao": "Registro sintético de solicitacao #7 (fábrica)", "origem": "synthetic", "projeto_id": "prj-f8b5c4dab0", "referencia": "REF-78455", "prioridade": "alta"}, {"id": 8, "codigo": "SOL-8775", "nome": "Hugo Solicitacao", "status": "cancelado", "valor": 337.75, "descricao": "Registro sintético de solicitacao #8 (fábrica)", "origem": "synthetic", "projeto_id": "prj-f8b5c4dab0", "referencia": "REF-32775", "prioridade": "alta"}], "aprovacao": [{"id": 1, "codigo": "APR-5259", "nome": "Ana Aprovacao", "status": "cancelado", "valor": 72.59, "descricao": "Registro sintético de aprovacao #1 (fábrica)", "origem": "synthetic", "projeto_id": "prj-f8b5c4dab0"}, {"id": 2, "codigo": "APR-1426", "nome": "Bruno Aprovacao", "status": "concluido", "valor": 104.26, "descricao": "Registro sintético de aprovacao #2 (fábrica)", "origem": "synthetic", "projeto_id": "prj-f8b5c4dab0"}, {"id": 3, "codigo": "APR-4754", "nome": "Carla Aprovacao", "status": "concluido", "valor": 27.54, "descricao": "Registro sintético de aprovacao #3 (fábrica)", "origem": "synthetic", "projeto_id": "prj-f8b5c4dab0"}, {"id": 4, "codigo": "APR-3174", "nome": "Diego Aprovacao", "status": "concluido", "valor": 441.74, "descricao": "Registro sintético de aprovacao #4 (fábrica)", "origem": "synthetic", "projeto_id": "prj-f8b5c4dab0"}, {"id": 5, "codigo": "APR-7066", "nome": "Elena Aprovacao", "status": "concluido", "valor": 260.66, "descricao": "Registro sintético de aprovacao #5 (fábrica)", "origem": "synthetic", "projeto_id": "prj-f8b5c4dab0"}, {"id": 6, "codigo": "APR-7603", "nome": "Fábio Aprovacao", "status": "cancelado", "valor": 196.03, "descricao": "Registro sintético de aprovacao #6 (fábrica)", "origem": "synthetic", "projeto_id": "prj-f8b5c4dab0"}, {"id": 7, "codigo": "APR-7583", "nome": "Gisele Aprovacao", "status": "cancelado", "valor": 165.83, "descricao": "Registro sintético de aprovacao #7 (fábrica)", "origem": "synthetic", "projeto_id": "prj-f8b5c4dab0"}, {"id": 8, "codigo": "APR-3826", "nome": "Hugo Aprovacao", "status": "concluido", "valor": 128.26, "descricao": "Registro sintético de aprovacao #8 (fábrica)", "origem": "synthetic", "projeto_id": "prj-f8b5c4dab0"}], "anexo": [{"id": 1, "codigo": "ANE-3422", "nome": "Ana Anexo", "status": "concluido", "valor": 64.22, "descricao": "Registro sintético de anexo #1 (fábrica)", "origem": "synthetic", "projeto_id": "prj-f8b5c4dab0"}, {"id": 2, "codigo": "ANE-5631", "nome": "Bruno Anexo", "status": "cancelado", "valor": 446.31, "descricao": "Registro sintético de anexo #2 (fábrica)", "origem": "synthetic", "projeto_id": "prj-f8b5c4dab0"}, {"id": 3, "codigo": "ANE-1703", "nome": "Carla Anexo", "status": "cancelado", "valor": 247.03, "descricao": "Registro sintético de anexo #3 (fábrica)", "origem": "synthetic", "projeto_id": "prj-f8b5c4dab0"}, {"id": 4, "codigo": "ANE-1043", "nome": "Diego Anexo", "status": "cancelado", "valor": 280.43, "descricao": "Registro sintético de anexo #4 (fábrica)", "origem": "synthetic", "projeto_id": "prj-f8b5c4dab0"}, {"id": 5, "codigo": "ANE-4047", "nome": "Elena Anexo", "status": "cancelado", "valor": 350.47, "descricao": "Registro sintético de anexo #5 (fábrica)", "origem": "synthetic", "projeto_id": "prj-f8b5c4dab0"}, {"id": 6, "codigo": "ANE-1122", "nome": "Fábio Anexo", "status": "concluido", "valor": 41.22, "descricao": "Registro sintético de anexo #6 (fábrica)", "origem": "synthetic", "projeto_id": "prj-f8b5c4dab0"}, {"id": 7, "codigo": "ANE-5397", "nome": "Gisele Anexo", "status": "pendente", "valor": 183.97, "descricao": "Registro sintético de anexo #7 (fábrica)", "origem": "synthetic", "projeto_id": "prj-f8b5c4dab0"}, {"id": 8, "codigo": "ANE-5166", "nome": "Hugo Anexo", "status": "concluido", "valor": 401.66, "descricao": "Registro sintético de anexo #8 (fábrica)", "origem": "synthetic", "projeto_id": "prj-f8b5c4dab0"}]}''')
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
