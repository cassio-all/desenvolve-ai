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

_SEED_EMBEDDED = json.loads(r'''{"colaborador": [{"id": 1, "codigo": "COL-2648", "nome": "Ana Colaborador", "status": "ativo", "valor": 116.48, "descricao": "Registro sintético de colaborador #1 (fábrica)", "origem": "synthetic", "projeto_id": "prj-7ae2b9c11f", "email": "ana.colaborador1@exemplo.local", "papel": "admin"}, {"id": 2, "codigo": "COL-1452", "nome": "Bruno Colaborador", "status": "ativo", "valor": 74.52, "descricao": "Registro sintético de colaborador #2 (fábrica)", "origem": "synthetic", "projeto_id": "prj-7ae2b9c11f", "email": "bruno.colaborador2@exemplo.local", "papel": "admin"}, {"id": 3, "codigo": "COL-8363", "nome": "Carla Colaborador", "status": "cancelado", "valor": 163.63, "descricao": "Registro sintético de colaborador #3 (fábrica)", "origem": "synthetic", "projeto_id": "prj-7ae2b9c11f", "email": "carla.colaborador3@exemplo.local", "papel": "usuario"}, {"id": 4, "codigo": "COL-5216", "nome": "Diego Colaborador", "status": "ativo", "valor": 142.16, "descricao": "Registro sintético de colaborador #4 (fábrica)", "origem": "synthetic", "projeto_id": "prj-7ae2b9c11f", "email": "diego.colaborador4@exemplo.local", "papel": "admin"}, {"id": 5, "codigo": "COL-5009", "nome": "Elena Colaborador", "status": "pendente", "valor": 350.09, "descricao": "Registro sintético de colaborador #5 (fábrica)", "origem": "synthetic", "projeto_id": "prj-7ae2b9c11f", "email": "elena.colaborador5@exemplo.local", "papel": "operador"}, {"id": 6, "codigo": "COL-7098", "nome": "Fábio Colaborador", "status": "concluido", "valor": 20.98, "descricao": "Registro sintético de colaborador #6 (fábrica)", "origem": "synthetic", "projeto_id": "prj-7ae2b9c11f", "email": "fábio.colaborador6@exemplo.local", "papel": "gestor"}, {"id": 7, "codigo": "COL-6048", "nome": "Gisele Colaborador", "status": "ativo", "valor": 180.48, "descricao": "Registro sintético de colaborador #7 (fábrica)", "origem": "synthetic", "projeto_id": "prj-7ae2b9c11f", "email": "gisele.colaborador7@exemplo.local", "papel": "admin"}, {"id": 8, "codigo": "COL-7048", "nome": "Hugo Colaborador", "status": "ativo", "valor": 330.48, "descricao": "Registro sintético de colaborador #8 (fábrica)", "origem": "synthetic", "projeto_id": "prj-7ae2b9c11f", "email": "hugo.colaborador8@exemplo.local", "papel": "admin"}], "solicitacao": [{"id": 1, "codigo": "SOL-8222", "nome": "Ana Solicitacao", "status": "concluido", "valor": 482.22, "descricao": "Registro sintético de solicitacao #1 (fábrica)", "origem": "synthetic", "projeto_id": "prj-7ae2b9c11f", "referencia": "REF-97222", "prioridade": "media"}, {"id": 2, "codigo": "SOL-8899", "nome": "Bruno Solicitacao", "status": "cancelado", "valor": 488.99, "descricao": "Registro sintético de solicitacao #2 (fábrica)", "origem": "synthetic", "projeto_id": "prj-7ae2b9c11f", "referencia": "REF-47899", "prioridade": "baixa"}, {"id": 3, "codigo": "SOL-6470", "nome": "Carla Solicitacao", "status": "concluido", "valor": 444.7, "descricao": "Registro sintético de solicitacao #3 (fábrica)", "origem": "synthetic", "projeto_id": "prj-7ae2b9c11f", "referencia": "REF-93470", "prioridade": "media"}, {"id": 4, "codigo": "SOL-1281", "nome": "Diego Solicitacao", "status": "pendente", "valor": 112.81, "descricao": "Registro sintético de solicitacao #4 (fábrica)", "origem": "synthetic", "projeto_id": "prj-7ae2b9c11f", "referencia": "REF-60281", "prioridade": "alta"}, {"id": 5, "codigo": "SOL-1963", "nome": "Elena Solicitacao", "status": "cancelado", "valor": 239.63, "descricao": "Registro sintético de solicitacao #5 (fábrica)", "origem": "synthetic", "projeto_id": "prj-7ae2b9c11f", "referencia": "REF-22963", "prioridade": "baixa"}, {"id": 6, "codigo": "SOL-7722", "nome": "Fábio Solicitacao", "status": "concluido", "valor": 97.22, "descricao": "Registro sintético de solicitacao #6 (fábrica)", "origem": "synthetic", "projeto_id": "prj-7ae2b9c11f", "referencia": "REF-58722", "prioridade": "alta"}, {"id": 7, "codigo": "SOL-9365", "nome": "Gisele Solicitacao", "status": "pendente", "valor": 363.65, "descricao": "Registro sintético de solicitacao #7 (fábrica)", "origem": "synthetic", "projeto_id": "prj-7ae2b9c11f", "referencia": "REF-85365", "prioridade": "media"}, {"id": 8, "codigo": "SOL-2927", "nome": "Hugo Solicitacao", "status": "cancelado", "valor": 439.27, "descricao": "Registro sintético de solicitacao #8 (fábrica)", "origem": "synthetic", "projeto_id": "prj-7ae2b9c11f", "referencia": "REF-42927", "prioridade": "media"}], "aprovacao": [{"id": 1, "codigo": "APR-6235", "nome": "Ana Aprovacao", "status": "cancelado", "valor": 112.35, "descricao": "Registro sintético de aprovacao #1 (fábrica)", "origem": "synthetic", "projeto_id": "prj-7ae2b9c11f"}, {"id": 2, "codigo": "APR-5946", "nome": "Bruno Aprovacao", "status": "concluido", "valor": 39.46, "descricao": "Registro sintético de aprovacao #2 (fábrica)", "origem": "synthetic", "projeto_id": "prj-7ae2b9c11f"}, {"id": 3, "codigo": "APR-5766", "nome": "Carla Aprovacao", "status": "concluido", "valor": 257.66, "descricao": "Registro sintético de aprovacao #3 (fábrica)", "origem": "synthetic", "projeto_id": "prj-7ae2b9c11f"}, {"id": 4, "codigo": "APR-8787", "nome": "Diego Aprovacao", "status": "cancelado", "valor": 327.87, "descricao": "Registro sintético de aprovacao #4 (fábrica)", "origem": "synthetic", "projeto_id": "prj-7ae2b9c11f"}, {"id": 5, "codigo": "APR-5366", "nome": "Elena Aprovacao", "status": "concluido", "valor": 243.66, "descricao": "Registro sintético de aprovacao #5 (fábrica)", "origem": "synthetic", "projeto_id": "prj-7ae2b9c11f"}, {"id": 6, "codigo": "APR-6936", "nome": "Fábio Aprovacao", "status": "ativo", "valor": 239.36, "descricao": "Registro sintético de aprovacao #6 (fábrica)", "origem": "synthetic", "projeto_id": "prj-7ae2b9c11f"}, {"id": 7, "codigo": "APR-3481", "nome": "Gisele Aprovacao", "status": "pendente", "valor": 244.81, "descricao": "Registro sintético de aprovacao #7 (fábrica)", "origem": "synthetic", "projeto_id": "prj-7ae2b9c11f"}, {"id": 8, "codigo": "APR-7111", "nome": "Hugo Aprovacao", "status": "cancelado", "valor": 121.11, "descricao": "Registro sintético de aprovacao #8 (fábrica)", "origem": "synthetic", "projeto_id": "prj-7ae2b9c11f"}], "anexo": [{"id": 1, "codigo": "ANE-4432", "nome": "Ana Anexo", "status": "ativo", "valor": 94.32, "descricao": "Registro sintético de anexo #1 (fábrica)", "origem": "synthetic", "projeto_id": "prj-7ae2b9c11f"}, {"id": 2, "codigo": "ANE-2306", "nome": "Bruno Anexo", "status": "concluido", "valor": 403.06, "descricao": "Registro sintético de anexo #2 (fábrica)", "origem": "synthetic", "projeto_id": "prj-7ae2b9c11f"}, {"id": 3, "codigo": "ANE-4429", "nome": "Carla Anexo", "status": "pendente", "valor": 224.29, "descricao": "Registro sintético de anexo #3 (fábrica)", "origem": "synthetic", "projeto_id": "prj-7ae2b9c11f"}, {"id": 4, "codigo": "ANE-7344", "nome": "Diego Anexo", "status": "ativo", "valor": 453.44, "descricao": "Registro sintético de anexo #4 (fábrica)", "origem": "synthetic", "projeto_id": "prj-7ae2b9c11f"}, {"id": 5, "codigo": "ANE-4388", "nome": "Elena Anexo", "status": "ativo", "valor": 173.88, "descricao": "Registro sintético de anexo #5 (fábrica)", "origem": "synthetic", "projeto_id": "prj-7ae2b9c11f"}, {"id": 6, "codigo": "ANE-4811", "nome": "Fábio Anexo", "status": "cancelado", "valor": 68.11, "descricao": "Registro sintético de anexo #6 (fábrica)", "origem": "synthetic", "projeto_id": "prj-7ae2b9c11f"}, {"id": 7, "codigo": "ANE-2741", "nome": "Gisele Anexo", "status": "pendente", "valor": 357.41, "descricao": "Registro sintético de anexo #7 (fábrica)", "origem": "synthetic", "projeto_id": "prj-7ae2b9c11f"}, {"id": 8, "codigo": "ANE-4807", "nome": "Hugo Anexo", "status": "cancelado", "valor": 508.07, "descricao": "Registro sintético de anexo #8 (fábrica)", "origem": "synthetic", "projeto_id": "prj-7ae2b9c11f"}]}''')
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
