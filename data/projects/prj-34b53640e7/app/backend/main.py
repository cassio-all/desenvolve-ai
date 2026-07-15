"""Backend gerado por projeto (FastAPI) — CRUD do domínio sobre o seed.

Implementa o contrato: list/create/get/update/delete por entidade, com validação das
regras de negócio (obrigatórios, valor > 0) e erros em application/problem+json.
"""
from __future__ import annotations

import json
from pathlib import Path

from fastapi import FastAPI, Response
from fastapi.responses import JSONResponse

app = FastAPI(title='Agenda de Clínicas médicas. Problema: pacientes ligam')

_SEED_EMBEDDED = json.loads(r'''{"consulta": [{"id": 1, "codigo": "CON-5801", "nome": "Ana Consulta", "status": "pendente", "valor": 18.01, "descricao": "Registro sintético de consulta #1 (fábrica)", "origem": "synthetic", "projeto_id": "prj-34b53640e7"}, {"id": 2, "codigo": "CON-5425", "nome": "Bruno Consulta", "status": "pendente", "valor": 64.25, "descricao": "Registro sintético de consulta #2 (fábrica)", "origem": "synthetic", "projeto_id": "prj-34b53640e7"}, {"id": 3, "codigo": "CON-5395", "nome": "Carla Consulta", "status": "cancelado", "valor": 483.95, "descricao": "Registro sintético de consulta #3 (fábrica)", "origem": "synthetic", "projeto_id": "prj-34b53640e7"}, {"id": 4, "codigo": "CON-8953", "nome": "Diego Consulta", "status": "pendente", "valor": 429.53, "descricao": "Registro sintético de consulta #4 (fábrica)", "origem": "synthetic", "projeto_id": "prj-34b53640e7"}, {"id": 5, "codigo": "CON-1784", "nome": "Elena Consulta", "status": "ativo", "valor": 37.84, "descricao": "Registro sintético de consulta #5 (fábrica)", "origem": "synthetic", "projeto_id": "prj-34b53640e7"}, {"id": 6, "codigo": "CON-3957", "nome": "Fábio Consulta", "status": "pendente", "valor": 49.57, "descricao": "Registro sintético de consulta #6 (fábrica)", "origem": "synthetic", "projeto_id": "prj-34b53640e7"}, {"id": 7, "codigo": "CON-3205", "nome": "Gisele Consulta", "status": "pendente", "valor": 402.05, "descricao": "Registro sintético de consulta #7 (fábrica)", "origem": "synthetic", "projeto_id": "prj-34b53640e7"}, {"id": 8, "codigo": "CON-9469", "nome": "Hugo Consulta", "status": "pendente", "valor": 214.69, "descricao": "Registro sintético de consulta #8 (fábrica)", "origem": "synthetic", "projeto_id": "prj-34b53640e7"}], "paciente": [{"id": 1, "codigo": "PAC-6194", "nome": "Ana Paciente", "status": "concluido", "valor": 31.94, "descricao": "Registro sintético de paciente #1 (fábrica)", "origem": "synthetic", "projeto_id": "prj-34b53640e7", "email": "ana.paciente1@exemplo.local", "papel": "gestor"}, {"id": 2, "codigo": "PAC-6219", "nome": "Bruno Paciente", "status": "cancelado", "valor": 282.19, "descricao": "Registro sintético de paciente #2 (fábrica)", "origem": "synthetic", "projeto_id": "prj-34b53640e7", "email": "bruno.paciente2@exemplo.local", "papel": "usuario"}, {"id": 3, "codigo": "PAC-4707", "nome": "Carla Paciente", "status": "cancelado", "valor": 437.07, "descricao": "Registro sintético de paciente #3 (fábrica)", "origem": "synthetic", "projeto_id": "prj-34b53640e7", "email": "carla.paciente3@exemplo.local", "papel": "usuario"}, {"id": 4, "codigo": "PAC-7632", "nome": "Diego Paciente", "status": "ativo", "valor": 406.32, "descricao": "Registro sintético de paciente #4 (fábrica)", "origem": "synthetic", "projeto_id": "prj-34b53640e7", "email": "diego.paciente4@exemplo.local", "papel": "admin"}, {"id": 5, "codigo": "PAC-6396", "nome": "Elena Paciente", "status": "ativo", "valor": 353.96, "descricao": "Registro sintético de paciente #5 (fábrica)", "origem": "synthetic", "projeto_id": "prj-34b53640e7", "email": "elena.paciente5@exemplo.local", "papel": "admin"}, {"id": 6, "codigo": "PAC-4266", "nome": "Fábio Paciente", "status": "concluido", "valor": 372.66, "descricao": "Registro sintético de paciente #6 (fábrica)", "origem": "synthetic", "projeto_id": "prj-34b53640e7", "email": "fábio.paciente6@exemplo.local", "papel": "gestor"}, {"id": 7, "codigo": "PAC-9590", "nome": "Gisele Paciente", "status": "concluido", "valor": 35.9, "descricao": "Registro sintético de paciente #7 (fábrica)", "origem": "synthetic", "projeto_id": "prj-34b53640e7", "email": "gisele.paciente7@exemplo.local", "papel": "gestor"}, {"id": 8, "codigo": "PAC-5589", "nome": "Hugo Paciente", "status": "pendente", "valor": 215.89, "descricao": "Registro sintético de paciente #8 (fábrica)", "origem": "synthetic", "projeto_id": "prj-34b53640e7", "email": "hugo.paciente8@exemplo.local", "papel": "operador"}], "medico": [{"id": 1, "codigo": "MED-6309", "nome": "Ana Medico", "status": "pendente", "valor": 213.09, "descricao": "Registro sintético de medico #1 (fábrica)", "origem": "synthetic", "projeto_id": "prj-34b53640e7"}, {"id": 2, "codigo": "MED-2736", "nome": "Bruno Medico", "status": "ativo", "valor": 357.36, "descricao": "Registro sintético de medico #2 (fábrica)", "origem": "synthetic", "projeto_id": "prj-34b53640e7"}, {"id": 3, "codigo": "MED-7437", "nome": "Carla Medico", "status": "pendente", "valor": 34.37, "descricao": "Registro sintético de medico #3 (fábrica)", "origem": "synthetic", "projeto_id": "prj-34b53640e7"}, {"id": 4, "codigo": "MED-2520", "nome": "Diego Medico", "status": "ativo", "valor": 215.2, "descricao": "Registro sintético de medico #4 (fábrica)", "origem": "synthetic", "projeto_id": "prj-34b53640e7"}, {"id": 5, "codigo": "MED-1573", "nome": "Elena Medico", "status": "pendente", "valor": 235.73, "descricao": "Registro sintético de medico #5 (fábrica)", "origem": "synthetic", "projeto_id": "prj-34b53640e7"}, {"id": 6, "codigo": "MED-7676", "nome": "Fábio Medico", "status": "ativo", "valor": 486.76, "descricao": "Registro sintético de medico #6 (fábrica)", "origem": "synthetic", "projeto_id": "prj-34b53640e7"}, {"id": 7, "codigo": "MED-4225", "nome": "Gisele Medico", "status": "pendente", "valor": 422.25, "descricao": "Registro sintético de medico #7 (fábrica)", "origem": "synthetic", "projeto_id": "prj-34b53640e7"}, {"id": 8, "codigo": "MED-2809", "nome": "Hugo Medico", "status": "pendente", "valor": 78.09, "descricao": "Registro sintético de medico #8 (fábrica)", "origem": "synthetic", "projeto_id": "prj-34b53640e7"}], "horario": [{"id": 1, "codigo": "HOR-1330", "nome": "Ana Horario", "status": "concluido", "valor": 333.3, "descricao": "Registro sintético de horario #1 (fábrica)", "origem": "synthetic", "projeto_id": "prj-34b53640e7"}, {"id": 2, "codigo": "HOR-3608", "nome": "Bruno Horario", "status": "ativo", "valor": 476.08, "descricao": "Registro sintético de horario #2 (fábrica)", "origem": "synthetic", "projeto_id": "prj-34b53640e7"}, {"id": 3, "codigo": "HOR-7693", "nome": "Carla Horario", "status": "pendente", "valor": 276.93, "descricao": "Registro sintético de horario #3 (fábrica)", "origem": "synthetic", "projeto_id": "prj-34b53640e7"}, {"id": 4, "codigo": "HOR-8336", "nome": "Diego Horario", "status": "ativo", "valor": 483.36, "descricao": "Registro sintético de horario #4 (fábrica)", "origem": "synthetic", "projeto_id": "prj-34b53640e7"}, {"id": 5, "codigo": "HOR-3181", "nome": "Elena Horario", "status": "pendente", "valor": 271.81, "descricao": "Registro sintético de horario #5 (fábrica)", "origem": "synthetic", "projeto_id": "prj-34b53640e7"}, {"id": 6, "codigo": "HOR-1592", "nome": "Fábio Horario", "status": "ativo", "valor": 15.92, "descricao": "Registro sintético de horario #6 (fábrica)", "origem": "synthetic", "projeto_id": "prj-34b53640e7"}, {"id": 7, "codigo": "HOR-4604", "nome": "Gisele Horario", "status": "ativo", "valor": 496.04, "descricao": "Registro sintético de horario #7 (fábrica)", "origem": "synthetic", "projeto_id": "prj-34b53640e7"}, {"id": 8, "codigo": "HOR-1349", "nome": "Hugo Horario", "status": "pendente", "valor": 43.49, "descricao": "Registro sintético de horario #8 (fábrica)", "origem": "synthetic", "projeto_id": "prj-34b53640e7"}], "especialidade": [{"id": 1, "codigo": "ESP-4245", "nome": "Ana Especialidade", "status": "pendente", "valor": 252.45, "descricao": "Registro sintético de especialidade #1 (fábrica)", "origem": "synthetic", "projeto_id": "prj-34b53640e7"}, {"id": 2, "codigo": "ESP-2829", "nome": "Bruno Especialidade", "status": "pendente", "valor": 338.29, "descricao": "Registro sintético de especialidade #2 (fábrica)", "origem": "synthetic", "projeto_id": "prj-34b53640e7"}, {"id": 3, "codigo": "ESP-2548", "nome": "Carla Especialidade", "status": "ativo", "valor": 455.48, "descricao": "Registro sintético de especialidade #3 (fábrica)", "origem": "synthetic", "projeto_id": "prj-34b53640e7"}, {"id": 4, "codigo": "ESP-2466", "nome": "Diego Especialidade", "status": "concluido", "valor": 364.66, "descricao": "Registro sintético de especialidade #4 (fábrica)", "origem": "synthetic", "projeto_id": "prj-34b53640e7"}, {"id": 5, "codigo": "ESP-4825", "nome": "Elena Especialidade", "status": "pendente", "valor": 328.25, "descricao": "Registro sintético de especialidade #5 (fábrica)", "origem": "synthetic", "projeto_id": "prj-34b53640e7"}, {"id": 6, "codigo": "ESP-8533", "nome": "Fábio Especialidade", "status": "pendente", "valor": 355.33, "descricao": "Registro sintético de especialidade #6 (fábrica)", "origem": "synthetic", "projeto_id": "prj-34b53640e7"}, {"id": 7, "codigo": "ESP-6771", "nome": "Gisele Especialidade", "status": "cancelado", "valor": 377.71, "descricao": "Registro sintético de especialidade #7 (fábrica)", "origem": "synthetic", "projeto_id": "prj-34b53640e7"}, {"id": 8, "codigo": "ESP-2971", "nome": "Hugo Especialidade", "status": "cancelado", "valor": 489.71, "descricao": "Registro sintético de especialidade #8 (fábrica)", "origem": "synthetic", "projeto_id": "prj-34b53640e7"}]}''')
_VALIDATION = json.loads(r'''{"consulta": {"required": ["nome", "valor"], "positive": ["valor"]}, "paciente": {"required": ["nome", "valor", "email"], "positive": ["valor"]}, "medico": {"required": ["nome", "valor"], "positive": ["valor"]}, "horario": {"required": ["nome", "valor"], "positive": ["valor"]}, "especialidade": {"required": ["nome", "valor"], "positive": ["valor"]}}''')
ENTITY_SLUGS = json.loads(r'''[["consulta", "consulta"], ["paciente", "paciente"], ["medico", "medico"], ["horario", "horario"], ["especialidade", "especialidade"]]''')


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
