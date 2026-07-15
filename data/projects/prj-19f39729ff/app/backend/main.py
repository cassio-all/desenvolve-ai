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

_SEED_EMBEDDED = json.loads(r'''{"colaborador": [{"id": 1, "codigo": "COL-1079", "nome": "Ana Colaborador", "status": "cancelado", "valor": 430.79, "descricao": "Registro sintético de colaborador #1 (fábrica)", "origem": "synthetic", "projeto_id": "prj-19f39729ff", "email": "ana.colaborador1@exemplo.local", "papel": "usuario"}, {"id": 2, "codigo": "COL-5747", "nome": "Bruno Colaborador", "status": "cancelado", "valor": 287.47, "descricao": "Registro sintético de colaborador #2 (fábrica)", "origem": "synthetic", "projeto_id": "prj-19f39729ff", "email": "bruno.colaborador2@exemplo.local", "papel": "usuario"}, {"id": 3, "codigo": "COL-4155", "nome": "Carla Colaborador", "status": "cancelado", "valor": 41.55, "descricao": "Registro sintético de colaborador #3 (fábrica)", "origem": "synthetic", "projeto_id": "prj-19f39729ff", "email": "carla.colaborador3@exemplo.local", "papel": "usuario"}, {"id": 4, "codigo": "COL-5689", "nome": "Diego Colaborador", "status": "pendente", "valor": 116.89, "descricao": "Registro sintético de colaborador #4 (fábrica)", "origem": "synthetic", "projeto_id": "prj-19f39729ff", "email": "diego.colaborador4@exemplo.local", "papel": "operador"}, {"id": 5, "codigo": "COL-6308", "nome": "Elena Colaborador", "status": "ativo", "valor": 123.08, "descricao": "Registro sintético de colaborador #5 (fábrica)", "origem": "synthetic", "projeto_id": "prj-19f39729ff", "email": "elena.colaborador5@exemplo.local", "papel": "admin"}, {"id": 6, "codigo": "COL-3837", "nome": "Fábio Colaborador", "status": "pendente", "valor": 238.37, "descricao": "Registro sintético de colaborador #6 (fábrica)", "origem": "synthetic", "projeto_id": "prj-19f39729ff", "email": "fábio.colaborador6@exemplo.local", "papel": "operador"}, {"id": 7, "codigo": "COL-6851", "nome": "Gisele Colaborador", "status": "cancelado", "valor": 458.51, "descricao": "Registro sintético de colaborador #7 (fábrica)", "origem": "synthetic", "projeto_id": "prj-19f39729ff", "email": "gisele.colaborador7@exemplo.local", "papel": "usuario"}, {"id": 8, "codigo": "COL-2452", "nome": "Hugo Colaborador", "status": "ativo", "valor": 324.52, "descricao": "Registro sintético de colaborador #8 (fábrica)", "origem": "synthetic", "projeto_id": "prj-19f39729ff", "email": "hugo.colaborador8@exemplo.local", "papel": "admin"}], "solicitacao": [{"id": 1, "codigo": "SOL-5516", "nome": "Ana Solicitacao", "status": "ativo", "valor": 425.16, "descricao": "Registro sintético de solicitacao #1 (fábrica)", "origem": "synthetic", "projeto_id": "prj-19f39729ff", "referencia": "REF-41516", "prioridade": "media"}, {"id": 2, "codigo": "SOL-6744", "nome": "Bruno Solicitacao", "status": "ativo", "valor": 157.44, "descricao": "Registro sintético de solicitacao #2 (fábrica)", "origem": "synthetic", "projeto_id": "prj-19f39729ff", "referencia": "REF-14744", "prioridade": "alta"}, {"id": 3, "codigo": "SOL-9622", "nome": "Carla Solicitacao", "status": "concluido", "valor": 306.22, "descricao": "Registro sintético de solicitacao #3 (fábrica)", "origem": "synthetic", "projeto_id": "prj-19f39729ff", "referencia": "REF-79622", "prioridade": "baixa"}, {"id": 4, "codigo": "SOL-6160", "nome": "Diego Solicitacao", "status": "ativo", "valor": 301.6, "descricao": "Registro sintético de solicitacao #4 (fábrica)", "origem": "synthetic", "projeto_id": "prj-19f39729ff", "referencia": "REF-29160", "prioridade": "baixa"}, {"id": 5, "codigo": "SOL-3336", "nome": "Elena Solicitacao", "status": "ativo", "valor": 173.36, "descricao": "Registro sintético de solicitacao #5 (fábrica)", "origem": "synthetic", "projeto_id": "prj-19f39729ff", "referencia": "REF-16336", "prioridade": "alta"}, {"id": 6, "codigo": "SOL-6037", "nome": "Fábio Solicitacao", "status": "pendente", "valor": 330.37, "descricao": "Registro sintético de solicitacao #6 (fábrica)", "origem": "synthetic", "projeto_id": "prj-19f39729ff", "referencia": "REF-82037", "prioridade": "baixa"}, {"id": 7, "codigo": "SOL-2979", "nome": "Gisele Solicitacao", "status": "cancelado", "valor": 29.79, "descricao": "Registro sintético de solicitacao #7 (fábrica)", "origem": "synthetic", "projeto_id": "prj-19f39729ff", "referencia": "REF-51979", "prioridade": "alta"}, {"id": 8, "codigo": "SOL-9152", "nome": "Hugo Solicitacao", "status": "ativo", "valor": 451.52, "descricao": "Registro sintético de solicitacao #8 (fábrica)", "origem": "synthetic", "projeto_id": "prj-19f39729ff", "referencia": "REF-44152", "prioridade": "media"}], "aprovacao": [{"id": 1, "codigo": "APR-6687", "nome": "Ana Aprovacao", "status": "cancelado", "valor": 256.87, "descricao": "Registro sintético de aprovacao #1 (fábrica)", "origem": "synthetic", "projeto_id": "prj-19f39729ff"}, {"id": 2, "codigo": "APR-3966", "nome": "Bruno Aprovacao", "status": "concluido", "valor": 119.66, "descricao": "Registro sintético de aprovacao #2 (fábrica)", "origem": "synthetic", "projeto_id": "prj-19f39729ff"}, {"id": 3, "codigo": "APR-5637", "nome": "Carla Aprovacao", "status": "pendente", "valor": 376.37, "descricao": "Registro sintético de aprovacao #3 (fábrica)", "origem": "synthetic", "projeto_id": "prj-19f39729ff"}, {"id": 4, "codigo": "APR-9872", "nome": "Diego Aprovacao", "status": "ativo", "valor": 168.72, "descricao": "Registro sintético de aprovacao #4 (fábrica)", "origem": "synthetic", "projeto_id": "prj-19f39729ff"}, {"id": 5, "codigo": "APR-7099", "nome": "Elena Aprovacao", "status": "cancelado", "valor": 110.99, "descricao": "Registro sintético de aprovacao #5 (fábrica)", "origem": "synthetic", "projeto_id": "prj-19f39729ff"}, {"id": 6, "codigo": "APR-9881", "nome": "Fábio Aprovacao", "status": "pendente", "valor": 208.81, "descricao": "Registro sintético de aprovacao #6 (fábrica)", "origem": "synthetic", "projeto_id": "prj-19f39729ff"}, {"id": 7, "codigo": "APR-7004", "nome": "Gisele Aprovacao", "status": "ativo", "valor": 60.04, "descricao": "Registro sintético de aprovacao #7 (fábrica)", "origem": "synthetic", "projeto_id": "prj-19f39729ff"}, {"id": 8, "codigo": "APR-1332", "nome": "Hugo Aprovacao", "status": "ativo", "valor": 333.32, "descricao": "Registro sintético de aprovacao #8 (fábrica)", "origem": "synthetic", "projeto_id": "prj-19f39729ff"}], "anexo": [{"id": 1, "codigo": "ANE-1003", "nome": "Ana Anexo", "status": "cancelado", "valor": 170.03, "descricao": "Registro sintético de anexo #1 (fábrica)", "origem": "synthetic", "projeto_id": "prj-19f39729ff"}, {"id": 2, "codigo": "ANE-9751", "nome": "Bruno Anexo", "status": "cancelado", "valor": 257.51, "descricao": "Registro sintético de anexo #2 (fábrica)", "origem": "synthetic", "projeto_id": "prj-19f39729ff"}, {"id": 3, "codigo": "ANE-2167", "nome": "Carla Anexo", "status": "cancelado", "valor": 21.67, "descricao": "Registro sintético de anexo #3 (fábrica)", "origem": "synthetic", "projeto_id": "prj-19f39729ff"}, {"id": 4, "codigo": "ANE-4462", "nome": "Diego Anexo", "status": "concluido", "valor": 24.62, "descricao": "Registro sintético de anexo #4 (fábrica)", "origem": "synthetic", "projeto_id": "prj-19f39729ff"}, {"id": 5, "codigo": "ANE-6565", "nome": "Elena Anexo", "status": "pendente", "valor": 175.65, "descricao": "Registro sintético de anexo #5 (fábrica)", "origem": "synthetic", "projeto_id": "prj-19f39729ff"}, {"id": 6, "codigo": "ANE-8264", "nome": "Fábio Anexo", "status": "ativo", "valor": 352.64, "descricao": "Registro sintético de anexo #6 (fábrica)", "origem": "synthetic", "projeto_id": "prj-19f39729ff"}, {"id": 7, "codigo": "ANE-7633", "nome": "Gisele Anexo", "status": "pendente", "valor": 386.33, "descricao": "Registro sintético de anexo #7 (fábrica)", "origem": "synthetic", "projeto_id": "prj-19f39729ff"}, {"id": 8, "codigo": "ANE-9511", "nome": "Hugo Anexo", "status": "cancelado", "valor": 285.11, "descricao": "Registro sintético de anexo #8 (fábrica)", "origem": "synthetic", "projeto_id": "prj-19f39729ff"}]}''')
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
