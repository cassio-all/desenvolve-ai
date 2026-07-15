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

_SEED_EMBEDDED = json.loads(r'''{"colaborador": [{"id": 1, "codigo": "COL-9457", "nome": "Ana Colaborador", "status": "pendente", "valor": 324.57, "descricao": "Registro sintético de colaborador #1 (fábrica)", "origem": "synthetic", "projeto_id": "prj-60a3bcd4e9", "email": "ana.colaborador1@exemplo.local", "papel": "operador"}, {"id": 2, "codigo": "COL-4991", "nome": "Bruno Colaborador", "status": "cancelado", "valor": 219.91, "descricao": "Registro sintético de colaborador #2 (fábrica)", "origem": "synthetic", "projeto_id": "prj-60a3bcd4e9", "email": "bruno.colaborador2@exemplo.local", "papel": "usuario"}, {"id": 3, "codigo": "COL-3312", "nome": "Carla Colaborador", "status": "ativo", "valor": 83.12, "descricao": "Registro sintético de colaborador #3 (fábrica)", "origem": "synthetic", "projeto_id": "prj-60a3bcd4e9", "email": "carla.colaborador3@exemplo.local", "papel": "admin"}, {"id": 4, "codigo": "COL-7131", "nome": "Diego Colaborador", "status": "cancelado", "valor": 231.31, "descricao": "Registro sintético de colaborador #4 (fábrica)", "origem": "synthetic", "projeto_id": "prj-60a3bcd4e9", "email": "diego.colaborador4@exemplo.local", "papel": "usuario"}, {"id": 5, "codigo": "COL-8470", "nome": "Elena Colaborador", "status": "concluido", "valor": 374.7, "descricao": "Registro sintético de colaborador #5 (fábrica)", "origem": "synthetic", "projeto_id": "prj-60a3bcd4e9", "email": "elena.colaborador5@exemplo.local", "papel": "gestor"}, {"id": 6, "codigo": "COL-1894", "nome": "Fábio Colaborador", "status": "concluido", "valor": 308.94, "descricao": "Registro sintético de colaborador #6 (fábrica)", "origem": "synthetic", "projeto_id": "prj-60a3bcd4e9", "email": "fábio.colaborador6@exemplo.local", "papel": "gestor"}, {"id": 7, "codigo": "COL-1509", "nome": "Gisele Colaborador", "status": "pendente", "valor": 45.09, "descricao": "Registro sintético de colaborador #7 (fábrica)", "origem": "synthetic", "projeto_id": "prj-60a3bcd4e9", "email": "gisele.colaborador7@exemplo.local", "papel": "operador"}, {"id": 8, "codigo": "COL-8385", "nome": "Hugo Colaborador", "status": "pendente", "valor": 33.85, "descricao": "Registro sintético de colaborador #8 (fábrica)", "origem": "synthetic", "projeto_id": "prj-60a3bcd4e9", "email": "hugo.colaborador8@exemplo.local", "papel": "operador"}], "solicitacao": [{"id": 1, "codigo": "SOL-2523", "nome": "Ana Solicitacao", "status": "cancelado", "valor": 475.23, "descricao": "Registro sintético de solicitacao #1 (fábrica)", "origem": "synthetic", "projeto_id": "prj-60a3bcd4e9", "referencia": "REF-96523", "prioridade": "alta"}, {"id": 2, "codigo": "SOL-1243", "nome": "Bruno Solicitacao", "status": "cancelado", "valor": 152.43, "descricao": "Registro sintético de solicitacao #2 (fábrica)", "origem": "synthetic", "projeto_id": "prj-60a3bcd4e9", "referencia": "REF-64243", "prioridade": "baixa"}, {"id": 3, "codigo": "SOL-4057", "nome": "Carla Solicitacao", "status": "pendente", "valor": 60.57, "descricao": "Registro sintético de solicitacao #3 (fábrica)", "origem": "synthetic", "projeto_id": "prj-60a3bcd4e9", "referencia": "REF-05057", "prioridade": "baixa"}, {"id": 4, "codigo": "SOL-4967", "nome": "Diego Solicitacao", "status": "cancelado", "valor": 319.67, "descricao": "Registro sintético de solicitacao #4 (fábrica)", "origem": "synthetic", "projeto_id": "prj-60a3bcd4e9", "referencia": "REF-80967", "prioridade": "media"}, {"id": 5, "codigo": "SOL-9855", "nome": "Elena Solicitacao", "status": "cancelado", "valor": 378.55, "descricao": "Registro sintético de solicitacao #5 (fábrica)", "origem": "synthetic", "projeto_id": "prj-60a3bcd4e9", "referencia": "REF-86855", "prioridade": "alta"}, {"id": 6, "codigo": "SOL-2546", "nome": "Fábio Solicitacao", "status": "concluido", "valor": 425.46, "descricao": "Registro sintético de solicitacao #6 (fábrica)", "origem": "synthetic", "projeto_id": "prj-60a3bcd4e9", "referencia": "REF-41546", "prioridade": "media"}, {"id": 7, "codigo": "SOL-7101", "nome": "Gisele Solicitacao", "status": "pendente", "valor": 221.01, "descricao": "Registro sintético de solicitacao #7 (fábrica)", "origem": "synthetic", "projeto_id": "prj-60a3bcd4e9", "referencia": "REF-71101", "prioridade": "alta"}, {"id": 8, "codigo": "SOL-5429", "nome": "Hugo Solicitacao", "status": "pendente", "valor": 254.29, "descricao": "Registro sintético de solicitacao #8 (fábrica)", "origem": "synthetic", "projeto_id": "prj-60a3bcd4e9", "referencia": "REF-24429", "prioridade": "media"}], "aprovacao": [{"id": 1, "codigo": "APR-7169", "nome": "Ana Aprovacao", "status": "pendente", "valor": 311.69, "descricao": "Registro sintético de aprovacao #1 (fábrica)", "origem": "synthetic", "projeto_id": "prj-60a3bcd4e9"}, {"id": 2, "codigo": "APR-9354", "nome": "Bruno Aprovacao", "status": "concluido", "valor": 303.54, "descricao": "Registro sintético de aprovacao #2 (fábrica)", "origem": "synthetic", "projeto_id": "prj-60a3bcd4e9"}, {"id": 3, "codigo": "APR-4863", "nome": "Carla Aprovacao", "status": "cancelado", "valor": 78.63, "descricao": "Registro sintético de aprovacao #3 (fábrica)", "origem": "synthetic", "projeto_id": "prj-60a3bcd4e9"}, {"id": 4, "codigo": "APR-2771", "nome": "Diego Aprovacao", "status": "cancelado", "valor": 127.71, "descricao": "Registro sintético de aprovacao #4 (fábrica)", "origem": "synthetic", "projeto_id": "prj-60a3bcd4e9"}, {"id": 5, "codigo": "APR-8772", "nome": "Elena Aprovacao", "status": "ativo", "valor": 57.72, "descricao": "Registro sintético de aprovacao #5 (fábrica)", "origem": "synthetic", "projeto_id": "prj-60a3bcd4e9"}, {"id": 6, "codigo": "APR-7687", "nome": "Fábio Aprovacao", "status": "cancelado", "valor": 366.87, "descricao": "Registro sintético de aprovacao #6 (fábrica)", "origem": "synthetic", "projeto_id": "prj-60a3bcd4e9"}, {"id": 7, "codigo": "APR-9854", "nome": "Gisele Aprovacao", "status": "concluido", "valor": 238.54, "descricao": "Registro sintético de aprovacao #7 (fábrica)", "origem": "synthetic", "projeto_id": "prj-60a3bcd4e9"}, {"id": 8, "codigo": "APR-9301", "nome": "Hugo Aprovacao", "status": "pendente", "valor": 133.01, "descricao": "Registro sintético de aprovacao #8 (fábrica)", "origem": "synthetic", "projeto_id": "prj-60a3bcd4e9"}], "anexo": [{"id": 1, "codigo": "ANE-2379", "nome": "Ana Anexo", "status": "cancelado", "valor": 63.79, "descricao": "Registro sintético de anexo #1 (fábrica)", "origem": "synthetic", "projeto_id": "prj-60a3bcd4e9"}, {"id": 2, "codigo": "ANE-5016", "nome": "Bruno Anexo", "status": "ativo", "valor": 280.16, "descricao": "Registro sintético de anexo #2 (fábrica)", "origem": "synthetic", "projeto_id": "prj-60a3bcd4e9"}, {"id": 3, "codigo": "ANE-8955", "nome": "Carla Anexo", "status": "cancelado", "valor": 299.55, "descricao": "Registro sintético de anexo #3 (fábrica)", "origem": "synthetic", "projeto_id": "prj-60a3bcd4e9"}, {"id": 4, "codigo": "ANE-3014", "nome": "Diego Anexo", "status": "concluido", "valor": 120.14, "descricao": "Registro sintético de anexo #4 (fábrica)", "origem": "synthetic", "projeto_id": "prj-60a3bcd4e9"}, {"id": 5, "codigo": "ANE-8391", "nome": "Elena Anexo", "status": "cancelado", "valor": 323.91, "descricao": "Registro sintético de anexo #5 (fábrica)", "origem": "synthetic", "projeto_id": "prj-60a3bcd4e9"}, {"id": 6, "codigo": "ANE-2528", "nome": "Fábio Anexo", "status": "ativo", "valor": 65.28, "descricao": "Registro sintético de anexo #6 (fábrica)", "origem": "synthetic", "projeto_id": "prj-60a3bcd4e9"}, {"id": 7, "codigo": "ANE-5401", "nome": "Gisele Anexo", "status": "pendente", "valor": 474.01, "descricao": "Registro sintético de anexo #7 (fábrica)", "origem": "synthetic", "projeto_id": "prj-60a3bcd4e9"}, {"id": 8, "codigo": "ANE-3293", "nome": "Hugo Anexo", "status": "pendente", "valor": 52.93, "descricao": "Registro sintético de anexo #8 (fábrica)", "origem": "synthetic", "projeto_id": "prj-60a3bcd4e9"}]}''')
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
