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

_SEED_EMBEDDED = json.loads(r'''{"colaborador": [{"id": 1, "codigo": "COL-4637", "nome": "Ana Colaborador", "status": "pendente", "valor": 216.37, "descricao": "Registro sintético de colaborador #1 (fábrica)", "origem": "synthetic", "projeto_id": "prj-dd7d941789", "email": "ana.colaborador1@exemplo.local", "papel": "operador"}, {"id": 2, "codigo": "COL-5134", "nome": "Bruno Colaborador", "status": "concluido", "valor": 101.34, "descricao": "Registro sintético de colaborador #2 (fábrica)", "origem": "synthetic", "projeto_id": "prj-dd7d941789", "email": "bruno.colaborador2@exemplo.local", "papel": "gestor"}, {"id": 3, "codigo": "COL-9521", "nome": "Carla Colaborador", "status": "pendente", "valor": 265.21, "descricao": "Registro sintético de colaborador #3 (fábrica)", "origem": "synthetic", "projeto_id": "prj-dd7d941789", "email": "carla.colaborador3@exemplo.local", "papel": "operador"}, {"id": 4, "codigo": "COL-1377", "nome": "Diego Colaborador", "status": "pendente", "valor": 53.77, "descricao": "Registro sintético de colaborador #4 (fábrica)", "origem": "synthetic", "projeto_id": "prj-dd7d941789", "email": "diego.colaborador4@exemplo.local", "papel": "operador"}, {"id": 5, "codigo": "COL-5556", "nome": "Elena Colaborador", "status": "ativo", "valor": 135.56, "descricao": "Registro sintético de colaborador #5 (fábrica)", "origem": "synthetic", "projeto_id": "prj-dd7d941789", "email": "elena.colaborador5@exemplo.local", "papel": "admin"}, {"id": 6, "codigo": "COL-9134", "nome": "Fábio Colaborador", "status": "concluido", "valor": 221.34, "descricao": "Registro sintético de colaborador #6 (fábrica)", "origem": "synthetic", "projeto_id": "prj-dd7d941789", "email": "fábio.colaborador6@exemplo.local", "papel": "gestor"}, {"id": 7, "codigo": "COL-1085", "nome": "Gisele Colaborador", "status": "pendente", "valor": 300.85, "descricao": "Registro sintético de colaborador #7 (fábrica)", "origem": "synthetic", "projeto_id": "prj-dd7d941789", "email": "gisele.colaborador7@exemplo.local", "papel": "operador"}, {"id": 8, "codigo": "COL-2156", "nome": "Hugo Colaborador", "status": "ativo", "valor": 191.56, "descricao": "Registro sintético de colaborador #8 (fábrica)", "origem": "synthetic", "projeto_id": "prj-dd7d941789", "email": "hugo.colaborador8@exemplo.local", "papel": "admin"}], "solicitacao": [{"id": 1, "codigo": "SOL-3366", "nome": "Ana Solicitacao", "status": "concluido", "valor": 213.66, "descricao": "Registro sintético de solicitacao #1 (fábrica)", "origem": "synthetic", "projeto_id": "prj-dd7d941789", "referencia": "REF-20366", "prioridade": "alta"}, {"id": 2, "codigo": "SOL-1310", "nome": "Bruno Solicitacao", "status": "concluido", "valor": 23.1, "descricao": "Registro sintético de solicitacao #2 (fábrica)", "origem": "synthetic", "projeto_id": "prj-dd7d941789", "referencia": "REF-01310", "prioridade": "media"}, {"id": 3, "codigo": "SOL-5302", "nome": "Carla Solicitacao", "status": "concluido", "valor": 123.02, "descricao": "Registro sintético de solicitacao #3 (fábrica)", "origem": "synthetic", "projeto_id": "prj-dd7d941789", "referencia": "REF-11302", "prioridade": "baixa"}, {"id": 4, "codigo": "SOL-2996", "nome": "Diego Solicitacao", "status": "ativo", "valor": 239.96, "descricao": "Registro sintético de solicitacao #4 (fábrica)", "origem": "synthetic", "projeto_id": "prj-dd7d941789", "referencia": "REF-72996", "prioridade": "media"}, {"id": 5, "codigo": "SOL-1278", "nome": "Elena Solicitacao", "status": "concluido", "valor": 92.78, "descricao": "Registro sintético de solicitacao #5 (fábrica)", "origem": "synthetic", "projeto_id": "prj-dd7d941789", "referencia": "REF-58278", "prioridade": "alta"}, {"id": 6, "codigo": "SOL-4491", "nome": "Fábio Solicitacao", "status": "cancelado", "valor": 114.91, "descricao": "Registro sintético de solicitacao #6 (fábrica)", "origem": "synthetic", "projeto_id": "prj-dd7d941789", "referencia": "REF-60491", "prioridade": "alta"}, {"id": 7, "codigo": "SOL-6919", "nome": "Gisele Solicitacao", "status": "cancelado", "valor": 349.19, "descricao": "Registro sintético de solicitacao #7 (fábrica)", "origem": "synthetic", "projeto_id": "prj-dd7d941789", "referencia": "REF-83919", "prioridade": "baixa"}, {"id": 8, "codigo": "SOL-9834", "nome": "Hugo Solicitacao", "status": "concluido", "valor": 48.34, "descricao": "Registro sintético de solicitacao #8 (fábrica)", "origem": "synthetic", "projeto_id": "prj-dd7d941789", "referencia": "REF-53834", "prioridade": "alta"}], "aprovacao": [{"id": 1, "codigo": "APR-5941", "nome": "Ana Aprovacao", "status": "pendente", "valor": 219.41, "descricao": "Registro sintético de aprovacao #1 (fábrica)", "origem": "synthetic", "projeto_id": "prj-dd7d941789"}, {"id": 2, "codigo": "APR-8878", "nome": "Bruno Aprovacao", "status": "concluido", "valor": 278.78, "descricao": "Registro sintético de aprovacao #2 (fábrica)", "origem": "synthetic", "projeto_id": "prj-dd7d941789"}, {"id": 3, "codigo": "APR-1692", "nome": "Carla Aprovacao", "status": "ativo", "valor": 206.92, "descricao": "Registro sintético de aprovacao #3 (fábrica)", "origem": "synthetic", "projeto_id": "prj-dd7d941789"}, {"id": 4, "codigo": "APR-1234", "nome": "Diego Aprovacao", "status": "concluido", "valor": 82.34, "descricao": "Registro sintético de aprovacao #4 (fábrica)", "origem": "synthetic", "projeto_id": "prj-dd7d941789"}, {"id": 5, "codigo": "APR-7877", "nome": "Elena Aprovacao", "status": "pendente", "valor": 318.77, "descricao": "Registro sintético de aprovacao #5 (fábrica)", "origem": "synthetic", "projeto_id": "prj-dd7d941789"}, {"id": 6, "codigo": "APR-3553", "nome": "Fábio Aprovacao", "status": "pendente", "valor": 395.53, "descricao": "Registro sintético de aprovacao #6 (fábrica)", "origem": "synthetic", "projeto_id": "prj-dd7d941789"}, {"id": 7, "codigo": "APR-4665", "nome": "Gisele Aprovacao", "status": "pendente", "valor": 426.65, "descricao": "Registro sintético de aprovacao #7 (fábrica)", "origem": "synthetic", "projeto_id": "prj-dd7d941789"}, {"id": 8, "codigo": "APR-2760", "nome": "Hugo Aprovacao", "status": "ativo", "valor": 327.6, "descricao": "Registro sintético de aprovacao #8 (fábrica)", "origem": "synthetic", "projeto_id": "prj-dd7d941789"}], "anexo": [{"id": 1, "codigo": "ANE-9133", "nome": "Ana Anexo", "status": "pendente", "valor": 251.33, "descricao": "Registro sintético de anexo #1 (fábrica)", "origem": "synthetic", "projeto_id": "prj-dd7d941789"}, {"id": 2, "codigo": "ANE-6777", "nome": "Bruno Anexo", "status": "pendente", "valor": 117.77, "descricao": "Registro sintético de anexo #2 (fábrica)", "origem": "synthetic", "projeto_id": "prj-dd7d941789"}, {"id": 3, "codigo": "ANE-8834", "nome": "Carla Anexo", "status": "concluido", "valor": 288.34, "descricao": "Registro sintético de anexo #3 (fábrica)", "origem": "synthetic", "projeto_id": "prj-dd7d941789"}, {"id": 4, "codigo": "ANE-9665", "nome": "Diego Anexo", "status": "pendente", "valor": 116.65, "descricao": "Registro sintético de anexo #4 (fábrica)", "origem": "synthetic", "projeto_id": "prj-dd7d941789"}, {"id": 5, "codigo": "ANE-2870", "nome": "Elena Anexo", "status": "concluido", "valor": 348.7, "descricao": "Registro sintético de anexo #5 (fábrica)", "origem": "synthetic", "projeto_id": "prj-dd7d941789"}, {"id": 6, "codigo": "ANE-2714", "nome": "Fábio Anexo", "status": "concluido", "valor": 147.14, "descricao": "Registro sintético de anexo #6 (fábrica)", "origem": "synthetic", "projeto_id": "prj-dd7d941789"}, {"id": 7, "codigo": "ANE-6441", "nome": "Gisele Anexo", "status": "pendente", "valor": 254.41, "descricao": "Registro sintético de anexo #7 (fábrica)", "origem": "synthetic", "projeto_id": "prj-dd7d941789"}, {"id": 8, "codigo": "ANE-4202", "nome": "Hugo Anexo", "status": "concluido", "valor": 322.02, "descricao": "Registro sintético de anexo #8 (fábrica)", "origem": "synthetic", "projeto_id": "prj-dd7d941789"}]}''')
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
