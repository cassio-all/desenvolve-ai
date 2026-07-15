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

_SEED_EMBEDDED = json.loads(r'''{"colaborador": [{"id": 1, "codigo": "COL-1350", "nome": "Ana Colaborador", "status": "concluido", "valor": 73.5, "descricao": "Registro sintético de colaborador #1 (fábrica)", "origem": "synthetic", "projeto_id": "prj-896b04361a", "email": "ana.colaborador1@exemplo.local", "papel": "gestor"}, {"id": 2, "codigo": "COL-5854", "nome": "Bruno Colaborador", "status": "concluido", "valor": 408.54, "descricao": "Registro sintético de colaborador #2 (fábrica)", "origem": "synthetic", "projeto_id": "prj-896b04361a", "email": "bruno.colaborador2@exemplo.local", "papel": "gestor"}, {"id": 3, "codigo": "COL-4796", "nome": "Carla Colaborador", "status": "ativo", "valor": 157.96, "descricao": "Registro sintético de colaborador #3 (fábrica)", "origem": "synthetic", "projeto_id": "prj-896b04361a", "email": "carla.colaborador3@exemplo.local", "papel": "admin"}, {"id": 4, "codigo": "COL-3850", "nome": "Diego Colaborador", "status": "concluido", "valor": 318.5, "descricao": "Registro sintético de colaborador #4 (fábrica)", "origem": "synthetic", "projeto_id": "prj-896b04361a", "email": "diego.colaborador4@exemplo.local", "papel": "gestor"}, {"id": 5, "codigo": "COL-9540", "nome": "Elena Colaborador", "status": "ativo", "valor": 365.4, "descricao": "Registro sintético de colaborador #5 (fábrica)", "origem": "synthetic", "projeto_id": "prj-896b04361a", "email": "elena.colaborador5@exemplo.local", "papel": "admin"}, {"id": 6, "codigo": "COL-8994", "nome": "Fábio Colaborador", "status": "concluido", "valor": 449.94, "descricao": "Registro sintético de colaborador #6 (fábrica)", "origem": "synthetic", "projeto_id": "prj-896b04361a", "email": "fábio.colaborador6@exemplo.local", "papel": "gestor"}, {"id": 7, "codigo": "COL-5106", "nome": "Gisele Colaborador", "status": "concluido", "valor": 51.06, "descricao": "Registro sintético de colaborador #7 (fábrica)", "origem": "synthetic", "projeto_id": "prj-896b04361a", "email": "gisele.colaborador7@exemplo.local", "papel": "gestor"}, {"id": 8, "codigo": "COL-3722", "nome": "Hugo Colaborador", "status": "concluido", "valor": 307.22, "descricao": "Registro sintético de colaborador #8 (fábrica)", "origem": "synthetic", "projeto_id": "prj-896b04361a", "email": "hugo.colaborador8@exemplo.local", "papel": "gestor"}], "solicitacao": [{"id": 1, "codigo": "SOL-8112", "nome": "Ana Solicitacao", "status": "ativo", "valor": 151.12, "descricao": "Registro sintético de solicitacao #1 (fábrica)", "origem": "synthetic", "projeto_id": "prj-896b04361a", "referencia": "REF-14112", "prioridade": "alta"}, {"id": 2, "codigo": "SOL-1882", "nome": "Bruno Solicitacao", "status": "concluido", "valor": 198.82, "descricao": "Registro sintético de solicitacao #2 (fábrica)", "origem": "synthetic", "projeto_id": "prj-896b04361a", "referencia": "REF-68882", "prioridade": "baixa"}, {"id": 3, "codigo": "SOL-8662", "nome": "Carla Solicitacao", "status": "concluido", "valor": 66.62, "descricao": "Registro sintético de solicitacao #3 (fábrica)", "origem": "synthetic", "projeto_id": "prj-896b04361a", "referencia": "REF-55662", "prioridade": "baixa"}, {"id": 4, "codigo": "SOL-3010", "nome": "Diego Solicitacao", "status": "concluido", "valor": 240.1, "descricao": "Registro sintético de solicitacao #4 (fábrica)", "origem": "synthetic", "projeto_id": "prj-896b04361a", "referencia": "REF-23010", "prioridade": "baixa"}, {"id": 5, "codigo": "SOL-9106", "nome": "Elena Solicitacao", "status": "concluido", "valor": 191.06, "descricao": "Registro sintético de solicitacao #5 (fábrica)", "origem": "synthetic", "projeto_id": "prj-896b04361a", "referencia": "REF-18106", "prioridade": "baixa"}, {"id": 6, "codigo": "SOL-6923", "nome": "Fábio Solicitacao", "status": "cancelado", "valor": 189.23, "descricao": "Registro sintético de solicitacao #6 (fábrica)", "origem": "synthetic", "projeto_id": "prj-896b04361a", "referencia": "REF-67923", "prioridade": "media"}, {"id": 7, "codigo": "SOL-2732", "nome": "Gisele Solicitacao", "status": "ativo", "valor": 497.32, "descricao": "Registro sintético de solicitacao #7 (fábrica)", "origem": "synthetic", "projeto_id": "prj-896b04361a", "referencia": "REF-98732", "prioridade": "media"}, {"id": 8, "codigo": "SOL-9664", "nome": "Hugo Solicitacao", "status": "ativo", "valor": 126.64, "descricao": "Registro sintético de solicitacao #8 (fábrica)", "origem": "synthetic", "projeto_id": "prj-896b04361a", "referencia": "REF-11664", "prioridade": "baixa"}], "aprovacao": [{"id": 1, "codigo": "APR-4823", "nome": "Ana Aprovacao", "status": "cancelado", "valor": 188.23, "descricao": "Registro sintético de aprovacao #1 (fábrica)", "origem": "synthetic", "projeto_id": "prj-896b04361a"}, {"id": 2, "codigo": "APR-2452", "nome": "Bruno Aprovacao", "status": "ativo", "valor": 174.52, "descricao": "Registro sintético de aprovacao #2 (fábrica)", "origem": "synthetic", "projeto_id": "prj-896b04361a"}, {"id": 3, "codigo": "APR-2932", "nome": "Carla Aprovacao", "status": "ativo", "valor": 489.32, "descricao": "Registro sintético de aprovacao #3 (fábrica)", "origem": "synthetic", "projeto_id": "prj-896b04361a"}, {"id": 4, "codigo": "APR-1260", "nome": "Diego Aprovacao", "status": "ativo", "valor": 152.6, "descricao": "Registro sintético de aprovacao #4 (fábrica)", "origem": "synthetic", "projeto_id": "prj-896b04361a"}, {"id": 5, "codigo": "APR-5671", "nome": "Elena Aprovacao", "status": "cancelado", "valor": 116.71, "descricao": "Registro sintético de aprovacao #5 (fábrica)", "origem": "synthetic", "projeto_id": "prj-896b04361a"}, {"id": 6, "codigo": "APR-8531", "nome": "Fábio Aprovacao", "status": "cancelado", "valor": 335.31, "descricao": "Registro sintético de aprovacao #6 (fábrica)", "origem": "synthetic", "projeto_id": "prj-896b04361a"}, {"id": 7, "codigo": "APR-9232", "nome": "Gisele Aprovacao", "status": "ativo", "valor": 12.32, "descricao": "Registro sintético de aprovacao #7 (fábrica)", "origem": "synthetic", "projeto_id": "prj-896b04361a"}, {"id": 8, "codigo": "APR-6474", "nome": "Hugo Aprovacao", "status": "concluido", "valor": 474.74, "descricao": "Registro sintético de aprovacao #8 (fábrica)", "origem": "synthetic", "projeto_id": "prj-896b04361a"}], "anexo": [{"id": 1, "codigo": "ANE-6283", "nome": "Ana Anexo", "status": "cancelado", "valor": 162.83, "descricao": "Registro sintético de anexo #1 (fábrica)", "origem": "synthetic", "projeto_id": "prj-896b04361a"}, {"id": 2, "codigo": "ANE-3305", "nome": "Bruno Anexo", "status": "pendente", "valor": 183.05, "descricao": "Registro sintético de anexo #2 (fábrica)", "origem": "synthetic", "projeto_id": "prj-896b04361a"}, {"id": 3, "codigo": "ANE-6777", "nome": "Carla Anexo", "status": "pendente", "valor": 77.77, "descricao": "Registro sintético de anexo #3 (fábrica)", "origem": "synthetic", "projeto_id": "prj-896b04361a"}, {"id": 4, "codigo": "ANE-4873", "nome": "Diego Anexo", "status": "pendente", "valor": 458.73, "descricao": "Registro sintético de anexo #4 (fábrica)", "origem": "synthetic", "projeto_id": "prj-896b04361a"}, {"id": 5, "codigo": "ANE-3188", "nome": "Elena Anexo", "status": "ativo", "valor": 11.88, "descricao": "Registro sintético de anexo #5 (fábrica)", "origem": "synthetic", "projeto_id": "prj-896b04361a"}, {"id": 6, "codigo": "ANE-7696", "nome": "Fábio Anexo", "status": "ativo", "valor": 226.96, "descricao": "Registro sintético de anexo #6 (fábrica)", "origem": "synthetic", "projeto_id": "prj-896b04361a"}, {"id": 7, "codigo": "ANE-8223", "nome": "Gisele Anexo", "status": "cancelado", "valor": 482.23, "descricao": "Registro sintético de anexo #7 (fábrica)", "origem": "synthetic", "projeto_id": "prj-896b04361a"}, {"id": 8, "codigo": "ANE-8883", "nome": "Hugo Anexo", "status": "cancelado", "valor": 438.83, "descricao": "Registro sintético de anexo #8 (fábrica)", "origem": "synthetic", "projeto_id": "prj-896b04361a"}]}''')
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
