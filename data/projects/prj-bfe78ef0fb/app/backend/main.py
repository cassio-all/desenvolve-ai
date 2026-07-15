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

_SEED_EMBEDDED = json.loads(r'''{"colaborador": [{"id": 1, "codigo": "COL-1180", "nome": "Ana Colaborador", "status": "ativo", "valor": 91.8, "descricao": "Registro sintético de colaborador #1 (fábrica)", "origem": "synthetic", "projeto_id": "prj-bfe78ef0fb", "email": "ana.colaborador1@exemplo.local", "papel": "admin"}, {"id": 2, "codigo": "COL-4082", "nome": "Bruno Colaborador", "status": "concluido", "valor": 140.82, "descricao": "Registro sintético de colaborador #2 (fábrica)", "origem": "synthetic", "projeto_id": "prj-bfe78ef0fb", "email": "bruno.colaborador2@exemplo.local", "papel": "gestor"}, {"id": 3, "codigo": "COL-8992", "nome": "Carla Colaborador", "status": "ativo", "valor": 19.92, "descricao": "Registro sintético de colaborador #3 (fábrica)", "origem": "synthetic", "projeto_id": "prj-bfe78ef0fb", "email": "carla.colaborador3@exemplo.local", "papel": "admin"}, {"id": 4, "codigo": "COL-6414", "nome": "Diego Colaborador", "status": "concluido", "valor": 284.14, "descricao": "Registro sintético de colaborador #4 (fábrica)", "origem": "synthetic", "projeto_id": "prj-bfe78ef0fb", "email": "diego.colaborador4@exemplo.local", "papel": "gestor"}, {"id": 5, "codigo": "COL-6651", "nome": "Elena Colaborador", "status": "cancelado", "valor": 306.51, "descricao": "Registro sintético de colaborador #5 (fábrica)", "origem": "synthetic", "projeto_id": "prj-bfe78ef0fb", "email": "elena.colaborador5@exemplo.local", "papel": "usuario"}, {"id": 6, "codigo": "COL-1242", "nome": "Fábio Colaborador", "status": "concluido", "valor": 282.42, "descricao": "Registro sintético de colaborador #6 (fábrica)", "origem": "synthetic", "projeto_id": "prj-bfe78ef0fb", "email": "fábio.colaborador6@exemplo.local", "papel": "gestor"}, {"id": 7, "codigo": "COL-9352", "nome": "Gisele Colaborador", "status": "ativo", "valor": 183.52, "descricao": "Registro sintético de colaborador #7 (fábrica)", "origem": "synthetic", "projeto_id": "prj-bfe78ef0fb", "email": "gisele.colaborador7@exemplo.local", "papel": "admin"}, {"id": 8, "codigo": "COL-8836", "nome": "Hugo Colaborador", "status": "ativo", "valor": 458.36, "descricao": "Registro sintético de colaborador #8 (fábrica)", "origem": "synthetic", "projeto_id": "prj-bfe78ef0fb", "email": "hugo.colaborador8@exemplo.local", "papel": "admin"}], "solicitacao": [{"id": 1, "codigo": "SOL-7649", "nome": "Ana Solicitacao", "status": "pendente", "valor": 136.49, "descricao": "Registro sintético de solicitacao #1 (fábrica)", "origem": "synthetic", "projeto_id": "prj-bfe78ef0fb", "referencia": "REF-12649", "prioridade": "media"}, {"id": 2, "codigo": "SOL-6951", "nome": "Bruno Solicitacao", "status": "cancelado", "valor": 469.51, "descricao": "Registro sintético de solicitacao #2 (fábrica)", "origem": "synthetic", "projeto_id": "prj-bfe78ef0fb", "referencia": "REF-45951", "prioridade": "alta"}, {"id": 3, "codigo": "SOL-2518", "nome": "Carla Solicitacao", "status": "concluido", "valor": 385.18, "descricao": "Registro sintético de solicitacao #3 (fábrica)", "origem": "synthetic", "projeto_id": "prj-bfe78ef0fb", "referencia": "REF-87518", "prioridade": "baixa"}, {"id": 4, "codigo": "SOL-5290", "nome": "Diego Solicitacao", "status": "concluido", "valor": 202.9, "descricao": "Registro sintético de solicitacao #4 (fábrica)", "origem": "synthetic", "projeto_id": "prj-bfe78ef0fb", "referencia": "REF-19290", "prioridade": "baixa"}, {"id": 5, "codigo": "SOL-4898", "nome": "Elena Solicitacao", "status": "concluido", "valor": 408.98, "descricao": "Registro sintético de solicitacao #5 (fábrica)", "origem": "synthetic", "projeto_id": "prj-bfe78ef0fb", "referencia": "REF-39898", "prioridade": "media"}, {"id": 6, "codigo": "SOL-9913", "nome": "Fábio Solicitacao", "status": "pendente", "valor": 179.13, "descricao": "Registro sintético de solicitacao #6 (fábrica)", "origem": "synthetic", "projeto_id": "prj-bfe78ef0fb", "referencia": "REF-66913", "prioridade": "baixa"}, {"id": 7, "codigo": "SOL-9411", "nome": "Gisele Solicitacao", "status": "cancelado", "valor": 164.11, "descricao": "Registro sintético de solicitacao #7 (fábrica)", "origem": "synthetic", "projeto_id": "prj-bfe78ef0fb", "referencia": "REF-65411", "prioridade": "alta"}, {"id": 8, "codigo": "SOL-5219", "nome": "Hugo Solicitacao", "status": "cancelado", "valor": 402.19, "descricao": "Registro sintético de solicitacao #8 (fábrica)", "origem": "synthetic", "projeto_id": "prj-bfe78ef0fb", "referencia": "REF-39219", "prioridade": "media"}], "aprovacao": [{"id": 1, "codigo": "APR-8437", "nome": "Ana Aprovacao", "status": "pendente", "valor": 444.37, "descricao": "Registro sintético de aprovacao #1 (fábrica)", "origem": "synthetic", "projeto_id": "prj-bfe78ef0fb"}, {"id": 2, "codigo": "APR-7106", "nome": "Bruno Aprovacao", "status": "concluido", "valor": 131.06, "descricao": "Registro sintético de aprovacao #2 (fábrica)", "origem": "synthetic", "projeto_id": "prj-bfe78ef0fb"}, {"id": 3, "codigo": "APR-2954", "nome": "Carla Aprovacao", "status": "concluido", "valor": 489.54, "descricao": "Registro sintético de aprovacao #3 (fábrica)", "origem": "synthetic", "projeto_id": "prj-bfe78ef0fb"}, {"id": 4, "codigo": "APR-6306", "nome": "Diego Aprovacao", "status": "concluido", "valor": 223.06, "descricao": "Registro sintético de aprovacao #4 (fábrica)", "origem": "synthetic", "projeto_id": "prj-bfe78ef0fb"}, {"id": 5, "codigo": "APR-3134", "nome": "Elena Aprovacao", "status": "concluido", "valor": 411.34, "descricao": "Registro sintético de aprovacao #5 (fábrica)", "origem": "synthetic", "projeto_id": "prj-bfe78ef0fb"}, {"id": 6, "codigo": "APR-3944", "nome": "Fábio Aprovacao", "status": "ativo", "valor": 99.44, "descricao": "Registro sintético de aprovacao #6 (fábrica)", "origem": "synthetic", "projeto_id": "prj-bfe78ef0fb"}, {"id": 7, "codigo": "APR-9449", "nome": "Gisele Aprovacao", "status": "pendente", "valor": 174.49, "descricao": "Registro sintético de aprovacao #7 (fábrica)", "origem": "synthetic", "projeto_id": "prj-bfe78ef0fb"}, {"id": 8, "codigo": "APR-5997", "nome": "Hugo Aprovacao", "status": "pendente", "valor": 119.97, "descricao": "Registro sintético de aprovacao #8 (fábrica)", "origem": "synthetic", "projeto_id": "prj-bfe78ef0fb"}], "anexo": [{"id": 1, "codigo": "ANE-2058", "nome": "Ana Anexo", "status": "concluido", "valor": 360.58, "descricao": "Registro sintético de anexo #1 (fábrica)", "origem": "synthetic", "projeto_id": "prj-bfe78ef0fb"}, {"id": 2, "codigo": "ANE-2370", "nome": "Bruno Anexo", "status": "concluido", "valor": 133.7, "descricao": "Registro sintético de anexo #2 (fábrica)", "origem": "synthetic", "projeto_id": "prj-bfe78ef0fb"}, {"id": 3, "codigo": "ANE-2632", "nome": "Carla Anexo", "status": "ativo", "valor": 336.32, "descricao": "Registro sintético de anexo #3 (fábrica)", "origem": "synthetic", "projeto_id": "prj-bfe78ef0fb"}, {"id": 4, "codigo": "ANE-1865", "nome": "Diego Anexo", "status": "pendente", "valor": 338.65, "descricao": "Registro sintético de anexo #4 (fábrica)", "origem": "synthetic", "projeto_id": "prj-bfe78ef0fb"}, {"id": 5, "codigo": "ANE-6801", "nome": "Elena Anexo", "status": "pendente", "valor": 338.01, "descricao": "Registro sintético de anexo #5 (fábrica)", "origem": "synthetic", "projeto_id": "prj-bfe78ef0fb"}, {"id": 6, "codigo": "ANE-7115", "nome": "Fábio Anexo", "status": "cancelado", "valor": 311.15, "descricao": "Registro sintético de anexo #6 (fábrica)", "origem": "synthetic", "projeto_id": "prj-bfe78ef0fb"}, {"id": 7, "codigo": "ANE-6306", "nome": "Gisele Anexo", "status": "concluido", "valor": 443.06, "descricao": "Registro sintético de anexo #7 (fábrica)", "origem": "synthetic", "projeto_id": "prj-bfe78ef0fb"}, {"id": 8, "codigo": "ANE-5022", "nome": "Hugo Anexo", "status": "concluido", "valor": 210.22, "descricao": "Registro sintético de anexo #8 (fábrica)", "origem": "synthetic", "projeto_id": "prj-bfe78ef0fb"}]}''')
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
