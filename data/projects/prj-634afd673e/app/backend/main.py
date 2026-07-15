"""Backend gerado por projeto (FastAPI) — CRUD do domínio sobre o seed.

Implementa o contrato: list/create/get/update/delete por entidade, com validação das
regras de negócio (obrigatórios, valor > 0) e erros em application/problem+json.
"""
from __future__ import annotations

import json
from pathlib import Path

from fastapi import FastAPI, Response
from fastapi.responses import JSONResponse

app = FastAPI(title='pessoas que querem aprimorar seu CV')

_SEED_EMBEDDED = json.loads(r'''{"aluno": [{"id": 1, "codigo": "ALU-8468", "nome": "Ana Aluno", "status": "ativo", "valor": 484.68, "descricao": "Registro sintético de aluno #1 (fábrica)", "origem": "synthetic", "projeto_id": "prj-634afd673e", "email": "ana.aluno1@exemplo.local", "papel": "admin"}, {"id": 2, "codigo": "ALU-5454", "nome": "Bruno Aluno", "status": "concluido", "valor": 284.54, "descricao": "Registro sintético de aluno #2 (fábrica)", "origem": "synthetic", "projeto_id": "prj-634afd673e", "email": "bruno.aluno2@exemplo.local", "papel": "gestor"}, {"id": 3, "codigo": "ALU-6447", "nome": "Carla Aluno", "status": "cancelado", "valor": 144.47, "descricao": "Registro sintético de aluno #3 (fábrica)", "origem": "synthetic", "projeto_id": "prj-634afd673e", "email": "carla.aluno3@exemplo.local", "papel": "usuario"}, {"id": 4, "codigo": "ALU-6056", "nome": "Diego Aluno", "status": "ativo", "valor": 340.56, "descricao": "Registro sintético de aluno #4 (fábrica)", "origem": "synthetic", "projeto_id": "prj-634afd673e", "email": "diego.aluno4@exemplo.local", "papel": "admin"}, {"id": 5, "codigo": "ALU-5019", "nome": "Elena Aluno", "status": "cancelado", "valor": 110.19, "descricao": "Registro sintético de aluno #5 (fábrica)", "origem": "synthetic", "projeto_id": "prj-634afd673e", "email": "elena.aluno5@exemplo.local", "papel": "usuario"}, {"id": 6, "codigo": "ALU-6474", "nome": "Fábio Aluno", "status": "concluido", "valor": 74.74, "descricao": "Registro sintético de aluno #6 (fábrica)", "origem": "synthetic", "projeto_id": "prj-634afd673e", "email": "fábio.aluno6@exemplo.local", "papel": "gestor"}, {"id": 7, "codigo": "ALU-9572", "nome": "Gisele Aluno", "status": "ativo", "valor": 55.72, "descricao": "Registro sintético de aluno #7 (fábrica)", "origem": "synthetic", "projeto_id": "prj-634afd673e", "email": "gisele.aluno7@exemplo.local", "papel": "admin"}, {"id": 8, "codigo": "ALU-9645", "nome": "Hugo Aluno", "status": "pendente", "valor": 286.45, "descricao": "Registro sintético de aluno #8 (fábrica)", "origem": "synthetic", "projeto_id": "prj-634afd673e", "email": "hugo.aluno8@exemplo.local", "papel": "operador"}], "curso": [{"id": 1, "codigo": "CUR-3158", "nome": "Ana Curso", "status": "concluido", "valor": 381.58, "descricao": "Registro sintético de curso #1 (fábrica)", "origem": "synthetic", "projeto_id": "prj-634afd673e"}, {"id": 2, "codigo": "CUR-2340", "nome": "Bruno Curso", "status": "ativo", "valor": 453.4, "descricao": "Registro sintético de curso #2 (fábrica)", "origem": "synthetic", "projeto_id": "prj-634afd673e"}, {"id": 3, "codigo": "CUR-4607", "nome": "Carla Curso", "status": "cancelado", "valor": 346.07, "descricao": "Registro sintético de curso #3 (fábrica)", "origem": "synthetic", "projeto_id": "prj-634afd673e"}, {"id": 4, "codigo": "CUR-9713", "nome": "Diego Curso", "status": "pendente", "valor": 117.13, "descricao": "Registro sintético de curso #4 (fábrica)", "origem": "synthetic", "projeto_id": "prj-634afd673e"}, {"id": 5, "codigo": "CUR-9690", "nome": "Elena Curso", "status": "concluido", "valor": 156.9, "descricao": "Registro sintético de curso #5 (fábrica)", "origem": "synthetic", "projeto_id": "prj-634afd673e"}, {"id": 6, "codigo": "CUR-6253", "nome": "Fábio Curso", "status": "pendente", "valor": 502.53, "descricao": "Registro sintético de curso #6 (fábrica)", "origem": "synthetic", "projeto_id": "prj-634afd673e"}, {"id": 7, "codigo": "CUR-7425", "nome": "Gisele Curso", "status": "pendente", "valor": 104.25, "descricao": "Registro sintético de curso #7 (fábrica)", "origem": "synthetic", "projeto_id": "prj-634afd673e"}, {"id": 8, "codigo": "CUR-3273", "nome": "Hugo Curso", "status": "pendente", "valor": 432.73, "descricao": "Registro sintético de curso #8 (fábrica)", "origem": "synthetic", "projeto_id": "prj-634afd673e"}], "matricula": [{"id": 1, "codigo": "MAT-2848", "nome": "Ana Matricula", "status": "ativo", "valor": 388.48, "descricao": "Registro sintético de matricula #1 (fábrica)", "origem": "synthetic", "projeto_id": "prj-634afd673e"}, {"id": 2, "codigo": "MAT-7598", "nome": "Bruno Matricula", "status": "concluido", "valor": 365.98, "descricao": "Registro sintético de matricula #2 (fábrica)", "origem": "synthetic", "projeto_id": "prj-634afd673e"}, {"id": 3, "codigo": "MAT-2991", "nome": "Carla Matricula", "status": "cancelado", "valor": 149.91, "descricao": "Registro sintético de matricula #3 (fábrica)", "origem": "synthetic", "projeto_id": "prj-634afd673e"}, {"id": 4, "codigo": "MAT-4606", "nome": "Diego Matricula", "status": "concluido", "valor": 136.06, "descricao": "Registro sintético de matricula #4 (fábrica)", "origem": "synthetic", "projeto_id": "prj-634afd673e"}, {"id": 5, "codigo": "MAT-7980", "nome": "Elena Matricula", "status": "ativo", "valor": 459.8, "descricao": "Registro sintético de matricula #5 (fábrica)", "origem": "synthetic", "projeto_id": "prj-634afd673e"}, {"id": 6, "codigo": "MAT-9953", "nome": "Fábio Matricula", "status": "pendente", "valor": 239.53, "descricao": "Registro sintético de matricula #6 (fábrica)", "origem": "synthetic", "projeto_id": "prj-634afd673e"}, {"id": 7, "codigo": "MAT-2694", "nome": "Gisele Matricula", "status": "concluido", "valor": 196.94, "descricao": "Registro sintético de matricula #7 (fábrica)", "origem": "synthetic", "projeto_id": "prj-634afd673e"}, {"id": 8, "codigo": "MAT-2182", "nome": "Hugo Matricula", "status": "concluido", "valor": 171.82, "descricao": "Registro sintético de matricula #8 (fábrica)", "origem": "synthetic", "projeto_id": "prj-634afd673e"}], "avaliacao": [{"id": 1, "codigo": "AVA-7743", "nome": "Ana Avaliacao", "status": "cancelado", "valor": 467.43, "descricao": "Registro sintético de avaliacao #1 (fábrica)", "origem": "synthetic", "projeto_id": "prj-634afd673e"}, {"id": 2, "codigo": "AVA-1315", "nome": "Bruno Avaliacao", "status": "cancelado", "valor": 213.15, "descricao": "Registro sintético de avaliacao #2 (fábrica)", "origem": "synthetic", "projeto_id": "prj-634afd673e"}, {"id": 3, "codigo": "AVA-3106", "nome": "Carla Avaliacao", "status": "concluido", "valor": 201.06, "descricao": "Registro sintético de avaliacao #3 (fábrica)", "origem": "synthetic", "projeto_id": "prj-634afd673e"}, {"id": 4, "codigo": "AVA-6792", "nome": "Diego Avaliacao", "status": "ativo", "valor": 407.92, "descricao": "Registro sintético de avaliacao #4 (fábrica)", "origem": "synthetic", "projeto_id": "prj-634afd673e"}, {"id": 5, "codigo": "AVA-6908", "nome": "Elena Avaliacao", "status": "ativo", "valor": 179.08, "descricao": "Registro sintético de avaliacao #5 (fábrica)", "origem": "synthetic", "projeto_id": "prj-634afd673e"}, {"id": 6, "codigo": "AVA-5540", "nome": "Fábio Avaliacao", "status": "ativo", "valor": 255.4, "descricao": "Registro sintético de avaliacao #6 (fábrica)", "origem": "synthetic", "projeto_id": "prj-634afd673e"}, {"id": 7, "codigo": "AVA-1070", "nome": "Gisele Avaliacao", "status": "concluido", "valor": 330.7, "descricao": "Registro sintético de avaliacao #7 (fábrica)", "origem": "synthetic", "projeto_id": "prj-634afd673e"}, {"id": 8, "codigo": "AVA-6154", "nome": "Hugo Avaliacao", "status": "concluido", "valor": 471.54, "descricao": "Registro sintético de avaliacao #8 (fábrica)", "origem": "synthetic", "projeto_id": "prj-634afd673e"}]}''')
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
