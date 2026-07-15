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

_SEED_EMBEDDED = json.loads(r'''{"colaborador": [{"id": 1, "codigo": "COL-8198", "nome": "Ana Colaborador", "status": "concluido", "valor": 341.98, "descricao": "Registro sintético de colaborador #1 (fábrica)", "origem": "synthetic", "projeto_id": "prj-d9e4b5e13b", "email": "ana.colaborador1@exemplo.local", "papel": "gestor"}, {"id": 2, "codigo": "COL-7046", "nome": "Bruno Colaborador", "status": "concluido", "valor": 210.46, "descricao": "Registro sintético de colaborador #2 (fábrica)", "origem": "synthetic", "projeto_id": "prj-d9e4b5e13b", "email": "bruno.colaborador2@exemplo.local", "papel": "gestor"}, {"id": 3, "codigo": "COL-3394", "nome": "Carla Colaborador", "status": "concluido", "valor": 433.94, "descricao": "Registro sintético de colaborador #3 (fábrica)", "origem": "synthetic", "projeto_id": "prj-d9e4b5e13b", "email": "carla.colaborador3@exemplo.local", "papel": "gestor"}, {"id": 4, "codigo": "COL-5883", "nome": "Diego Colaborador", "status": "cancelado", "valor": 88.83, "descricao": "Registro sintético de colaborador #4 (fábrica)", "origem": "synthetic", "projeto_id": "prj-d9e4b5e13b", "email": "diego.colaborador4@exemplo.local", "papel": "usuario"}, {"id": 5, "codigo": "COL-6591", "nome": "Elena Colaborador", "status": "cancelado", "valor": 365.91, "descricao": "Registro sintético de colaborador #5 (fábrica)", "origem": "synthetic", "projeto_id": "prj-d9e4b5e13b", "email": "elena.colaborador5@exemplo.local", "papel": "usuario"}, {"id": 6, "codigo": "COL-6518", "nome": "Fábio Colaborador", "status": "concluido", "valor": 95.18, "descricao": "Registro sintético de colaborador #6 (fábrica)", "origem": "synthetic", "projeto_id": "prj-d9e4b5e13b", "email": "fábio.colaborador6@exemplo.local", "papel": "gestor"}, {"id": 7, "codigo": "COL-2965", "nome": "Gisele Colaborador", "status": "pendente", "valor": 349.65, "descricao": "Registro sintético de colaborador #7 (fábrica)", "origem": "synthetic", "projeto_id": "prj-d9e4b5e13b", "email": "gisele.colaborador7@exemplo.local", "papel": "operador"}, {"id": 8, "codigo": "COL-3094", "nome": "Hugo Colaborador", "status": "concluido", "valor": 420.94, "descricao": "Registro sintético de colaborador #8 (fábrica)", "origem": "synthetic", "projeto_id": "prj-d9e4b5e13b", "email": "hugo.colaborador8@exemplo.local", "papel": "gestor"}], "solicitacao": [{"id": 1, "codigo": "SOL-2871", "nome": "Ana Solicitacao", "status": "cancelado", "valor": 58.71, "descricao": "Registro sintético de solicitacao #1 (fábrica)", "origem": "synthetic", "projeto_id": "prj-d9e4b5e13b", "referencia": "REF-54871", "prioridade": "alta"}, {"id": 2, "codigo": "SOL-1212", "nome": "Bruno Solicitacao", "status": "ativo", "valor": 252.12, "descricao": "Registro sintético de solicitacao #2 (fábrica)", "origem": "synthetic", "projeto_id": "prj-d9e4b5e13b", "referencia": "REF-24212", "prioridade": "alta"}, {"id": 3, "codigo": "SOL-8719", "nome": "Carla Solicitacao", "status": "cancelado", "valor": 317.19, "descricao": "Registro sintético de solicitacao #3 (fábrica)", "origem": "synthetic", "projeto_id": "prj-d9e4b5e13b", "referencia": "REF-30719", "prioridade": "baixa"}, {"id": 4, "codigo": "SOL-5962", "nome": "Diego Solicitacao", "status": "concluido", "valor": 69.62, "descricao": "Registro sintético de solicitacao #4 (fábrica)", "origem": "synthetic", "projeto_id": "prj-d9e4b5e13b", "referencia": "REF-05962", "prioridade": "baixa"}, {"id": 5, "codigo": "SOL-8737", "nome": "Elena Solicitacao", "status": "pendente", "valor": 377.37, "descricao": "Registro sintético de solicitacao #5 (fábrica)", "origem": "synthetic", "projeto_id": "prj-d9e4b5e13b", "referencia": "REF-86737", "prioridade": "baixa"}, {"id": 6, "codigo": "SOL-8775", "nome": "Fábio Solicitacao", "status": "cancelado", "valor": 87.75, "descricao": "Registro sintético de solicitacao #6 (fábrica)", "origem": "synthetic", "projeto_id": "prj-d9e4b5e13b", "referencia": "REF-07775", "prioridade": "alta"}, {"id": 7, "codigo": "SOL-1107", "nome": "Gisele Solicitacao", "status": "cancelado", "valor": 81.07, "descricao": "Registro sintético de solicitacao #7 (fábrica)", "origem": "synthetic", "projeto_id": "prj-d9e4b5e13b", "referencia": "REF-07107", "prioridade": "alta"}, {"id": 8, "codigo": "SOL-5670", "nome": "Hugo Solicitacao", "status": "concluido", "valor": 306.7, "descricao": "Registro sintético de solicitacao #8 (fábrica)", "origem": "synthetic", "projeto_id": "prj-d9e4b5e13b", "referencia": "REF-79670", "prioridade": "alta"}], "aprovacao": [{"id": 1, "codigo": "APR-7674", "nome": "Ana Aprovacao", "status": "concluido", "valor": 326.74, "descricao": "Registro sintético de aprovacao #1 (fábrica)", "origem": "synthetic", "projeto_id": "prj-d9e4b5e13b"}, {"id": 2, "codigo": "APR-1532", "nome": "Bruno Aprovacao", "status": "ativo", "valor": 345.32, "descricao": "Registro sintético de aprovacao #2 (fábrica)", "origem": "synthetic", "projeto_id": "prj-d9e4b5e13b"}, {"id": 3, "codigo": "APR-5875", "nome": "Carla Aprovacao", "status": "cancelado", "valor": 258.75, "descricao": "Registro sintético de aprovacao #3 (fábrica)", "origem": "synthetic", "projeto_id": "prj-d9e4b5e13b"}, {"id": 4, "codigo": "APR-9752", "nome": "Diego Aprovacao", "status": "ativo", "valor": 477.52, "descricao": "Registro sintético de aprovacao #4 (fábrica)", "origem": "synthetic", "projeto_id": "prj-d9e4b5e13b"}, {"id": 5, "codigo": "APR-9282", "nome": "Elena Aprovacao", "status": "concluido", "valor": 312.82, "descricao": "Registro sintético de aprovacao #5 (fábrica)", "origem": "synthetic", "projeto_id": "prj-d9e4b5e13b"}, {"id": 6, "codigo": "APR-7318", "nome": "Fábio Aprovacao", "status": "concluido", "valor": 483.18, "descricao": "Registro sintético de aprovacao #6 (fábrica)", "origem": "synthetic", "projeto_id": "prj-d9e4b5e13b"}, {"id": 7, "codigo": "APR-6034", "nome": "Gisele Aprovacao", "status": "concluido", "valor": 500.34, "descricao": "Registro sintético de aprovacao #7 (fábrica)", "origem": "synthetic", "projeto_id": "prj-d9e4b5e13b"}, {"id": 8, "codigo": "APR-1786", "nome": "Hugo Aprovacao", "status": "concluido", "valor": 387.86, "descricao": "Registro sintético de aprovacao #8 (fábrica)", "origem": "synthetic", "projeto_id": "prj-d9e4b5e13b"}], "anexo": [{"id": 1, "codigo": "ANE-3808", "nome": "Ana Anexo", "status": "ativo", "valor": 418.08, "descricao": "Registro sintético de anexo #1 (fábrica)", "origem": "synthetic", "projeto_id": "prj-d9e4b5e13b"}, {"id": 2, "codigo": "ANE-3276", "nome": "Bruno Anexo", "status": "ativo", "valor": 202.76, "descricao": "Registro sintético de anexo #2 (fábrica)", "origem": "synthetic", "projeto_id": "prj-d9e4b5e13b"}, {"id": 3, "codigo": "ANE-7975", "nome": "Carla Anexo", "status": "cancelado", "valor": 299.75, "descricao": "Registro sintético de anexo #3 (fábrica)", "origem": "synthetic", "projeto_id": "prj-d9e4b5e13b"}, {"id": 4, "codigo": "ANE-3940", "nome": "Diego Anexo", "status": "ativo", "valor": 199.4, "descricao": "Registro sintético de anexo #4 (fábrica)", "origem": "synthetic", "projeto_id": "prj-d9e4b5e13b"}, {"id": 5, "codigo": "ANE-1415", "nome": "Elena Anexo", "status": "cancelado", "valor": 464.15, "descricao": "Registro sintético de anexo #5 (fábrica)", "origem": "synthetic", "projeto_id": "prj-d9e4b5e13b"}, {"id": 6, "codigo": "ANE-3122", "nome": "Fábio Anexo", "status": "concluido", "valor": 221.22, "descricao": "Registro sintético de anexo #6 (fábrica)", "origem": "synthetic", "projeto_id": "prj-d9e4b5e13b"}, {"id": 7, "codigo": "ANE-7933", "nome": "Gisele Anexo", "status": "pendente", "valor": 99.33, "descricao": "Registro sintético de anexo #7 (fábrica)", "origem": "synthetic", "projeto_id": "prj-d9e4b5e13b"}, {"id": 8, "codigo": "ANE-4641", "nome": "Hugo Anexo", "status": "pendente", "valor": 456.41, "descricao": "Registro sintético de anexo #8 (fábrica)", "origem": "synthetic", "projeto_id": "prj-d9e4b5e13b"}]}''')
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
