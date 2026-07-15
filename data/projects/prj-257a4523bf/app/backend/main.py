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

_SEED_EMBEDDED = json.loads(r'''{"colaborador": [{"id": 1, "codigo": "COL-4437", "nome": "Ana Colaborador", "status": "pendente", "valor": 444.37, "descricao": "Registro sintético de colaborador #1 (fábrica)", "origem": "synthetic", "projeto_id": "prj-257a4523bf", "email": "ana.colaborador1@exemplo.local", "papel": "operador"}, {"id": 2, "codigo": "COL-7542", "nome": "Bruno Colaborador", "status": "concluido", "valor": 245.42, "descricao": "Registro sintético de colaborador #2 (fábrica)", "origem": "synthetic", "projeto_id": "prj-257a4523bf", "email": "bruno.colaborador2@exemplo.local", "papel": "gestor"}, {"id": 3, "codigo": "COL-9082", "nome": "Carla Colaborador", "status": "concluido", "valor": 350.82, "descricao": "Registro sintético de colaborador #3 (fábrica)", "origem": "synthetic", "projeto_id": "prj-257a4523bf", "email": "carla.colaborador3@exemplo.local", "papel": "gestor"}, {"id": 4, "codigo": "COL-3433", "nome": "Diego Colaborador", "status": "pendente", "valor": 24.33, "descricao": "Registro sintético de colaborador #4 (fábrica)", "origem": "synthetic", "projeto_id": "prj-257a4523bf", "email": "diego.colaborador4@exemplo.local", "papel": "operador"}, {"id": 5, "codigo": "COL-6485", "nome": "Elena Colaborador", "status": "pendente", "valor": 484.85, "descricao": "Registro sintético de colaborador #5 (fábrica)", "origem": "synthetic", "projeto_id": "prj-257a4523bf", "email": "elena.colaborador5@exemplo.local", "papel": "operador"}, {"id": 6, "codigo": "COL-2070", "nome": "Fábio Colaborador", "status": "concluido", "valor": 350.7, "descricao": "Registro sintético de colaborador #6 (fábrica)", "origem": "synthetic", "projeto_id": "prj-257a4523bf", "email": "fábio.colaborador6@exemplo.local", "papel": "gestor"}, {"id": 7, "codigo": "COL-6043", "nome": "Gisele Colaborador", "status": "cancelado", "valor": 60.43, "descricao": "Registro sintético de colaborador #7 (fábrica)", "origem": "synthetic", "projeto_id": "prj-257a4523bf", "email": "gisele.colaborador7@exemplo.local", "papel": "usuario"}, {"id": 8, "codigo": "COL-3565", "nome": "Hugo Colaborador", "status": "pendente", "valor": 155.65, "descricao": "Registro sintético de colaborador #8 (fábrica)", "origem": "synthetic", "projeto_id": "prj-257a4523bf", "email": "hugo.colaborador8@exemplo.local", "papel": "operador"}], "solicitacao": [{"id": 1, "codigo": "SOL-8686", "nome": "Ana Solicitacao", "status": "concluido", "valor": 56.86, "descricao": "Registro sintético de solicitacao #1 (fábrica)", "origem": "synthetic", "projeto_id": "prj-257a4523bf", "referencia": "REF-54686", "prioridade": "baixa"}, {"id": 2, "codigo": "SOL-5458", "nome": "Bruno Solicitacao", "status": "concluido", "valor": 324.58, "descricao": "Registro sintético de solicitacao #2 (fábrica)", "origem": "synthetic", "projeto_id": "prj-257a4523bf", "referencia": "REF-81458", "prioridade": "baixa"}, {"id": 3, "codigo": "SOL-2412", "nome": "Carla Solicitacao", "status": "ativo", "valor": 234.12, "descricao": "Registro sintético de solicitacao #3 (fábrica)", "origem": "synthetic", "projeto_id": "prj-257a4523bf", "referencia": "REF-72412", "prioridade": "alta"}, {"id": 4, "codigo": "SOL-4551", "nome": "Diego Solicitacao", "status": "cancelado", "valor": 75.51, "descricao": "Registro sintético de solicitacao #4 (fábrica)", "origem": "synthetic", "projeto_id": "prj-257a4523bf", "referencia": "REF-56551", "prioridade": "alta"}, {"id": 5, "codigo": "SOL-2884", "nome": "Elena Solicitacao", "status": "ativo", "valor": 58.84, "descricao": "Registro sintético de solicitacao #5 (fábrica)", "origem": "synthetic", "projeto_id": "prj-257a4523bf", "referencia": "REF-54884", "prioridade": "baixa"}, {"id": 6, "codigo": "SOL-9610", "nome": "Fábio Solicitacao", "status": "concluido", "valor": 46.1, "descricao": "Registro sintético de solicitacao #6 (fábrica)", "origem": "synthetic", "projeto_id": "prj-257a4523bf", "referencia": "REF-53610", "prioridade": "baixa"}, {"id": 7, "codigo": "SOL-6919", "nome": "Gisele Solicitacao", "status": "cancelado", "valor": 169.19, "descricao": "Registro sintético de solicitacao #7 (fábrica)", "origem": "synthetic", "projeto_id": "prj-257a4523bf", "referencia": "REF-65919", "prioridade": "baixa"}, {"id": 8, "codigo": "SOL-4553", "nome": "Hugo Solicitacao", "status": "pendente", "valor": 135.53, "descricao": "Registro sintético de solicitacao #8 (fábrica)", "origem": "synthetic", "projeto_id": "prj-257a4523bf", "referencia": "REF-12553", "prioridade": "media"}], "aprovacao": [{"id": 1, "codigo": "APR-4048", "nome": "Ana Aprovacao", "status": "ativo", "valor": 350.48, "descricao": "Registro sintético de aprovacao #1 (fábrica)", "origem": "synthetic", "projeto_id": "prj-257a4523bf"}, {"id": 2, "codigo": "APR-8537", "nome": "Bruno Aprovacao", "status": "pendente", "valor": 355.37, "descricao": "Registro sintético de aprovacao #2 (fábrica)", "origem": "synthetic", "projeto_id": "prj-257a4523bf"}, {"id": 3, "codigo": "APR-2033", "nome": "Carla Aprovacao", "status": "pendente", "valor": 230.33, "descricao": "Registro sintético de aprovacao #3 (fábrica)", "origem": "synthetic", "projeto_id": "prj-257a4523bf"}, {"id": 4, "codigo": "APR-9947", "nome": "Diego Aprovacao", "status": "cancelado", "valor": 49.47, "descricao": "Registro sintético de aprovacao #4 (fábrica)", "origem": "synthetic", "projeto_id": "prj-257a4523bf"}, {"id": 5, "codigo": "APR-6492", "nome": "Elena Aprovacao", "status": "ativo", "valor": 404.92, "descricao": "Registro sintético de aprovacao #5 (fábrica)", "origem": "synthetic", "projeto_id": "prj-257a4523bf"}, {"id": 6, "codigo": "APR-3769", "nome": "Fábio Aprovacao", "status": "pendente", "valor": 247.69, "descricao": "Registro sintético de aprovacao #6 (fábrica)", "origem": "synthetic", "projeto_id": "prj-257a4523bf"}, {"id": 7, "codigo": "APR-8988", "nome": "Gisele Aprovacao", "status": "ativo", "valor": 449.88, "descricao": "Registro sintético de aprovacao #7 (fábrica)", "origem": "synthetic", "projeto_id": "prj-257a4523bf"}, {"id": 8, "codigo": "APR-3722", "nome": "Hugo Aprovacao", "status": "concluido", "valor": 337.22, "descricao": "Registro sintético de aprovacao #8 (fábrica)", "origem": "synthetic", "projeto_id": "prj-257a4523bf"}], "anexo": [{"id": 1, "codigo": "ANE-9049", "nome": "Ana Anexo", "status": "pendente", "valor": 80.49, "descricao": "Registro sintético de anexo #1 (fábrica)", "origem": "synthetic", "projeto_id": "prj-257a4523bf"}, {"id": 2, "codigo": "ANE-8000", "nome": "Bruno Anexo", "status": "ativo", "valor": 20.0, "descricao": "Registro sintético de anexo #2 (fábrica)", "origem": "synthetic", "projeto_id": "prj-257a4523bf"}, {"id": 3, "codigo": "ANE-5256", "nome": "Carla Anexo", "status": "ativo", "valor": 342.56, "descricao": "Registro sintético de anexo #3 (fábrica)", "origem": "synthetic", "projeto_id": "prj-257a4523bf"}, {"id": 4, "codigo": "ANE-9600", "nome": "Diego Anexo", "status": "ativo", "valor": 336.0, "descricao": "Registro sintético de anexo #4 (fábrica)", "origem": "synthetic", "projeto_id": "prj-257a4523bf"}, {"id": 5, "codigo": "ANE-9896", "nome": "Elena Anexo", "status": "ativo", "valor": 288.96, "descricao": "Registro sintético de anexo #5 (fábrica)", "origem": "synthetic", "projeto_id": "prj-257a4523bf"}, {"id": 6, "codigo": "ANE-6180", "nome": "Fábio Anexo", "status": "ativo", "valor": 481.8, "descricao": "Registro sintético de anexo #6 (fábrica)", "origem": "synthetic", "projeto_id": "prj-257a4523bf"}, {"id": 7, "codigo": "ANE-2198", "nome": "Gisele Anexo", "status": "concluido", "valor": 421.98, "descricao": "Registro sintético de anexo #7 (fábrica)", "origem": "synthetic", "projeto_id": "prj-257a4523bf"}, {"id": 8, "codigo": "ANE-5553", "nome": "Hugo Anexo", "status": "pendente", "valor": 195.53, "descricao": "Registro sintético de anexo #8 (fábrica)", "origem": "synthetic", "projeto_id": "prj-257a4523bf"}]}''')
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
