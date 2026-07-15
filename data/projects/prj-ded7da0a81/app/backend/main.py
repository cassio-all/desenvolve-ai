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

_SEED_EMBEDDED = json.loads(r'''{"colaborador": [{"id": 1, "codigo": "COL-1922", "nome": "Ana Colaborador", "status": "concluido", "valor": 489.22, "descricao": "Registro sintético de colaborador #1 (fábrica)", "origem": "synthetic", "projeto_id": "prj-ded7da0a81", "email": "ana.colaborador1@exemplo.local", "papel": "gestor"}, {"id": 2, "codigo": "COL-9733", "nome": "Bruno Colaborador", "status": "pendente", "valor": 227.33, "descricao": "Registro sintético de colaborador #2 (fábrica)", "origem": "synthetic", "projeto_id": "prj-ded7da0a81", "email": "bruno.colaborador2@exemplo.local", "papel": "operador"}, {"id": 3, "codigo": "COL-6326", "nome": "Carla Colaborador", "status": "concluido", "valor": 263.26, "descricao": "Registro sintético de colaborador #3 (fábrica)", "origem": "synthetic", "projeto_id": "prj-ded7da0a81", "email": "carla.colaborador3@exemplo.local", "papel": "gestor"}, {"id": 4, "codigo": "COL-3050", "nome": "Diego Colaborador", "status": "concluido", "valor": 130.5, "descricao": "Registro sintético de colaborador #4 (fábrica)", "origem": "synthetic", "projeto_id": "prj-ded7da0a81", "email": "diego.colaborador4@exemplo.local", "papel": "gestor"}, {"id": 5, "codigo": "COL-7281", "nome": "Elena Colaborador", "status": "pendente", "valor": 292.81, "descricao": "Registro sintético de colaborador #5 (fábrica)", "origem": "synthetic", "projeto_id": "prj-ded7da0a81", "email": "elena.colaborador5@exemplo.local", "papel": "operador"}, {"id": 6, "codigo": "COL-8437", "nome": "Fábio Colaborador", "status": "pendente", "valor": 194.37, "descricao": "Registro sintético de colaborador #6 (fábrica)", "origem": "synthetic", "projeto_id": "prj-ded7da0a81", "email": "fábio.colaborador6@exemplo.local", "papel": "operador"}, {"id": 7, "codigo": "COL-2413", "nome": "Gisele Colaborador", "status": "pendente", "valor": 64.13, "descricao": "Registro sintético de colaborador #7 (fábrica)", "origem": "synthetic", "projeto_id": "prj-ded7da0a81", "email": "gisele.colaborador7@exemplo.local", "papel": "operador"}, {"id": 8, "codigo": "COL-7231", "nome": "Hugo Colaborador", "status": "cancelado", "valor": 102.31, "descricao": "Registro sintético de colaborador #8 (fábrica)", "origem": "synthetic", "projeto_id": "prj-ded7da0a81", "email": "hugo.colaborador8@exemplo.local", "papel": "usuario"}], "solicitacao": [{"id": 1, "codigo": "SOL-7155", "nome": "Ana Solicitacao", "status": "cancelado", "valor": 51.55, "descricao": "Registro sintético de solicitacao #1 (fábrica)", "origem": "synthetic", "projeto_id": "prj-ded7da0a81", "referencia": "REF-54155", "prioridade": "alta"}, {"id": 2, "codigo": "SOL-1396", "nome": "Bruno Solicitacao", "status": "ativo", "valor": 453.96, "descricao": "Registro sintético de solicitacao #2 (fábrica)", "origem": "synthetic", "projeto_id": "prj-ded7da0a81", "referencia": "REF-44396", "prioridade": "baixa"}, {"id": 3, "codigo": "SOL-8378", "nome": "Carla Solicitacao", "status": "concluido", "valor": 433.78, "descricao": "Registro sintético de solicitacao #3 (fábrica)", "origem": "synthetic", "projeto_id": "prj-ded7da0a81", "referencia": "REF-42378", "prioridade": "media"}, {"id": 4, "codigo": "SOL-7746", "nome": "Diego Solicitacao", "status": "concluido", "valor": 297.46, "descricao": "Registro sintético de solicitacao #4 (fábrica)", "origem": "synthetic", "projeto_id": "prj-ded7da0a81", "referencia": "REF-28746", "prioridade": "alta"}, {"id": 5, "codigo": "SOL-2342", "nome": "Elena Solicitacao", "status": "concluido", "valor": 13.42, "descricao": "Registro sintético de solicitacao #5 (fábrica)", "origem": "synthetic", "projeto_id": "prj-ded7da0a81", "referencia": "REF-50342", "prioridade": "media"}, {"id": 6, "codigo": "SOL-1816", "nome": "Fábio Solicitacao", "status": "ativo", "valor": 328.16, "descricao": "Registro sintético de solicitacao #6 (fábrica)", "origem": "synthetic", "projeto_id": "prj-ded7da0a81", "referencia": "REF-31816", "prioridade": "baixa"}, {"id": 7, "codigo": "SOL-3696", "nome": "Gisele Solicitacao", "status": "ativo", "valor": 326.96, "descricao": "Registro sintético de solicitacao #7 (fábrica)", "origem": "synthetic", "projeto_id": "prj-ded7da0a81", "referencia": "REF-31696", "prioridade": "alta"}, {"id": 8, "codigo": "SOL-5270", "nome": "Hugo Solicitacao", "status": "concluido", "valor": 32.7, "descricao": "Registro sintético de solicitacao #8 (fábrica)", "origem": "synthetic", "projeto_id": "prj-ded7da0a81", "referencia": "REF-02270", "prioridade": "media"}], "aprovacao": [{"id": 1, "codigo": "APR-6490", "nome": "Ana Aprovacao", "status": "concluido", "valor": 314.9, "descricao": "Registro sintético de aprovacao #1 (fábrica)", "origem": "synthetic", "projeto_id": "prj-ded7da0a81"}, {"id": 2, "codigo": "APR-7564", "nome": "Bruno Aprovacao", "status": "ativo", "valor": 415.64, "descricao": "Registro sintético de aprovacao #2 (fábrica)", "origem": "synthetic", "projeto_id": "prj-ded7da0a81"}, {"id": 3, "codigo": "APR-5168", "nome": "Carla Aprovacao", "status": "ativo", "valor": 491.68, "descricao": "Registro sintético de aprovacao #3 (fábrica)", "origem": "synthetic", "projeto_id": "prj-ded7da0a81"}, {"id": 4, "codigo": "APR-3573", "nome": "Diego Aprovacao", "status": "pendente", "valor": 355.73, "descricao": "Registro sintético de aprovacao #4 (fábrica)", "origem": "synthetic", "projeto_id": "prj-ded7da0a81"}, {"id": 5, "codigo": "APR-4884", "nome": "Elena Aprovacao", "status": "ativo", "valor": 88.84, "descricao": "Registro sintético de aprovacao #5 (fábrica)", "origem": "synthetic", "projeto_id": "prj-ded7da0a81"}, {"id": 6, "codigo": "APR-5174", "nome": "Fábio Aprovacao", "status": "concluido", "valor": 201.74, "descricao": "Registro sintético de aprovacao #6 (fábrica)", "origem": "synthetic", "projeto_id": "prj-ded7da0a81"}, {"id": 7, "codigo": "APR-7301", "nome": "Gisele Aprovacao", "status": "pendente", "valor": 123.01, "descricao": "Registro sintético de aprovacao #7 (fábrica)", "origem": "synthetic", "projeto_id": "prj-ded7da0a81"}, {"id": 8, "codigo": "APR-8471", "nome": "Hugo Aprovacao", "status": "cancelado", "valor": 184.71, "descricao": "Registro sintético de aprovacao #8 (fábrica)", "origem": "synthetic", "projeto_id": "prj-ded7da0a81"}], "anexo": [{"id": 1, "codigo": "ANE-7395", "nome": "Ana Anexo", "status": "cancelado", "valor": 103.95, "descricao": "Registro sintético de anexo #1 (fábrica)", "origem": "synthetic", "projeto_id": "prj-ded7da0a81"}, {"id": 2, "codigo": "ANE-6351", "nome": "Bruno Anexo", "status": "cancelado", "valor": 433.51, "descricao": "Registro sintético de anexo #2 (fábrica)", "origem": "synthetic", "projeto_id": "prj-ded7da0a81"}, {"id": 3, "codigo": "ANE-7832", "nome": "Carla Anexo", "status": "ativo", "valor": 18.32, "descricao": "Registro sintético de anexo #3 (fábrica)", "origem": "synthetic", "projeto_id": "prj-ded7da0a81"}, {"id": 4, "codigo": "ANE-9872", "nome": "Diego Anexo", "status": "ativo", "valor": 148.72, "descricao": "Registro sintético de anexo #4 (fábrica)", "origem": "synthetic", "projeto_id": "prj-ded7da0a81"}, {"id": 5, "codigo": "ANE-5070", "nome": "Elena Anexo", "status": "concluido", "valor": 170.7, "descricao": "Registro sintético de anexo #5 (fábrica)", "origem": "synthetic", "projeto_id": "prj-ded7da0a81"}, {"id": 6, "codigo": "ANE-7643", "nome": "Fábio Anexo", "status": "cancelado", "valor": 256.43, "descricao": "Registro sintético de anexo #6 (fábrica)", "origem": "synthetic", "projeto_id": "prj-ded7da0a81"}, {"id": 7, "codigo": "ANE-5380", "nome": "Gisele Anexo", "status": "ativo", "valor": 263.8, "descricao": "Registro sintético de anexo #7 (fábrica)", "origem": "synthetic", "projeto_id": "prj-ded7da0a81"}, {"id": 8, "codigo": "ANE-6309", "nome": "Hugo Anexo", "status": "pendente", "valor": 133.09, "descricao": "Registro sintético de anexo #8 (fábrica)", "origem": "synthetic", "projeto_id": "prj-ded7da0a81"}]}''')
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
