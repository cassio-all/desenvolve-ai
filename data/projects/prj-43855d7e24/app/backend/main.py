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

_SEED_EMBEDDED = json.loads(r'''{"colaborador": [{"id": 1, "codigo": "COL-1075", "nome": "Ana Colaborador", "status": "cancelado", "valor": 270.75, "descricao": "Registro sintético de colaborador #1 (fábrica)", "origem": "synthetic", "projeto_id": "prj-43855d7e24", "email": "ana.colaborador1@exemplo.local", "papel": "usuario"}, {"id": 2, "codigo": "COL-6072", "nome": "Bruno Colaborador", "status": "ativo", "valor": 390.72, "descricao": "Registro sintético de colaborador #2 (fábrica)", "origem": "synthetic", "projeto_id": "prj-43855d7e24", "email": "bruno.colaborador2@exemplo.local", "papel": "admin"}, {"id": 3, "codigo": "COL-7589", "nome": "Carla Colaborador", "status": "pendente", "valor": 105.89, "descricao": "Registro sintético de colaborador #3 (fábrica)", "origem": "synthetic", "projeto_id": "prj-43855d7e24", "email": "carla.colaborador3@exemplo.local", "papel": "operador"}, {"id": 4, "codigo": "COL-1333", "nome": "Diego Colaborador", "status": "pendente", "valor": 243.33, "descricao": "Registro sintético de colaborador #4 (fábrica)", "origem": "synthetic", "projeto_id": "prj-43855d7e24", "email": "diego.colaborador4@exemplo.local", "papel": "operador"}, {"id": 5, "codigo": "COL-3484", "nome": "Elena Colaborador", "status": "ativo", "valor": 14.84, "descricao": "Registro sintético de colaborador #5 (fábrica)", "origem": "synthetic", "projeto_id": "prj-43855d7e24", "email": "elena.colaborador5@exemplo.local", "papel": "admin"}, {"id": 6, "codigo": "COL-9250", "nome": "Fábio Colaborador", "status": "concluido", "valor": 122.5, "descricao": "Registro sintético de colaborador #6 (fábrica)", "origem": "synthetic", "projeto_id": "prj-43855d7e24", "email": "fábio.colaborador6@exemplo.local", "papel": "gestor"}, {"id": 7, "codigo": "COL-6572", "nome": "Gisele Colaborador", "status": "ativo", "valor": 255.72, "descricao": "Registro sintético de colaborador #7 (fábrica)", "origem": "synthetic", "projeto_id": "prj-43855d7e24", "email": "gisele.colaborador7@exemplo.local", "papel": "admin"}, {"id": 8, "codigo": "COL-2773", "nome": "Hugo Colaborador", "status": "pendente", "valor": 277.73, "descricao": "Registro sintético de colaborador #8 (fábrica)", "origem": "synthetic", "projeto_id": "prj-43855d7e24", "email": "hugo.colaborador8@exemplo.local", "papel": "operador"}], "solicitacao": [{"id": 1, "codigo": "SOL-7718", "nome": "Ana Solicitacao", "status": "concluido", "valor": 277.18, "descricao": "Registro sintético de solicitacao #1 (fábrica)", "origem": "synthetic", "projeto_id": "prj-43855d7e24", "referencia": "REF-26718", "prioridade": "media"}, {"id": 2, "codigo": "SOL-9756", "nome": "Bruno Solicitacao", "status": "ativo", "valor": 487.56, "descricao": "Registro sintético de solicitacao #2 (fábrica)", "origem": "synthetic", "projeto_id": "prj-43855d7e24", "referencia": "REF-97756", "prioridade": "alta"}, {"id": 3, "codigo": "SOL-2490", "nome": "Carla Solicitacao", "status": "concluido", "valor": 24.9, "descricao": "Registro sintético de solicitacao #3 (fábrica)", "origem": "synthetic", "projeto_id": "prj-43855d7e24", "referencia": "REF-51490", "prioridade": "alta"}, {"id": 4, "codigo": "SOL-8031", "nome": "Diego Solicitacao", "status": "cancelado", "valor": 10.31, "descricao": "Registro sintético de solicitacao #4 (fábrica)", "origem": "synthetic", "projeto_id": "prj-43855d7e24", "referencia": "REF-50031", "prioridade": "alta"}, {"id": 5, "codigo": "SOL-9794", "nome": "Elena Solicitacao", "status": "concluido", "valor": 37.94, "descricao": "Registro sintético de solicitacao #5 (fábrica)", "origem": "synthetic", "projeto_id": "prj-43855d7e24", "referencia": "REF-02794", "prioridade": "media"}, {"id": 6, "codigo": "SOL-1644", "nome": "Fábio Solicitacao", "status": "ativo", "valor": 186.44, "descricao": "Registro sintético de solicitacao #6 (fábrica)", "origem": "synthetic", "projeto_id": "prj-43855d7e24", "referencia": "REF-17644", "prioridade": "alta"}, {"id": 7, "codigo": "SOL-1894", "nome": "Gisele Solicitacao", "status": "concluido", "valor": 318.94, "descricao": "Registro sintético de solicitacao #7 (fábrica)", "origem": "synthetic", "projeto_id": "prj-43855d7e24", "referencia": "REF-30894", "prioridade": "baixa"}, {"id": 8, "codigo": "SOL-4865", "nome": "Hugo Solicitacao", "status": "pendente", "valor": 18.65, "descricao": "Registro sintético de solicitacao #8 (fábrica)", "origem": "synthetic", "projeto_id": "prj-43855d7e24", "referencia": "REF-50865", "prioridade": "media"}], "aprovacao": [{"id": 1, "codigo": "APR-8711", "nome": "Ana Aprovacao", "status": "cancelado", "valor": 187.11, "descricao": "Registro sintético de aprovacao #1 (fábrica)", "origem": "synthetic", "projeto_id": "prj-43855d7e24"}, {"id": 2, "codigo": "APR-4280", "nome": "Bruno Aprovacao", "status": "ativo", "valor": 202.8, "descricao": "Registro sintético de aprovacao #2 (fábrica)", "origem": "synthetic", "projeto_id": "prj-43855d7e24"}, {"id": 3, "codigo": "APR-6269", "nome": "Carla Aprovacao", "status": "pendente", "valor": 302.69, "descricao": "Registro sintético de aprovacao #3 (fábrica)", "origem": "synthetic", "projeto_id": "prj-43855d7e24"}, {"id": 4, "codigo": "APR-5842", "nome": "Diego Aprovacao", "status": "concluido", "valor": 98.42, "descricao": "Registro sintético de aprovacao #4 (fábrica)", "origem": "synthetic", "projeto_id": "prj-43855d7e24"}, {"id": 5, "codigo": "APR-8898", "nome": "Elena Aprovacao", "status": "concluido", "valor": 98.98, "descricao": "Registro sintético de aprovacao #5 (fábrica)", "origem": "synthetic", "projeto_id": "prj-43855d7e24"}, {"id": 6, "codigo": "APR-6585", "nome": "Fábio Aprovacao", "status": "pendente", "valor": 175.85, "descricao": "Registro sintético de aprovacao #6 (fábrica)", "origem": "synthetic", "projeto_id": "prj-43855d7e24"}, {"id": 7, "codigo": "APR-6896", "nome": "Gisele Aprovacao", "status": "ativo", "valor": 88.96, "descricao": "Registro sintético de aprovacao #7 (fábrica)", "origem": "synthetic", "projeto_id": "prj-43855d7e24"}, {"id": 8, "codigo": "APR-2726", "nome": "Hugo Aprovacao", "status": "concluido", "valor": 457.26, "descricao": "Registro sintético de aprovacao #8 (fábrica)", "origem": "synthetic", "projeto_id": "prj-43855d7e24"}], "anexo": [{"id": 1, "codigo": "ANE-7044", "nome": "Ana Anexo", "status": "ativo", "valor": 330.44, "descricao": "Registro sintético de anexo #1 (fábrica)", "origem": "synthetic", "projeto_id": "prj-43855d7e24"}, {"id": 2, "codigo": "ANE-4234", "nome": "Bruno Anexo", "status": "concluido", "valor": 162.34, "descricao": "Registro sintético de anexo #2 (fábrica)", "origem": "synthetic", "projeto_id": "prj-43855d7e24"}, {"id": 3, "codigo": "ANE-5006", "nome": "Carla Anexo", "status": "concluido", "valor": 390.06, "descricao": "Registro sintético de anexo #3 (fábrica)", "origem": "synthetic", "projeto_id": "prj-43855d7e24"}, {"id": 4, "codigo": "ANE-6683", "nome": "Diego Anexo", "status": "cancelado", "valor": 106.83, "descricao": "Registro sintético de anexo #4 (fábrica)", "origem": "synthetic", "projeto_id": "prj-43855d7e24"}, {"id": 5, "codigo": "ANE-6989", "nome": "Elena Anexo", "status": "pendente", "valor": 269.89, "descricao": "Registro sintético de anexo #5 (fábrica)", "origem": "synthetic", "projeto_id": "prj-43855d7e24"}, {"id": 6, "codigo": "ANE-8769", "nome": "Fábio Anexo", "status": "pendente", "valor": 197.69, "descricao": "Registro sintético de anexo #6 (fábrica)", "origem": "synthetic", "projeto_id": "prj-43855d7e24"}, {"id": 7, "codigo": "ANE-7903", "nome": "Gisele Anexo", "status": "cancelado", "valor": 379.03, "descricao": "Registro sintético de anexo #7 (fábrica)", "origem": "synthetic", "projeto_id": "prj-43855d7e24"}, {"id": 8, "codigo": "ANE-4159", "nome": "Hugo Anexo", "status": "cancelado", "valor": 71.59, "descricao": "Registro sintético de anexo #8 (fábrica)", "origem": "synthetic", "projeto_id": "prj-43855d7e24"}]}''')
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
