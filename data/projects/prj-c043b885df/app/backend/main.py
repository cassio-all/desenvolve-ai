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

_SEED_EMBEDDED = json.loads(r'''{"colaborador": [{"id": 1, "codigo": "COL-3695", "nome": "Ana Colaborador", "status": "cancelado", "valor": 116.95, "descricao": "Registro sintético de colaborador #1 (fábrica)", "origem": "synthetic", "projeto_id": "prj-c043b885df", "email": "ana.colaborador1@exemplo.local", "papel": "usuario"}, {"id": 2, "codigo": "COL-6348", "nome": "Bruno Colaborador", "status": "ativo", "valor": 273.48, "descricao": "Registro sintético de colaborador #2 (fábrica)", "origem": "synthetic", "projeto_id": "prj-c043b885df", "email": "bruno.colaborador2@exemplo.local", "papel": "admin"}, {"id": 3, "codigo": "COL-1844", "nome": "Carla Colaborador", "status": "ativo", "valor": 218.44, "descricao": "Registro sintético de colaborador #3 (fábrica)", "origem": "synthetic", "projeto_id": "prj-c043b885df", "email": "carla.colaborador3@exemplo.local", "papel": "admin"}, {"id": 4, "codigo": "COL-1233", "nome": "Diego Colaborador", "status": "pendente", "valor": 62.33, "descricao": "Registro sintético de colaborador #4 (fábrica)", "origem": "synthetic", "projeto_id": "prj-c043b885df", "email": "diego.colaborador4@exemplo.local", "papel": "operador"}, {"id": 5, "codigo": "COL-5428", "nome": "Elena Colaborador", "status": "ativo", "valor": 54.28, "descricao": "Registro sintético de colaborador #5 (fábrica)", "origem": "synthetic", "projeto_id": "prj-c043b885df", "email": "elena.colaborador5@exemplo.local", "papel": "admin"}, {"id": 6, "codigo": "COL-7505", "nome": "Fábio Colaborador", "status": "pendente", "valor": 25.05, "descricao": "Registro sintético de colaborador #6 (fábrica)", "origem": "synthetic", "projeto_id": "prj-c043b885df", "email": "fábio.colaborador6@exemplo.local", "papel": "operador"}, {"id": 7, "codigo": "COL-1549", "nome": "Gisele Colaborador", "status": "pendente", "valor": 165.49, "descricao": "Registro sintético de colaborador #7 (fábrica)", "origem": "synthetic", "projeto_id": "prj-c043b885df", "email": "gisele.colaborador7@exemplo.local", "papel": "operador"}, {"id": 8, "codigo": "COL-3845", "nome": "Hugo Colaborador", "status": "pendente", "valor": 508.45, "descricao": "Registro sintético de colaborador #8 (fábrica)", "origem": "synthetic", "projeto_id": "prj-c043b885df", "email": "hugo.colaborador8@exemplo.local", "papel": "operador"}], "solicitacao": [{"id": 1, "codigo": "SOL-6190", "nome": "Ana Solicitacao", "status": "concluido", "valor": 111.9, "descricao": "Registro sintético de solicitacao #1 (fábrica)", "origem": "synthetic", "projeto_id": "prj-c043b885df", "referencia": "REF-10190", "prioridade": "baixa"}, {"id": 2, "codigo": "SOL-9934", "nome": "Bruno Solicitacao", "status": "concluido", "valor": 299.34, "descricao": "Registro sintético de solicitacao #2 (fábrica)", "origem": "synthetic", "projeto_id": "prj-c043b885df", "referencia": "REF-78934", "prioridade": "baixa"}, {"id": 3, "codigo": "SOL-3424", "nome": "Carla Solicitacao", "status": "ativo", "valor": 224.24, "descricao": "Registro sintético de solicitacao #3 (fábrica)", "origem": "synthetic", "projeto_id": "prj-c043b885df", "referencia": "REF-71424", "prioridade": "baixa"}, {"id": 4, "codigo": "SOL-7586", "nome": "Diego Solicitacao", "status": "concluido", "valor": 215.86, "descricao": "Registro sintético de solicitacao #4 (fábrica)", "origem": "synthetic", "projeto_id": "prj-c043b885df", "referencia": "REF-70586", "prioridade": "media"}, {"id": 5, "codigo": "SOL-5441", "nome": "Elena Solicitacao", "status": "pendente", "valor": 34.41, "descricao": "Registro sintético de solicitacao #5 (fábrica)", "origem": "synthetic", "projeto_id": "prj-c043b885df", "referencia": "REF-02441", "prioridade": "media"}, {"id": 6, "codigo": "SOL-1793", "nome": "Fábio Solicitacao", "status": "pendente", "valor": 157.93, "descricao": "Registro sintético de solicitacao #6 (fábrica)", "origem": "synthetic", "projeto_id": "prj-c043b885df", "referencia": "REF-64793", "prioridade": "media"}, {"id": 7, "codigo": "SOL-5911", "nome": "Gisele Solicitacao", "status": "cancelado", "valor": 99.11, "descricao": "Registro sintético de solicitacao #7 (fábrica)", "origem": "synthetic", "projeto_id": "prj-c043b885df", "referencia": "REF-08911", "prioridade": "baixa"}, {"id": 8, "codigo": "SOL-2108", "nome": "Hugo Solicitacao", "status": "ativo", "valor": 211.08, "descricao": "Registro sintético de solicitacao #8 (fábrica)", "origem": "synthetic", "projeto_id": "prj-c043b885df", "referencia": "REF-20108", "prioridade": "media"}], "aprovacao": [{"id": 1, "codigo": "APR-3709", "nome": "Ana Aprovacao", "status": "pendente", "valor": 377.09, "descricao": "Registro sintético de aprovacao #1 (fábrica)", "origem": "synthetic", "projeto_id": "prj-c043b885df"}, {"id": 2, "codigo": "APR-7030", "nome": "Bruno Aprovacao", "status": "concluido", "valor": 180.3, "descricao": "Registro sintético de aprovacao #2 (fábrica)", "origem": "synthetic", "projeto_id": "prj-c043b885df"}, {"id": 3, "codigo": "APR-2883", "nome": "Carla Aprovacao", "status": "cancelado", "valor": 478.83, "descricao": "Registro sintético de aprovacao #3 (fábrica)", "origem": "synthetic", "projeto_id": "prj-c043b885df"}, {"id": 4, "codigo": "APR-6874", "nome": "Diego Aprovacao", "status": "concluido", "valor": 338.74, "descricao": "Registro sintético de aprovacao #4 (fábrica)", "origem": "synthetic", "projeto_id": "prj-c043b885df"}, {"id": 5, "codigo": "APR-6543", "nome": "Elena Aprovacao", "status": "cancelado", "valor": 115.43, "descricao": "Registro sintético de aprovacao #5 (fábrica)", "origem": "synthetic", "projeto_id": "prj-c043b885df"}, {"id": 6, "codigo": "APR-2764", "nome": "Fábio Aprovacao", "status": "ativo", "valor": 427.64, "descricao": "Registro sintético de aprovacao #6 (fábrica)", "origem": "synthetic", "projeto_id": "prj-c043b885df"}, {"id": 7, "codigo": "APR-3874", "nome": "Gisele Aprovacao", "status": "concluido", "valor": 138.74, "descricao": "Registro sintético de aprovacao #7 (fábrica)", "origem": "synthetic", "projeto_id": "prj-c043b885df"}, {"id": 8, "codigo": "APR-6460", "nome": "Hugo Aprovacao", "status": "ativo", "valor": 104.6, "descricao": "Registro sintético de aprovacao #8 (fábrica)", "origem": "synthetic", "projeto_id": "prj-c043b885df"}], "anexo": [{"id": 1, "codigo": "ANE-5556", "nome": "Ana Anexo", "status": "ativo", "valor": 165.56, "descricao": "Registro sintético de anexo #1 (fábrica)", "origem": "synthetic", "projeto_id": "prj-c043b885df"}, {"id": 2, "codigo": "ANE-7264", "nome": "Bruno Anexo", "status": "ativo", "valor": 462.64, "descricao": "Registro sintético de anexo #2 (fábrica)", "origem": "synthetic", "projeto_id": "prj-c043b885df"}, {"id": 3, "codigo": "ANE-1148", "nome": "Carla Anexo", "status": "ativo", "valor": 321.48, "descricao": "Registro sintético de anexo #3 (fábrica)", "origem": "synthetic", "projeto_id": "prj-c043b885df"}, {"id": 4, "codigo": "ANE-4250", "nome": "Diego Anexo", "status": "concluido", "valor": 92.5, "descricao": "Registro sintético de anexo #4 (fábrica)", "origem": "synthetic", "projeto_id": "prj-c043b885df"}, {"id": 5, "codigo": "ANE-2872", "nome": "Elena Anexo", "status": "ativo", "valor": 418.72, "descricao": "Registro sintético de anexo #5 (fábrica)", "origem": "synthetic", "projeto_id": "prj-c043b885df"}, {"id": 6, "codigo": "ANE-5299", "nome": "Fábio Anexo", "status": "cancelado", "valor": 482.99, "descricao": "Registro sintético de anexo #6 (fábrica)", "origem": "synthetic", "projeto_id": "prj-c043b885df"}, {"id": 7, "codigo": "ANE-6079", "nome": "Gisele Anexo", "status": "cancelado", "valor": 240.79, "descricao": "Registro sintético de anexo #7 (fábrica)", "origem": "synthetic", "projeto_id": "prj-c043b885df"}, {"id": 8, "codigo": "ANE-2738", "nome": "Hugo Anexo", "status": "concluido", "valor": 57.38, "descricao": "Registro sintético de anexo #8 (fábrica)", "origem": "synthetic", "projeto_id": "prj-c043b885df"}]}''')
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
