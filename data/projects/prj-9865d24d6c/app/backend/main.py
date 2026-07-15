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

_SEED_EMBEDDED = json.loads(r'''{"colaborador": [{"id": 1, "codigo": "COL-6345", "nome": "Ana Colaborador", "status": "pendente", "valor": 213.45, "descricao": "Registro sintético de colaborador #1 (fábrica)", "origem": "synthetic", "projeto_id": "prj-9865d24d6c", "email": "ana.colaborador1@exemplo.local", "papel": "operador"}, {"id": 2, "codigo": "COL-8731", "nome": "Bruno Colaborador", "status": "cancelado", "valor": 127.31, "descricao": "Registro sintético de colaborador #2 (fábrica)", "origem": "synthetic", "projeto_id": "prj-9865d24d6c", "email": "bruno.colaborador2@exemplo.local", "papel": "usuario"}, {"id": 3, "codigo": "COL-1524", "nome": "Carla Colaborador", "status": "ativo", "valor": 465.24, "descricao": "Registro sintético de colaborador #3 (fábrica)", "origem": "synthetic", "projeto_id": "prj-9865d24d6c", "email": "carla.colaborador3@exemplo.local", "papel": "admin"}, {"id": 4, "codigo": "COL-8969", "nome": "Diego Colaborador", "status": "pendente", "valor": 239.69, "descricao": "Registro sintético de colaborador #4 (fábrica)", "origem": "synthetic", "projeto_id": "prj-9865d24d6c", "email": "diego.colaborador4@exemplo.local", "papel": "operador"}, {"id": 5, "codigo": "COL-3132", "nome": "Elena Colaborador", "status": "ativo", "valor": 451.32, "descricao": "Registro sintético de colaborador #5 (fábrica)", "origem": "synthetic", "projeto_id": "prj-9865d24d6c", "email": "elena.colaborador5@exemplo.local", "papel": "admin"}, {"id": 6, "codigo": "COL-9916", "nome": "Fábio Colaborador", "status": "ativo", "valor": 199.16, "descricao": "Registro sintético de colaborador #6 (fábrica)", "origem": "synthetic", "projeto_id": "prj-9865d24d6c", "email": "fábio.colaborador6@exemplo.local", "papel": "admin"}, {"id": 7, "codigo": "COL-4638", "nome": "Gisele Colaborador", "status": "concluido", "valor": 86.38, "descricao": "Registro sintético de colaborador #7 (fábrica)", "origem": "synthetic", "projeto_id": "prj-9865d24d6c", "email": "gisele.colaborador7@exemplo.local", "papel": "gestor"}, {"id": 8, "codigo": "COL-1602", "nome": "Hugo Colaborador", "status": "concluido", "valor": 96.02, "descricao": "Registro sintético de colaborador #8 (fábrica)", "origem": "synthetic", "projeto_id": "prj-9865d24d6c", "email": "hugo.colaborador8@exemplo.local", "papel": "gestor"}], "solicitacao": [{"id": 1, "codigo": "SOL-9782", "nome": "Ana Solicitacao", "status": "concluido", "valor": 17.82, "descricao": "Registro sintético de solicitacao #1 (fábrica)", "origem": "synthetic", "projeto_id": "prj-9865d24d6c", "referencia": "REF-00782", "prioridade": "media"}, {"id": 2, "codigo": "SOL-9538", "nome": "Bruno Solicitacao", "status": "concluido", "valor": 265.38, "descricao": "Registro sintético de solicitacao #2 (fábrica)", "origem": "synthetic", "projeto_id": "prj-9865d24d6c", "referencia": "REF-25538", "prioridade": "baixa"}, {"id": 3, "codigo": "SOL-7362", "nome": "Carla Solicitacao", "status": "concluido", "valor": 383.62, "descricao": "Registro sintético de solicitacao #3 (fábrica)", "origem": "synthetic", "projeto_id": "prj-9865d24d6c", "referencia": "REF-37362", "prioridade": "alta"}, {"id": 4, "codigo": "SOL-8314", "nome": "Diego Solicitacao", "status": "concluido", "valor": 483.14, "descricao": "Registro sintético de solicitacao #4 (fábrica)", "origem": "synthetic", "projeto_id": "prj-9865d24d6c", "referencia": "REF-47314", "prioridade": "baixa"}, {"id": 5, "codigo": "SOL-7901", "nome": "Elena Solicitacao", "status": "pendente", "valor": 259.01, "descricao": "Registro sintético de solicitacao #5 (fábrica)", "origem": "synthetic", "projeto_id": "prj-9865d24d6c", "referencia": "REF-74901", "prioridade": "media"}, {"id": 6, "codigo": "SOL-4023", "nome": "Fábio Solicitacao", "status": "cancelado", "valor": 140.23, "descricao": "Registro sintético de solicitacao #6 (fábrica)", "origem": "synthetic", "projeto_id": "prj-9865d24d6c", "referencia": "REF-63023", "prioridade": "alta"}, {"id": 7, "codigo": "SOL-1671", "nome": "Gisele Solicitacao", "status": "cancelado", "valor": 466.71, "descricao": "Registro sintético de solicitacao #7 (fábrica)", "origem": "synthetic", "projeto_id": "prj-9865d24d6c", "referencia": "REF-95671", "prioridade": "alta"}, {"id": 8, "codigo": "SOL-7973", "nome": "Hugo Solicitacao", "status": "pendente", "valor": 489.73, "descricao": "Registro sintético de solicitacao #8 (fábrica)", "origem": "synthetic", "projeto_id": "prj-9865d24d6c", "referencia": "REF-97973", "prioridade": "media"}], "aprovacao": [{"id": 1, "codigo": "APR-8978", "nome": "Ana Aprovacao", "status": "concluido", "valor": 19.78, "descricao": "Registro sintético de aprovacao #1 (fábrica)", "origem": "synthetic", "projeto_id": "prj-9865d24d6c"}, {"id": 2, "codigo": "APR-9471", "nome": "Bruno Aprovacao", "status": "cancelado", "valor": 304.71, "descricao": "Registro sintético de aprovacao #2 (fábrica)", "origem": "synthetic", "projeto_id": "prj-9865d24d6c"}, {"id": 3, "codigo": "APR-9991", "nome": "Carla Aprovacao", "status": "cancelado", "valor": 469.91, "descricao": "Registro sintético de aprovacao #3 (fábrica)", "origem": "synthetic", "projeto_id": "prj-9865d24d6c"}, {"id": 4, "codigo": "APR-1379", "nome": "Diego Aprovacao", "status": "cancelado", "valor": 423.79, "descricao": "Registro sintético de aprovacao #4 (fábrica)", "origem": "synthetic", "projeto_id": "prj-9865d24d6c"}, {"id": 5, "codigo": "APR-3464", "nome": "Elena Aprovacao", "status": "ativo", "valor": 434.64, "descricao": "Registro sintético de aprovacao #5 (fábrica)", "origem": "synthetic", "projeto_id": "prj-9865d24d6c"}, {"id": 6, "codigo": "APR-3748", "nome": "Fábio Aprovacao", "status": "ativo", "valor": 277.48, "descricao": "Registro sintético de aprovacao #6 (fábrica)", "origem": "synthetic", "projeto_id": "prj-9865d24d6c"}, {"id": 7, "codigo": "APR-3953", "nome": "Gisele Aprovacao", "status": "pendente", "valor": 29.53, "descricao": "Registro sintético de aprovacao #7 (fábrica)", "origem": "synthetic", "projeto_id": "prj-9865d24d6c"}, {"id": 8, "codigo": "APR-9715", "nome": "Hugo Aprovacao", "status": "cancelado", "valor": 437.15, "descricao": "Registro sintético de aprovacao #8 (fábrica)", "origem": "synthetic", "projeto_id": "prj-9865d24d6c"}], "anexo": [{"id": 1, "codigo": "ANE-4407", "nome": "Ana Anexo", "status": "cancelado", "valor": 134.07, "descricao": "Registro sintético de anexo #1 (fábrica)", "origem": "synthetic", "projeto_id": "prj-9865d24d6c"}, {"id": 2, "codigo": "ANE-3877", "nome": "Bruno Anexo", "status": "pendente", "valor": 338.77, "descricao": "Registro sintético de anexo #2 (fábrica)", "origem": "synthetic", "projeto_id": "prj-9865d24d6c"}, {"id": 3, "codigo": "ANE-8349", "nome": "Carla Anexo", "status": "pendente", "valor": 473.49, "descricao": "Registro sintético de anexo #3 (fábrica)", "origem": "synthetic", "projeto_id": "prj-9865d24d6c"}, {"id": 4, "codigo": "ANE-4665", "nome": "Diego Anexo", "status": "pendente", "valor": 306.65, "descricao": "Registro sintético de anexo #4 (fábrica)", "origem": "synthetic", "projeto_id": "prj-9865d24d6c"}, {"id": 5, "codigo": "ANE-5271", "nome": "Elena Anexo", "status": "cancelado", "valor": 52.71, "descricao": "Registro sintético de anexo #5 (fábrica)", "origem": "synthetic", "projeto_id": "prj-9865d24d6c"}, {"id": 6, "codigo": "ANE-6954", "nome": "Fábio Anexo", "status": "concluido", "valor": 109.54, "descricao": "Registro sintético de anexo #6 (fábrica)", "origem": "synthetic", "projeto_id": "prj-9865d24d6c"}, {"id": 7, "codigo": "ANE-2413", "nome": "Gisele Anexo", "status": "pendente", "valor": 334.13, "descricao": "Registro sintético de anexo #7 (fábrica)", "origem": "synthetic", "projeto_id": "prj-9865d24d6c"}, {"id": 8, "codigo": "ANE-4966", "nome": "Hugo Anexo", "status": "concluido", "valor": 69.66, "descricao": "Registro sintético de anexo #8 (fábrica)", "origem": "synthetic", "projeto_id": "prj-9865d24d6c"}]}''')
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
