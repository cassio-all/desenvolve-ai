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

_SEED_EMBEDDED = json.loads(r'''{"colaborador": [{"id": 1, "codigo": "COL-3964", "nome": "Ana Colaborador", "status": "ativo", "valor": 169.64, "descricao": "Registro sintético de colaborador #1 (fábrica)", "origem": "synthetic", "projeto_id": "prj-6b72fd65d1", "email": "ana.colaborador1@exemplo.local", "papel": "admin"}, {"id": 2, "codigo": "COL-8876", "nome": "Bruno Colaborador", "status": "ativo", "valor": 388.76, "descricao": "Registro sintético de colaborador #2 (fábrica)", "origem": "synthetic", "projeto_id": "prj-6b72fd65d1", "email": "bruno.colaborador2@exemplo.local", "papel": "admin"}, {"id": 3, "codigo": "COL-1045", "nome": "Carla Colaborador", "status": "pendente", "valor": 390.45, "descricao": "Registro sintético de colaborador #3 (fábrica)", "origem": "synthetic", "projeto_id": "prj-6b72fd65d1", "email": "carla.colaborador3@exemplo.local", "papel": "operador"}, {"id": 4, "codigo": "COL-8119", "nome": "Diego Colaborador", "status": "cancelado", "valor": 251.19, "descricao": "Registro sintético de colaborador #4 (fábrica)", "origem": "synthetic", "projeto_id": "prj-6b72fd65d1", "email": "diego.colaborador4@exemplo.local", "papel": "usuario"}, {"id": 5, "codigo": "COL-4204", "nome": "Elena Colaborador", "status": "ativo", "valor": 172.04, "descricao": "Registro sintético de colaborador #5 (fábrica)", "origem": "synthetic", "projeto_id": "prj-6b72fd65d1", "email": "elena.colaborador5@exemplo.local", "papel": "admin"}, {"id": 6, "codigo": "COL-6352", "nome": "Fábio Colaborador", "status": "ativo", "valor": 393.52, "descricao": "Registro sintético de colaborador #6 (fábrica)", "origem": "synthetic", "projeto_id": "prj-6b72fd65d1", "email": "fábio.colaborador6@exemplo.local", "papel": "admin"}, {"id": 7, "codigo": "COL-7386", "nome": "Gisele Colaborador", "status": "concluido", "valor": 283.86, "descricao": "Registro sintético de colaborador #7 (fábrica)", "origem": "synthetic", "projeto_id": "prj-6b72fd65d1", "email": "gisele.colaborador7@exemplo.local", "papel": "gestor"}, {"id": 8, "codigo": "COL-3724", "nome": "Hugo Colaborador", "status": "ativo", "valor": 427.24, "descricao": "Registro sintético de colaborador #8 (fábrica)", "origem": "synthetic", "projeto_id": "prj-6b72fd65d1", "email": "hugo.colaborador8@exemplo.local", "papel": "admin"}], "solicitacao": [{"id": 1, "codigo": "SOL-3328", "nome": "Ana Solicitacao", "status": "ativo", "valor": 23.28, "descricao": "Registro sintético de solicitacao #1 (fábrica)", "origem": "synthetic", "projeto_id": "prj-6b72fd65d1", "referencia": "REF-01328", "prioridade": "baixa"}, {"id": 2, "codigo": "SOL-9057", "nome": "Bruno Solicitacao", "status": "pendente", "valor": 180.57, "descricao": "Registro sintético de solicitacao #2 (fábrica)", "origem": "synthetic", "projeto_id": "prj-6b72fd65d1", "referencia": "REF-67057", "prioridade": "alta"}, {"id": 3, "codigo": "SOL-9893", "nome": "Carla Solicitacao", "status": "pendente", "valor": 168.93, "descricao": "Registro sintético de solicitacao #3 (fábrica)", "origem": "synthetic", "projeto_id": "prj-6b72fd65d1", "referencia": "REF-15893", "prioridade": "media"}, {"id": 4, "codigo": "SOL-6016", "nome": "Diego Solicitacao", "status": "ativo", "valor": 270.16, "descricao": "Registro sintético de solicitacao #4 (fábrica)", "origem": "synthetic", "projeto_id": "prj-6b72fd65d1", "referencia": "REF-76016", "prioridade": "baixa"}, {"id": 5, "codigo": "SOL-6655", "nome": "Elena Solicitacao", "status": "cancelado", "valor": 176.55, "descricao": "Registro sintético de solicitacao #5 (fábrica)", "origem": "synthetic", "projeto_id": "prj-6b72fd65d1", "referencia": "REF-16655", "prioridade": "baixa"}, {"id": 6, "codigo": "SOL-7457", "nome": "Fábio Solicitacao", "status": "pendente", "valor": 344.57, "descricao": "Registro sintético de solicitacao #6 (fábrica)", "origem": "synthetic", "projeto_id": "prj-6b72fd65d1", "referencia": "REF-83457", "prioridade": "media"}, {"id": 7, "codigo": "SOL-3117", "nome": "Gisele Solicitacao", "status": "pendente", "valor": 411.17, "descricao": "Registro sintético de solicitacao #7 (fábrica)", "origem": "synthetic", "projeto_id": "prj-6b72fd65d1", "referencia": "REF-90117", "prioridade": "alta"}, {"id": 8, "codigo": "SOL-3551", "nome": "Hugo Solicitacao", "status": "cancelado", "valor": 485.51, "descricao": "Registro sintético de solicitacao #8 (fábrica)", "origem": "synthetic", "projeto_id": "prj-6b72fd65d1", "referencia": "REF-97551", "prioridade": "media"}], "aprovacao": [{"id": 1, "codigo": "APR-5553", "nome": "Ana Aprovacao", "status": "pendente", "valor": 295.53, "descricao": "Registro sintético de aprovacao #1 (fábrica)", "origem": "synthetic", "projeto_id": "prj-6b72fd65d1"}, {"id": 2, "codigo": "APR-9623", "nome": "Bruno Aprovacao", "status": "cancelado", "valor": 336.23, "descricao": "Registro sintético de aprovacao #2 (fábrica)", "origem": "synthetic", "projeto_id": "prj-6b72fd65d1"}, {"id": 3, "codigo": "APR-3351", "nome": "Carla Aprovacao", "status": "cancelado", "valor": 463.51, "descricao": "Registro sintético de aprovacao #3 (fábrica)", "origem": "synthetic", "projeto_id": "prj-6b72fd65d1"}, {"id": 4, "codigo": "APR-3786", "nome": "Diego Aprovacao", "status": "concluido", "valor": 317.86, "descricao": "Registro sintético de aprovacao #4 (fábrica)", "origem": "synthetic", "projeto_id": "prj-6b72fd65d1"}, {"id": 5, "codigo": "APR-5332", "nome": "Elena Aprovacao", "status": "ativo", "valor": 423.32, "descricao": "Registro sintético de aprovacao #5 (fábrica)", "origem": "synthetic", "projeto_id": "prj-6b72fd65d1"}, {"id": 6, "codigo": "APR-5769", "nome": "Fábio Aprovacao", "status": "pendente", "valor": 457.69, "descricao": "Registro sintético de aprovacao #6 (fábrica)", "origem": "synthetic", "projeto_id": "prj-6b72fd65d1"}, {"id": 7, "codigo": "APR-1706", "nome": "Gisele Aprovacao", "status": "concluido", "valor": 137.06, "descricao": "Registro sintético de aprovacao #7 (fábrica)", "origem": "synthetic", "projeto_id": "prj-6b72fd65d1"}, {"id": 8, "codigo": "APR-9197", "nome": "Hugo Aprovacao", "status": "pendente", "valor": 251.97, "descricao": "Registro sintético de aprovacao #8 (fábrica)", "origem": "synthetic", "projeto_id": "prj-6b72fd65d1"}], "anexo": [{"id": 1, "codigo": "ANE-4085", "nome": "Ana Anexo", "status": "pendente", "valor": 270.85, "descricao": "Registro sintético de anexo #1 (fábrica)", "origem": "synthetic", "projeto_id": "prj-6b72fd65d1"}, {"id": 2, "codigo": "ANE-7024", "nome": "Bruno Anexo", "status": "ativo", "valor": 320.24, "descricao": "Registro sintético de anexo #2 (fábrica)", "origem": "synthetic", "projeto_id": "prj-6b72fd65d1"}, {"id": 3, "codigo": "ANE-2704", "nome": "Carla Anexo", "status": "ativo", "valor": 237.04, "descricao": "Registro sintético de anexo #3 (fábrica)", "origem": "synthetic", "projeto_id": "prj-6b72fd65d1"}, {"id": 4, "codigo": "ANE-2219", "nome": "Diego Anexo", "status": "cancelado", "valor": 342.19, "descricao": "Registro sintético de anexo #4 (fábrica)", "origem": "synthetic", "projeto_id": "prj-6b72fd65d1"}, {"id": 5, "codigo": "ANE-2545", "nome": "Elena Anexo", "status": "pendente", "valor": 165.45, "descricao": "Registro sintético de anexo #5 (fábrica)", "origem": "synthetic", "projeto_id": "prj-6b72fd65d1"}, {"id": 6, "codigo": "ANE-7531", "nome": "Fábio Anexo", "status": "cancelado", "valor": 395.31, "descricao": "Registro sintético de anexo #6 (fábrica)", "origem": "synthetic", "projeto_id": "prj-6b72fd65d1"}, {"id": 7, "codigo": "ANE-2084", "nome": "Gisele Anexo", "status": "ativo", "valor": 450.84, "descricao": "Registro sintético de anexo #7 (fábrica)", "origem": "synthetic", "projeto_id": "prj-6b72fd65d1"}, {"id": 8, "codigo": "ANE-5890", "nome": "Hugo Anexo", "status": "concluido", "valor": 178.9, "descricao": "Registro sintético de anexo #8 (fábrica)", "origem": "synthetic", "projeto_id": "prj-6b72fd65d1"}]}''')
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
