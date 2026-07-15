"""Backend gerado por projeto (FastAPI) — CRUD do domínio sobre o seed.

Implementa o contrato: list/create/get/update/delete por entidade, com validação das
regras de negócio (obrigatórios, valor > 0) e erros em application/problem+json.
"""
from __future__ import annotations

import json
from pathlib import Path

from fastapi import FastAPI, Response
from fastapi.responses import JSONResponse

app = FastAPI(title='CareerMatch AI')

_SEED_EMBEDDED = json.loads(r'''{"aluno": [{"id": 1, "codigo": "ALU-8261", "nome": "Ana Aluno", "status": "pendente", "valor": 22.61, "descricao": "Registro sintético de aluno #1 (fábrica)", "origem": "synthetic", "projeto_id": "prj-1aff4eeace", "email": "ana.aluno1@exemplo.local", "papel": "operador"}, {"id": 2, "codigo": "ALU-6361", "nome": "Bruno Aluno", "status": "pendente", "valor": 213.61, "descricao": "Registro sintético de aluno #2 (fábrica)", "origem": "synthetic", "projeto_id": "prj-1aff4eeace", "email": "bruno.aluno2@exemplo.local", "papel": "operador"}, {"id": 3, "codigo": "ALU-6987", "nome": "Carla Aluno", "status": "cancelado", "valor": 299.87, "descricao": "Registro sintético de aluno #3 (fábrica)", "origem": "synthetic", "projeto_id": "prj-1aff4eeace", "email": "carla.aluno3@exemplo.local", "papel": "usuario"}, {"id": 4, "codigo": "ALU-5385", "nome": "Diego Aluno", "status": "pendente", "valor": 103.85, "descricao": "Registro sintético de aluno #4 (fábrica)", "origem": "synthetic", "projeto_id": "prj-1aff4eeace", "email": "diego.aluno4@exemplo.local", "papel": "operador"}, {"id": 5, "codigo": "ALU-7813", "nome": "Elena Aluno", "status": "pendente", "valor": 178.13, "descricao": "Registro sintético de aluno #5 (fábrica)", "origem": "synthetic", "projeto_id": "prj-1aff4eeace", "email": "elena.aluno5@exemplo.local", "papel": "operador"}, {"id": 6, "codigo": "ALU-6016", "nome": "Fábio Aluno", "status": "ativo", "valor": 120.16, "descricao": "Registro sintético de aluno #6 (fábrica)", "origem": "synthetic", "projeto_id": "prj-1aff4eeace", "email": "fábio.aluno6@exemplo.local", "papel": "admin"}, {"id": 7, "codigo": "ALU-2935", "nome": "Gisele Aluno", "status": "cancelado", "valor": 239.35, "descricao": "Registro sintético de aluno #7 (fábrica)", "origem": "synthetic", "projeto_id": "prj-1aff4eeace", "email": "gisele.aluno7@exemplo.local", "papel": "usuario"}, {"id": 8, "codigo": "ALU-8875", "nome": "Hugo Aluno", "status": "cancelado", "valor": 368.75, "descricao": "Registro sintético de aluno #8 (fábrica)", "origem": "synthetic", "projeto_id": "prj-1aff4eeace", "email": "hugo.aluno8@exemplo.local", "papel": "usuario"}], "curso": [{"id": 1, "codigo": "CUR-4535", "nome": "Ana Curso", "status": "cancelado", "valor": 475.35, "descricao": "Registro sintético de curso #1 (fábrica)", "origem": "synthetic", "projeto_id": "prj-1aff4eeace"}, {"id": 2, "codigo": "CUR-3693", "nome": "Bruno Curso", "status": "pendente", "valor": 316.93, "descricao": "Registro sintético de curso #2 (fábrica)", "origem": "synthetic", "projeto_id": "prj-1aff4eeace"}, {"id": 3, "codigo": "CUR-1455", "nome": "Carla Curso", "status": "cancelado", "valor": 254.55, "descricao": "Registro sintético de curso #3 (fábrica)", "origem": "synthetic", "projeto_id": "prj-1aff4eeace"}, {"id": 4, "codigo": "CUR-1097", "nome": "Diego Curso", "status": "pendente", "valor": 360.97, "descricao": "Registro sintético de curso #4 (fábrica)", "origem": "synthetic", "projeto_id": "prj-1aff4eeace"}, {"id": 5, "codigo": "CUR-1148", "nome": "Elena Curso", "status": "ativo", "valor": 451.48, "descricao": "Registro sintético de curso #5 (fábrica)", "origem": "synthetic", "projeto_id": "prj-1aff4eeace"}, {"id": 6, "codigo": "CUR-4648", "nome": "Fábio Curso", "status": "ativo", "valor": 86.48, "descricao": "Registro sintético de curso #6 (fábrica)", "origem": "synthetic", "projeto_id": "prj-1aff4eeace"}, {"id": 7, "codigo": "CUR-9192", "nome": "Gisele Curso", "status": "ativo", "valor": 401.92, "descricao": "Registro sintético de curso #7 (fábrica)", "origem": "synthetic", "projeto_id": "prj-1aff4eeace"}, {"id": 8, "codigo": "CUR-2196", "nome": "Hugo Curso", "status": "ativo", "valor": 91.96, "descricao": "Registro sintético de curso #8 (fábrica)", "origem": "synthetic", "projeto_id": "prj-1aff4eeace"}], "matricula": [{"id": 1, "codigo": "MAT-2134", "nome": "Ana Matricula", "status": "concluido", "valor": 281.34, "descricao": "Registro sintético de matricula #1 (fábrica)", "origem": "synthetic", "projeto_id": "prj-1aff4eeace"}, {"id": 2, "codigo": "MAT-9241", "nome": "Bruno Matricula", "status": "pendente", "valor": 342.41, "descricao": "Registro sintético de matricula #2 (fábrica)", "origem": "synthetic", "projeto_id": "prj-1aff4eeace"}, {"id": 3, "codigo": "MAT-7626", "nome": "Carla Matricula", "status": "concluido", "valor": 436.26, "descricao": "Registro sintético de matricula #3 (fábrica)", "origem": "synthetic", "projeto_id": "prj-1aff4eeace"}, {"id": 4, "codigo": "MAT-9621", "nome": "Diego Matricula", "status": "pendente", "valor": 496.21, "descricao": "Registro sintético de matricula #4 (fábrica)", "origem": "synthetic", "projeto_id": "prj-1aff4eeace"}, {"id": 5, "codigo": "MAT-2161", "nome": "Elena Matricula", "status": "pendente", "valor": 291.61, "descricao": "Registro sintético de matricula #5 (fábrica)", "origem": "synthetic", "projeto_id": "prj-1aff4eeace"}, {"id": 6, "codigo": "MAT-8797", "nome": "Fábio Matricula", "status": "pendente", "valor": 167.97, "descricao": "Registro sintético de matricula #6 (fábrica)", "origem": "synthetic", "projeto_id": "prj-1aff4eeace"}, {"id": 7, "codigo": "MAT-4963", "nome": "Gisele Matricula", "status": "cancelado", "valor": 149.63, "descricao": "Registro sintético de matricula #7 (fábrica)", "origem": "synthetic", "projeto_id": "prj-1aff4eeace"}, {"id": 8, "codigo": "MAT-2219", "nome": "Hugo Matricula", "status": "cancelado", "valor": 42.19, "descricao": "Registro sintético de matricula #8 (fábrica)", "origem": "synthetic", "projeto_id": "prj-1aff4eeace"}], "avaliacao": [{"id": 1, "codigo": "AVA-1246", "nome": "Ana Avaliacao", "status": "concluido", "valor": 82.46, "descricao": "Registro sintético de avaliacao #1 (fábrica)", "origem": "synthetic", "projeto_id": "prj-1aff4eeace"}, {"id": 2, "codigo": "AVA-9803", "nome": "Bruno Avaliacao", "status": "cancelado", "valor": 438.03, "descricao": "Registro sintético de avaliacao #2 (fábrica)", "origem": "synthetic", "projeto_id": "prj-1aff4eeace"}, {"id": 3, "codigo": "AVA-5108", "nome": "Carla Avaliacao", "status": "ativo", "valor": 471.08, "descricao": "Registro sintético de avaliacao #3 (fábrica)", "origem": "synthetic", "projeto_id": "prj-1aff4eeace"}, {"id": 4, "codigo": "AVA-4209", "nome": "Diego Avaliacao", "status": "pendente", "valor": 292.09, "descricao": "Registro sintético de avaliacao #4 (fábrica)", "origem": "synthetic", "projeto_id": "prj-1aff4eeace"}, {"id": 5, "codigo": "AVA-8573", "nome": "Elena Avaliacao", "status": "pendente", "valor": 285.73, "descricao": "Registro sintético de avaliacao #5 (fábrica)", "origem": "synthetic", "projeto_id": "prj-1aff4eeace"}, {"id": 6, "codigo": "AVA-2843", "nome": "Fábio Avaliacao", "status": "cancelado", "valor": 88.43, "descricao": "Registro sintético de avaliacao #6 (fábrica)", "origem": "synthetic", "projeto_id": "prj-1aff4eeace"}, {"id": 7, "codigo": "AVA-9837", "nome": "Gisele Avaliacao", "status": "pendente", "valor": 98.37, "descricao": "Registro sintético de avaliacao #7 (fábrica)", "origem": "synthetic", "projeto_id": "prj-1aff4eeace"}, {"id": 8, "codigo": "AVA-4017", "nome": "Hugo Avaliacao", "status": "pendente", "valor": 20.17, "descricao": "Registro sintético de avaliacao #8 (fábrica)", "origem": "synthetic", "projeto_id": "prj-1aff4eeace"}]}''')
_VALIDATION = json.loads(r'''{"aluno": {"required": ["nome", "valor", "email"], "positive": ["valor"]}, "curso": {"required": ["nome", "valor"], "positive": ["valor"]}, "matricula": {"required": ["nome", "valor"], "positive": ["valor"]}, "avaliacao": {"required": ["nome", "valor"], "positive": ["valor"]}}''')
ENTITY_SLUGS = json.loads(r'''[["aluno", "aluno"], ["curso", "curso"], ["matricula", "matricula"], ["avaliacao", "avaliacao"]]''')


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
