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

_SEED_EMBEDDED = json.loads(r'''{"colaborador": [{"id": 1, "codigo": "COL-7186", "nome": "Ana Colaborador", "status": "concluido", "valor": 441.86, "descricao": "Registro sintético de colaborador #1 (fábrica)", "origem": "synthetic", "projeto_id": "prj-9a361a4d62", "email": "ana.colaborador1@exemplo.local", "papel": "gestor"}, {"id": 2, "codigo": "COL-6485", "nome": "Bruno Colaborador", "status": "pendente", "valor": 144.85, "descricao": "Registro sintético de colaborador #2 (fábrica)", "origem": "synthetic", "projeto_id": "prj-9a361a4d62", "email": "bruno.colaborador2@exemplo.local", "papel": "operador"}, {"id": 3, "codigo": "COL-4954", "nome": "Carla Colaborador", "status": "concluido", "valor": 189.54, "descricao": "Registro sintético de colaborador #3 (fábrica)", "origem": "synthetic", "projeto_id": "prj-9a361a4d62", "email": "carla.colaborador3@exemplo.local", "papel": "gestor"}, {"id": 4, "codigo": "COL-9044", "nome": "Diego Colaborador", "status": "ativo", "valor": 130.44, "descricao": "Registro sintético de colaborador #4 (fábrica)", "origem": "synthetic", "projeto_id": "prj-9a361a4d62", "email": "diego.colaborador4@exemplo.local", "papel": "admin"}, {"id": 5, "codigo": "COL-2542", "nome": "Elena Colaborador", "status": "concluido", "valor": 85.42, "descricao": "Registro sintético de colaborador #5 (fábrica)", "origem": "synthetic", "projeto_id": "prj-9a361a4d62", "email": "elena.colaborador5@exemplo.local", "papel": "gestor"}, {"id": 6, "codigo": "COL-2014", "nome": "Fábio Colaborador", "status": "concluido", "valor": 480.14, "descricao": "Registro sintético de colaborador #6 (fábrica)", "origem": "synthetic", "projeto_id": "prj-9a361a4d62", "email": "fábio.colaborador6@exemplo.local", "papel": "gestor"}, {"id": 7, "codigo": "COL-4008", "nome": "Gisele Colaborador", "status": "ativo", "valor": 310.08, "descricao": "Registro sintético de colaborador #7 (fábrica)", "origem": "synthetic", "projeto_id": "prj-9a361a4d62", "email": "gisele.colaborador7@exemplo.local", "papel": "admin"}, {"id": 8, "codigo": "COL-9760", "nome": "Hugo Colaborador", "status": "ativo", "valor": 87.6, "descricao": "Registro sintético de colaborador #8 (fábrica)", "origem": "synthetic", "projeto_id": "prj-9a361a4d62", "email": "hugo.colaborador8@exemplo.local", "papel": "admin"}], "solicitacao": [{"id": 1, "codigo": "SOL-4120", "nome": "Ana Solicitacao", "status": "ativo", "valor": 91.2, "descricao": "Registro sintético de solicitacao #1 (fábrica)", "origem": "synthetic", "projeto_id": "prj-9a361a4d62", "referencia": "REF-08120", "prioridade": "baixa"}, {"id": 2, "codigo": "SOL-4968", "nome": "Bruno Solicitacao", "status": "ativo", "valor": 119.68, "descricao": "Registro sintético de solicitacao #2 (fábrica)", "origem": "synthetic", "projeto_id": "prj-9a361a4d62", "referencia": "REF-10968", "prioridade": "alta"}, {"id": 3, "codigo": "SOL-8517", "nome": "Carla Solicitacao", "status": "pendente", "valor": 505.17, "descricao": "Registro sintético de solicitacao #3 (fábrica)", "origem": "synthetic", "projeto_id": "prj-9a361a4d62", "referencia": "REF-49517", "prioridade": "alta"}, {"id": 4, "codigo": "SOL-9718", "nome": "Diego Solicitacao", "status": "concluido", "valor": 37.18, "descricao": "Registro sintético de solicitacao #4 (fábrica)", "origem": "synthetic", "projeto_id": "prj-9a361a4d62", "referencia": "REF-52718", "prioridade": "baixa"}, {"id": 5, "codigo": "SOL-6931", "nome": "Elena Solicitacao", "status": "cancelado", "valor": 59.31, "descricao": "Registro sintético de solicitacao #5 (fábrica)", "origem": "synthetic", "projeto_id": "prj-9a361a4d62", "referencia": "REF-54931", "prioridade": "baixa"}, {"id": 6, "codigo": "SOL-8644", "nome": "Fábio Solicitacao", "status": "ativo", "valor": 126.44, "descricao": "Registro sintético de solicitacao #6 (fábrica)", "origem": "synthetic", "projeto_id": "prj-9a361a4d62", "referencia": "REF-11644", "prioridade": "baixa"}, {"id": 7, "codigo": "SOL-1587", "nome": "Gisele Solicitacao", "status": "cancelado", "valor": 55.87, "descricao": "Registro sintético de solicitacao #7 (fábrica)", "origem": "synthetic", "projeto_id": "prj-9a361a4d62", "referencia": "REF-54587", "prioridade": "alta"}, {"id": 8, "codigo": "SOL-4946", "nome": "Hugo Solicitacao", "status": "concluido", "valor": 429.46, "descricao": "Registro sintético de solicitacao #8 (fábrica)", "origem": "synthetic", "projeto_id": "prj-9a361a4d62", "referencia": "REF-91946", "prioridade": "media"}], "aprovacao": [{"id": 1, "codigo": "APR-1849", "nome": "Ana Aprovacao", "status": "pendente", "valor": 398.49, "descricao": "Registro sintético de aprovacao #1 (fábrica)", "origem": "synthetic", "projeto_id": "prj-9a361a4d62"}, {"id": 2, "codigo": "APR-6029", "nome": "Bruno Aprovacao", "status": "pendente", "valor": 420.29, "descricao": "Registro sintético de aprovacao #2 (fábrica)", "origem": "synthetic", "projeto_id": "prj-9a361a4d62"}, {"id": 3, "codigo": "APR-7472", "nome": "Carla Aprovacao", "status": "ativo", "valor": 214.72, "descricao": "Registro sintético de aprovacao #3 (fábrica)", "origem": "synthetic", "projeto_id": "prj-9a361a4d62"}, {"id": 4, "codigo": "APR-2102", "nome": "Diego Aprovacao", "status": "concluido", "valor": 311.02, "descricao": "Registro sintético de aprovacao #4 (fábrica)", "origem": "synthetic", "projeto_id": "prj-9a361a4d62"}, {"id": 5, "codigo": "APR-8800", "nome": "Elena Aprovacao", "status": "ativo", "valor": 188.0, "descricao": "Registro sintético de aprovacao #5 (fábrica)", "origem": "synthetic", "projeto_id": "prj-9a361a4d62"}, {"id": 6, "codigo": "APR-4478", "nome": "Fábio Aprovacao", "status": "concluido", "valor": 204.78, "descricao": "Registro sintético de aprovacao #6 (fábrica)", "origem": "synthetic", "projeto_id": "prj-9a361a4d62"}, {"id": 7, "codigo": "APR-8195", "nome": "Gisele Aprovacao", "status": "cancelado", "valor": 131.95, "descricao": "Registro sintético de aprovacao #7 (fábrica)", "origem": "synthetic", "projeto_id": "prj-9a361a4d62"}, {"id": 8, "codigo": "APR-9398", "nome": "Hugo Aprovacao", "status": "concluido", "valor": 353.98, "descricao": "Registro sintético de aprovacao #8 (fábrica)", "origem": "synthetic", "projeto_id": "prj-9a361a4d62"}], "anexo": [{"id": 1, "codigo": "ANE-5325", "nome": "Ana Anexo", "status": "pendente", "valor": 123.25, "descricao": "Registro sintético de anexo #1 (fábrica)", "origem": "synthetic", "projeto_id": "prj-9a361a4d62"}, {"id": 2, "codigo": "ANE-7076", "nome": "Bruno Anexo", "status": "ativo", "valor": 110.76, "descricao": "Registro sintético de anexo #2 (fábrica)", "origem": "synthetic", "projeto_id": "prj-9a361a4d62"}, {"id": 3, "codigo": "ANE-3022", "nome": "Carla Anexo", "status": "concluido", "valor": 260.22, "descricao": "Registro sintético de anexo #3 (fábrica)", "origem": "synthetic", "projeto_id": "prj-9a361a4d62"}, {"id": 4, "codigo": "ANE-4825", "nome": "Diego Anexo", "status": "pendente", "valor": 118.25, "descricao": "Registro sintético de anexo #4 (fábrica)", "origem": "synthetic", "projeto_id": "prj-9a361a4d62"}, {"id": 5, "codigo": "ANE-4790", "nome": "Elena Anexo", "status": "concluido", "valor": 437.9, "descricao": "Registro sintético de anexo #5 (fábrica)", "origem": "synthetic", "projeto_id": "prj-9a361a4d62"}, {"id": 6, "codigo": "ANE-5720", "nome": "Fábio Anexo", "status": "ativo", "valor": 317.2, "descricao": "Registro sintético de anexo #6 (fábrica)", "origem": "synthetic", "projeto_id": "prj-9a361a4d62"}, {"id": 7, "codigo": "ANE-9776", "nome": "Gisele Anexo", "status": "ativo", "valor": 177.76, "descricao": "Registro sintético de anexo #7 (fábrica)", "origem": "synthetic", "projeto_id": "prj-9a361a4d62"}, {"id": 8, "codigo": "ANE-4220", "nome": "Hugo Anexo", "status": "ativo", "valor": 232.2, "descricao": "Registro sintético de anexo #8 (fábrica)", "origem": "synthetic", "projeto_id": "prj-9a361a4d62"}]}''')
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
