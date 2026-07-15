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

_SEED_EMBEDDED = json.loads(r'''{"colaborador": [{"id": 1, "codigo": "COL-2285", "nome": "Ana Colaborador", "status": "pendente", "valor": 252.85, "descricao": "Registro sintético de colaborador #1 (fábrica)", "origem": "synthetic", "projeto_id": "prj-e2f71f357c", "email": "ana.colaborador1@exemplo.local", "papel": "operador"}, {"id": 2, "codigo": "COL-5482", "nome": "Bruno Colaborador", "status": "concluido", "valor": 414.82, "descricao": "Registro sintético de colaborador #2 (fábrica)", "origem": "synthetic", "projeto_id": "prj-e2f71f357c", "email": "bruno.colaborador2@exemplo.local", "papel": "gestor"}, {"id": 3, "codigo": "COL-6464", "nome": "Carla Colaborador", "status": "ativo", "valor": 94.64, "descricao": "Registro sintético de colaborador #3 (fábrica)", "origem": "synthetic", "projeto_id": "prj-e2f71f357c", "email": "carla.colaborador3@exemplo.local", "papel": "admin"}, {"id": 4, "codigo": "COL-5660", "nome": "Diego Colaborador", "status": "ativo", "valor": 126.6, "descricao": "Registro sintético de colaborador #4 (fábrica)", "origem": "synthetic", "projeto_id": "prj-e2f71f357c", "email": "diego.colaborador4@exemplo.local", "papel": "admin"}, {"id": 5, "codigo": "COL-7703", "nome": "Elena Colaborador", "status": "cancelado", "valor": 447.03, "descricao": "Registro sintético de colaborador #5 (fábrica)", "origem": "synthetic", "projeto_id": "prj-e2f71f357c", "email": "elena.colaborador5@exemplo.local", "papel": "usuario"}, {"id": 6, "codigo": "COL-9869", "nome": "Fábio Colaborador", "status": "pendente", "valor": 218.69, "descricao": "Registro sintético de colaborador #6 (fábrica)", "origem": "synthetic", "projeto_id": "prj-e2f71f357c", "email": "fábio.colaborador6@exemplo.local", "papel": "operador"}, {"id": 7, "codigo": "COL-8863", "nome": "Gisele Colaborador", "status": "cancelado", "valor": 468.63, "descricao": "Registro sintético de colaborador #7 (fábrica)", "origem": "synthetic", "projeto_id": "prj-e2f71f357c", "email": "gisele.colaborador7@exemplo.local", "papel": "usuario"}, {"id": 8, "codigo": "COL-1379", "nome": "Hugo Colaborador", "status": "cancelado", "valor": 343.79, "descricao": "Registro sintético de colaborador #8 (fábrica)", "origem": "synthetic", "projeto_id": "prj-e2f71f357c", "email": "hugo.colaborador8@exemplo.local", "papel": "usuario"}], "solicitacao": [{"id": 1, "codigo": "SOL-1784", "nome": "Ana Solicitacao", "status": "ativo", "valor": 437.84, "descricao": "Registro sintético de solicitacao #1 (fábrica)", "origem": "synthetic", "projeto_id": "prj-e2f71f357c", "referencia": "REF-92784", "prioridade": "media"}, {"id": 2, "codigo": "SOL-7850", "nome": "Bruno Solicitacao", "status": "concluido", "valor": 408.5, "descricao": "Registro sintético de solicitacao #2 (fábrica)", "origem": "synthetic", "projeto_id": "prj-e2f71f357c", "referencia": "REF-89850", "prioridade": "media"}, {"id": 3, "codigo": "SOL-3635", "nome": "Carla Solicitacao", "status": "cancelado", "valor": 66.35, "descricao": "Registro sintético de solicitacao #3 (fábrica)", "origem": "synthetic", "projeto_id": "prj-e2f71f357c", "referencia": "REF-05635", "prioridade": "media"}, {"id": 4, "codigo": "SOL-6220", "nome": "Diego Solicitacao", "status": "ativo", "valor": 202.2, "descricao": "Registro sintético de solicitacao #4 (fábrica)", "origem": "synthetic", "projeto_id": "prj-e2f71f357c", "referencia": "REF-19220", "prioridade": "baixa"}, {"id": 5, "codigo": "SOL-7773", "nome": "Elena Solicitacao", "status": "pendente", "valor": 67.73, "descricao": "Registro sintético de solicitacao #5 (fábrica)", "origem": "synthetic", "projeto_id": "prj-e2f71f357c", "referencia": "REF-55773", "prioridade": "alta"}, {"id": 6, "codigo": "SOL-1464", "nome": "Fábio Solicitacao", "status": "ativo", "valor": 294.64, "descricao": "Registro sintético de solicitacao #6 (fábrica)", "origem": "synthetic", "projeto_id": "prj-e2f71f357c", "referencia": "REF-78464", "prioridade": "alta"}, {"id": 7, "codigo": "SOL-9514", "nome": "Gisele Solicitacao", "status": "concluido", "valor": 455.14, "descricao": "Registro sintético de solicitacao #7 (fábrica)", "origem": "synthetic", "projeto_id": "prj-e2f71f357c", "referencia": "REF-94514", "prioridade": "baixa"}, {"id": 8, "codigo": "SOL-4941", "nome": "Hugo Solicitacao", "status": "pendente", "valor": 459.41, "descricao": "Registro sintético de solicitacao #8 (fábrica)", "origem": "synthetic", "projeto_id": "prj-e2f71f357c", "referencia": "REF-44941", "prioridade": "alta"}], "aprovacao": [{"id": 1, "codigo": "APR-5974", "nome": "Ana Aprovacao", "status": "concluido", "valor": 309.74, "descricao": "Registro sintético de aprovacao #1 (fábrica)", "origem": "synthetic", "projeto_id": "prj-e2f71f357c"}, {"id": 2, "codigo": "APR-1472", "nome": "Bruno Aprovacao", "status": "ativo", "valor": 424.72, "descricao": "Registro sintético de aprovacao #2 (fábrica)", "origem": "synthetic", "projeto_id": "prj-e2f71f357c"}, {"id": 3, "codigo": "APR-6153", "nome": "Carla Aprovacao", "status": "pendente", "valor": 61.53, "descricao": "Registro sintético de aprovacao #3 (fábrica)", "origem": "synthetic", "projeto_id": "prj-e2f71f357c"}, {"id": 4, "codigo": "APR-1097", "nome": "Diego Aprovacao", "status": "pendente", "valor": 270.97, "descricao": "Registro sintético de aprovacao #4 (fábrica)", "origem": "synthetic", "projeto_id": "prj-e2f71f357c"}, {"id": 5, "codigo": "APR-5739", "nome": "Elena Aprovacao", "status": "cancelado", "valor": 17.39, "descricao": "Registro sintético de aprovacao #5 (fábrica)", "origem": "synthetic", "projeto_id": "prj-e2f71f357c"}, {"id": 6, "codigo": "APR-2567", "nome": "Fábio Aprovacao", "status": "cancelado", "valor": 65.67, "descricao": "Registro sintético de aprovacao #6 (fábrica)", "origem": "synthetic", "projeto_id": "prj-e2f71f357c"}, {"id": 7, "codigo": "APR-1010", "nome": "Gisele Aprovacao", "status": "concluido", "valor": 490.1, "descricao": "Registro sintético de aprovacao #7 (fábrica)", "origem": "synthetic", "projeto_id": "prj-e2f71f357c"}, {"id": 8, "codigo": "APR-1500", "nome": "Hugo Aprovacao", "status": "ativo", "valor": 185.0, "descricao": "Registro sintético de aprovacao #8 (fábrica)", "origem": "synthetic", "projeto_id": "prj-e2f71f357c"}], "anexo": [{"id": 1, "codigo": "ANE-3186", "nome": "Ana Anexo", "status": "concluido", "valor": 291.86, "descricao": "Registro sintético de anexo #1 (fábrica)", "origem": "synthetic", "projeto_id": "prj-e2f71f357c"}, {"id": 2, "codigo": "ANE-4146", "nome": "Bruno Anexo", "status": "concluido", "valor": 351.46, "descricao": "Registro sintético de anexo #2 (fábrica)", "origem": "synthetic", "projeto_id": "prj-e2f71f357c"}, {"id": 3, "codigo": "ANE-4910", "nome": "Carla Anexo", "status": "concluido", "valor": 19.1, "descricao": "Registro sintético de anexo #3 (fábrica)", "origem": "synthetic", "projeto_id": "prj-e2f71f357c"}, {"id": 4, "codigo": "ANE-2438", "nome": "Diego Anexo", "status": "concluido", "valor": 24.38, "descricao": "Registro sintético de anexo #4 (fábrica)", "origem": "synthetic", "projeto_id": "prj-e2f71f357c"}, {"id": 5, "codigo": "ANE-6473", "nome": "Elena Anexo", "status": "pendente", "valor": 414.73, "descricao": "Registro sintético de anexo #5 (fábrica)", "origem": "synthetic", "projeto_id": "prj-e2f71f357c"}, {"id": 6, "codigo": "ANE-2011", "nome": "Fábio Anexo", "status": "cancelado", "valor": 80.11, "descricao": "Registro sintético de anexo #6 (fábrica)", "origem": "synthetic", "projeto_id": "prj-e2f71f357c"}, {"id": 7, "codigo": "ANE-9999", "nome": "Gisele Anexo", "status": "cancelado", "valor": 249.99, "descricao": "Registro sintético de anexo #7 (fábrica)", "origem": "synthetic", "projeto_id": "prj-e2f71f357c"}, {"id": 8, "codigo": "ANE-1440", "nome": "Hugo Anexo", "status": "ativo", "valor": 254.4, "descricao": "Registro sintético de anexo #8 (fábrica)", "origem": "synthetic", "projeto_id": "prj-e2f71f357c"}]}''')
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
