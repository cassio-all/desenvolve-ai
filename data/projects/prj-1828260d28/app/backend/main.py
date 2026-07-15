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

_SEED_EMBEDDED = json.loads(r'''{"colaborador": [{"id": 1, "codigo": "COL-4250", "nome": "Ana Colaborador", "status": "concluido", "valor": 62.5, "descricao": "Registro sintético de colaborador #1 (fábrica)", "origem": "synthetic", "projeto_id": "prj-1828260d28", "email": "ana.colaborador1@exemplo.local", "papel": "gestor"}, {"id": 2, "codigo": "COL-9919", "nome": "Bruno Colaborador", "status": "cancelado", "valor": 139.19, "descricao": "Registro sintético de colaborador #2 (fábrica)", "origem": "synthetic", "projeto_id": "prj-1828260d28", "email": "bruno.colaborador2@exemplo.local", "papel": "usuario"}, {"id": 3, "codigo": "COL-6140", "nome": "Carla Colaborador", "status": "ativo", "valor": 181.4, "descricao": "Registro sintético de colaborador #3 (fábrica)", "origem": "synthetic", "projeto_id": "prj-1828260d28", "email": "carla.colaborador3@exemplo.local", "papel": "admin"}, {"id": 4, "codigo": "COL-2950", "nome": "Diego Colaborador", "status": "concluido", "valor": 199.5, "descricao": "Registro sintético de colaborador #4 (fábrica)", "origem": "synthetic", "projeto_id": "prj-1828260d28", "email": "diego.colaborador4@exemplo.local", "papel": "gestor"}, {"id": 5, "codigo": "COL-4476", "nome": "Elena Colaborador", "status": "ativo", "valor": 284.76, "descricao": "Registro sintético de colaborador #5 (fábrica)", "origem": "synthetic", "projeto_id": "prj-1828260d28", "email": "elena.colaborador5@exemplo.local", "papel": "admin"}, {"id": 6, "codigo": "COL-9702", "nome": "Fábio Colaborador", "status": "concluido", "valor": 187.02, "descricao": "Registro sintético de colaborador #6 (fábrica)", "origem": "synthetic", "projeto_id": "prj-1828260d28", "email": "fábio.colaborador6@exemplo.local", "papel": "gestor"}, {"id": 7, "codigo": "COL-4631", "nome": "Gisele Colaborador", "status": "cancelado", "valor": 476.31, "descricao": "Registro sintético de colaborador #7 (fábrica)", "origem": "synthetic", "projeto_id": "prj-1828260d28", "email": "gisele.colaborador7@exemplo.local", "papel": "usuario"}, {"id": 8, "codigo": "COL-8476", "nome": "Hugo Colaborador", "status": "ativo", "valor": 234.76, "descricao": "Registro sintético de colaborador #8 (fábrica)", "origem": "synthetic", "projeto_id": "prj-1828260d28", "email": "hugo.colaborador8@exemplo.local", "papel": "admin"}], "solicitacao": [{"id": 1, "codigo": "SOL-5825", "nome": "Ana Solicitacao", "status": "pendente", "valor": 198.25, "descricao": "Registro sintético de solicitacao #1 (fábrica)", "origem": "synthetic", "projeto_id": "prj-1828260d28", "referencia": "REF-68825", "prioridade": "media"}, {"id": 2, "codigo": "SOL-6085", "nome": "Bruno Solicitacao", "status": "pendente", "valor": 460.85, "descricao": "Registro sintético de solicitacao #2 (fábrica)", "origem": "synthetic", "projeto_id": "prj-1828260d28", "referencia": "REF-45085", "prioridade": "baixa"}, {"id": 3, "codigo": "SOL-5797", "nome": "Carla Solicitacao", "status": "pendente", "valor": 397.97, "descricao": "Registro sintético de solicitacao #3 (fábrica)", "origem": "synthetic", "projeto_id": "prj-1828260d28", "referencia": "REF-38797", "prioridade": "baixa"}, {"id": 4, "codigo": "SOL-7925", "nome": "Diego Solicitacao", "status": "pendente", "valor": 299.25, "descricao": "Registro sintético de solicitacao #4 (fábrica)", "origem": "synthetic", "projeto_id": "prj-1828260d28", "referencia": "REF-78925", "prioridade": "media"}, {"id": 5, "codigo": "SOL-6559", "nome": "Elena Solicitacao", "status": "cancelado", "valor": 475.59, "descricao": "Registro sintético de solicitacao #5 (fábrica)", "origem": "synthetic", "projeto_id": "prj-1828260d28", "referencia": "REF-46559", "prioridade": "baixa"}, {"id": 6, "codigo": "SOL-9396", "nome": "Fábio Solicitacao", "status": "ativo", "valor": 163.96, "descricao": "Registro sintético de solicitacao #6 (fábrica)", "origem": "synthetic", "projeto_id": "prj-1828260d28", "referencia": "REF-65396", "prioridade": "alta"}, {"id": 7, "codigo": "SOL-9241", "nome": "Gisele Solicitacao", "status": "pendente", "valor": 122.41, "descricao": "Registro sintético de solicitacao #7 (fábrica)", "origem": "synthetic", "projeto_id": "prj-1828260d28", "referencia": "REF-11241", "prioridade": "baixa"}, {"id": 8, "codigo": "SOL-1722", "nome": "Hugo Solicitacao", "status": "concluido", "valor": 307.22, "descricao": "Registro sintético de solicitacao #8 (fábrica)", "origem": "synthetic", "projeto_id": "prj-1828260d28", "referencia": "REF-79722", "prioridade": "alta"}], "aprovacao": [{"id": 1, "codigo": "APR-3537", "nome": "Ana Aprovacao", "status": "pendente", "valor": 125.37, "descricao": "Registro sintético de aprovacao #1 (fábrica)", "origem": "synthetic", "projeto_id": "prj-1828260d28"}, {"id": 2, "codigo": "APR-7655", "nome": "Bruno Aprovacao", "status": "cancelado", "valor": 66.55, "descricao": "Registro sintético de aprovacao #2 (fábrica)", "origem": "synthetic", "projeto_id": "prj-1828260d28"}, {"id": 3, "codigo": "APR-5011", "nome": "Carla Aprovacao", "status": "cancelado", "valor": 410.11, "descricao": "Registro sintético de aprovacao #3 (fábrica)", "origem": "synthetic", "projeto_id": "prj-1828260d28"}, {"id": 4, "codigo": "APR-7723", "nome": "Diego Aprovacao", "status": "cancelado", "valor": 337.23, "descricao": "Registro sintético de aprovacao #4 (fábrica)", "origem": "synthetic", "projeto_id": "prj-1828260d28"}, {"id": 5, "codigo": "APR-3278", "nome": "Elena Aprovacao", "status": "concluido", "valor": 362.78, "descricao": "Registro sintético de aprovacao #5 (fábrica)", "origem": "synthetic", "projeto_id": "prj-1828260d28"}, {"id": 6, "codigo": "APR-3218", "nome": "Fábio Aprovacao", "status": "concluido", "valor": 272.18, "descricao": "Registro sintético de aprovacao #6 (fábrica)", "origem": "synthetic", "projeto_id": "prj-1828260d28"}, {"id": 7, "codigo": "APR-9919", "nome": "Gisele Aprovacao", "status": "cancelado", "valor": 159.19, "descricao": "Registro sintético de aprovacao #7 (fábrica)", "origem": "synthetic", "projeto_id": "prj-1828260d28"}, {"id": 8, "codigo": "APR-5503", "nome": "Hugo Aprovacao", "status": "cancelado", "valor": 485.03, "descricao": "Registro sintético de aprovacao #8 (fábrica)", "origem": "synthetic", "projeto_id": "prj-1828260d28"}], "anexo": [{"id": 1, "codigo": "ANE-4977", "nome": "Ana Anexo", "status": "pendente", "valor": 139.77, "descricao": "Registro sintético de anexo #1 (fábrica)", "origem": "synthetic", "projeto_id": "prj-1828260d28"}, {"id": 2, "codigo": "ANE-2407", "nome": "Bruno Anexo", "status": "cancelado", "valor": 84.07, "descricao": "Registro sintético de anexo #2 (fábrica)", "origem": "synthetic", "projeto_id": "prj-1828260d28"}, {"id": 3, "codigo": "ANE-7061", "nome": "Carla Anexo", "status": "pendente", "valor": 280.61, "descricao": "Registro sintético de anexo #3 (fábrica)", "origem": "synthetic", "projeto_id": "prj-1828260d28"}, {"id": 4, "codigo": "ANE-6981", "nome": "Diego Anexo", "status": "pendente", "valor": 339.81, "descricao": "Registro sintético de anexo #4 (fábrica)", "origem": "synthetic", "projeto_id": "prj-1828260d28"}, {"id": 5, "codigo": "ANE-8773", "nome": "Elena Anexo", "status": "pendente", "valor": 77.73, "descricao": "Registro sintético de anexo #5 (fábrica)", "origem": "synthetic", "projeto_id": "prj-1828260d28"}, {"id": 6, "codigo": "ANE-6802", "nome": "Fábio Anexo", "status": "concluido", "valor": 98.02, "descricao": "Registro sintético de anexo #6 (fábrica)", "origem": "synthetic", "projeto_id": "prj-1828260d28"}, {"id": 7, "codigo": "ANE-6624", "nome": "Gisele Anexo", "status": "ativo", "valor": 416.24, "descricao": "Registro sintético de anexo #7 (fábrica)", "origem": "synthetic", "projeto_id": "prj-1828260d28"}, {"id": 8, "codigo": "ANE-7271", "nome": "Hugo Anexo", "status": "cancelado", "valor": 442.71, "descricao": "Registro sintético de anexo #8 (fábrica)", "origem": "synthetic", "projeto_id": "prj-1828260d28"}]}''')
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
