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

_SEED_EMBEDDED = json.loads(r'''{"aluno": [{"id": 1, "codigo": "ALU-7329", "nome": "Ana Aluno", "status": "pendente", "valor": 183.29, "descricao": "Registro sintético de aluno #1 (fábrica)", "origem": "synthetic", "projeto_id": "prj-d6fed7b566", "email": "ana.aluno1@exemplo.local", "papel": "operador"}, {"id": 2, "codigo": "ALU-2802", "nome": "Bruno Aluno", "status": "concluido", "valor": 318.02, "descricao": "Registro sintético de aluno #2 (fábrica)", "origem": "synthetic", "projeto_id": "prj-d6fed7b566", "email": "bruno.aluno2@exemplo.local", "papel": "gestor"}, {"id": 3, "codigo": "ALU-3652", "nome": "Carla Aluno", "status": "ativo", "valor": 16.52, "descricao": "Registro sintético de aluno #3 (fábrica)", "origem": "synthetic", "projeto_id": "prj-d6fed7b566", "email": "carla.aluno3@exemplo.local", "papel": "admin"}, {"id": 4, "codigo": "ALU-5567", "nome": "Diego Aluno", "status": "cancelado", "valor": 445.67, "descricao": "Registro sintético de aluno #4 (fábrica)", "origem": "synthetic", "projeto_id": "prj-d6fed7b566", "email": "diego.aluno4@exemplo.local", "papel": "usuario"}, {"id": 5, "codigo": "ALU-1433", "nome": "Elena Aluno", "status": "pendente", "valor": 404.33, "descricao": "Registro sintético de aluno #5 (fábrica)", "origem": "synthetic", "projeto_id": "prj-d6fed7b566", "email": "elena.aluno5@exemplo.local", "papel": "operador"}, {"id": 6, "codigo": "ALU-9585", "nome": "Fábio Aluno", "status": "pendente", "valor": 465.85, "descricao": "Registro sintético de aluno #6 (fábrica)", "origem": "synthetic", "projeto_id": "prj-d6fed7b566", "email": "fábio.aluno6@exemplo.local", "papel": "operador"}, {"id": 7, "codigo": "ALU-1234", "nome": "Gisele Aluno", "status": "concluido", "valor": 442.34, "descricao": "Registro sintético de aluno #7 (fábrica)", "origem": "synthetic", "projeto_id": "prj-d6fed7b566", "email": "gisele.aluno7@exemplo.local", "papel": "gestor"}, {"id": 8, "codigo": "ALU-2330", "nome": "Hugo Aluno", "status": "concluido", "valor": 443.3, "descricao": "Registro sintético de aluno #8 (fábrica)", "origem": "synthetic", "projeto_id": "prj-d6fed7b566", "email": "hugo.aluno8@exemplo.local", "papel": "gestor"}], "curso": [{"id": 1, "codigo": "CUR-4274", "nome": "Ana Curso", "status": "concluido", "valor": 442.74, "descricao": "Registro sintético de curso #1 (fábrica)", "origem": "synthetic", "projeto_id": "prj-d6fed7b566"}, {"id": 2, "codigo": "CUR-2337", "nome": "Bruno Curso", "status": "pendente", "valor": 163.37, "descricao": "Registro sintético de curso #2 (fábrica)", "origem": "synthetic", "projeto_id": "prj-d6fed7b566"}, {"id": 3, "codigo": "CUR-9285", "nome": "Carla Curso", "status": "pendente", "valor": 392.85, "descricao": "Registro sintético de curso #3 (fábrica)", "origem": "synthetic", "projeto_id": "prj-d6fed7b566"}, {"id": 4, "codigo": "CUR-8697", "nome": "Diego Curso", "status": "pendente", "valor": 346.97, "descricao": "Registro sintético de curso #4 (fábrica)", "origem": "synthetic", "projeto_id": "prj-d6fed7b566"}, {"id": 5, "codigo": "CUR-4351", "nome": "Elena Curso", "status": "cancelado", "valor": 313.51, "descricao": "Registro sintético de curso #5 (fábrica)", "origem": "synthetic", "projeto_id": "prj-d6fed7b566"}, {"id": 6, "codigo": "CUR-5785", "nome": "Fábio Curso", "status": "pendente", "valor": 427.85, "descricao": "Registro sintético de curso #6 (fábrica)", "origem": "synthetic", "projeto_id": "prj-d6fed7b566"}, {"id": 7, "codigo": "CUR-5546", "nome": "Gisele Curso", "status": "concluido", "valor": 35.46, "descricao": "Registro sintético de curso #7 (fábrica)", "origem": "synthetic", "projeto_id": "prj-d6fed7b566"}, {"id": 8, "codigo": "CUR-2197", "nome": "Hugo Curso", "status": "pendente", "valor": 31.97, "descricao": "Registro sintético de curso #8 (fábrica)", "origem": "synthetic", "projeto_id": "prj-d6fed7b566"}], "matricula": [{"id": 1, "codigo": "MAT-3250", "nome": "Ana Matricula", "status": "concluido", "valor": 262.5, "descricao": "Registro sintético de matricula #1 (fábrica)", "origem": "synthetic", "projeto_id": "prj-d6fed7b566"}, {"id": 2, "codigo": "MAT-7891", "nome": "Bruno Matricula", "status": "cancelado", "valor": 108.91, "descricao": "Registro sintético de matricula #2 (fábrica)", "origem": "synthetic", "projeto_id": "prj-d6fed7b566"}, {"id": 3, "codigo": "MAT-7100", "nome": "Carla Matricula", "status": "ativo", "valor": 451.0, "descricao": "Registro sintético de matricula #3 (fábrica)", "origem": "synthetic", "projeto_id": "prj-d6fed7b566"}, {"id": 4, "codigo": "MAT-7114", "nome": "Diego Matricula", "status": "concluido", "valor": 71.14, "descricao": "Registro sintético de matricula #4 (fábrica)", "origem": "synthetic", "projeto_id": "prj-d6fed7b566"}, {"id": 5, "codigo": "MAT-2672", "nome": "Elena Matricula", "status": "ativo", "valor": 446.72, "descricao": "Registro sintético de matricula #5 (fábrica)", "origem": "synthetic", "projeto_id": "prj-d6fed7b566"}, {"id": 6, "codigo": "MAT-6278", "nome": "Fábio Matricula", "status": "concluido", "valor": 92.78, "descricao": "Registro sintético de matricula #6 (fábrica)", "origem": "synthetic", "projeto_id": "prj-d6fed7b566"}, {"id": 7, "codigo": "MAT-3477", "nome": "Gisele Matricula", "status": "pendente", "valor": 474.77, "descricao": "Registro sintético de matricula #7 (fábrica)", "origem": "synthetic", "projeto_id": "prj-d6fed7b566"}, {"id": 8, "codigo": "MAT-5107", "nome": "Hugo Matricula", "status": "cancelado", "valor": 491.07, "descricao": "Registro sintético de matricula #8 (fábrica)", "origem": "synthetic", "projeto_id": "prj-d6fed7b566"}], "avaliacao": [{"id": 1, "codigo": "AVA-1223", "nome": "Ana Avaliacao", "status": "cancelado", "valor": 62.23, "descricao": "Registro sintético de avaliacao #1 (fábrica)", "origem": "synthetic", "projeto_id": "prj-d6fed7b566"}, {"id": 2, "codigo": "AVA-4346", "nome": "Bruno Avaliacao", "status": "concluido", "valor": 433.46, "descricao": "Registro sintético de avaliacao #2 (fábrica)", "origem": "synthetic", "projeto_id": "prj-d6fed7b566"}, {"id": 3, "codigo": "AVA-1063", "nome": "Carla Avaliacao", "status": "cancelado", "valor": 410.63, "descricao": "Registro sintético de avaliacao #3 (fábrica)", "origem": "synthetic", "projeto_id": "prj-d6fed7b566"}, {"id": 4, "codigo": "AVA-8861", "nome": "Diego Avaliacao", "status": "pendente", "valor": 388.61, "descricao": "Registro sintético de avaliacao #4 (fábrica)", "origem": "synthetic", "projeto_id": "prj-d6fed7b566"}, {"id": 5, "codigo": "AVA-1964", "nome": "Elena Avaliacao", "status": "ativo", "valor": 239.64, "descricao": "Registro sintético de avaliacao #5 (fábrica)", "origem": "synthetic", "projeto_id": "prj-d6fed7b566"}, {"id": 6, "codigo": "AVA-5603", "nome": "Fábio Avaliacao", "status": "cancelado", "valor": 26.03, "descricao": "Registro sintético de avaliacao #6 (fábrica)", "origem": "synthetic", "projeto_id": "prj-d6fed7b566"}, {"id": 7, "codigo": "AVA-4143", "nome": "Gisele Avaliacao", "status": "cancelado", "valor": 271.43, "descricao": "Registro sintético de avaliacao #7 (fábrica)", "origem": "synthetic", "projeto_id": "prj-d6fed7b566"}, {"id": 8, "codigo": "AVA-7198", "nome": "Hugo Avaliacao", "status": "concluido", "valor": 471.98, "descricao": "Registro sintético de avaliacao #8 (fábrica)", "origem": "synthetic", "projeto_id": "prj-d6fed7b566"}]}''')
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
