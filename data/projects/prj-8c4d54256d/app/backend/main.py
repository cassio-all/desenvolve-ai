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

_SEED_EMBEDDED = json.loads(r'''{"colaborador": [{"id": 1, "codigo": "COL-1937", "nome": "Ana Colaborador", "status": "pendente", "valor": 489.37, "descricao": "Registro sintético de colaborador #1 (fábrica)", "origem": "synthetic", "projeto_id": "prj-8c4d54256d", "email": "ana.colaborador1@exemplo.local", "papel": "operador"}, {"id": 2, "codigo": "COL-7228", "nome": "Bruno Colaborador", "status": "ativo", "valor": 302.28, "descricao": "Registro sintético de colaborador #2 (fábrica)", "origem": "synthetic", "projeto_id": "prj-8c4d54256d", "email": "bruno.colaborador2@exemplo.local", "papel": "admin"}, {"id": 3, "codigo": "COL-4846", "nome": "Carla Colaborador", "status": "concluido", "valor": 508.46, "descricao": "Registro sintético de colaborador #3 (fábrica)", "origem": "synthetic", "projeto_id": "prj-8c4d54256d", "email": "carla.colaborador3@exemplo.local", "papel": "gestor"}, {"id": 4, "codigo": "COL-5088", "nome": "Diego Colaborador", "status": "ativo", "valor": 480.88, "descricao": "Registro sintético de colaborador #4 (fábrica)", "origem": "synthetic", "projeto_id": "prj-8c4d54256d", "email": "diego.colaborador4@exemplo.local", "papel": "admin"}, {"id": 5, "codigo": "COL-1603", "nome": "Elena Colaborador", "status": "cancelado", "valor": 26.03, "descricao": "Registro sintético de colaborador #5 (fábrica)", "origem": "synthetic", "projeto_id": "prj-8c4d54256d", "email": "elena.colaborador5@exemplo.local", "papel": "usuario"}, {"id": 6, "codigo": "COL-4256", "nome": "Fábio Colaborador", "status": "ativo", "valor": 22.56, "descricao": "Registro sintético de colaborador #6 (fábrica)", "origem": "synthetic", "projeto_id": "prj-8c4d54256d", "email": "fábio.colaborador6@exemplo.local", "papel": "admin"}, {"id": 7, "codigo": "COL-1701", "nome": "Gisele Colaborador", "status": "pendente", "valor": 297.01, "descricao": "Registro sintético de colaborador #7 (fábrica)", "origem": "synthetic", "projeto_id": "prj-8c4d54256d", "email": "gisele.colaborador7@exemplo.local", "papel": "operador"}, {"id": 8, "codigo": "COL-9317", "nome": "Hugo Colaborador", "status": "pendente", "valor": 373.17, "descricao": "Registro sintético de colaborador #8 (fábrica)", "origem": "synthetic", "projeto_id": "prj-8c4d54256d", "email": "hugo.colaborador8@exemplo.local", "papel": "operador"}], "solicitacao": [{"id": 1, "codigo": "SOL-9109", "nome": "Ana Solicitacao", "status": "pendente", "valor": 131.09, "descricao": "Registro sintético de solicitacao #1 (fábrica)", "origem": "synthetic", "projeto_id": "prj-8c4d54256d", "referencia": "REF-62109", "prioridade": "baixa"}, {"id": 2, "codigo": "SOL-7738", "nome": "Bruno Solicitacao", "status": "concluido", "valor": 317.38, "descricao": "Registro sintético de solicitacao #2 (fábrica)", "origem": "synthetic", "projeto_id": "prj-8c4d54256d", "referencia": "REF-80738", "prioridade": "baixa"}, {"id": 3, "codigo": "SOL-4194", "nome": "Carla Solicitacao", "status": "concluido", "valor": 31.94, "descricao": "Registro sintético de solicitacao #3 (fábrica)", "origem": "synthetic", "projeto_id": "prj-8c4d54256d", "referencia": "REF-52194", "prioridade": "alta"}, {"id": 4, "codigo": "SOL-5145", "nome": "Diego Solicitacao", "status": "pendente", "valor": 421.45, "descricao": "Registro sintético de solicitacao #4 (fábrica)", "origem": "synthetic", "projeto_id": "prj-8c4d54256d", "referencia": "REF-41145", "prioridade": "alta"}, {"id": 5, "codigo": "SOL-9187", "nome": "Elena Solicitacao", "status": "cancelado", "valor": 481.87, "descricao": "Registro sintético de solicitacao #5 (fábrica)", "origem": "synthetic", "projeto_id": "prj-8c4d54256d", "referencia": "REF-47187", "prioridade": "baixa"}, {"id": 6, "codigo": "SOL-5983", "nome": "Fábio Solicitacao", "status": "cancelado", "valor": 429.83, "descricao": "Registro sintético de solicitacao #6 (fábrica)", "origem": "synthetic", "projeto_id": "prj-8c4d54256d", "referencia": "REF-41983", "prioridade": "baixa"}, {"id": 7, "codigo": "SOL-5090", "nome": "Gisele Solicitacao", "status": "concluido", "valor": 80.9, "descricao": "Registro sintético de solicitacao #7 (fábrica)", "origem": "synthetic", "projeto_id": "prj-8c4d54256d", "referencia": "REF-07090", "prioridade": "media"}, {"id": 8, "codigo": "SOL-7770", "nome": "Hugo Solicitacao", "status": "concluido", "valor": 387.7, "descricao": "Registro sintético de solicitacao #8 (fábrica)", "origem": "synthetic", "projeto_id": "prj-8c4d54256d", "referencia": "REF-37770", "prioridade": "alta"}], "aprovacao": [{"id": 1, "codigo": "APR-8519", "nome": "Ana Aprovacao", "status": "cancelado", "valor": 75.19, "descricao": "Registro sintético de aprovacao #1 (fábrica)", "origem": "synthetic", "projeto_id": "prj-8c4d54256d"}, {"id": 2, "codigo": "APR-8870", "nome": "Bruno Aprovacao", "status": "concluido", "valor": 168.7, "descricao": "Registro sintético de aprovacao #2 (fábrica)", "origem": "synthetic", "projeto_id": "prj-8c4d54256d"}, {"id": 3, "codigo": "APR-7017", "nome": "Carla Aprovacao", "status": "pendente", "valor": 360.17, "descricao": "Registro sintético de aprovacao #3 (fábrica)", "origem": "synthetic", "projeto_id": "prj-8c4d54256d"}, {"id": 4, "codigo": "APR-2184", "nome": "Diego Aprovacao", "status": "ativo", "valor": 221.84, "descricao": "Registro sintético de aprovacao #4 (fábrica)", "origem": "synthetic", "projeto_id": "prj-8c4d54256d"}, {"id": 5, "codigo": "APR-1131", "nome": "Elena Aprovacao", "status": "cancelado", "valor": 341.31, "descricao": "Registro sintético de aprovacao #5 (fábrica)", "origem": "synthetic", "projeto_id": "prj-8c4d54256d"}, {"id": 6, "codigo": "APR-8209", "nome": "Fábio Aprovacao", "status": "pendente", "valor": 412.09, "descricao": "Registro sintético de aprovacao #6 (fábrica)", "origem": "synthetic", "projeto_id": "prj-8c4d54256d"}, {"id": 7, "codigo": "APR-2477", "nome": "Gisele Aprovacao", "status": "pendente", "valor": 374.77, "descricao": "Registro sintético de aprovacao #7 (fábrica)", "origem": "synthetic", "projeto_id": "prj-8c4d54256d"}, {"id": 8, "codigo": "APR-8030", "nome": "Hugo Aprovacao", "status": "concluido", "valor": 200.3, "descricao": "Registro sintético de aprovacao #8 (fábrica)", "origem": "synthetic", "projeto_id": "prj-8c4d54256d"}], "anexo": [{"id": 1, "codigo": "ANE-9788", "nome": "Ana Anexo", "status": "ativo", "valor": 337.88, "descricao": "Registro sintético de anexo #1 (fábrica)", "origem": "synthetic", "projeto_id": "prj-8c4d54256d"}, {"id": 2, "codigo": "ANE-2825", "nome": "Bruno Anexo", "status": "pendente", "valor": 58.25, "descricao": "Registro sintético de anexo #2 (fábrica)", "origem": "synthetic", "projeto_id": "prj-8c4d54256d"}, {"id": 3, "codigo": "ANE-1616", "nome": "Carla Anexo", "status": "ativo", "valor": 166.16, "descricao": "Registro sintético de anexo #3 (fábrica)", "origem": "synthetic", "projeto_id": "prj-8c4d54256d"}, {"id": 4, "codigo": "ANE-3513", "nome": "Diego Anexo", "status": "pendente", "valor": 495.13, "descricao": "Registro sintético de anexo #4 (fábrica)", "origem": "synthetic", "projeto_id": "prj-8c4d54256d"}, {"id": 5, "codigo": "ANE-7741", "nome": "Elena Anexo", "status": "pendente", "valor": 477.41, "descricao": "Registro sintético de anexo #5 (fábrica)", "origem": "synthetic", "projeto_id": "prj-8c4d54256d"}, {"id": 6, "codigo": "ANE-3876", "nome": "Fábio Anexo", "status": "ativo", "valor": 258.76, "descricao": "Registro sintético de anexo #6 (fábrica)", "origem": "synthetic", "projeto_id": "prj-8c4d54256d"}, {"id": 7, "codigo": "ANE-9058", "nome": "Gisele Anexo", "status": "concluido", "valor": 30.58, "descricao": "Registro sintético de anexo #7 (fábrica)", "origem": "synthetic", "projeto_id": "prj-8c4d54256d"}, {"id": 8, "codigo": "ANE-3423", "nome": "Hugo Anexo", "status": "cancelado", "valor": 374.23, "descricao": "Registro sintético de anexo #8 (fábrica)", "origem": "synthetic", "projeto_id": "prj-8c4d54256d"}]}''')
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
