"""Backend gerado por projeto (FastAPI) — CRUD do domínio sobre o seed.

Implementa o contrato: list/create/get/update/delete por entidade, com validação das
regras de negócio (obrigatórios, valor > 0) e erros em application/problem+json.
"""
from __future__ import annotations

import json
from pathlib import Path

from fastapi import FastAPI, Response
from fastapi.responses import JSONResponse

app = FastAPI(title='quero criar um avaliador de competitividade de')

_SEED_EMBEDDED = json.loads(r'''{"aluno": [{"id": 1, "codigo": "ALU-5400", "nome": "Ana Aluno", "status": "ativo", "valor": 174.0, "descricao": "Registro sintético de aluno #1 (fábrica)", "origem": "synthetic", "projeto_id": "prj-d344a4c23e", "email": "ana.aluno1@exemplo.local", "papel": "admin"}, {"id": 2, "codigo": "ALU-5977", "nome": "Bruno Aluno", "status": "pendente", "valor": 149.77, "descricao": "Registro sintético de aluno #2 (fábrica)", "origem": "synthetic", "projeto_id": "prj-d344a4c23e", "email": "bruno.aluno2@exemplo.local", "papel": "operador"}, {"id": 3, "codigo": "ALU-5628", "nome": "Carla Aluno", "status": "ativo", "valor": 486.28, "descricao": "Registro sintético de aluno #3 (fábrica)", "origem": "synthetic", "projeto_id": "prj-d344a4c23e", "email": "carla.aluno3@exemplo.local", "papel": "admin"}, {"id": 4, "codigo": "ALU-6582", "nome": "Diego Aluno", "status": "concluido", "valor": 335.82, "descricao": "Registro sintético de aluno #4 (fábrica)", "origem": "synthetic", "projeto_id": "prj-d344a4c23e", "email": "diego.aluno4@exemplo.local", "papel": "gestor"}, {"id": 5, "codigo": "ALU-5789", "nome": "Elena Aluno", "status": "pendente", "valor": 97.89, "descricao": "Registro sintético de aluno #5 (fábrica)", "origem": "synthetic", "projeto_id": "prj-d344a4c23e", "email": "elena.aluno5@exemplo.local", "papel": "operador"}, {"id": 6, "codigo": "ALU-8557", "nome": "Fábio Aluno", "status": "pendente", "valor": 255.57, "descricao": "Registro sintético de aluno #6 (fábrica)", "origem": "synthetic", "projeto_id": "prj-d344a4c23e", "email": "fábio.aluno6@exemplo.local", "papel": "operador"}, {"id": 7, "codigo": "ALU-2721", "nome": "Gisele Aluno", "status": "pendente", "valor": 87.21, "descricao": "Registro sintético de aluno #7 (fábrica)", "origem": "synthetic", "projeto_id": "prj-d344a4c23e", "email": "gisele.aluno7@exemplo.local", "papel": "operador"}, {"id": 8, "codigo": "ALU-3503", "nome": "Hugo Aluno", "status": "cancelado", "valor": 475.03, "descricao": "Registro sintético de aluno #8 (fábrica)", "origem": "synthetic", "projeto_id": "prj-d344a4c23e", "email": "hugo.aluno8@exemplo.local", "papel": "usuario"}], "curso": [{"id": 1, "codigo": "CUR-3745", "nome": "Ana Curso", "status": "pendente", "valor": 197.45, "descricao": "Registro sintético de curso #1 (fábrica)", "origem": "synthetic", "projeto_id": "prj-d344a4c23e"}, {"id": 2, "codigo": "CUR-1779", "nome": "Bruno Curso", "status": "cancelado", "valor": 247.79, "descricao": "Registro sintético de curso #2 (fábrica)", "origem": "synthetic", "projeto_id": "prj-d344a4c23e"}, {"id": 3, "codigo": "CUR-3651", "nome": "Carla Curso", "status": "cancelado", "valor": 406.51, "descricao": "Registro sintético de curso #3 (fábrica)", "origem": "synthetic", "projeto_id": "prj-d344a4c23e"}, {"id": 4, "codigo": "CUR-3529", "nome": "Diego Curso", "status": "pendente", "valor": 25.29, "descricao": "Registro sintético de curso #4 (fábrica)", "origem": "synthetic", "projeto_id": "prj-d344a4c23e"}, {"id": 5, "codigo": "CUR-2137", "nome": "Elena Curso", "status": "pendente", "valor": 81.37, "descricao": "Registro sintético de curso #5 (fábrica)", "origem": "synthetic", "projeto_id": "prj-d344a4c23e"}, {"id": 6, "codigo": "CUR-3396", "nome": "Fábio Curso", "status": "ativo", "valor": 173.96, "descricao": "Registro sintético de curso #6 (fábrica)", "origem": "synthetic", "projeto_id": "prj-d344a4c23e"}, {"id": 7, "codigo": "CUR-2620", "nome": "Gisele Curso", "status": "ativo", "valor": 506.2, "descricao": "Registro sintético de curso #7 (fábrica)", "origem": "synthetic", "projeto_id": "prj-d344a4c23e"}, {"id": 8, "codigo": "CUR-1306", "nome": "Hugo Curso", "status": "concluido", "valor": 363.06, "descricao": "Registro sintético de curso #8 (fábrica)", "origem": "synthetic", "projeto_id": "prj-d344a4c23e"}], "matricula": [{"id": 1, "codigo": "MAT-1195", "nome": "Ana Matricula", "status": "cancelado", "valor": 61.95, "descricao": "Registro sintético de matricula #1 (fábrica)", "origem": "synthetic", "projeto_id": "prj-d344a4c23e"}, {"id": 2, "codigo": "MAT-6833", "nome": "Bruno Matricula", "status": "pendente", "valor": 358.33, "descricao": "Registro sintético de matricula #2 (fábrica)", "origem": "synthetic", "projeto_id": "prj-d344a4c23e"}, {"id": 3, "codigo": "MAT-6969", "nome": "Carla Matricula", "status": "pendente", "valor": 219.69, "descricao": "Registro sintético de matricula #3 (fábrica)", "origem": "synthetic", "projeto_id": "prj-d344a4c23e"}, {"id": 4, "codigo": "MAT-9513", "nome": "Diego Matricula", "status": "pendente", "valor": 175.13, "descricao": "Registro sintético de matricula #4 (fábrica)", "origem": "synthetic", "projeto_id": "prj-d344a4c23e"}, {"id": 5, "codigo": "MAT-9156", "nome": "Elena Matricula", "status": "ativo", "valor": 111.56, "descricao": "Registro sintético de matricula #5 (fábrica)", "origem": "synthetic", "projeto_id": "prj-d344a4c23e"}, {"id": 6, "codigo": "MAT-2342", "nome": "Fábio Matricula", "status": "concluido", "valor": 313.42, "descricao": "Registro sintético de matricula #6 (fábrica)", "origem": "synthetic", "projeto_id": "prj-d344a4c23e"}, {"id": 7, "codigo": "MAT-6226", "nome": "Gisele Matricula", "status": "concluido", "valor": 222.26, "descricao": "Registro sintético de matricula #7 (fábrica)", "origem": "synthetic", "projeto_id": "prj-d344a4c23e"}, {"id": 8, "codigo": "MAT-6357", "nome": "Hugo Matricula", "status": "pendente", "valor": 303.57, "descricao": "Registro sintético de matricula #8 (fábrica)", "origem": "synthetic", "projeto_id": "prj-d344a4c23e"}], "avaliacao": [{"id": 1, "codigo": "AVA-4016", "nome": "Ana Avaliacao", "status": "ativo", "valor": 10.16, "descricao": "Registro sintético de avaliacao #1 (fábrica)", "origem": "synthetic", "projeto_id": "prj-d344a4c23e"}, {"id": 2, "codigo": "AVA-8169", "nome": "Bruno Avaliacao", "status": "pendente", "valor": 371.69, "descricao": "Registro sintético de avaliacao #2 (fábrica)", "origem": "synthetic", "projeto_id": "prj-d344a4c23e"}, {"id": 3, "codigo": "AVA-6903", "nome": "Carla Avaliacao", "status": "cancelado", "valor": 429.03, "descricao": "Registro sintético de avaliacao #3 (fábrica)", "origem": "synthetic", "projeto_id": "prj-d344a4c23e"}, {"id": 4, "codigo": "AVA-6402", "nome": "Diego Avaliacao", "status": "concluido", "valor": 404.02, "descricao": "Registro sintético de avaliacao #4 (fábrica)", "origem": "synthetic", "projeto_id": "prj-d344a4c23e"}, {"id": 5, "codigo": "AVA-7535", "nome": "Elena Avaliacao", "status": "cancelado", "valor": 85.35, "descricao": "Registro sintético de avaliacao #5 (fábrica)", "origem": "synthetic", "projeto_id": "prj-d344a4c23e"}, {"id": 6, "codigo": "AVA-5922", "nome": "Fábio Avaliacao", "status": "concluido", "valor": 79.22, "descricao": "Registro sintético de avaliacao #6 (fábrica)", "origem": "synthetic", "projeto_id": "prj-d344a4c23e"}, {"id": 7, "codigo": "AVA-4451", "nome": "Gisele Avaliacao", "status": "cancelado", "valor": 94.51, "descricao": "Registro sintético de avaliacao #7 (fábrica)", "origem": "synthetic", "projeto_id": "prj-d344a4c23e"}, {"id": 8, "codigo": "AVA-6396", "nome": "Hugo Avaliacao", "status": "ativo", "valor": 13.96, "descricao": "Registro sintético de avaliacao #8 (fábrica)", "origem": "synthetic", "projeto_id": "prj-d344a4c23e"}]}''')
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
