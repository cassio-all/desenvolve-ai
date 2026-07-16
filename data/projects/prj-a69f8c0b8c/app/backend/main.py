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

_SEED_EMBEDDED = json.loads(r'''{"consulta": [{"id": 1, "codigo": "CON-4006", "nome": "Ana Consulta", "status": "concluido", "valor": 350.06, "descricao": "Registro sintético de consulta #1 (fábrica)", "origem": "synthetic", "projeto_id": "prj-a69f8c0b8c"}, {"id": 2, "codigo": "CON-2432", "nome": "Bruno Consulta", "status": "ativo", "valor": 224.32, "descricao": "Registro sintético de consulta #2 (fábrica)", "origem": "synthetic", "projeto_id": "prj-a69f8c0b8c"}, {"id": 3, "codigo": "CON-3901", "nome": "Carla Consulta", "status": "pendente", "valor": 359.01, "descricao": "Registro sintético de consulta #3 (fábrica)", "origem": "synthetic", "projeto_id": "prj-a69f8c0b8c"}, {"id": 4, "codigo": "CON-4092", "nome": "Diego Consulta", "status": "ativo", "valor": 320.92, "descricao": "Registro sintético de consulta #4 (fábrica)", "origem": "synthetic", "projeto_id": "prj-a69f8c0b8c"}, {"id": 5, "codigo": "CON-4779", "nome": "Elena Consulta", "status": "cancelado", "valor": 87.79, "descricao": "Registro sintético de consulta #5 (fábrica)", "origem": "synthetic", "projeto_id": "prj-a69f8c0b8c"}, {"id": 6, "codigo": "CON-3542", "nome": "Fábio Consulta", "status": "concluido", "valor": 115.42, "descricao": "Registro sintético de consulta #6 (fábrica)", "origem": "synthetic", "projeto_id": "prj-a69f8c0b8c"}, {"id": 7, "codigo": "CON-6505", "nome": "Gisele Consulta", "status": "pendente", "valor": 325.05, "descricao": "Registro sintético de consulta #7 (fábrica)", "origem": "synthetic", "projeto_id": "prj-a69f8c0b8c"}, {"id": 8, "codigo": "CON-2314", "nome": "Hugo Consulta", "status": "concluido", "valor": 53.14, "descricao": "Registro sintético de consulta #8 (fábrica)", "origem": "synthetic", "projeto_id": "prj-a69f8c0b8c"}], "paciente": [{"id": 1, "codigo": "PAC-8258", "nome": "Ana Paciente", "status": "concluido", "valor": 132.58, "descricao": "Registro sintético de paciente #1 (fábrica)", "origem": "synthetic", "projeto_id": "prj-a69f8c0b8c", "email": "ana.paciente1@exemplo.local", "papel": "gestor"}, {"id": 2, "codigo": "PAC-8084", "nome": "Bruno Paciente", "status": "ativo", "valor": 80.84, "descricao": "Registro sintético de paciente #2 (fábrica)", "origem": "synthetic", "projeto_id": "prj-a69f8c0b8c", "email": "bruno.paciente2@exemplo.local", "papel": "admin"}, {"id": 3, "codigo": "PAC-3730", "nome": "Carla Paciente", "status": "concluido", "valor": 347.3, "descricao": "Registro sintético de paciente #3 (fábrica)", "origem": "synthetic", "projeto_id": "prj-a69f8c0b8c", "email": "carla.paciente3@exemplo.local", "papel": "gestor"}, {"id": 4, "codigo": "PAC-9952", "nome": "Diego Paciente", "status": "ativo", "valor": 399.52, "descricao": "Registro sintético de paciente #4 (fábrica)", "origem": "synthetic", "projeto_id": "prj-a69f8c0b8c", "email": "diego.paciente4@exemplo.local", "papel": "admin"}, {"id": 5, "codigo": "PAC-4697", "nome": "Elena Paciente", "status": "pendente", "valor": 186.97, "descricao": "Registro sintético de paciente #5 (fábrica)", "origem": "synthetic", "projeto_id": "prj-a69f8c0b8c", "email": "elena.paciente5@exemplo.local", "papel": "operador"}, {"id": 6, "codigo": "PAC-2243", "nome": "Fábio Paciente", "status": "cancelado", "valor": 302.43, "descricao": "Registro sintético de paciente #6 (fábrica)", "origem": "synthetic", "projeto_id": "prj-a69f8c0b8c", "email": "fábio.paciente6@exemplo.local", "papel": "usuario"}, {"id": 7, "codigo": "PAC-9041", "nome": "Gisele Paciente", "status": "pendente", "valor": 210.41, "descricao": "Registro sintético de paciente #7 (fábrica)", "origem": "synthetic", "projeto_id": "prj-a69f8c0b8c", "email": "gisele.paciente7@exemplo.local", "papel": "operador"}, {"id": 8, "codigo": "PAC-1800", "nome": "Hugo Paciente", "status": "ativo", "valor": 168.0, "descricao": "Registro sintético de paciente #8 (fábrica)", "origem": "synthetic", "projeto_id": "prj-a69f8c0b8c", "email": "hugo.paciente8@exemplo.local", "papel": "admin"}], "medico": [{"id": 1, "codigo": "MED-7117", "nome": "Ana Medico", "status": "pendente", "valor": 281.17, "descricao": "Registro sintético de medico #1 (fábrica)", "origem": "synthetic", "projeto_id": "prj-a69f8c0b8c"}, {"id": 2, "codigo": "MED-3476", "nome": "Bruno Medico", "status": "ativo", "valor": 214.76, "descricao": "Registro sintético de medico #2 (fábrica)", "origem": "synthetic", "projeto_id": "prj-a69f8c0b8c"}, {"id": 3, "codigo": "MED-6384", "nome": "Carla Medico", "status": "ativo", "valor": 273.84, "descricao": "Registro sintético de medico #3 (fábrica)", "origem": "synthetic", "projeto_id": "prj-a69f8c0b8c"}, {"id": 4, "codigo": "MED-2373", "nome": "Diego Medico", "status": "pendente", "valor": 43.73, "descricao": "Registro sintético de medico #4 (fábrica)", "origem": "synthetic", "projeto_id": "prj-a69f8c0b8c"}, {"id": 5, "codigo": "MED-2372", "nome": "Elena Medico", "status": "ativo", "valor": 353.72, "descricao": "Registro sintético de medico #5 (fábrica)", "origem": "synthetic", "projeto_id": "prj-a69f8c0b8c"}, {"id": 6, "codigo": "MED-9197", "nome": "Fábio Medico", "status": "pendente", "valor": 311.97, "descricao": "Registro sintético de medico #6 (fábrica)", "origem": "synthetic", "projeto_id": "prj-a69f8c0b8c"}, {"id": 7, "codigo": "MED-3067", "nome": "Gisele Medico", "status": "cancelado", "valor": 20.67, "descricao": "Registro sintético de medico #7 (fábrica)", "origem": "synthetic", "projeto_id": "prj-a69f8c0b8c"}, {"id": 8, "codigo": "MED-9659", "nome": "Hugo Medico", "status": "cancelado", "valor": 146.59, "descricao": "Registro sintético de medico #8 (fábrica)", "origem": "synthetic", "projeto_id": "prj-a69f8c0b8c"}], "horario": [{"id": 1, "codigo": "HOR-7332", "nome": "Ana Horario", "status": "ativo", "valor": 313.32, "descricao": "Registro sintético de horario #1 (fábrica)", "origem": "synthetic", "projeto_id": "prj-a69f8c0b8c"}, {"id": 2, "codigo": "HOR-6529", "nome": "Bruno Horario", "status": "pendente", "valor": 475.29, "descricao": "Registro sintético de horario #2 (fábrica)", "origem": "synthetic", "projeto_id": "prj-a69f8c0b8c"}, {"id": 3, "codigo": "HOR-4627", "nome": "Carla Horario", "status": "cancelado", "valor": 426.27, "descricao": "Registro sintético de horario #3 (fábrica)", "origem": "synthetic", "projeto_id": "prj-a69f8c0b8c"}, {"id": 4, "codigo": "HOR-5415", "nome": "Diego Horario", "status": "cancelado", "valor": 274.15, "descricao": "Registro sintético de horario #4 (fábrica)", "origem": "synthetic", "projeto_id": "prj-a69f8c0b8c"}, {"id": 5, "codigo": "HOR-6081", "nome": "Elena Horario", "status": "pendente", "valor": 370.81, "descricao": "Registro sintético de horario #5 (fábrica)", "origem": "synthetic", "projeto_id": "prj-a69f8c0b8c"}, {"id": 6, "codigo": "HOR-9945", "nome": "Fábio Horario", "status": "pendente", "valor": 409.45, "descricao": "Registro sintético de horario #6 (fábrica)", "origem": "synthetic", "projeto_id": "prj-a69f8c0b8c"}, {"id": 7, "codigo": "HOR-5232", "nome": "Gisele Horario", "status": "ativo", "valor": 412.32, "descricao": "Registro sintético de horario #7 (fábrica)", "origem": "synthetic", "projeto_id": "prj-a69f8c0b8c"}, {"id": 8, "codigo": "HOR-8276", "nome": "Hugo Horario", "status": "ativo", "valor": 472.76, "descricao": "Registro sintético de horario #8 (fábrica)", "origem": "synthetic", "projeto_id": "prj-a69f8c0b8c"}], "especialidade": [{"id": 1, "codigo": "ESP-1261", "nome": "Ana Especialidade", "status": "pendente", "valor": 502.61, "descricao": "Registro sintético de especialidade #1 (fábrica)", "origem": "synthetic", "projeto_id": "prj-a69f8c0b8c"}, {"id": 2, "codigo": "ESP-7941", "nome": "Bruno Especialidade", "status": "pendente", "valor": 469.41, "descricao": "Registro sintético de especialidade #2 (fábrica)", "origem": "synthetic", "projeto_id": "prj-a69f8c0b8c"}, {"id": 3, "codigo": "ESP-6053", "nome": "Carla Especialidade", "status": "pendente", "valor": 110.53, "descricao": "Registro sintético de especialidade #3 (fábrica)", "origem": "synthetic", "projeto_id": "prj-a69f8c0b8c"}, {"id": 4, "codigo": "ESP-2519", "nome": "Diego Especialidade", "status": "cancelado", "valor": 185.19, "descricao": "Registro sintético de especialidade #4 (fábrica)", "origem": "synthetic", "projeto_id": "prj-a69f8c0b8c"}, {"id": 5, "codigo": "ESP-4299", "nome": "Elena Especialidade", "status": "cancelado", "valor": 122.99, "descricao": "Registro sintético de especialidade #5 (fábrica)", "origem": "synthetic", "projeto_id": "prj-a69f8c0b8c"}, {"id": 6, "codigo": "ESP-2780", "nome": "Fábio Especialidade", "status": "ativo", "valor": 217.8, "descricao": "Registro sintético de especialidade #6 (fábrica)", "origem": "synthetic", "projeto_id": "prj-a69f8c0b8c"}, {"id": 7, "codigo": "ESP-5227", "nome": "Gisele Especialidade", "status": "cancelado", "valor": 222.27, "descricao": "Registro sintético de especialidade #7 (fábrica)", "origem": "synthetic", "projeto_id": "prj-a69f8c0b8c"}, {"id": 8, "codigo": "ESP-5221", "nome": "Hugo Especialidade", "status": "pendente", "valor": 72.21, "descricao": "Registro sintético de especialidade #8 (fábrica)", "origem": "synthetic", "projeto_id": "prj-a69f8c0b8c"}]}''')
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
