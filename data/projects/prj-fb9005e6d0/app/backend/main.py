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

_SEED_EMBEDDED = json.loads(r'''{"colaborador": [{"id": 1, "codigo": "COL-5373", "nome": "Ana Colaborador", "status": "pendente", "valor": 293.73, "descricao": "Registro sintético de colaborador #1 (fábrica)", "origem": "synthetic", "projeto_id": "prj-fb9005e6d0", "email": "ana.colaborador1@exemplo.local", "papel": "operador"}, {"id": 2, "codigo": "COL-4255", "nome": "Bruno Colaborador", "status": "cancelado", "valor": 402.55, "descricao": "Registro sintético de colaborador #2 (fábrica)", "origem": "synthetic", "projeto_id": "prj-fb9005e6d0", "email": "bruno.colaborador2@exemplo.local", "papel": "usuario"}, {"id": 3, "codigo": "COL-4534", "nome": "Carla Colaborador", "status": "concluido", "valor": 235.34, "descricao": "Registro sintético de colaborador #3 (fábrica)", "origem": "synthetic", "projeto_id": "prj-fb9005e6d0", "email": "carla.colaborador3@exemplo.local", "papel": "gestor"}, {"id": 4, "codigo": "COL-8098", "nome": "Diego Colaborador", "status": "concluido", "valor": 430.98, "descricao": "Registro sintético de colaborador #4 (fábrica)", "origem": "synthetic", "projeto_id": "prj-fb9005e6d0", "email": "diego.colaborador4@exemplo.local", "papel": "gestor"}, {"id": 5, "codigo": "COL-2661", "nome": "Elena Colaborador", "status": "pendente", "valor": 96.61, "descricao": "Registro sintético de colaborador #5 (fábrica)", "origem": "synthetic", "projeto_id": "prj-fb9005e6d0", "email": "elena.colaborador5@exemplo.local", "papel": "operador"}, {"id": 6, "codigo": "COL-6647", "nome": "Fábio Colaborador", "status": "cancelado", "valor": 286.47, "descricao": "Registro sintético de colaborador #6 (fábrica)", "origem": "synthetic", "projeto_id": "prj-fb9005e6d0", "email": "fábio.colaborador6@exemplo.local", "papel": "usuario"}, {"id": 7, "codigo": "COL-1463", "nome": "Gisele Colaborador", "status": "cancelado", "valor": 174.63, "descricao": "Registro sintético de colaborador #7 (fábrica)", "origem": "synthetic", "projeto_id": "prj-fb9005e6d0", "email": "gisele.colaborador7@exemplo.local", "papel": "usuario"}, {"id": 8, "codigo": "COL-9340", "nome": "Hugo Colaborador", "status": "ativo", "valor": 163.4, "descricao": "Registro sintético de colaborador #8 (fábrica)", "origem": "synthetic", "projeto_id": "prj-fb9005e6d0", "email": "hugo.colaborador8@exemplo.local", "papel": "admin"}], "solicitacao": [{"id": 1, "codigo": "SOL-1570", "nome": "Ana Solicitacao", "status": "concluido", "valor": 205.7, "descricao": "Registro sintético de solicitacao #1 (fábrica)", "origem": "synthetic", "projeto_id": "prj-fb9005e6d0", "referencia": "REF-69570", "prioridade": "baixa"}, {"id": 2, "codigo": "SOL-9118", "nome": "Bruno Solicitacao", "status": "concluido", "valor": 411.18, "descricao": "Registro sintético de solicitacao #2 (fábrica)", "origem": "synthetic", "projeto_id": "prj-fb9005e6d0", "referencia": "REF-90118", "prioridade": "baixa"}, {"id": 3, "codigo": "SOL-9622", "nome": "Carla Solicitacao", "status": "concluido", "valor": 46.22, "descricao": "Registro sintético de solicitacao #3 (fábrica)", "origem": "synthetic", "projeto_id": "prj-fb9005e6d0", "referencia": "REF-03622", "prioridade": "baixa"}, {"id": 4, "codigo": "SOL-3804", "nome": "Diego Solicitacao", "status": "ativo", "valor": 118.04, "descricao": "Registro sintético de solicitacao #4 (fábrica)", "origem": "synthetic", "projeto_id": "prj-fb9005e6d0", "referencia": "REF-10804", "prioridade": "alta"}, {"id": 5, "codigo": "SOL-2377", "nome": "Elena Solicitacao", "status": "pendente", "valor": 343.77, "descricao": "Registro sintético de solicitacao #5 (fábrica)", "origem": "synthetic", "projeto_id": "prj-fb9005e6d0", "referencia": "REF-33377", "prioridade": "baixa"}, {"id": 6, "codigo": "SOL-9780", "nome": "Fábio Solicitacao", "status": "ativo", "valor": 317.8, "descricao": "Registro sintético de solicitacao #6 (fábrica)", "origem": "synthetic", "projeto_id": "prj-fb9005e6d0", "referencia": "REF-80780", "prioridade": "alta"}, {"id": 7, "codigo": "SOL-2411", "nome": "Gisele Solicitacao", "status": "cancelado", "valor": 184.11, "descricao": "Registro sintético de solicitacao #7 (fábrica)", "origem": "synthetic", "projeto_id": "prj-fb9005e6d0", "referencia": "REF-17411", "prioridade": "media"}, {"id": 8, "codigo": "SOL-1823", "nome": "Hugo Solicitacao", "status": "cancelado", "valor": 228.23, "descricao": "Registro sintético de solicitacao #8 (fábrica)", "origem": "synthetic", "projeto_id": "prj-fb9005e6d0", "referencia": "REF-71823", "prioridade": "media"}], "aprovacao": [{"id": 1, "codigo": "APR-3586", "nome": "Ana Aprovacao", "status": "concluido", "valor": 285.86, "descricao": "Registro sintético de aprovacao #1 (fábrica)", "origem": "synthetic", "projeto_id": "prj-fb9005e6d0"}, {"id": 2, "codigo": "APR-1574", "nome": "Bruno Aprovacao", "status": "concluido", "valor": 335.74, "descricao": "Registro sintético de aprovacao #2 (fábrica)", "origem": "synthetic", "projeto_id": "prj-fb9005e6d0"}, {"id": 3, "codigo": "APR-1068", "nome": "Carla Aprovacao", "status": "ativo", "valor": 330.68, "descricao": "Registro sintético de aprovacao #3 (fábrica)", "origem": "synthetic", "projeto_id": "prj-fb9005e6d0"}, {"id": 4, "codigo": "APR-4878", "nome": "Diego Aprovacao", "status": "concluido", "valor": 468.78, "descricao": "Registro sintético de aprovacao #4 (fábrica)", "origem": "synthetic", "projeto_id": "prj-fb9005e6d0"}, {"id": 5, "codigo": "APR-9756", "nome": "Elena Aprovacao", "status": "ativo", "valor": 497.56, "descricao": "Registro sintético de aprovacao #5 (fábrica)", "origem": "synthetic", "projeto_id": "prj-fb9005e6d0"}, {"id": 6, "codigo": "APR-2503", "nome": "Fábio Aprovacao", "status": "cancelado", "valor": 125.03, "descricao": "Registro sintético de aprovacao #6 (fábrica)", "origem": "synthetic", "projeto_id": "prj-fb9005e6d0"}, {"id": 7, "codigo": "APR-7610", "nome": "Gisele Aprovacao", "status": "concluido", "valor": 386.1, "descricao": "Registro sintético de aprovacao #7 (fábrica)", "origem": "synthetic", "projeto_id": "prj-fb9005e6d0"}, {"id": 8, "codigo": "APR-3699", "nome": "Hugo Aprovacao", "status": "cancelado", "valor": 146.99, "descricao": "Registro sintético de aprovacao #8 (fábrica)", "origem": "synthetic", "projeto_id": "prj-fb9005e6d0"}], "anexo": [{"id": 1, "codigo": "ANE-2769", "nome": "Ana Anexo", "status": "pendente", "valor": 167.69, "descricao": "Registro sintético de anexo #1 (fábrica)", "origem": "synthetic", "projeto_id": "prj-fb9005e6d0"}, {"id": 2, "codigo": "ANE-5235", "nome": "Bruno Anexo", "status": "cancelado", "valor": 252.35, "descricao": "Registro sintético de anexo #2 (fábrica)", "origem": "synthetic", "projeto_id": "prj-fb9005e6d0"}, {"id": 3, "codigo": "ANE-1244", "nome": "Carla Anexo", "status": "ativo", "valor": 422.44, "descricao": "Registro sintético de anexo #3 (fábrica)", "origem": "synthetic", "projeto_id": "prj-fb9005e6d0"}, {"id": 4, "codigo": "ANE-4480", "nome": "Diego Anexo", "status": "ativo", "valor": 294.8, "descricao": "Registro sintético de anexo #4 (fábrica)", "origem": "synthetic", "projeto_id": "prj-fb9005e6d0"}, {"id": 5, "codigo": "ANE-3968", "nome": "Elena Anexo", "status": "ativo", "valor": 429.68, "descricao": "Registro sintético de anexo #5 (fábrica)", "origem": "synthetic", "projeto_id": "prj-fb9005e6d0"}, {"id": 6, "codigo": "ANE-7201", "nome": "Fábio Anexo", "status": "pendente", "valor": 422.01, "descricao": "Registro sintético de anexo #6 (fábrica)", "origem": "synthetic", "projeto_id": "prj-fb9005e6d0"}, {"id": 7, "codigo": "ANE-4226", "nome": "Gisele Anexo", "status": "concluido", "valor": 362.26, "descricao": "Registro sintético de anexo #7 (fábrica)", "origem": "synthetic", "projeto_id": "prj-fb9005e6d0"}, {"id": 8, "codigo": "ANE-2700", "nome": "Hugo Anexo", "status": "ativo", "valor": 37.0, "descricao": "Registro sintético de anexo #8 (fábrica)", "origem": "synthetic", "projeto_id": "prj-fb9005e6d0"}]}''')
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
