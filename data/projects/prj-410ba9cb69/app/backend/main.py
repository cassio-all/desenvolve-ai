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

_SEED_EMBEDDED = json.loads(r'''{"colaborador": [{"id": 1, "codigo": "COL-1875", "nome": "Ana Colaborador", "status": "cancelado", "valor": 398.75, "descricao": "Registro sintético de colaborador #1 (fábrica)", "origem": "synthetic", "projeto_id": "prj-410ba9cb69", "email": "ana.colaborador1@exemplo.local", "papel": "usuario"}, {"id": 2, "codigo": "COL-1887", "nome": "Bruno Colaborador", "status": "cancelado", "valor": 368.87, "descricao": "Registro sintético de colaborador #2 (fábrica)", "origem": "synthetic", "projeto_id": "prj-410ba9cb69", "email": "bruno.colaborador2@exemplo.local", "papel": "usuario"}, {"id": 3, "codigo": "COL-4185", "nome": "Carla Colaborador", "status": "pendente", "valor": 21.85, "descricao": "Registro sintético de colaborador #3 (fábrica)", "origem": "synthetic", "projeto_id": "prj-410ba9cb69", "email": "carla.colaborador3@exemplo.local", "papel": "operador"}, {"id": 4, "codigo": "COL-1990", "nome": "Diego Colaborador", "status": "concluido", "valor": 399.9, "descricao": "Registro sintético de colaborador #4 (fábrica)", "origem": "synthetic", "projeto_id": "prj-410ba9cb69", "email": "diego.colaborador4@exemplo.local", "papel": "gestor"}, {"id": 5, "codigo": "COL-3852", "nome": "Elena Colaborador", "status": "ativo", "valor": 408.52, "descricao": "Registro sintético de colaborador #5 (fábrica)", "origem": "synthetic", "projeto_id": "prj-410ba9cb69", "email": "elena.colaborador5@exemplo.local", "papel": "admin"}, {"id": 6, "codigo": "COL-7629", "nome": "Fábio Colaborador", "status": "pendente", "valor": 136.29, "descricao": "Registro sintético de colaborador #6 (fábrica)", "origem": "synthetic", "projeto_id": "prj-410ba9cb69", "email": "fábio.colaborador6@exemplo.local", "papel": "operador"}, {"id": 7, "codigo": "COL-3621", "nome": "Gisele Colaborador", "status": "pendente", "valor": 116.21, "descricao": "Registro sintético de colaborador #7 (fábrica)", "origem": "synthetic", "projeto_id": "prj-410ba9cb69", "email": "gisele.colaborador7@exemplo.local", "papel": "operador"}, {"id": 8, "codigo": "COL-1805", "nome": "Hugo Colaborador", "status": "pendente", "valor": 158.05, "descricao": "Registro sintético de colaborador #8 (fábrica)", "origem": "synthetic", "projeto_id": "prj-410ba9cb69", "email": "hugo.colaborador8@exemplo.local", "papel": "operador"}], "solicitacao": [{"id": 1, "codigo": "SOL-5681", "nome": "Ana Solicitacao", "status": "pendente", "valor": 66.81, "descricao": "Registro sintético de solicitacao #1 (fábrica)", "origem": "synthetic", "projeto_id": "prj-410ba9cb69", "referencia": "REF-55681", "prioridade": "media"}, {"id": 2, "codigo": "SOL-4087", "nome": "Bruno Solicitacao", "status": "cancelado", "valor": 300.87, "descricao": "Registro sintético de solicitacao #2 (fábrica)", "origem": "synthetic", "projeto_id": "prj-410ba9cb69", "referencia": "REF-29087", "prioridade": "baixa"}, {"id": 3, "codigo": "SOL-2326", "nome": "Carla Solicitacao", "status": "concluido", "valor": 173.26, "descricao": "Registro sintético de solicitacao #3 (fábrica)", "origem": "synthetic", "projeto_id": "prj-410ba9cb69", "referencia": "REF-16326", "prioridade": "baixa"}, {"id": 4, "codigo": "SOL-6372", "nome": "Diego Solicitacao", "status": "ativo", "valor": 253.72, "descricao": "Registro sintético de solicitacao #4 (fábrica)", "origem": "synthetic", "projeto_id": "prj-410ba9cb69", "referencia": "REF-74372", "prioridade": "alta"}, {"id": 5, "codigo": "SOL-3979", "nome": "Elena Solicitacao", "status": "cancelado", "valor": 239.79, "descricao": "Registro sintético de solicitacao #5 (fábrica)", "origem": "synthetic", "projeto_id": "prj-410ba9cb69", "referencia": "REF-22979", "prioridade": "baixa"}, {"id": 6, "codigo": "SOL-9859", "nome": "Fábio Solicitacao", "status": "cancelado", "valor": 468.59, "descricao": "Registro sintético de solicitacao #6 (fábrica)", "origem": "synthetic", "projeto_id": "prj-410ba9cb69", "referencia": "REF-95859", "prioridade": "baixa"}, {"id": 7, "codigo": "SOL-7973", "nome": "Gisele Solicitacao", "status": "pendente", "valor": 239.73, "descricao": "Registro sintético de solicitacao #7 (fábrica)", "origem": "synthetic", "projeto_id": "prj-410ba9cb69", "referencia": "REF-22973", "prioridade": "media"}, {"id": 8, "codigo": "SOL-5384", "nome": "Hugo Solicitacao", "status": "ativo", "valor": 143.84, "descricao": "Registro sintético de solicitacao #8 (fábrica)", "origem": "synthetic", "projeto_id": "prj-410ba9cb69", "referencia": "REF-63384", "prioridade": "media"}], "aprovacao": [{"id": 1, "codigo": "APR-8445", "nome": "Ana Aprovacao", "status": "pendente", "valor": 134.45, "descricao": "Registro sintético de aprovacao #1 (fábrica)", "origem": "synthetic", "projeto_id": "prj-410ba9cb69"}, {"id": 2, "codigo": "APR-3349", "nome": "Bruno Aprovacao", "status": "pendente", "valor": 163.49, "descricao": "Registro sintético de aprovacao #2 (fábrica)", "origem": "synthetic", "projeto_id": "prj-410ba9cb69"}, {"id": 3, "codigo": "APR-6450", "nome": "Carla Aprovacao", "status": "concluido", "valor": 64.5, "descricao": "Registro sintético de aprovacao #3 (fábrica)", "origem": "synthetic", "projeto_id": "prj-410ba9cb69"}, {"id": 4, "codigo": "APR-5788", "nome": "Diego Aprovacao", "status": "ativo", "valor": 427.88, "descricao": "Registro sintético de aprovacao #4 (fábrica)", "origem": "synthetic", "projeto_id": "prj-410ba9cb69"}, {"id": 5, "codigo": "APR-2897", "nome": "Elena Aprovacao", "status": "pendente", "valor": 458.97, "descricao": "Registro sintético de aprovacao #5 (fábrica)", "origem": "synthetic", "projeto_id": "prj-410ba9cb69"}, {"id": 6, "codigo": "APR-8703", "nome": "Fábio Aprovacao", "status": "cancelado", "valor": 487.03, "descricao": "Registro sintético de aprovacao #6 (fábrica)", "origem": "synthetic", "projeto_id": "prj-410ba9cb69"}, {"id": 7, "codigo": "APR-6954", "nome": "Gisele Aprovacao", "status": "concluido", "valor": 49.54, "descricao": "Registro sintético de aprovacao #7 (fábrica)", "origem": "synthetic", "projeto_id": "prj-410ba9cb69"}, {"id": 8, "codigo": "APR-4062", "nome": "Hugo Aprovacao", "status": "concluido", "valor": 500.62, "descricao": "Registro sintético de aprovacao #8 (fábrica)", "origem": "synthetic", "projeto_id": "prj-410ba9cb69"}], "anexo": [{"id": 1, "codigo": "ANE-2722", "nome": "Ana Anexo", "status": "concluido", "valor": 77.22, "descricao": "Registro sintético de anexo #1 (fábrica)", "origem": "synthetic", "projeto_id": "prj-410ba9cb69"}, {"id": 2, "codigo": "ANE-5497", "nome": "Bruno Anexo", "status": "pendente", "valor": 224.97, "descricao": "Registro sintético de anexo #2 (fábrica)", "origem": "synthetic", "projeto_id": "prj-410ba9cb69"}, {"id": 3, "codigo": "ANE-2314", "nome": "Carla Anexo", "status": "concluido", "valor": 43.14, "descricao": "Registro sintético de anexo #3 (fábrica)", "origem": "synthetic", "projeto_id": "prj-410ba9cb69"}, {"id": 4, "codigo": "ANE-4114", "nome": "Diego Anexo", "status": "concluido", "valor": 491.14, "descricao": "Registro sintético de anexo #4 (fábrica)", "origem": "synthetic", "projeto_id": "prj-410ba9cb69"}, {"id": 5, "codigo": "ANE-5594", "nome": "Elena Anexo", "status": "concluido", "valor": 235.94, "descricao": "Registro sintético de anexo #5 (fábrica)", "origem": "synthetic", "projeto_id": "prj-410ba9cb69"}, {"id": 6, "codigo": "ANE-2571", "nome": "Fábio Anexo", "status": "cancelado", "valor": 395.71, "descricao": "Registro sintético de anexo #6 (fábrica)", "origem": "synthetic", "projeto_id": "prj-410ba9cb69"}, {"id": 7, "codigo": "ANE-8358", "nome": "Gisele Anexo", "status": "concluido", "valor": 383.58, "descricao": "Registro sintético de anexo #7 (fábrica)", "origem": "synthetic", "projeto_id": "prj-410ba9cb69"}, {"id": 8, "codigo": "ANE-9219", "nome": "Hugo Anexo", "status": "cancelado", "valor": 52.19, "descricao": "Registro sintético de anexo #8 (fábrica)", "origem": "synthetic", "projeto_id": "prj-410ba9cb69"}]}''')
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
