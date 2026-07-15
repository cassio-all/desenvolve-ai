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

_SEED_EMBEDDED = json.loads(r'''{"colaborador": [{"id": 1, "codigo": "COL-8769", "nome": "Ana Colaborador", "status": "pendente", "valor": 117.69, "descricao": "Registro sintético de colaborador #1 (fábrica)", "origem": "synthetic", "projeto_id": "prj-43122f293f", "email": "ana.colaborador1@exemplo.local", "papel": "operador"}, {"id": 2, "codigo": "COL-2701", "nome": "Bruno Colaborador", "status": "pendente", "valor": 267.01, "descricao": "Registro sintético de colaborador #2 (fábrica)", "origem": "synthetic", "projeto_id": "prj-43122f293f", "email": "bruno.colaborador2@exemplo.local", "papel": "operador"}, {"id": 3, "codigo": "COL-1141", "nome": "Carla Colaborador", "status": "pendente", "valor": 121.41, "descricao": "Registro sintético de colaborador #3 (fábrica)", "origem": "synthetic", "projeto_id": "prj-43122f293f", "email": "carla.colaborador3@exemplo.local", "papel": "operador"}, {"id": 4, "codigo": "COL-8163", "nome": "Diego Colaborador", "status": "cancelado", "valor": 481.63, "descricao": "Registro sintético de colaborador #4 (fábrica)", "origem": "synthetic", "projeto_id": "prj-43122f293f", "email": "diego.colaborador4@exemplo.local", "papel": "usuario"}, {"id": 5, "codigo": "COL-8744", "nome": "Elena Colaborador", "status": "ativo", "valor": 137.44, "descricao": "Registro sintético de colaborador #5 (fábrica)", "origem": "synthetic", "projeto_id": "prj-43122f293f", "email": "elena.colaborador5@exemplo.local", "papel": "admin"}, {"id": 6, "codigo": "COL-3153", "nome": "Fábio Colaborador", "status": "pendente", "valor": 21.53, "descricao": "Registro sintético de colaborador #6 (fábrica)", "origem": "synthetic", "projeto_id": "prj-43122f293f", "email": "fábio.colaborador6@exemplo.local", "papel": "operador"}, {"id": 7, "codigo": "COL-8926", "nome": "Gisele Colaborador", "status": "concluido", "valor": 149.26, "descricao": "Registro sintético de colaborador #7 (fábrica)", "origem": "synthetic", "projeto_id": "prj-43122f293f", "email": "gisele.colaborador7@exemplo.local", "papel": "gestor"}, {"id": 8, "codigo": "COL-8633", "nome": "Hugo Colaborador", "status": "pendente", "valor": 66.33, "descricao": "Registro sintético de colaborador #8 (fábrica)", "origem": "synthetic", "projeto_id": "prj-43122f293f", "email": "hugo.colaborador8@exemplo.local", "papel": "operador"}], "solicitacao": [{"id": 1, "codigo": "SOL-2633", "nome": "Ana Solicitacao", "status": "pendente", "valor": 316.33, "descricao": "Registro sintético de solicitacao #1 (fábrica)", "origem": "synthetic", "projeto_id": "prj-43122f293f", "referencia": "REF-80633", "prioridade": "media"}, {"id": 2, "codigo": "SOL-8878", "nome": "Bruno Solicitacao", "status": "concluido", "valor": 98.78, "descricao": "Registro sintético de solicitacao #2 (fábrica)", "origem": "synthetic", "projeto_id": "prj-43122f293f", "referencia": "REF-58878", "prioridade": "baixa"}, {"id": 3, "codigo": "SOL-3349", "nome": "Carla Solicitacao", "status": "pendente", "valor": 433.49, "descricao": "Registro sintético de solicitacao #3 (fábrica)", "origem": "synthetic", "projeto_id": "prj-43122f293f", "referencia": "REF-92349", "prioridade": "baixa"}, {"id": 4, "codigo": "SOL-9857", "nome": "Diego Solicitacao", "status": "pendente", "valor": 218.57, "descricao": "Registro sintético de solicitacao #4 (fábrica)", "origem": "synthetic", "projeto_id": "prj-43122f293f", "referencia": "REF-70857", "prioridade": "media"}, {"id": 5, "codigo": "SOL-7316", "nome": "Elena Solicitacao", "status": "ativo", "valor": 433.16, "descricao": "Registro sintético de solicitacao #5 (fábrica)", "origem": "synthetic", "projeto_id": "prj-43122f293f", "referencia": "REF-42316", "prioridade": "media"}, {"id": 6, "codigo": "SOL-1160", "nome": "Fábio Solicitacao", "status": "ativo", "valor": 91.6, "descricao": "Registro sintético de solicitacao #6 (fábrica)", "origem": "synthetic", "projeto_id": "prj-43122f293f", "referencia": "REF-08160", "prioridade": "media"}, {"id": 7, "codigo": "SOL-8324", "nome": "Gisele Solicitacao", "status": "ativo", "valor": 73.24, "descricao": "Registro sintético de solicitacao #7 (fábrica)", "origem": "synthetic", "projeto_id": "prj-43122f293f", "referencia": "REF-56324", "prioridade": "media"}, {"id": 8, "codigo": "SOL-9342", "nome": "Hugo Solicitacao", "status": "concluido", "valor": 353.42, "descricao": "Registro sintético de solicitacao #8 (fábrica)", "origem": "synthetic", "projeto_id": "prj-43122f293f", "referencia": "REF-34342", "prioridade": "alta"}], "aprovacao": [{"id": 1, "codigo": "APR-9393", "nome": "Ana Aprovacao", "status": "pendente", "valor": 323.93, "descricao": "Registro sintético de aprovacao #1 (fábrica)", "origem": "synthetic", "projeto_id": "prj-43122f293f"}, {"id": 2, "codigo": "APR-6707", "nome": "Bruno Aprovacao", "status": "cancelado", "valor": 77.07, "descricao": "Registro sintético de aprovacao #2 (fábrica)", "origem": "synthetic", "projeto_id": "prj-43122f293f"}, {"id": 3, "codigo": "APR-4974", "nome": "Carla Aprovacao", "status": "concluido", "valor": 49.74, "descricao": "Registro sintético de aprovacao #3 (fábrica)", "origem": "synthetic", "projeto_id": "prj-43122f293f"}, {"id": 4, "codigo": "APR-7663", "nome": "Diego Aprovacao", "status": "cancelado", "valor": 356.63, "descricao": "Registro sintético de aprovacao #4 (fábrica)", "origem": "synthetic", "projeto_id": "prj-43122f293f"}, {"id": 5, "codigo": "APR-8394", "nome": "Elena Aprovacao", "status": "concluido", "valor": 133.94, "descricao": "Registro sintético de aprovacao #5 (fábrica)", "origem": "synthetic", "projeto_id": "prj-43122f293f"}, {"id": 6, "codigo": "APR-4451", "nome": "Fábio Aprovacao", "status": "cancelado", "valor": 464.51, "descricao": "Registro sintético de aprovacao #6 (fábrica)", "origem": "synthetic", "projeto_id": "prj-43122f293f"}, {"id": 7, "codigo": "APR-3696", "nome": "Gisele Aprovacao", "status": "ativo", "valor": 286.96, "descricao": "Registro sintético de aprovacao #7 (fábrica)", "origem": "synthetic", "projeto_id": "prj-43122f293f"}, {"id": 8, "codigo": "APR-4580", "nome": "Hugo Aprovacao", "status": "ativo", "valor": 505.8, "descricao": "Registro sintético de aprovacao #8 (fábrica)", "origem": "synthetic", "projeto_id": "prj-43122f293f"}], "anexo": [{"id": 1, "codigo": "ANE-4071", "nome": "Ana Anexo", "status": "cancelado", "valor": 330.71, "descricao": "Registro sintético de anexo #1 (fábrica)", "origem": "synthetic", "projeto_id": "prj-43122f293f"}, {"id": 2, "codigo": "ANE-1017", "nome": "Bruno Anexo", "status": "pendente", "valor": 410.17, "descricao": "Registro sintético de anexo #2 (fábrica)", "origem": "synthetic", "projeto_id": "prj-43122f293f"}, {"id": 3, "codigo": "ANE-1426", "nome": "Carla Anexo", "status": "concluido", "valor": 394.26, "descricao": "Registro sintético de anexo #3 (fábrica)", "origem": "synthetic", "projeto_id": "prj-43122f293f"}, {"id": 4, "codigo": "ANE-8611", "nome": "Diego Anexo", "status": "cancelado", "valor": 386.11, "descricao": "Registro sintético de anexo #4 (fábrica)", "origem": "synthetic", "projeto_id": "prj-43122f293f"}, {"id": 5, "codigo": "ANE-4817", "nome": "Elena Anexo", "status": "pendente", "valor": 238.17, "descricao": "Registro sintético de anexo #5 (fábrica)", "origem": "synthetic", "projeto_id": "prj-43122f293f"}, {"id": 6, "codigo": "ANE-7751", "nome": "Fábio Anexo", "status": "cancelado", "valor": 357.51, "descricao": "Registro sintético de anexo #6 (fábrica)", "origem": "synthetic", "projeto_id": "prj-43122f293f"}, {"id": 7, "codigo": "ANE-2016", "nome": "Gisele Anexo", "status": "ativo", "valor": 330.16, "descricao": "Registro sintético de anexo #7 (fábrica)", "origem": "synthetic", "projeto_id": "prj-43122f293f"}, {"id": 8, "codigo": "ANE-5265", "nome": "Hugo Anexo", "status": "pendente", "valor": 202.65, "descricao": "Registro sintético de anexo #8 (fábrica)", "origem": "synthetic", "projeto_id": "prj-43122f293f"}]}''')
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
