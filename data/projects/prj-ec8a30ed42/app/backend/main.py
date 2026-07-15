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

_SEED_EMBEDDED = json.loads(r'''{"colaborador": [{"id": 1, "codigo": "COL-4986", "nome": "Ana Colaborador", "status": "concluido", "valor": 469.86, "descricao": "Registro sintético de colaborador #1 (fábrica)", "origem": "synthetic", "projeto_id": "prj-ec8a30ed42", "email": "ana.colaborador1@exemplo.local", "papel": "gestor"}, {"id": 2, "codigo": "COL-9029", "nome": "Bruno Colaborador", "status": "pendente", "valor": 140.29, "descricao": "Registro sintético de colaborador #2 (fábrica)", "origem": "synthetic", "projeto_id": "prj-ec8a30ed42", "email": "bruno.colaborador2@exemplo.local", "papel": "operador"}, {"id": 3, "codigo": "COL-5048", "nome": "Carla Colaborador", "status": "ativo", "valor": 260.48, "descricao": "Registro sintético de colaborador #3 (fábrica)", "origem": "synthetic", "projeto_id": "prj-ec8a30ed42", "email": "carla.colaborador3@exemplo.local", "papel": "admin"}, {"id": 4, "codigo": "COL-1256", "nome": "Diego Colaborador", "status": "ativo", "valor": 62.56, "descricao": "Registro sintético de colaborador #4 (fábrica)", "origem": "synthetic", "projeto_id": "prj-ec8a30ed42", "email": "diego.colaborador4@exemplo.local", "papel": "admin"}, {"id": 5, "codigo": "COL-1707", "nome": "Elena Colaborador", "status": "cancelado", "valor": 217.07, "descricao": "Registro sintético de colaborador #5 (fábrica)", "origem": "synthetic", "projeto_id": "prj-ec8a30ed42", "email": "elena.colaborador5@exemplo.local", "papel": "usuario"}, {"id": 6, "codigo": "COL-9322", "nome": "Fábio Colaborador", "status": "concluido", "valor": 303.22, "descricao": "Registro sintético de colaborador #6 (fábrica)", "origem": "synthetic", "projeto_id": "prj-ec8a30ed42", "email": "fábio.colaborador6@exemplo.local", "papel": "gestor"}, {"id": 7, "codigo": "COL-5010", "nome": "Gisele Colaborador", "status": "concluido", "valor": 140.1, "descricao": "Registro sintético de colaborador #7 (fábrica)", "origem": "synthetic", "projeto_id": "prj-ec8a30ed42", "email": "gisele.colaborador7@exemplo.local", "papel": "gestor"}, {"id": 8, "codigo": "COL-4406", "nome": "Hugo Colaborador", "status": "concluido", "valor": 24.06, "descricao": "Registro sintético de colaborador #8 (fábrica)", "origem": "synthetic", "projeto_id": "prj-ec8a30ed42", "email": "hugo.colaborador8@exemplo.local", "papel": "gestor"}], "solicitacao": [{"id": 1, "codigo": "SOL-2427", "nome": "Ana Solicitacao", "status": "cancelado", "valor": 64.27, "descricao": "Registro sintético de solicitacao #1 (fábrica)", "origem": "synthetic", "projeto_id": "prj-ec8a30ed42", "referencia": "REF-55427", "prioridade": "alta"}, {"id": 2, "codigo": "SOL-2227", "nome": "Bruno Solicitacao", "status": "cancelado", "valor": 142.27, "descricao": "Registro sintético de solicitacao #2 (fábrica)", "origem": "synthetic", "projeto_id": "prj-ec8a30ed42", "referencia": "REF-63227", "prioridade": "baixa"}, {"id": 3, "codigo": "SOL-2220", "nome": "Carla Solicitacao", "status": "ativo", "valor": 472.2, "descricao": "Registro sintético de solicitacao #3 (fábrica)", "origem": "synthetic", "projeto_id": "prj-ec8a30ed42", "referencia": "REF-96220", "prioridade": "alta"}, {"id": 4, "codigo": "SOL-9703", "nome": "Diego Solicitacao", "status": "cancelado", "valor": 247.03, "descricao": "Registro sintético de solicitacao #4 (fábrica)", "origem": "synthetic", "projeto_id": "prj-ec8a30ed42", "referencia": "REF-23703", "prioridade": "baixa"}, {"id": 5, "codigo": "SOL-1489", "nome": "Elena Solicitacao", "status": "pendente", "valor": 114.89, "descricao": "Registro sintético de solicitacao #5 (fábrica)", "origem": "synthetic", "projeto_id": "prj-ec8a30ed42", "referencia": "REF-10489", "prioridade": "baixa"}, {"id": 6, "codigo": "SOL-3206", "nome": "Fábio Solicitacao", "status": "concluido", "valor": 212.06, "descricao": "Registro sintético de solicitacao #6 (fábrica)", "origem": "synthetic", "projeto_id": "prj-ec8a30ed42", "referencia": "REF-70206", "prioridade": "media"}, {"id": 7, "codigo": "SOL-3717", "nome": "Gisele Solicitacao", "status": "pendente", "valor": 127.17, "descricao": "Registro sintético de solicitacao #7 (fábrica)", "origem": "synthetic", "projeto_id": "prj-ec8a30ed42", "referencia": "REF-11717", "prioridade": "alta"}, {"id": 8, "codigo": "SOL-8246", "nome": "Hugo Solicitacao", "status": "concluido", "valor": 432.46, "descricao": "Registro sintético de solicitacao #8 (fábrica)", "origem": "synthetic", "projeto_id": "prj-ec8a30ed42", "referencia": "REF-42246", "prioridade": "media"}], "aprovacao": [{"id": 1, "codigo": "APR-5596", "nome": "Ana Aprovacao", "status": "ativo", "valor": 475.96, "descricao": "Registro sintético de aprovacao #1 (fábrica)", "origem": "synthetic", "projeto_id": "prj-ec8a30ed42"}, {"id": 2, "codigo": "APR-9210", "nome": "Bruno Aprovacao", "status": "concluido", "valor": 182.1, "descricao": "Registro sintético de aprovacao #2 (fábrica)", "origem": "synthetic", "projeto_id": "prj-ec8a30ed42"}, {"id": 3, "codigo": "APR-7558", "nome": "Carla Aprovacao", "status": "concluido", "valor": 455.58, "descricao": "Registro sintético de aprovacao #3 (fábrica)", "origem": "synthetic", "projeto_id": "prj-ec8a30ed42"}, {"id": 4, "codigo": "APR-2148", "nome": "Diego Aprovacao", "status": "ativo", "valor": 441.48, "descricao": "Registro sintético de aprovacao #4 (fábrica)", "origem": "synthetic", "projeto_id": "prj-ec8a30ed42"}, {"id": 5, "codigo": "APR-1600", "nome": "Elena Aprovacao", "status": "ativo", "valor": 466.0, "descricao": "Registro sintético de aprovacao #5 (fábrica)", "origem": "synthetic", "projeto_id": "prj-ec8a30ed42"}, {"id": 6, "codigo": "APR-2750", "nome": "Fábio Aprovacao", "status": "concluido", "valor": 277.5, "descricao": "Registro sintético de aprovacao #6 (fábrica)", "origem": "synthetic", "projeto_id": "prj-ec8a30ed42"}, {"id": 7, "codigo": "APR-5074", "nome": "Gisele Aprovacao", "status": "concluido", "valor": 30.74, "descricao": "Registro sintético de aprovacao #7 (fábrica)", "origem": "synthetic", "projeto_id": "prj-ec8a30ed42"}, {"id": 8, "codigo": "APR-7992", "nome": "Hugo Aprovacao", "status": "ativo", "valor": 199.92, "descricao": "Registro sintético de aprovacao #8 (fábrica)", "origem": "synthetic", "projeto_id": "prj-ec8a30ed42"}], "anexo": [{"id": 1, "codigo": "ANE-6966", "nome": "Ana Anexo", "status": "concluido", "valor": 459.66, "descricao": "Registro sintético de anexo #1 (fábrica)", "origem": "synthetic", "projeto_id": "prj-ec8a30ed42"}, {"id": 2, "codigo": "ANE-1834", "nome": "Bruno Anexo", "status": "concluido", "valor": 298.34, "descricao": "Registro sintético de anexo #2 (fábrica)", "origem": "synthetic", "projeto_id": "prj-ec8a30ed42"}, {"id": 3, "codigo": "ANE-7311", "nome": "Carla Anexo", "status": "cancelado", "valor": 463.11, "descricao": "Registro sintético de anexo #3 (fábrica)", "origem": "synthetic", "projeto_id": "prj-ec8a30ed42"}, {"id": 4, "codigo": "ANE-4014", "nome": "Diego Anexo", "status": "concluido", "valor": 210.14, "descricao": "Registro sintético de anexo #4 (fábrica)", "origem": "synthetic", "projeto_id": "prj-ec8a30ed42"}, {"id": 5, "codigo": "ANE-1856", "nome": "Elena Anexo", "status": "ativo", "valor": 388.56, "descricao": "Registro sintético de anexo #5 (fábrica)", "origem": "synthetic", "projeto_id": "prj-ec8a30ed42"}, {"id": 6, "codigo": "ANE-4675", "nome": "Fábio Anexo", "status": "cancelado", "valor": 306.75, "descricao": "Registro sintético de anexo #6 (fábrica)", "origem": "synthetic", "projeto_id": "prj-ec8a30ed42"}, {"id": 7, "codigo": "ANE-4778", "nome": "Gisele Anexo", "status": "concluido", "valor": 507.78, "descricao": "Registro sintético de anexo #7 (fábrica)", "origem": "synthetic", "projeto_id": "prj-ec8a30ed42"}, {"id": 8, "codigo": "ANE-1068", "nome": "Hugo Anexo", "status": "ativo", "valor": 90.68, "descricao": "Registro sintético de anexo #8 (fábrica)", "origem": "synthetic", "projeto_id": "prj-ec8a30ed42"}]}''')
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
