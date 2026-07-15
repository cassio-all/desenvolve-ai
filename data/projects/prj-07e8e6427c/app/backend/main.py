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

_SEED_EMBEDDED = json.loads(r'''{"aluno": [{"id": 1, "codigo": "ALU-2297", "nome": "Ana Aluno", "status": "pendente", "valor": 182.97, "descricao": "Registro sintético de aluno #1 (fábrica)", "origem": "synthetic", "projeto_id": "prj-07e8e6427c", "email": "ana.aluno1@exemplo.local", "papel": "operador"}, {"id": 2, "codigo": "ALU-5857", "nome": "Bruno Aluno", "status": "pendente", "valor": 218.57, "descricao": "Registro sintético de aluno #2 (fábrica)", "origem": "synthetic", "projeto_id": "prj-07e8e6427c", "email": "bruno.aluno2@exemplo.local", "papel": "operador"}, {"id": 3, "codigo": "ALU-8384", "nome": "Carla Aluno", "status": "ativo", "valor": 43.84, "descricao": "Registro sintético de aluno #3 (fábrica)", "origem": "synthetic", "projeto_id": "prj-07e8e6427c", "email": "carla.aluno3@exemplo.local", "papel": "admin"}, {"id": 4, "codigo": "ALU-4104", "nome": "Diego Aluno", "status": "ativo", "valor": 311.04, "descricao": "Registro sintético de aluno #4 (fábrica)", "origem": "synthetic", "projeto_id": "prj-07e8e6427c", "email": "diego.aluno4@exemplo.local", "papel": "admin"}, {"id": 5, "codigo": "ALU-8954", "nome": "Elena Aluno", "status": "concluido", "valor": 479.54, "descricao": "Registro sintético de aluno #5 (fábrica)", "origem": "synthetic", "projeto_id": "prj-07e8e6427c", "email": "elena.aluno5@exemplo.local", "papel": "gestor"}, {"id": 6, "codigo": "ALU-4142", "nome": "Fábio Aluno", "status": "concluido", "valor": 441.42, "descricao": "Registro sintético de aluno #6 (fábrica)", "origem": "synthetic", "projeto_id": "prj-07e8e6427c", "email": "fábio.aluno6@exemplo.local", "papel": "gestor"}, {"id": 7, "codigo": "ALU-2686", "nome": "Gisele Aluno", "status": "concluido", "valor": 256.86, "descricao": "Registro sintético de aluno #7 (fábrica)", "origem": "synthetic", "projeto_id": "prj-07e8e6427c", "email": "gisele.aluno7@exemplo.local", "papel": "gestor"}, {"id": 8, "codigo": "ALU-6189", "nome": "Hugo Aluno", "status": "pendente", "valor": 411.89, "descricao": "Registro sintético de aluno #8 (fábrica)", "origem": "synthetic", "projeto_id": "prj-07e8e6427c", "email": "hugo.aluno8@exemplo.local", "papel": "operador"}], "curso": [{"id": 1, "codigo": "CUR-1345", "nome": "Ana Curso", "status": "pendente", "valor": 93.45, "descricao": "Registro sintético de curso #1 (fábrica)", "origem": "synthetic", "projeto_id": "prj-07e8e6427c"}, {"id": 2, "codigo": "CUR-9482", "nome": "Bruno Curso", "status": "concluido", "valor": 294.82, "descricao": "Registro sintético de curso #2 (fábrica)", "origem": "synthetic", "projeto_id": "prj-07e8e6427c"}, {"id": 3, "codigo": "CUR-3966", "nome": "Carla Curso", "status": "concluido", "valor": 209.66, "descricao": "Registro sintético de curso #3 (fábrica)", "origem": "synthetic", "projeto_id": "prj-07e8e6427c"}, {"id": 4, "codigo": "CUR-1251", "nome": "Diego Curso", "status": "cancelado", "valor": 252.51, "descricao": "Registro sintético de curso #4 (fábrica)", "origem": "synthetic", "projeto_id": "prj-07e8e6427c"}, {"id": 5, "codigo": "CUR-4437", "nome": "Elena Curso", "status": "pendente", "valor": 264.37, "descricao": "Registro sintético de curso #5 (fábrica)", "origem": "synthetic", "projeto_id": "prj-07e8e6427c"}, {"id": 6, "codigo": "CUR-7804", "nome": "Fábio Curso", "status": "ativo", "valor": 418.04, "descricao": "Registro sintético de curso #6 (fábrica)", "origem": "synthetic", "projeto_id": "prj-07e8e6427c"}, {"id": 7, "codigo": "CUR-8291", "nome": "Gisele Curso", "status": "cancelado", "valor": 192.91, "descricao": "Registro sintético de curso #7 (fábrica)", "origem": "synthetic", "projeto_id": "prj-07e8e6427c"}, {"id": 8, "codigo": "CUR-5380", "nome": "Hugo Curso", "status": "ativo", "valor": 433.8, "descricao": "Registro sintético de curso #8 (fábrica)", "origem": "synthetic", "projeto_id": "prj-07e8e6427c"}], "matricula": [{"id": 1, "codigo": "MAT-6104", "nome": "Ana Matricula", "status": "ativo", "valor": 261.04, "descricao": "Registro sintético de matricula #1 (fábrica)", "origem": "synthetic", "projeto_id": "prj-07e8e6427c"}, {"id": 2, "codigo": "MAT-9069", "nome": "Bruno Matricula", "status": "pendente", "valor": 310.69, "descricao": "Registro sintético de matricula #2 (fábrica)", "origem": "synthetic", "projeto_id": "prj-07e8e6427c"}, {"id": 3, "codigo": "MAT-8071", "nome": "Carla Matricula", "status": "cancelado", "valor": 420.71, "descricao": "Registro sintético de matricula #3 (fábrica)", "origem": "synthetic", "projeto_id": "prj-07e8e6427c"}, {"id": 4, "codigo": "MAT-4909", "nome": "Diego Matricula", "status": "pendente", "valor": 219.09, "descricao": "Registro sintético de matricula #4 (fábrica)", "origem": "synthetic", "projeto_id": "prj-07e8e6427c"}, {"id": 5, "codigo": "MAT-6840", "nome": "Elena Matricula", "status": "ativo", "valor": 218.4, "descricao": "Registro sintético de matricula #5 (fábrica)", "origem": "synthetic", "projeto_id": "prj-07e8e6427c"}, {"id": 6, "codigo": "MAT-3602", "nome": "Fábio Matricula", "status": "concluido", "valor": 246.02, "descricao": "Registro sintético de matricula #6 (fábrica)", "origem": "synthetic", "projeto_id": "prj-07e8e6427c"}, {"id": 7, "codigo": "MAT-1260", "nome": "Gisele Matricula", "status": "ativo", "valor": 452.6, "descricao": "Registro sintético de matricula #7 (fábrica)", "origem": "synthetic", "projeto_id": "prj-07e8e6427c"}, {"id": 8, "codigo": "MAT-4388", "nome": "Hugo Matricula", "status": "ativo", "valor": 73.88, "descricao": "Registro sintético de matricula #8 (fábrica)", "origem": "synthetic", "projeto_id": "prj-07e8e6427c"}], "avaliacao": [{"id": 1, "codigo": "AVA-2321", "nome": "Ana Avaliacao", "status": "pendente", "valor": 413.21, "descricao": "Registro sintético de avaliacao #1 (fábrica)", "origem": "synthetic", "projeto_id": "prj-07e8e6427c"}, {"id": 2, "codigo": "AVA-7594", "nome": "Bruno Avaliacao", "status": "concluido", "valor": 45.94, "descricao": "Registro sintético de avaliacao #2 (fábrica)", "origem": "synthetic", "projeto_id": "prj-07e8e6427c"}, {"id": 3, "codigo": "AVA-7409", "nome": "Carla Avaliacao", "status": "pendente", "valor": 424.09, "descricao": "Registro sintético de avaliacao #3 (fábrica)", "origem": "synthetic", "projeto_id": "prj-07e8e6427c"}, {"id": 4, "codigo": "AVA-8074", "nome": "Diego Avaliacao", "status": "concluido", "valor": 470.74, "descricao": "Registro sintético de avaliacao #4 (fábrica)", "origem": "synthetic", "projeto_id": "prj-07e8e6427c"}, {"id": 5, "codigo": "AVA-3970", "nome": "Elena Avaliacao", "status": "concluido", "valor": 49.7, "descricao": "Registro sintético de avaliacao #5 (fábrica)", "origem": "synthetic", "projeto_id": "prj-07e8e6427c"}, {"id": 6, "codigo": "AVA-7959", "nome": "Fábio Avaliacao", "status": "cancelado", "valor": 199.59, "descricao": "Registro sintético de avaliacao #6 (fábrica)", "origem": "synthetic", "projeto_id": "prj-07e8e6427c"}, {"id": 7, "codigo": "AVA-1244", "nome": "Gisele Avaliacao", "status": "ativo", "valor": 232.44, "descricao": "Registro sintético de avaliacao #7 (fábrica)", "origem": "synthetic", "projeto_id": "prj-07e8e6427c"}, {"id": 8, "codigo": "AVA-9534", "nome": "Hugo Avaliacao", "status": "concluido", "valor": 165.34, "descricao": "Registro sintético de avaliacao #8 (fábrica)", "origem": "synthetic", "projeto_id": "prj-07e8e6427c"}]}''')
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
