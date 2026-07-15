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

_SEED_EMBEDDED = json.loads(r'''{"colaborador": [{"id": 1, "codigo": "COL-1750", "nome": "Ana Colaborador", "status": "concluido", "valor": 157.5, "descricao": "Registro sintético de colaborador #1 (fábrica)", "origem": "synthetic", "projeto_id": "prj-34f35dc64b", "email": "ana.colaborador1@exemplo.local", "papel": "gestor"}, {"id": 2, "codigo": "COL-2117", "nome": "Bruno Colaborador", "status": "pendente", "valor": 311.17, "descricao": "Registro sintético de colaborador #2 (fábrica)", "origem": "synthetic", "projeto_id": "prj-34f35dc64b", "email": "bruno.colaborador2@exemplo.local", "papel": "operador"}, {"id": 3, "codigo": "COL-7919", "nome": "Carla Colaborador", "status": "cancelado", "valor": 379.19, "descricao": "Registro sintético de colaborador #3 (fábrica)", "origem": "synthetic", "projeto_id": "prj-34f35dc64b", "email": "carla.colaborador3@exemplo.local", "papel": "usuario"}, {"id": 4, "codigo": "COL-4181", "nome": "Diego Colaborador", "status": "pendente", "valor": 131.81, "descricao": "Registro sintético de colaborador #4 (fábrica)", "origem": "synthetic", "projeto_id": "prj-34f35dc64b", "email": "diego.colaborador4@exemplo.local", "papel": "operador"}, {"id": 5, "codigo": "COL-2719", "nome": "Elena Colaborador", "status": "cancelado", "valor": 307.19, "descricao": "Registro sintético de colaborador #5 (fábrica)", "origem": "synthetic", "projeto_id": "prj-34f35dc64b", "email": "elena.colaborador5@exemplo.local", "papel": "usuario"}, {"id": 6, "codigo": "COL-2588", "nome": "Fábio Colaborador", "status": "ativo", "valor": 275.88, "descricao": "Registro sintético de colaborador #6 (fábrica)", "origem": "synthetic", "projeto_id": "prj-34f35dc64b", "email": "fábio.colaborador6@exemplo.local", "papel": "admin"}, {"id": 7, "codigo": "COL-9543", "nome": "Gisele Colaborador", "status": "cancelado", "valor": 45.43, "descricao": "Registro sintético de colaborador #7 (fábrica)", "origem": "synthetic", "projeto_id": "prj-34f35dc64b", "email": "gisele.colaborador7@exemplo.local", "papel": "usuario"}, {"id": 8, "codigo": "COL-7018", "nome": "Hugo Colaborador", "status": "concluido", "valor": 260.18, "descricao": "Registro sintético de colaborador #8 (fábrica)", "origem": "synthetic", "projeto_id": "prj-34f35dc64b", "email": "hugo.colaborador8@exemplo.local", "papel": "gestor"}], "solicitacao": [{"id": 1, "codigo": "SOL-6695", "nome": "Ana Solicitacao", "status": "cancelado", "valor": 196.95, "descricao": "Registro sintético de solicitacao #1 (fábrica)", "origem": "synthetic", "projeto_id": "prj-34f35dc64b", "referencia": "REF-18695", "prioridade": "media"}, {"id": 2, "codigo": "SOL-6474", "nome": "Bruno Solicitacao", "status": "concluido", "valor": 304.74, "descricao": "Registro sintético de solicitacao #2 (fábrica)", "origem": "synthetic", "projeto_id": "prj-34f35dc64b", "referencia": "REF-79474", "prioridade": "alta"}, {"id": 3, "codigo": "SOL-9313", "nome": "Carla Solicitacao", "status": "pendente", "valor": 493.13, "descricao": "Registro sintético de solicitacao #3 (fábrica)", "origem": "synthetic", "projeto_id": "prj-34f35dc64b", "referencia": "REF-48313", "prioridade": "baixa"}, {"id": 4, "codigo": "SOL-9214", "nome": "Diego Solicitacao", "status": "concluido", "valor": 292.14, "descricao": "Registro sintético de solicitacao #4 (fábrica)", "origem": "synthetic", "projeto_id": "prj-34f35dc64b", "referencia": "REF-78214", "prioridade": "baixa"}, {"id": 5, "codigo": "SOL-7391", "nome": "Elena Solicitacao", "status": "cancelado", "valor": 103.91, "descricao": "Registro sintético de solicitacao #5 (fábrica)", "origem": "synthetic", "projeto_id": "prj-34f35dc64b", "referencia": "REF-59391", "prioridade": "media"}, {"id": 6, "codigo": "SOL-5923", "nome": "Fábio Solicitacao", "status": "cancelado", "valor": 319.23, "descricao": "Registro sintético de solicitacao #6 (fábrica)", "origem": "synthetic", "projeto_id": "prj-34f35dc64b", "referencia": "REF-80923", "prioridade": "baixa"}, {"id": 7, "codigo": "SOL-4541", "nome": "Gisele Solicitacao", "status": "pendente", "valor": 405.41, "descricao": "Registro sintético de solicitacao #7 (fábrica)", "origem": "synthetic", "projeto_id": "prj-34f35dc64b", "referencia": "REF-39541", "prioridade": "media"}, {"id": 8, "codigo": "SOL-7308", "nome": "Hugo Solicitacao", "status": "ativo", "valor": 413.08, "descricao": "Registro sintético de solicitacao #8 (fábrica)", "origem": "synthetic", "projeto_id": "prj-34f35dc64b", "referencia": "REF-40308", "prioridade": "alta"}], "aprovacao": [{"id": 1, "codigo": "APR-1700", "nome": "Ana Aprovacao", "status": "ativo", "valor": 447.0, "descricao": "Registro sintético de aprovacao #1 (fábrica)", "origem": "synthetic", "projeto_id": "prj-34f35dc64b"}, {"id": 2, "codigo": "APR-3639", "nome": "Bruno Aprovacao", "status": "cancelado", "valor": 236.39, "descricao": "Registro sintético de aprovacao #2 (fábrica)", "origem": "synthetic", "projeto_id": "prj-34f35dc64b"}, {"id": 3, "codigo": "APR-7167", "nome": "Carla Aprovacao", "status": "cancelado", "valor": 31.67, "descricao": "Registro sintético de aprovacao #3 (fábrica)", "origem": "synthetic", "projeto_id": "prj-34f35dc64b"}, {"id": 4, "codigo": "APR-2748", "nome": "Diego Aprovacao", "status": "ativo", "valor": 117.48, "descricao": "Registro sintético de aprovacao #4 (fábrica)", "origem": "synthetic", "projeto_id": "prj-34f35dc64b"}, {"id": 5, "codigo": "APR-3599", "nome": "Elena Aprovacao", "status": "cancelado", "valor": 285.99, "descricao": "Registro sintético de aprovacao #5 (fábrica)", "origem": "synthetic", "projeto_id": "prj-34f35dc64b"}, {"id": 6, "codigo": "APR-2295", "nome": "Fábio Aprovacao", "status": "cancelado", "valor": 502.95, "descricao": "Registro sintético de aprovacao #6 (fábrica)", "origem": "synthetic", "projeto_id": "prj-34f35dc64b"}, {"id": 7, "codigo": "APR-5104", "nome": "Gisele Aprovacao", "status": "ativo", "valor": 431.04, "descricao": "Registro sintético de aprovacao #7 (fábrica)", "origem": "synthetic", "projeto_id": "prj-34f35dc64b"}, {"id": 8, "codigo": "APR-3937", "nome": "Hugo Aprovacao", "status": "pendente", "valor": 449.37, "descricao": "Registro sintético de aprovacao #8 (fábrica)", "origem": "synthetic", "projeto_id": "prj-34f35dc64b"}], "anexo": [{"id": 1, "codigo": "ANE-2852", "nome": "Ana Anexo", "status": "ativo", "valor": 238.52, "descricao": "Registro sintético de anexo #1 (fábrica)", "origem": "synthetic", "projeto_id": "prj-34f35dc64b"}, {"id": 2, "codigo": "ANE-1542", "nome": "Bruno Anexo", "status": "concluido", "valor": 35.42, "descricao": "Registro sintético de anexo #2 (fábrica)", "origem": "synthetic", "projeto_id": "prj-34f35dc64b"}, {"id": 3, "codigo": "ANE-5019", "nome": "Carla Anexo", "status": "cancelado", "valor": 400.19, "descricao": "Registro sintético de anexo #3 (fábrica)", "origem": "synthetic", "projeto_id": "prj-34f35dc64b"}, {"id": 4, "codigo": "ANE-1214", "nome": "Diego Anexo", "status": "concluido", "valor": 442.14, "descricao": "Registro sintético de anexo #4 (fábrica)", "origem": "synthetic", "projeto_id": "prj-34f35dc64b"}, {"id": 5, "codigo": "ANE-2914", "nome": "Elena Anexo", "status": "concluido", "valor": 319.14, "descricao": "Registro sintético de anexo #5 (fábrica)", "origem": "synthetic", "projeto_id": "prj-34f35dc64b"}, {"id": 6, "codigo": "ANE-9591", "nome": "Fábio Anexo", "status": "cancelado", "valor": 165.91, "descricao": "Registro sintético de anexo #6 (fábrica)", "origem": "synthetic", "projeto_id": "prj-34f35dc64b"}, {"id": 7, "codigo": "ANE-4434", "nome": "Gisele Anexo", "status": "concluido", "valor": 204.34, "descricao": "Registro sintético de anexo #7 (fábrica)", "origem": "synthetic", "projeto_id": "prj-34f35dc64b"}, {"id": 8, "codigo": "ANE-7423", "nome": "Hugo Anexo", "status": "cancelado", "valor": 64.23, "descricao": "Registro sintético de anexo #8 (fábrica)", "origem": "synthetic", "projeto_id": "prj-34f35dc64b"}]}''')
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
