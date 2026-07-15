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

_SEED_EMBEDDED = json.loads(r'''{"colaborador": [{"id": 1, "codigo": "COL-3659", "nome": "Ana Colaborador", "status": "cancelado", "valor": 276.59, "descricao": "Registro sintético de colaborador #1 (fábrica)", "origem": "synthetic", "projeto_id": "prj-289194ba27", "email": "ana.colaborador1@exemplo.local", "papel": "usuario"}, {"id": 2, "codigo": "COL-4433", "nome": "Bruno Colaborador", "status": "pendente", "valor": 184.33, "descricao": "Registro sintético de colaborador #2 (fábrica)", "origem": "synthetic", "projeto_id": "prj-289194ba27", "email": "bruno.colaborador2@exemplo.local", "papel": "operador"}, {"id": 3, "codigo": "COL-3760", "nome": "Carla Colaborador", "status": "ativo", "valor": 337.6, "descricao": "Registro sintético de colaborador #3 (fábrica)", "origem": "synthetic", "projeto_id": "prj-289194ba27", "email": "carla.colaborador3@exemplo.local", "papel": "admin"}, {"id": 4, "codigo": "COL-9063", "nome": "Diego Colaborador", "status": "cancelado", "valor": 370.63, "descricao": "Registro sintético de colaborador #4 (fábrica)", "origem": "synthetic", "projeto_id": "prj-289194ba27", "email": "diego.colaborador4@exemplo.local", "papel": "usuario"}, {"id": 5, "codigo": "COL-5049", "nome": "Elena Colaborador", "status": "pendente", "valor": 320.49, "descricao": "Registro sintético de colaborador #5 (fábrica)", "origem": "synthetic", "projeto_id": "prj-289194ba27", "email": "elena.colaborador5@exemplo.local", "papel": "operador"}, {"id": 6, "codigo": "COL-7153", "nome": "Fábio Colaborador", "status": "pendente", "valor": 461.53, "descricao": "Registro sintético de colaborador #6 (fábrica)", "origem": "synthetic", "projeto_id": "prj-289194ba27", "email": "fábio.colaborador6@exemplo.local", "papel": "operador"}, {"id": 7, "codigo": "COL-8120", "nome": "Gisele Colaborador", "status": "ativo", "valor": 361.2, "descricao": "Registro sintético de colaborador #7 (fábrica)", "origem": "synthetic", "projeto_id": "prj-289194ba27", "email": "gisele.colaborador7@exemplo.local", "papel": "admin"}, {"id": 8, "codigo": "COL-2722", "nome": "Hugo Colaborador", "status": "concluido", "valor": 277.22, "descricao": "Registro sintético de colaborador #8 (fábrica)", "origem": "synthetic", "projeto_id": "prj-289194ba27", "email": "hugo.colaborador8@exemplo.local", "papel": "gestor"}], "solicitacao": [{"id": 1, "codigo": "SOL-4708", "nome": "Ana Solicitacao", "status": "ativo", "valor": 37.08, "descricao": "Registro sintético de solicitacao #1 (fábrica)", "origem": "synthetic", "projeto_id": "prj-289194ba27", "referencia": "REF-52708", "prioridade": "baixa"}, {"id": 2, "codigo": "SOL-3165", "nome": "Bruno Solicitacao", "status": "pendente", "valor": 81.65, "descricao": "Registro sintético de solicitacao #2 (fábrica)", "origem": "synthetic", "projeto_id": "prj-289194ba27", "referencia": "REF-07165", "prioridade": "alta"}, {"id": 3, "codigo": "SOL-6830", "nome": "Carla Solicitacao", "status": "concluido", "valor": 128.3, "descricao": "Registro sintético de solicitacao #3 (fábrica)", "origem": "synthetic", "projeto_id": "prj-289194ba27", "referencia": "REF-11830", "prioridade": "media"}, {"id": 4, "codigo": "SOL-1267", "nome": "Diego Solicitacao", "status": "cancelado", "valor": 432.67, "descricao": "Registro sintético de solicitacao #4 (fábrica)", "origem": "synthetic", "projeto_id": "prj-289194ba27", "referencia": "REF-92267", "prioridade": "baixa"}, {"id": 5, "codigo": "SOL-2643", "nome": "Elena Solicitacao", "status": "cancelado", "valor": 206.43, "descricao": "Registro sintético de solicitacao #5 (fábrica)", "origem": "synthetic", "projeto_id": "prj-289194ba27", "referencia": "REF-19643", "prioridade": "alta"}, {"id": 6, "codigo": "SOL-2620", "nome": "Fábio Solicitacao", "status": "ativo", "valor": 496.2, "descricao": "Registro sintético de solicitacao #6 (fábrica)", "origem": "synthetic", "projeto_id": "prj-289194ba27", "referencia": "REF-98620", "prioridade": "baixa"}, {"id": 7, "codigo": "SOL-6292", "nome": "Gisele Solicitacao", "status": "ativo", "valor": 192.92, "descricao": "Registro sintético de solicitacao #7 (fábrica)", "origem": "synthetic", "projeto_id": "prj-289194ba27", "referencia": "REF-68292", "prioridade": "baixa"}, {"id": 8, "codigo": "SOL-9585", "nome": "Hugo Solicitacao", "status": "pendente", "valor": 205.85, "descricao": "Registro sintético de solicitacao #8 (fábrica)", "origem": "synthetic", "projeto_id": "prj-289194ba27", "referencia": "REF-19585", "prioridade": "alta"}], "aprovacao": [{"id": 1, "codigo": "APR-6867", "nome": "Ana Aprovacao", "status": "cancelado", "valor": 128.67, "descricao": "Registro sintético de aprovacao #1 (fábrica)", "origem": "synthetic", "projeto_id": "prj-289194ba27"}, {"id": 2, "codigo": "APR-6593", "nome": "Bruno Aprovacao", "status": "pendente", "valor": 245.93, "descricao": "Registro sintético de aprovacao #2 (fábrica)", "origem": "synthetic", "projeto_id": "prj-289194ba27"}, {"id": 3, "codigo": "APR-6373", "nome": "Carla Aprovacao", "status": "pendente", "valor": 183.73, "descricao": "Registro sintético de aprovacao #3 (fábrica)", "origem": "synthetic", "projeto_id": "prj-289194ba27"}, {"id": 4, "codigo": "APR-4196", "nome": "Diego Aprovacao", "status": "ativo", "valor": 501.96, "descricao": "Registro sintético de aprovacao #4 (fábrica)", "origem": "synthetic", "projeto_id": "prj-289194ba27"}, {"id": 5, "codigo": "APR-9100", "nome": "Elena Aprovacao", "status": "ativo", "valor": 231.0, "descricao": "Registro sintético de aprovacao #5 (fábrica)", "origem": "synthetic", "projeto_id": "prj-289194ba27"}, {"id": 6, "codigo": "APR-3838", "nome": "Fábio Aprovacao", "status": "concluido", "valor": 38.38, "descricao": "Registro sintético de aprovacao #6 (fábrica)", "origem": "synthetic", "projeto_id": "prj-289194ba27"}, {"id": 7, "codigo": "APR-6982", "nome": "Gisele Aprovacao", "status": "concluido", "valor": 139.82, "descricao": "Registro sintético de aprovacao #7 (fábrica)", "origem": "synthetic", "projeto_id": "prj-289194ba27"}, {"id": 8, "codigo": "APR-5527", "nome": "Hugo Aprovacao", "status": "cancelado", "valor": 235.27, "descricao": "Registro sintético de aprovacao #8 (fábrica)", "origem": "synthetic", "projeto_id": "prj-289194ba27"}], "anexo": [{"id": 1, "codigo": "ANE-9898", "nome": "Ana Anexo", "status": "concluido", "valor": 248.98, "descricao": "Registro sintético de anexo #1 (fábrica)", "origem": "synthetic", "projeto_id": "prj-289194ba27"}, {"id": 2, "codigo": "ANE-7583", "nome": "Bruno Anexo", "status": "cancelado", "valor": 475.83, "descricao": "Registro sintético de anexo #2 (fábrica)", "origem": "synthetic", "projeto_id": "prj-289194ba27"}, {"id": 3, "codigo": "ANE-6952", "nome": "Carla Anexo", "status": "ativo", "valor": 69.52, "descricao": "Registro sintético de anexo #3 (fábrica)", "origem": "synthetic", "projeto_id": "prj-289194ba27"}, {"id": 4, "codigo": "ANE-9307", "nome": "Diego Anexo", "status": "cancelado", "valor": 103.07, "descricao": "Registro sintético de anexo #4 (fábrica)", "origem": "synthetic", "projeto_id": "prj-289194ba27"}, {"id": 5, "codigo": "ANE-5347", "nome": "Elena Anexo", "status": "cancelado", "valor": 153.47, "descricao": "Registro sintético de anexo #5 (fábrica)", "origem": "synthetic", "projeto_id": "prj-289194ba27"}, {"id": 6, "codigo": "ANE-5605", "nome": "Fábio Anexo", "status": "pendente", "valor": 176.05, "descricao": "Registro sintético de anexo #6 (fábrica)", "origem": "synthetic", "projeto_id": "prj-289194ba27"}, {"id": 7, "codigo": "ANE-7256", "nome": "Gisele Anexo", "status": "ativo", "valor": 442.56, "descricao": "Registro sintético de anexo #7 (fábrica)", "origem": "synthetic", "projeto_id": "prj-289194ba27"}, {"id": 8, "codigo": "ANE-9592", "nome": "Hugo Anexo", "status": "ativo", "valor": 475.92, "descricao": "Registro sintético de anexo #8 (fábrica)", "origem": "synthetic", "projeto_id": "prj-289194ba27"}]}''')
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
