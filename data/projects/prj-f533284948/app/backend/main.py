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

_SEED_EMBEDDED = json.loads(r'''{"colaborador": [{"id": 1, "codigo": "COL-2311", "nome": "Ana Colaborador", "status": "cancelado", "valor": 383.11, "descricao": "Registro sintético de colaborador #1 (fábrica)", "origem": "synthetic", "projeto_id": "prj-f533284948", "email": "ana.colaborador1@exemplo.local", "papel": "usuario"}, {"id": 2, "codigo": "COL-4492", "nome": "Bruno Colaborador", "status": "ativo", "valor": 404.92, "descricao": "Registro sintético de colaborador #2 (fábrica)", "origem": "synthetic", "projeto_id": "prj-f533284948", "email": "bruno.colaborador2@exemplo.local", "papel": "admin"}, {"id": 3, "codigo": "COL-3285", "nome": "Carla Colaborador", "status": "pendente", "valor": 32.85, "descricao": "Registro sintético de colaborador #3 (fábrica)", "origem": "synthetic", "projeto_id": "prj-f533284948", "email": "carla.colaborador3@exemplo.local", "papel": "operador"}, {"id": 4, "codigo": "COL-4353", "nome": "Diego Colaborador", "status": "pendente", "valor": 23.53, "descricao": "Registro sintético de colaborador #4 (fábrica)", "origem": "synthetic", "projeto_id": "prj-f533284948", "email": "diego.colaborador4@exemplo.local", "papel": "operador"}, {"id": 5, "codigo": "COL-3743", "nome": "Elena Colaborador", "status": "cancelado", "valor": 187.43, "descricao": "Registro sintético de colaborador #5 (fábrica)", "origem": "synthetic", "projeto_id": "prj-f533284948", "email": "elena.colaborador5@exemplo.local", "papel": "usuario"}, {"id": 6, "codigo": "COL-5849", "nome": "Fábio Colaborador", "status": "pendente", "valor": 398.49, "descricao": "Registro sintético de colaborador #6 (fábrica)", "origem": "synthetic", "projeto_id": "prj-f533284948", "email": "fábio.colaborador6@exemplo.local", "papel": "operador"}, {"id": 7, "codigo": "COL-2546", "nome": "Gisele Colaborador", "status": "concluido", "valor": 305.46, "descricao": "Registro sintético de colaborador #7 (fábrica)", "origem": "synthetic", "projeto_id": "prj-f533284948", "email": "gisele.colaborador7@exemplo.local", "papel": "gestor"}, {"id": 8, "codigo": "COL-3167", "nome": "Hugo Colaborador", "status": "cancelado", "valor": 401.67, "descricao": "Registro sintético de colaborador #8 (fábrica)", "origem": "synthetic", "projeto_id": "prj-f533284948", "email": "hugo.colaborador8@exemplo.local", "papel": "usuario"}], "solicitacao": [{"id": 1, "codigo": "SOL-3387", "nome": "Ana Solicitacao", "status": "cancelado", "valor": 283.87, "descricao": "Registro sintético de solicitacao #1 (fábrica)", "origem": "synthetic", "projeto_id": "prj-f533284948", "referencia": "REF-77387", "prioridade": "alta"}, {"id": 2, "codigo": "SOL-5456", "nome": "Bruno Solicitacao", "status": "ativo", "valor": 164.56, "descricao": "Registro sintético de solicitacao #2 (fábrica)", "origem": "synthetic", "projeto_id": "prj-f533284948", "referencia": "REF-15456", "prioridade": "media"}, {"id": 3, "codigo": "SOL-5622", "nome": "Carla Solicitacao", "status": "concluido", "valor": 256.22, "descricao": "Registro sintético de solicitacao #3 (fábrica)", "origem": "synthetic", "projeto_id": "prj-f533284948", "referencia": "REF-24622", "prioridade": "alta"}, {"id": 4, "codigo": "SOL-9888", "nome": "Diego Solicitacao", "status": "ativo", "valor": 418.88, "descricao": "Registro sintético de solicitacao #4 (fábrica)", "origem": "synthetic", "projeto_id": "prj-f533284948", "referencia": "REF-90888", "prioridade": "alta"}, {"id": 5, "codigo": "SOL-7872", "nome": "Elena Solicitacao", "status": "ativo", "valor": 158.72, "descricao": "Registro sintético de solicitacao #5 (fábrica)", "origem": "synthetic", "projeto_id": "prj-f533284948", "referencia": "REF-64872", "prioridade": "alta"}, {"id": 6, "codigo": "SOL-6767", "nome": "Fábio Solicitacao", "status": "cancelado", "valor": 367.67, "descricao": "Registro sintético de solicitacao #6 (fábrica)", "origem": "synthetic", "projeto_id": "prj-f533284948", "referencia": "REF-35767", "prioridade": "media"}, {"id": 7, "codigo": "SOL-4899", "nome": "Gisele Solicitacao", "status": "cancelado", "valor": 318.99, "descricao": "Registro sintético de solicitacao #7 (fábrica)", "origem": "synthetic", "projeto_id": "prj-f533284948", "referencia": "REF-30899", "prioridade": "alta"}, {"id": 8, "codigo": "SOL-5886", "nome": "Hugo Solicitacao", "status": "concluido", "valor": 338.86, "descricao": "Registro sintético de solicitacao #8 (fábrica)", "origem": "synthetic", "projeto_id": "prj-f533284948", "referencia": "REF-32886", "prioridade": "alta"}], "aprovacao": [{"id": 1, "codigo": "APR-2588", "nome": "Ana Aprovacao", "status": "ativo", "valor": 365.88, "descricao": "Registro sintético de aprovacao #1 (fábrica)", "origem": "synthetic", "projeto_id": "prj-f533284948"}, {"id": 2, "codigo": "APR-7138", "nome": "Bruno Aprovacao", "status": "concluido", "valor": 421.38, "descricao": "Registro sintético de aprovacao #2 (fábrica)", "origem": "synthetic", "projeto_id": "prj-f533284948"}, {"id": 3, "codigo": "APR-5070", "nome": "Carla Aprovacao", "status": "concluido", "valor": 80.7, "descricao": "Registro sintético de aprovacao #3 (fábrica)", "origem": "synthetic", "projeto_id": "prj-f533284948"}, {"id": 4, "codigo": "APR-3419", "nome": "Diego Aprovacao", "status": "cancelado", "valor": 204.19, "descricao": "Registro sintético de aprovacao #4 (fábrica)", "origem": "synthetic", "projeto_id": "prj-f533284948"}, {"id": 5, "codigo": "APR-5142", "nome": "Elena Aprovacao", "status": "concluido", "valor": 71.42, "descricao": "Registro sintético de aprovacao #5 (fábrica)", "origem": "synthetic", "projeto_id": "prj-f533284948"}, {"id": 6, "codigo": "APR-4160", "nome": "Fábio Aprovacao", "status": "ativo", "valor": 151.6, "descricao": "Registro sintético de aprovacao #6 (fábrica)", "origem": "synthetic", "projeto_id": "prj-f533284948"}, {"id": 7, "codigo": "APR-2845", "nome": "Gisele Aprovacao", "status": "pendente", "valor": 68.45, "descricao": "Registro sintético de aprovacao #7 (fábrica)", "origem": "synthetic", "projeto_id": "prj-f533284948"}, {"id": 8, "codigo": "APR-3662", "nome": "Hugo Aprovacao", "status": "concluido", "valor": 56.62, "descricao": "Registro sintético de aprovacao #8 (fábrica)", "origem": "synthetic", "projeto_id": "prj-f533284948"}], "anexo": [{"id": 1, "codigo": "ANE-3093", "nome": "Ana Anexo", "status": "pendente", "valor": 190.93, "descricao": "Registro sintético de anexo #1 (fábrica)", "origem": "synthetic", "projeto_id": "prj-f533284948"}, {"id": 2, "codigo": "ANE-5163", "nome": "Bruno Anexo", "status": "cancelado", "valor": 181.63, "descricao": "Registro sintético de anexo #2 (fábrica)", "origem": "synthetic", "projeto_id": "prj-f533284948"}, {"id": 3, "codigo": "ANE-8985", "nome": "Carla Anexo", "status": "pendente", "valor": 349.85, "descricao": "Registro sintético de anexo #3 (fábrica)", "origem": "synthetic", "projeto_id": "prj-f533284948"}, {"id": 4, "codigo": "ANE-7637", "nome": "Diego Anexo", "status": "pendente", "valor": 436.37, "descricao": "Registro sintético de anexo #4 (fábrica)", "origem": "synthetic", "projeto_id": "prj-f533284948"}, {"id": 5, "codigo": "ANE-1803", "nome": "Elena Anexo", "status": "cancelado", "valor": 238.03, "descricao": "Registro sintético de anexo #5 (fábrica)", "origem": "synthetic", "projeto_id": "prj-f533284948"}, {"id": 6, "codigo": "ANE-6938", "nome": "Fábio Anexo", "status": "concluido", "valor": 19.38, "descricao": "Registro sintético de anexo #6 (fábrica)", "origem": "synthetic", "projeto_id": "prj-f533284948"}, {"id": 7, "codigo": "ANE-6228", "nome": "Gisele Anexo", "status": "ativo", "valor": 272.28, "descricao": "Registro sintético de anexo #7 (fábrica)", "origem": "synthetic", "projeto_id": "prj-f533284948"}, {"id": 8, "codigo": "ANE-9212", "nome": "Hugo Anexo", "status": "ativo", "valor": 42.12, "descricao": "Registro sintético de anexo #8 (fábrica)", "origem": "synthetic", "projeto_id": "prj-f533284948"}]}''')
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
