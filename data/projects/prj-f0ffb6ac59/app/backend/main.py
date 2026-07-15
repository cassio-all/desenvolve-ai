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

_SEED_EMBEDDED = json.loads(r'''{"colaborador": [{"id": 1, "codigo": "COL-1406", "nome": "Ana Colaborador", "status": "concluido", "valor": 394.06, "descricao": "Registro sintético de colaborador #1 (fábrica)", "origem": "synthetic", "projeto_id": "prj-f0ffb6ac59", "email": "ana.colaborador1@exemplo.local", "papel": "gestor"}, {"id": 2, "codigo": "COL-3288", "nome": "Bruno Colaborador", "status": "ativo", "valor": 372.88, "descricao": "Registro sintético de colaborador #2 (fábrica)", "origem": "synthetic", "projeto_id": "prj-f0ffb6ac59", "email": "bruno.colaborador2@exemplo.local", "papel": "admin"}, {"id": 3, "codigo": "COL-5545", "nome": "Carla Colaborador", "status": "pendente", "valor": 405.45, "descricao": "Registro sintético de colaborador #3 (fábrica)", "origem": "synthetic", "projeto_id": "prj-f0ffb6ac59", "email": "carla.colaborador3@exemplo.local", "papel": "operador"}, {"id": 4, "codigo": "COL-7512", "nome": "Diego Colaborador", "status": "ativo", "valor": 445.12, "descricao": "Registro sintético de colaborador #4 (fábrica)", "origem": "synthetic", "projeto_id": "prj-f0ffb6ac59", "email": "diego.colaborador4@exemplo.local", "papel": "admin"}, {"id": 5, "codigo": "COL-9248", "nome": "Elena Colaborador", "status": "ativo", "valor": 152.48, "descricao": "Registro sintético de colaborador #5 (fábrica)", "origem": "synthetic", "projeto_id": "prj-f0ffb6ac59", "email": "elena.colaborador5@exemplo.local", "papel": "admin"}, {"id": 6, "codigo": "COL-4770", "nome": "Fábio Colaborador", "status": "concluido", "valor": 477.7, "descricao": "Registro sintético de colaborador #6 (fábrica)", "origem": "synthetic", "projeto_id": "prj-f0ffb6ac59", "email": "fábio.colaborador6@exemplo.local", "papel": "gestor"}, {"id": 7, "codigo": "COL-1877", "nome": "Gisele Colaborador", "status": "pendente", "valor": 488.77, "descricao": "Registro sintético de colaborador #7 (fábrica)", "origem": "synthetic", "projeto_id": "prj-f0ffb6ac59", "email": "gisele.colaborador7@exemplo.local", "papel": "operador"}, {"id": 8, "codigo": "COL-9830", "nome": "Hugo Colaborador", "status": "concluido", "valor": 58.3, "descricao": "Registro sintético de colaborador #8 (fábrica)", "origem": "synthetic", "projeto_id": "prj-f0ffb6ac59", "email": "hugo.colaborador8@exemplo.local", "papel": "gestor"}], "solicitacao": [{"id": 1, "codigo": "SOL-5170", "nome": "Ana Solicitacao", "status": "concluido", "valor": 131.7, "descricao": "Registro sintético de solicitacao #1 (fábrica)", "origem": "synthetic", "projeto_id": "prj-f0ffb6ac59", "referencia": "REF-12170", "prioridade": "baixa"}, {"id": 2, "codigo": "SOL-6301", "nome": "Bruno Solicitacao", "status": "pendente", "valor": 253.01, "descricao": "Registro sintético de solicitacao #2 (fábrica)", "origem": "synthetic", "projeto_id": "prj-f0ffb6ac59", "referencia": "REF-24301", "prioridade": "baixa"}, {"id": 3, "codigo": "SOL-1131", "nome": "Carla Solicitacao", "status": "cancelado", "valor": 281.31, "descricao": "Registro sintético de solicitacao #3 (fábrica)", "origem": "synthetic", "projeto_id": "prj-f0ffb6ac59", "referencia": "REF-27131", "prioridade": "alta"}, {"id": 4, "codigo": "SOL-7978", "nome": "Diego Solicitacao", "status": "concluido", "valor": 189.78, "descricao": "Registro sintético de solicitacao #4 (fábrica)", "origem": "synthetic", "projeto_id": "prj-f0ffb6ac59", "referencia": "REF-17978", "prioridade": "baixa"}, {"id": 5, "codigo": "SOL-4524", "nome": "Elena Solicitacao", "status": "ativo", "valor": 245.24, "descricao": "Registro sintético de solicitacao #5 (fábrica)", "origem": "synthetic", "projeto_id": "prj-f0ffb6ac59", "referencia": "REF-23524", "prioridade": "alta"}, {"id": 6, "codigo": "SOL-5898", "nome": "Fábio Solicitacao", "status": "concluido", "valor": 198.98, "descricao": "Registro sintético de solicitacao #6 (fábrica)", "origem": "synthetic", "projeto_id": "prj-f0ffb6ac59", "referencia": "REF-68898", "prioridade": "alta"}, {"id": 7, "codigo": "SOL-5472", "nome": "Gisele Solicitacao", "status": "ativo", "valor": 234.72, "descricao": "Registro sintético de solicitacao #7 (fábrica)", "origem": "synthetic", "projeto_id": "prj-f0ffb6ac59", "referencia": "REF-72472", "prioridade": "alta"}, {"id": 8, "codigo": "SOL-9609", "nome": "Hugo Solicitacao", "status": "pendente", "valor": 246.09, "descricao": "Registro sintético de solicitacao #8 (fábrica)", "origem": "synthetic", "projeto_id": "prj-f0ffb6ac59", "referencia": "REF-73609", "prioridade": "alta"}], "aprovacao": [{"id": 1, "codigo": "APR-7224", "nome": "Ana Aprovacao", "status": "ativo", "valor": 312.24, "descricao": "Registro sintético de aprovacao #1 (fábrica)", "origem": "synthetic", "projeto_id": "prj-f0ffb6ac59"}, {"id": 2, "codigo": "APR-2418", "nome": "Bruno Aprovacao", "status": "concluido", "valor": 264.18, "descricao": "Registro sintético de aprovacao #2 (fábrica)", "origem": "synthetic", "projeto_id": "prj-f0ffb6ac59"}, {"id": 3, "codigo": "APR-5558", "nome": "Carla Aprovacao", "status": "concluido", "valor": 125.58, "descricao": "Registro sintético de aprovacao #3 (fábrica)", "origem": "synthetic", "projeto_id": "prj-f0ffb6ac59"}, {"id": 4, "codigo": "APR-3105", "nome": "Diego Aprovacao", "status": "pendente", "valor": 241.05, "descricao": "Registro sintético de aprovacao #4 (fábrica)", "origem": "synthetic", "projeto_id": "prj-f0ffb6ac59"}, {"id": 5, "codigo": "APR-7063", "nome": "Elena Aprovacao", "status": "cancelado", "valor": 270.63, "descricao": "Registro sintético de aprovacao #5 (fábrica)", "origem": "synthetic", "projeto_id": "prj-f0ffb6ac59"}, {"id": 6, "codigo": "APR-5428", "nome": "Fábio Aprovacao", "status": "ativo", "valor": 334.28, "descricao": "Registro sintético de aprovacao #6 (fábrica)", "origem": "synthetic", "projeto_id": "prj-f0ffb6ac59"}, {"id": 7, "codigo": "APR-5971", "nome": "Gisele Aprovacao", "status": "cancelado", "valor": 299.71, "descricao": "Registro sintético de aprovacao #7 (fábrica)", "origem": "synthetic", "projeto_id": "prj-f0ffb6ac59"}, {"id": 8, "codigo": "APR-4109", "nome": "Hugo Aprovacao", "status": "pendente", "valor": 311.09, "descricao": "Registro sintético de aprovacao #8 (fábrica)", "origem": "synthetic", "projeto_id": "prj-f0ffb6ac59"}], "anexo": [{"id": 1, "codigo": "ANE-8098", "nome": "Ana Anexo", "status": "concluido", "valor": 300.98, "descricao": "Registro sintético de anexo #1 (fábrica)", "origem": "synthetic", "projeto_id": "prj-f0ffb6ac59"}, {"id": 2, "codigo": "ANE-3121", "nome": "Bruno Anexo", "status": "pendente", "valor": 151.21, "descricao": "Registro sintético de anexo #2 (fábrica)", "origem": "synthetic", "projeto_id": "prj-f0ffb6ac59"}, {"id": 3, "codigo": "ANE-4017", "nome": "Carla Anexo", "status": "pendente", "valor": 200.17, "descricao": "Registro sintético de anexo #3 (fábrica)", "origem": "synthetic", "projeto_id": "prj-f0ffb6ac59"}, {"id": 4, "codigo": "ANE-9639", "nome": "Diego Anexo", "status": "cancelado", "valor": 326.39, "descricao": "Registro sintético de anexo #4 (fábrica)", "origem": "synthetic", "projeto_id": "prj-f0ffb6ac59"}, {"id": 5, "codigo": "ANE-3364", "nome": "Elena Anexo", "status": "ativo", "valor": 483.64, "descricao": "Registro sintético de anexo #5 (fábrica)", "origem": "synthetic", "projeto_id": "prj-f0ffb6ac59"}, {"id": 6, "codigo": "ANE-6384", "nome": "Fábio Anexo", "status": "ativo", "valor": 83.84, "descricao": "Registro sintético de anexo #6 (fábrica)", "origem": "synthetic", "projeto_id": "prj-f0ffb6ac59"}, {"id": 7, "codigo": "ANE-2705", "nome": "Gisele Anexo", "status": "pendente", "valor": 347.05, "descricao": "Registro sintético de anexo #7 (fábrica)", "origem": "synthetic", "projeto_id": "prj-f0ffb6ac59"}, {"id": 8, "codigo": "ANE-8353", "nome": "Hugo Anexo", "status": "pendente", "valor": 73.53, "descricao": "Registro sintético de anexo #8 (fábrica)", "origem": "synthetic", "projeto_id": "prj-f0ffb6ac59"}]}''')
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
