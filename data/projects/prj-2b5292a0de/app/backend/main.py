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

_SEED_EMBEDDED = json.loads(r'''{"colaborador": [{"id": 1, "codigo": "COL-4471", "nome": "Ana Colaborador", "status": "cancelado", "valor": 374.71, "descricao": "Registro sintético de colaborador #1 (fábrica)", "origem": "synthetic", "projeto_id": "prj-2b5292a0de", "email": "ana.colaborador1@exemplo.local", "papel": "usuario"}, {"id": 2, "codigo": "COL-9426", "nome": "Bruno Colaborador", "status": "concluido", "valor": 404.26, "descricao": "Registro sintético de colaborador #2 (fábrica)", "origem": "synthetic", "projeto_id": "prj-2b5292a0de", "email": "bruno.colaborador2@exemplo.local", "papel": "gestor"}, {"id": 3, "codigo": "COL-4881", "nome": "Carla Colaborador", "status": "pendente", "valor": 268.81, "descricao": "Registro sintético de colaborador #3 (fábrica)", "origem": "synthetic", "projeto_id": "prj-2b5292a0de", "email": "carla.colaborador3@exemplo.local", "papel": "operador"}, {"id": 4, "codigo": "COL-7206", "nome": "Diego Colaborador", "status": "concluido", "valor": 72.06, "descricao": "Registro sintético de colaborador #4 (fábrica)", "origem": "synthetic", "projeto_id": "prj-2b5292a0de", "email": "diego.colaborador4@exemplo.local", "papel": "gestor"}, {"id": 5, "codigo": "COL-9613", "nome": "Elena Colaborador", "status": "pendente", "valor": 426.13, "descricao": "Registro sintético de colaborador #5 (fábrica)", "origem": "synthetic", "projeto_id": "prj-2b5292a0de", "email": "elena.colaborador5@exemplo.local", "papel": "operador"}, {"id": 6, "codigo": "COL-2821", "nome": "Fábio Colaborador", "status": "pendente", "valor": 308.21, "descricao": "Registro sintético de colaborador #6 (fábrica)", "origem": "synthetic", "projeto_id": "prj-2b5292a0de", "email": "fábio.colaborador6@exemplo.local", "papel": "operador"}, {"id": 7, "codigo": "COL-5831", "nome": "Gisele Colaborador", "status": "cancelado", "valor": 118.31, "descricao": "Registro sintético de colaborador #7 (fábrica)", "origem": "synthetic", "projeto_id": "prj-2b5292a0de", "email": "gisele.colaborador7@exemplo.local", "papel": "usuario"}, {"id": 8, "codigo": "COL-5200", "nome": "Hugo Colaborador", "status": "ativo", "valor": 182.0, "descricao": "Registro sintético de colaborador #8 (fábrica)", "origem": "synthetic", "projeto_id": "prj-2b5292a0de", "email": "hugo.colaborador8@exemplo.local", "papel": "admin"}], "solicitacao": [{"id": 1, "codigo": "SOL-1978", "nome": "Ana Solicitacao", "status": "concluido", "valor": 149.78, "descricao": "Registro sintético de solicitacao #1 (fábrica)", "origem": "synthetic", "projeto_id": "prj-2b5292a0de", "referencia": "REF-63978", "prioridade": "baixa"}, {"id": 2, "codigo": "SOL-4705", "nome": "Bruno Solicitacao", "status": "pendente", "valor": 117.05, "descricao": "Registro sintético de solicitacao #2 (fábrica)", "origem": "synthetic", "projeto_id": "prj-2b5292a0de", "referencia": "REF-10705", "prioridade": "baixa"}, {"id": 3, "codigo": "SOL-3527", "nome": "Carla Solicitacao", "status": "cancelado", "valor": 465.27, "descricao": "Registro sintético de solicitacao #3 (fábrica)", "origem": "synthetic", "projeto_id": "prj-2b5292a0de", "referencia": "REF-45527", "prioridade": "media"}, {"id": 4, "codigo": "SOL-3096", "nome": "Diego Solicitacao", "status": "ativo", "valor": 150.96, "descricao": "Registro sintético de solicitacao #4 (fábrica)", "origem": "synthetic", "projeto_id": "prj-2b5292a0de", "referencia": "REF-64096", "prioridade": "alta"}, {"id": 5, "codigo": "SOL-9275", "nome": "Elena Solicitacao", "status": "cancelado", "valor": 482.75, "descricao": "Registro sintético de solicitacao #5 (fábrica)", "origem": "synthetic", "projeto_id": "prj-2b5292a0de", "referencia": "REF-97275", "prioridade": "media"}, {"id": 6, "codigo": "SOL-5143", "nome": "Fábio Solicitacao", "status": "cancelado", "valor": 241.43, "descricao": "Registro sintético de solicitacao #6 (fábrica)", "origem": "synthetic", "projeto_id": "prj-2b5292a0de", "referencia": "REF-23143", "prioridade": "baixa"}, {"id": 7, "codigo": "SOL-4045", "nome": "Gisele Solicitacao", "status": "pendente", "valor": 480.45, "descricao": "Registro sintético de solicitacao #7 (fábrica)", "origem": "synthetic", "projeto_id": "prj-2b5292a0de", "referencia": "REF-47045", "prioridade": "baixa"}, {"id": 8, "codigo": "SOL-9329", "nome": "Hugo Solicitacao", "status": "pendente", "valor": 223.29, "descricao": "Registro sintético de solicitacao #8 (fábrica)", "origem": "synthetic", "projeto_id": "prj-2b5292a0de", "referencia": "REF-71329", "prioridade": "media"}], "aprovacao": [{"id": 1, "codigo": "APR-3006", "nome": "Ana Aprovacao", "status": "concluido", "valor": 370.06, "descricao": "Registro sintético de aprovacao #1 (fábrica)", "origem": "synthetic", "projeto_id": "prj-2b5292a0de"}, {"id": 2, "codigo": "APR-9751", "nome": "Bruno Aprovacao", "status": "cancelado", "valor": 317.51, "descricao": "Registro sintético de aprovacao #2 (fábrica)", "origem": "synthetic", "projeto_id": "prj-2b5292a0de"}, {"id": 3, "codigo": "APR-6586", "nome": "Carla Aprovacao", "status": "concluido", "valor": 415.86, "descricao": "Registro sintético de aprovacao #3 (fábrica)", "origem": "synthetic", "projeto_id": "prj-2b5292a0de"}, {"id": 4, "codigo": "APR-7127", "nome": "Diego Aprovacao", "status": "cancelado", "valor": 331.27, "descricao": "Registro sintético de aprovacao #4 (fábrica)", "origem": "synthetic", "projeto_id": "prj-2b5292a0de"}, {"id": 5, "codigo": "APR-1985", "nome": "Elena Aprovacao", "status": "pendente", "valor": 409.85, "descricao": "Registro sintético de aprovacao #5 (fábrica)", "origem": "synthetic", "projeto_id": "prj-2b5292a0de"}, {"id": 6, "codigo": "APR-2574", "nome": "Fábio Aprovacao", "status": "concluido", "valor": 205.74, "descricao": "Registro sintético de aprovacao #6 (fábrica)", "origem": "synthetic", "projeto_id": "prj-2b5292a0de"}, {"id": 7, "codigo": "APR-4765", "nome": "Gisele Aprovacao", "status": "pendente", "valor": 357.65, "descricao": "Registro sintético de aprovacao #7 (fábrica)", "origem": "synthetic", "projeto_id": "prj-2b5292a0de"}, {"id": 8, "codigo": "APR-7342", "nome": "Hugo Aprovacao", "status": "concluido", "valor": 73.42, "descricao": "Registro sintético de aprovacao #8 (fábrica)", "origem": "synthetic", "projeto_id": "prj-2b5292a0de"}], "anexo": [{"id": 1, "codigo": "ANE-5748", "nome": "Ana Anexo", "status": "ativo", "valor": 47.48, "descricao": "Registro sintético de anexo #1 (fábrica)", "origem": "synthetic", "projeto_id": "prj-2b5292a0de"}, {"id": 2, "codigo": "ANE-6082", "nome": "Bruno Anexo", "status": "concluido", "valor": 130.82, "descricao": "Registro sintético de anexo #2 (fábrica)", "origem": "synthetic", "projeto_id": "prj-2b5292a0de"}, {"id": 3, "codigo": "ANE-7548", "nome": "Carla Anexo", "status": "ativo", "valor": 85.48, "descricao": "Registro sintético de anexo #3 (fábrica)", "origem": "synthetic", "projeto_id": "prj-2b5292a0de"}, {"id": 4, "codigo": "ANE-8789", "nome": "Diego Anexo", "status": "pendente", "valor": 27.89, "descricao": "Registro sintético de anexo #4 (fábrica)", "origem": "synthetic", "projeto_id": "prj-2b5292a0de"}, {"id": 5, "codigo": "ANE-9794", "nome": "Elena Anexo", "status": "concluido", "valor": 147.94, "descricao": "Registro sintético de anexo #5 (fábrica)", "origem": "synthetic", "projeto_id": "prj-2b5292a0de"}, {"id": 6, "codigo": "ANE-3697", "nome": "Fábio Anexo", "status": "pendente", "valor": 36.97, "descricao": "Registro sintético de anexo #6 (fábrica)", "origem": "synthetic", "projeto_id": "prj-2b5292a0de"}, {"id": 7, "codigo": "ANE-2705", "nome": "Gisele Anexo", "status": "pendente", "valor": 307.05, "descricao": "Registro sintético de anexo #7 (fábrica)", "origem": "synthetic", "projeto_id": "prj-2b5292a0de"}, {"id": 8, "codigo": "ANE-5169", "nome": "Hugo Anexo", "status": "pendente", "valor": 361.69, "descricao": "Registro sintético de anexo #8 (fábrica)", "origem": "synthetic", "projeto_id": "prj-2b5292a0de"}]}''')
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
