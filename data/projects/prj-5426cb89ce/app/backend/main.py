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

_SEED_EMBEDDED = json.loads(r'''{"colaborador": [{"id": 1, "codigo": "COL-6871", "nome": "Ana Colaborador", "status": "cancelado", "valor": 18.71, "descricao": "Registro sintético de colaborador #1 (fábrica)", "origem": "synthetic", "projeto_id": "prj-5426cb89ce", "email": "ana.colaborador1@exemplo.local", "papel": "usuario"}, {"id": 2, "codigo": "COL-9141", "nome": "Bruno Colaborador", "status": "pendente", "valor": 41.41, "descricao": "Registro sintético de colaborador #2 (fábrica)", "origem": "synthetic", "projeto_id": "prj-5426cb89ce", "email": "bruno.colaborador2@exemplo.local", "papel": "operador"}, {"id": 3, "codigo": "COL-4367", "nome": "Carla Colaborador", "status": "cancelado", "valor": 153.67, "descricao": "Registro sintético de colaborador #3 (fábrica)", "origem": "synthetic", "projeto_id": "prj-5426cb89ce", "email": "carla.colaborador3@exemplo.local", "papel": "usuario"}, {"id": 4, "codigo": "COL-6185", "nome": "Diego Colaborador", "status": "pendente", "valor": 241.85, "descricao": "Registro sintético de colaborador #4 (fábrica)", "origem": "synthetic", "projeto_id": "prj-5426cb89ce", "email": "diego.colaborador4@exemplo.local", "papel": "operador"}, {"id": 5, "codigo": "COL-1804", "nome": "Elena Colaborador", "status": "ativo", "valor": 328.04, "descricao": "Registro sintético de colaborador #5 (fábrica)", "origem": "synthetic", "projeto_id": "prj-5426cb89ce", "email": "elena.colaborador5@exemplo.local", "papel": "admin"}, {"id": 6, "codigo": "COL-7023", "nome": "Fábio Colaborador", "status": "cancelado", "valor": 340.23, "descricao": "Registro sintético de colaborador #6 (fábrica)", "origem": "synthetic", "projeto_id": "prj-5426cb89ce", "email": "fábio.colaborador6@exemplo.local", "papel": "usuario"}, {"id": 7, "codigo": "COL-6066", "nome": "Gisele Colaborador", "status": "concluido", "valor": 500.66, "descricao": "Registro sintético de colaborador #7 (fábrica)", "origem": "synthetic", "projeto_id": "prj-5426cb89ce", "email": "gisele.colaborador7@exemplo.local", "papel": "gestor"}, {"id": 8, "codigo": "COL-4418", "nome": "Hugo Colaborador", "status": "concluido", "valor": 504.18, "descricao": "Registro sintético de colaborador #8 (fábrica)", "origem": "synthetic", "projeto_id": "prj-5426cb89ce", "email": "hugo.colaborador8@exemplo.local", "papel": "gestor"}], "solicitacao": [{"id": 1, "codigo": "SOL-2091", "nome": "Ana Solicitacao", "status": "cancelado", "valor": 450.91, "descricao": "Registro sintético de solicitacao #1 (fábrica)", "origem": "synthetic", "projeto_id": "prj-5426cb89ce", "referencia": "REF-44091", "prioridade": "alta"}, {"id": 2, "codigo": "SOL-8288", "nome": "Bruno Solicitacao", "status": "ativo", "valor": 22.88, "descricao": "Registro sintético de solicitacao #2 (fábrica)", "origem": "synthetic", "projeto_id": "prj-5426cb89ce", "referencia": "REF-51288", "prioridade": "media"}, {"id": 3, "codigo": "SOL-7436", "nome": "Carla Solicitacao", "status": "ativo", "valor": 474.36, "descricao": "Registro sintético de solicitacao #3 (fábrica)", "origem": "synthetic", "projeto_id": "prj-5426cb89ce", "referencia": "REF-96436", "prioridade": "media"}, {"id": 4, "codigo": "SOL-1969", "nome": "Diego Solicitacao", "status": "pendente", "valor": 149.69, "descricao": "Registro sintético de solicitacao #4 (fábrica)", "origem": "synthetic", "projeto_id": "prj-5426cb89ce", "referencia": "REF-13969", "prioridade": "baixa"}, {"id": 5, "codigo": "SOL-8364", "nome": "Elena Solicitacao", "status": "ativo", "valor": 503.64, "descricao": "Registro sintético de solicitacao #5 (fábrica)", "origem": "synthetic", "projeto_id": "prj-5426cb89ce", "referencia": "REF-99364", "prioridade": "alta"}, {"id": 6, "codigo": "SOL-6072", "nome": "Fábio Solicitacao", "status": "ativo", "valor": 420.72, "descricao": "Registro sintético de solicitacao #6 (fábrica)", "origem": "synthetic", "projeto_id": "prj-5426cb89ce", "referencia": "REF-41072", "prioridade": "alta"}, {"id": 7, "codigo": "SOL-9561", "nome": "Gisele Solicitacao", "status": "pendente", "valor": 35.61, "descricao": "Registro sintético de solicitacao #7 (fábrica)", "origem": "synthetic", "projeto_id": "prj-5426cb89ce", "referencia": "REF-02561", "prioridade": "alta"}, {"id": 8, "codigo": "SOL-7646", "nome": "Hugo Solicitacao", "status": "concluido", "valor": 326.46, "descricao": "Registro sintético de solicitacao #8 (fábrica)", "origem": "synthetic", "projeto_id": "prj-5426cb89ce", "referencia": "REF-31646", "prioridade": "media"}], "aprovacao": [{"id": 1, "codigo": "APR-1564", "nome": "Ana Aprovacao", "status": "ativo", "valor": 145.64, "descricao": "Registro sintético de aprovacao #1 (fábrica)", "origem": "synthetic", "projeto_id": "prj-5426cb89ce"}, {"id": 2, "codigo": "APR-2366", "nome": "Bruno Aprovacao", "status": "concluido", "valor": 113.66, "descricao": "Registro sintético de aprovacao #2 (fábrica)", "origem": "synthetic", "projeto_id": "prj-5426cb89ce"}, {"id": 3, "codigo": "APR-7074", "nome": "Carla Aprovacao", "status": "concluido", "valor": 10.74, "descricao": "Registro sintético de aprovacao #3 (fábrica)", "origem": "synthetic", "projeto_id": "prj-5426cb89ce"}, {"id": 4, "codigo": "APR-6099", "nome": "Diego Aprovacao", "status": "cancelado", "valor": 140.99, "descricao": "Registro sintético de aprovacao #4 (fábrica)", "origem": "synthetic", "projeto_id": "prj-5426cb89ce"}, {"id": 5, "codigo": "APR-2756", "nome": "Elena Aprovacao", "status": "ativo", "valor": 27.56, "descricao": "Registro sintético de aprovacao #5 (fábrica)", "origem": "synthetic", "projeto_id": "prj-5426cb89ce"}, {"id": 6, "codigo": "APR-7845", "nome": "Fábio Aprovacao", "status": "pendente", "valor": 488.45, "descricao": "Registro sintético de aprovacao #6 (fábrica)", "origem": "synthetic", "projeto_id": "prj-5426cb89ce"}, {"id": 7, "codigo": "APR-1198", "nome": "Gisele Aprovacao", "status": "concluido", "valor": 311.98, "descricao": "Registro sintético de aprovacao #7 (fábrica)", "origem": "synthetic", "projeto_id": "prj-5426cb89ce"}, {"id": 8, "codigo": "APR-3914", "nome": "Hugo Aprovacao", "status": "concluido", "valor": 189.14, "descricao": "Registro sintético de aprovacao #8 (fábrica)", "origem": "synthetic", "projeto_id": "prj-5426cb89ce"}], "anexo": [{"id": 1, "codigo": "ANE-2717", "nome": "Ana Anexo", "status": "pendente", "valor": 337.17, "descricao": "Registro sintético de anexo #1 (fábrica)", "origem": "synthetic", "projeto_id": "prj-5426cb89ce"}, {"id": 2, "codigo": "ANE-6925", "nome": "Bruno Anexo", "status": "pendente", "valor": 349.25, "descricao": "Registro sintético de anexo #2 (fábrica)", "origem": "synthetic", "projeto_id": "prj-5426cb89ce"}, {"id": 3, "codigo": "ANE-5383", "nome": "Carla Anexo", "status": "cancelado", "valor": 43.83, "descricao": "Registro sintético de anexo #3 (fábrica)", "origem": "synthetic", "projeto_id": "prj-5426cb89ce"}, {"id": 4, "codigo": "ANE-7886", "nome": "Diego Anexo", "status": "concluido", "valor": 98.86, "descricao": "Registro sintético de anexo #4 (fábrica)", "origem": "synthetic", "projeto_id": "prj-5426cb89ce"}, {"id": 5, "codigo": "ANE-4008", "nome": "Elena Anexo", "status": "ativo", "valor": 340.08, "descricao": "Registro sintético de anexo #5 (fábrica)", "origem": "synthetic", "projeto_id": "prj-5426cb89ce"}, {"id": 6, "codigo": "ANE-7112", "nome": "Fábio Anexo", "status": "ativo", "valor": 441.12, "descricao": "Registro sintético de anexo #6 (fábrica)", "origem": "synthetic", "projeto_id": "prj-5426cb89ce"}, {"id": 7, "codigo": "ANE-4754", "nome": "Gisele Anexo", "status": "concluido", "valor": 257.54, "descricao": "Registro sintético de anexo #7 (fábrica)", "origem": "synthetic", "projeto_id": "prj-5426cb89ce"}, {"id": 8, "codigo": "ANE-8539", "nome": "Hugo Anexo", "status": "cancelado", "valor": 85.39, "descricao": "Registro sintético de anexo #8 (fábrica)", "origem": "synthetic", "projeto_id": "prj-5426cb89ce"}]}''')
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
