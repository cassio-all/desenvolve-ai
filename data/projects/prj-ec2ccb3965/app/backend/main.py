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

_SEED_EMBEDDED = json.loads(r'''{"colaborador": [{"id": 1, "codigo": "COL-9870", "nome": "Ana Colaborador", "status": "concluido", "valor": 28.7, "descricao": "Registro sintético de colaborador #1 (fábrica)", "origem": "synthetic", "projeto_id": "prj-ec2ccb3965", "email": "ana.colaborador1@exemplo.local", "papel": "gestor"}, {"id": 2, "codigo": "COL-7436", "nome": "Bruno Colaborador", "status": "ativo", "valor": 134.36, "descricao": "Registro sintético de colaborador #2 (fábrica)", "origem": "synthetic", "projeto_id": "prj-ec2ccb3965", "email": "bruno.colaborador2@exemplo.local", "papel": "admin"}, {"id": 3, "codigo": "COL-7378", "nome": "Carla Colaborador", "status": "concluido", "valor": 183.78, "descricao": "Registro sintético de colaborador #3 (fábrica)", "origem": "synthetic", "projeto_id": "prj-ec2ccb3965", "email": "carla.colaborador3@exemplo.local", "papel": "gestor"}, {"id": 4, "codigo": "COL-8915", "nome": "Diego Colaborador", "status": "cancelado", "valor": 279.15, "descricao": "Registro sintético de colaborador #4 (fábrica)", "origem": "synthetic", "projeto_id": "prj-ec2ccb3965", "email": "diego.colaborador4@exemplo.local", "papel": "usuario"}, {"id": 5, "codigo": "COL-6430", "nome": "Elena Colaborador", "status": "concluido", "valor": 314.3, "descricao": "Registro sintético de colaborador #5 (fábrica)", "origem": "synthetic", "projeto_id": "prj-ec2ccb3965", "email": "elena.colaborador5@exemplo.local", "papel": "gestor"}, {"id": 6, "codigo": "COL-2277", "nome": "Fábio Colaborador", "status": "pendente", "valor": 212.77, "descricao": "Registro sintético de colaborador #6 (fábrica)", "origem": "synthetic", "projeto_id": "prj-ec2ccb3965", "email": "fábio.colaborador6@exemplo.local", "papel": "operador"}, {"id": 7, "codigo": "COL-8301", "nome": "Gisele Colaborador", "status": "pendente", "valor": 243.01, "descricao": "Registro sintético de colaborador #7 (fábrica)", "origem": "synthetic", "projeto_id": "prj-ec2ccb3965", "email": "gisele.colaborador7@exemplo.local", "papel": "operador"}, {"id": 8, "codigo": "COL-7066", "nome": "Hugo Colaborador", "status": "concluido", "valor": 20.66, "descricao": "Registro sintético de colaborador #8 (fábrica)", "origem": "synthetic", "projeto_id": "prj-ec2ccb3965", "email": "hugo.colaborador8@exemplo.local", "papel": "gestor"}], "solicitacao": [{"id": 1, "codigo": "SOL-9248", "nome": "Ana Solicitacao", "status": "ativo", "valor": 422.48, "descricao": "Registro sintético de solicitacao #1 (fábrica)", "origem": "synthetic", "projeto_id": "prj-ec2ccb3965", "referencia": "REF-41248", "prioridade": "media"}, {"id": 2, "codigo": "SOL-2260", "nome": "Bruno Solicitacao", "status": "ativo", "valor": 452.6, "descricao": "Registro sintético de solicitacao #2 (fábrica)", "origem": "synthetic", "projeto_id": "prj-ec2ccb3965", "referencia": "REF-44260", "prioridade": "baixa"}, {"id": 3, "codigo": "SOL-1885", "nome": "Carla Solicitacao", "status": "pendente", "valor": 398.85, "descricao": "Registro sintético de solicitacao #3 (fábrica)", "origem": "synthetic", "projeto_id": "prj-ec2ccb3965", "referencia": "REF-38885", "prioridade": "baixa"}, {"id": 4, "codigo": "SOL-1118", "nome": "Diego Solicitacao", "status": "concluido", "valor": 501.18, "descricao": "Registro sintético de solicitacao #4 (fábrica)", "origem": "synthetic", "projeto_id": "prj-ec2ccb3965", "referencia": "REF-99118", "prioridade": "media"}, {"id": 5, "codigo": "SOL-4809", "nome": "Elena Solicitacao", "status": "pendente", "valor": 248.09, "descricao": "Registro sintético de solicitacao #5 (fábrica)", "origem": "synthetic", "projeto_id": "prj-ec2ccb3965", "referencia": "REF-73809", "prioridade": "alta"}, {"id": 6, "codigo": "SOL-7065", "nome": "Fábio Solicitacao", "status": "pendente", "valor": 470.65, "descricao": "Registro sintético de solicitacao #6 (fábrica)", "origem": "synthetic", "projeto_id": "prj-ec2ccb3965", "referencia": "REF-96065", "prioridade": "alta"}, {"id": 7, "codigo": "SOL-3963", "nome": "Gisele Solicitacao", "status": "cancelado", "valor": 339.63, "descricao": "Registro sintético de solicitacao #7 (fábrica)", "origem": "synthetic", "projeto_id": "prj-ec2ccb3965", "referencia": "REF-32963", "prioridade": "alta"}, {"id": 8, "codigo": "SOL-5328", "nome": "Hugo Solicitacao", "status": "ativo", "valor": 453.28, "descricao": "Registro sintético de solicitacao #8 (fábrica)", "origem": "synthetic", "projeto_id": "prj-ec2ccb3965", "referencia": "REF-94328", "prioridade": "alta"}], "aprovacao": [{"id": 1, "codigo": "APR-8759", "nome": "Ana Aprovacao", "status": "cancelado", "valor": 407.59, "descricao": "Registro sintético de aprovacao #1 (fábrica)", "origem": "synthetic", "projeto_id": "prj-ec2ccb3965"}, {"id": 2, "codigo": "APR-8737", "nome": "Bruno Aprovacao", "status": "pendente", "valor": 407.37, "descricao": "Registro sintético de aprovacao #2 (fábrica)", "origem": "synthetic", "projeto_id": "prj-ec2ccb3965"}, {"id": 3, "codigo": "APR-4592", "nome": "Carla Aprovacao", "status": "ativo", "valor": 265.92, "descricao": "Registro sintético de aprovacao #3 (fábrica)", "origem": "synthetic", "projeto_id": "prj-ec2ccb3965"}, {"id": 4, "codigo": "APR-8192", "nome": "Diego Aprovacao", "status": "ativo", "valor": 491.92, "descricao": "Registro sintético de aprovacao #4 (fábrica)", "origem": "synthetic", "projeto_id": "prj-ec2ccb3965"}, {"id": 5, "codigo": "APR-3740", "nome": "Elena Aprovacao", "status": "ativo", "valor": 407.4, "descricao": "Registro sintético de aprovacao #5 (fábrica)", "origem": "synthetic", "projeto_id": "prj-ec2ccb3965"}, {"id": 6, "codigo": "APR-8760", "nome": "Fábio Aprovacao", "status": "ativo", "valor": 207.6, "descricao": "Registro sintético de aprovacao #6 (fábrica)", "origem": "synthetic", "projeto_id": "prj-ec2ccb3965"}, {"id": 7, "codigo": "APR-1604", "nome": "Gisele Aprovacao", "status": "ativo", "valor": 16.04, "descricao": "Registro sintético de aprovacao #7 (fábrica)", "origem": "synthetic", "projeto_id": "prj-ec2ccb3965"}, {"id": 8, "codigo": "APR-8957", "nome": "Hugo Aprovacao", "status": "pendente", "valor": 229.57, "descricao": "Registro sintético de aprovacao #8 (fábrica)", "origem": "synthetic", "projeto_id": "prj-ec2ccb3965"}], "anexo": [{"id": 1, "codigo": "ANE-5206", "nome": "Ana Anexo", "status": "concluido", "valor": 342.06, "descricao": "Registro sintético de anexo #1 (fábrica)", "origem": "synthetic", "projeto_id": "prj-ec2ccb3965"}, {"id": 2, "codigo": "ANE-3154", "nome": "Bruno Anexo", "status": "concluido", "valor": 191.54, "descricao": "Registro sintético de anexo #2 (fábrica)", "origem": "synthetic", "projeto_id": "prj-ec2ccb3965"}, {"id": 3, "codigo": "ANE-7302", "nome": "Carla Anexo", "status": "concluido", "valor": 113.02, "descricao": "Registro sintético de anexo #3 (fábrica)", "origem": "synthetic", "projeto_id": "prj-ec2ccb3965"}, {"id": 4, "codigo": "ANE-1896", "nome": "Diego Anexo", "status": "ativo", "valor": 138.96, "descricao": "Registro sintético de anexo #4 (fábrica)", "origem": "synthetic", "projeto_id": "prj-ec2ccb3965"}, {"id": 5, "codigo": "ANE-2109", "nome": "Elena Anexo", "status": "pendente", "valor": 171.09, "descricao": "Registro sintético de anexo #5 (fábrica)", "origem": "synthetic", "projeto_id": "prj-ec2ccb3965"}, {"id": 6, "codigo": "ANE-9762", "nome": "Fábio Anexo", "status": "concluido", "valor": 157.62, "descricao": "Registro sintético de anexo #6 (fábrica)", "origem": "synthetic", "projeto_id": "prj-ec2ccb3965"}, {"id": 7, "codigo": "ANE-8087", "nome": "Gisele Anexo", "status": "cancelado", "valor": 280.87, "descricao": "Registro sintético de anexo #7 (fábrica)", "origem": "synthetic", "projeto_id": "prj-ec2ccb3965"}, {"id": 8, "codigo": "ANE-1008", "nome": "Hugo Anexo", "status": "ativo", "valor": 150.08, "descricao": "Registro sintético de anexo #8 (fábrica)", "origem": "synthetic", "projeto_id": "prj-ec2ccb3965"}]}''')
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
