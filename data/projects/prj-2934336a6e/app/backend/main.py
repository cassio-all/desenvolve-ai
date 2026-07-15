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

_SEED_EMBEDDED = json.loads(r'''{"colaborador": [{"id": 1, "codigo": "COL-4841", "nome": "Ana Colaborador", "status": "pendente", "valor": 288.41, "descricao": "Registro sintético de colaborador #1 (fábrica)", "origem": "synthetic", "projeto_id": "prj-2934336a6e", "email": "ana.colaborador1@exemplo.local", "papel": "operador"}, {"id": 2, "codigo": "COL-2085", "nome": "Bruno Colaborador", "status": "pendente", "valor": 450.85, "descricao": "Registro sintético de colaborador #2 (fábrica)", "origem": "synthetic", "projeto_id": "prj-2934336a6e", "email": "bruno.colaborador2@exemplo.local", "papel": "operador"}, {"id": 3, "codigo": "COL-6294", "nome": "Carla Colaborador", "status": "concluido", "valor": 222.94, "descricao": "Registro sintético de colaborador #3 (fábrica)", "origem": "synthetic", "projeto_id": "prj-2934336a6e", "email": "carla.colaborador3@exemplo.local", "papel": "gestor"}, {"id": 4, "codigo": "COL-4905", "nome": "Diego Colaborador", "status": "pendente", "valor": 199.05, "descricao": "Registro sintético de colaborador #4 (fábrica)", "origem": "synthetic", "projeto_id": "prj-2934336a6e", "email": "diego.colaborador4@exemplo.local", "papel": "operador"}, {"id": 5, "codigo": "COL-4566", "nome": "Elena Colaborador", "status": "concluido", "valor": 245.66, "descricao": "Registro sintético de colaborador #5 (fábrica)", "origem": "synthetic", "projeto_id": "prj-2934336a6e", "email": "elena.colaborador5@exemplo.local", "papel": "gestor"}, {"id": 6, "codigo": "COL-6076", "nome": "Fábio Colaborador", "status": "ativo", "valor": 320.76, "descricao": "Registro sintético de colaborador #6 (fábrica)", "origem": "synthetic", "projeto_id": "prj-2934336a6e", "email": "fábio.colaborador6@exemplo.local", "papel": "admin"}, {"id": 7, "codigo": "COL-2861", "nome": "Gisele Colaborador", "status": "pendente", "valor": 88.61, "descricao": "Registro sintético de colaborador #7 (fábrica)", "origem": "synthetic", "projeto_id": "prj-2934336a6e", "email": "gisele.colaborador7@exemplo.local", "papel": "operador"}, {"id": 8, "codigo": "COL-9169", "nome": "Hugo Colaborador", "status": "pendente", "valor": 281.69, "descricao": "Registro sintético de colaborador #8 (fábrica)", "origem": "synthetic", "projeto_id": "prj-2934336a6e", "email": "hugo.colaborador8@exemplo.local", "papel": "operador"}], "solicitacao": [{"id": 1, "codigo": "SOL-3242", "nome": "Ana Solicitacao", "status": "concluido", "valor": 82.42, "descricao": "Registro sintético de solicitacao #1 (fábrica)", "origem": "synthetic", "projeto_id": "prj-2934336a6e", "referencia": "REF-07242", "prioridade": "media"}, {"id": 2, "codigo": "SOL-6987", "nome": "Bruno Solicitacao", "status": "cancelado", "valor": 399.87, "descricao": "Registro sintético de solicitacao #2 (fábrica)", "origem": "synthetic", "projeto_id": "prj-2934336a6e", "referencia": "REF-88987", "prioridade": "alta"}, {"id": 3, "codigo": "SOL-3375", "nome": "Carla Solicitacao", "status": "cancelado", "valor": 53.75, "descricao": "Registro sintético de solicitacao #3 (fábrica)", "origem": "synthetic", "projeto_id": "prj-2934336a6e", "referencia": "REF-04375", "prioridade": "alta"}, {"id": 4, "codigo": "SOL-9860", "nome": "Diego Solicitacao", "status": "ativo", "valor": 468.6, "descricao": "Registro sintético de solicitacao #4 (fábrica)", "origem": "synthetic", "projeto_id": "prj-2934336a6e", "referencia": "REF-45860", "prioridade": "media"}, {"id": 5, "codigo": "SOL-9326", "nome": "Elena Solicitacao", "status": "concluido", "valor": 353.26, "descricao": "Registro sintético de solicitacao #5 (fábrica)", "origem": "synthetic", "projeto_id": "prj-2934336a6e", "referencia": "REF-34326", "prioridade": "media"}, {"id": 6, "codigo": "SOL-5775", "nome": "Fábio Solicitacao", "status": "cancelado", "valor": 407.75, "descricao": "Registro sintético de solicitacao #6 (fábrica)", "origem": "synthetic", "projeto_id": "prj-2934336a6e", "referencia": "REF-89775", "prioridade": "alta"}, {"id": 7, "codigo": "SOL-7870", "nome": "Gisele Solicitacao", "status": "concluido", "valor": 408.7, "descricao": "Registro sintético de solicitacao #7 (fábrica)", "origem": "synthetic", "projeto_id": "prj-2934336a6e", "referencia": "REF-89870", "prioridade": "baixa"}, {"id": 8, "codigo": "SOL-9676", "nome": "Hugo Solicitacao", "status": "ativo", "valor": 96.76, "descricao": "Registro sintético de solicitacao #8 (fábrica)", "origem": "synthetic", "projeto_id": "prj-2934336a6e", "referencia": "REF-08676", "prioridade": "baixa"}], "aprovacao": [{"id": 1, "codigo": "APR-1691", "nome": "Ana Aprovacao", "status": "cancelado", "valor": 196.91, "descricao": "Registro sintético de aprovacao #1 (fábrica)", "origem": "synthetic", "projeto_id": "prj-2934336a6e"}, {"id": 2, "codigo": "APR-6246", "nome": "Bruno Aprovacao", "status": "concluido", "valor": 312.46, "descricao": "Registro sintético de aprovacao #2 (fábrica)", "origem": "synthetic", "projeto_id": "prj-2934336a6e"}, {"id": 3, "codigo": "APR-1204", "nome": "Carla Aprovacao", "status": "ativo", "valor": 332.04, "descricao": "Registro sintético de aprovacao #3 (fábrica)", "origem": "synthetic", "projeto_id": "prj-2934336a6e"}, {"id": 4, "codigo": "APR-1792", "nome": "Diego Aprovacao", "status": "ativo", "valor": 377.92, "descricao": "Registro sintético de aprovacao #4 (fábrica)", "origem": "synthetic", "projeto_id": "prj-2934336a6e"}, {"id": 5, "codigo": "APR-9701", "nome": "Elena Aprovacao", "status": "pendente", "valor": 317.01, "descricao": "Registro sintético de aprovacao #5 (fábrica)", "origem": "synthetic", "projeto_id": "prj-2934336a6e"}, {"id": 6, "codigo": "APR-3474", "nome": "Fábio Aprovacao", "status": "concluido", "valor": 154.74, "descricao": "Registro sintético de aprovacao #6 (fábrica)", "origem": "synthetic", "projeto_id": "prj-2934336a6e"}, {"id": 7, "codigo": "APR-6261", "nome": "Gisele Aprovacao", "status": "pendente", "valor": 492.61, "descricao": "Registro sintético de aprovacao #7 (fábrica)", "origem": "synthetic", "projeto_id": "prj-2934336a6e"}, {"id": 8, "codigo": "APR-7019", "nome": "Hugo Aprovacao", "status": "cancelado", "valor": 400.19, "descricao": "Registro sintético de aprovacao #8 (fábrica)", "origem": "synthetic", "projeto_id": "prj-2934336a6e"}], "anexo": [{"id": 1, "codigo": "ANE-4474", "nome": "Ana Anexo", "status": "concluido", "valor": 244.74, "descricao": "Registro sintético de anexo #1 (fábrica)", "origem": "synthetic", "projeto_id": "prj-2934336a6e"}, {"id": 2, "codigo": "ANE-6746", "nome": "Bruno Anexo", "status": "concluido", "valor": 97.46, "descricao": "Registro sintético de anexo #2 (fábrica)", "origem": "synthetic", "projeto_id": "prj-2934336a6e"}, {"id": 3, "codigo": "ANE-6685", "nome": "Carla Anexo", "status": "pendente", "valor": 356.85, "descricao": "Registro sintético de anexo #3 (fábrica)", "origem": "synthetic", "projeto_id": "prj-2934336a6e"}, {"id": 4, "codigo": "ANE-7260", "nome": "Diego Anexo", "status": "ativo", "valor": 52.6, "descricao": "Registro sintético de anexo #4 (fábrica)", "origem": "synthetic", "projeto_id": "prj-2934336a6e"}, {"id": 5, "codigo": "ANE-1592", "nome": "Elena Anexo", "status": "ativo", "valor": 205.92, "descricao": "Registro sintético de anexo #5 (fábrica)", "origem": "synthetic", "projeto_id": "prj-2934336a6e"}, {"id": 6, "codigo": "ANE-8941", "nome": "Fábio Anexo", "status": "pendente", "valor": 479.41, "descricao": "Registro sintético de anexo #6 (fábrica)", "origem": "synthetic", "projeto_id": "prj-2934336a6e"}, {"id": 7, "codigo": "ANE-2677", "nome": "Gisele Anexo", "status": "pendente", "valor": 456.77, "descricao": "Registro sintético de anexo #7 (fábrica)", "origem": "synthetic", "projeto_id": "prj-2934336a6e"}, {"id": 8, "codigo": "ANE-7610", "nome": "Hugo Anexo", "status": "concluido", "valor": 416.1, "descricao": "Registro sintético de anexo #8 (fábrica)", "origem": "synthetic", "projeto_id": "prj-2934336a6e"}]}''')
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
