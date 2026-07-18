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

_SEED_EMBEDDED = json.loads(r'''{"consulta": [{"id": 1, "codigo": "CON-7604", "nome": "Ana Consulta", "status": "ativo", "valor": 146.04, "descricao": "Registro sintético de consulta #1 (fábrica)", "origem": "synthetic", "projeto_id": "prj-ef8e26c68e"}, {"id": 2, "codigo": "CON-6813", "nome": "Bruno Consulta", "status": "pendente", "valor": 458.13, "descricao": "Registro sintético de consulta #2 (fábrica)", "origem": "synthetic", "projeto_id": "prj-ef8e26c68e"}, {"id": 3, "codigo": "CON-5704", "nome": "Carla Consulta", "status": "ativo", "valor": 167.04, "descricao": "Registro sintético de consulta #3 (fábrica)", "origem": "synthetic", "projeto_id": "prj-ef8e26c68e"}, {"id": 4, "codigo": "CON-2564", "nome": "Diego Consulta", "status": "ativo", "valor": 445.64, "descricao": "Registro sintético de consulta #4 (fábrica)", "origem": "synthetic", "projeto_id": "prj-ef8e26c68e"}, {"id": 5, "codigo": "CON-9059", "nome": "Elena Consulta", "status": "cancelado", "valor": 500.59, "descricao": "Registro sintético de consulta #5 (fábrica)", "origem": "synthetic", "projeto_id": "prj-ef8e26c68e"}, {"id": 6, "codigo": "CON-3432", "nome": "Fábio Consulta", "status": "ativo", "valor": 484.32, "descricao": "Registro sintético de consulta #6 (fábrica)", "origem": "synthetic", "projeto_id": "prj-ef8e26c68e"}, {"id": 7, "codigo": "CON-5348", "nome": "Gisele Consulta", "status": "ativo", "valor": 123.48, "descricao": "Registro sintético de consulta #7 (fábrica)", "origem": "synthetic", "projeto_id": "prj-ef8e26c68e"}, {"id": 8, "codigo": "CON-4350", "nome": "Hugo Consulta", "status": "concluido", "valor": 423.5, "descricao": "Registro sintético de consulta #8 (fábrica)", "origem": "synthetic", "projeto_id": "prj-ef8e26c68e"}], "paciente": [{"id": 1, "codigo": "PAC-8230", "nome": "Ana Paciente", "status": "concluido", "valor": 42.3, "descricao": "Registro sintético de paciente #1 (fábrica)", "origem": "synthetic", "projeto_id": "prj-ef8e26c68e", "email": "ana.paciente1@exemplo.local", "papel": "gestor"}, {"id": 2, "codigo": "PAC-9863", "nome": "Bruno Paciente", "status": "cancelado", "valor": 78.63, "descricao": "Registro sintético de paciente #2 (fábrica)", "origem": "synthetic", "projeto_id": "prj-ef8e26c68e", "email": "bruno.paciente2@exemplo.local", "papel": "usuario"}, {"id": 3, "codigo": "PAC-1287", "nome": "Carla Paciente", "status": "cancelado", "valor": 332.87, "descricao": "Registro sintético de paciente #3 (fábrica)", "origem": "synthetic", "projeto_id": "prj-ef8e26c68e", "email": "carla.paciente3@exemplo.local", "papel": "usuario"}, {"id": 4, "codigo": "PAC-5041", "nome": "Diego Paciente", "status": "pendente", "valor": 460.41, "descricao": "Registro sintético de paciente #4 (fábrica)", "origem": "synthetic", "projeto_id": "prj-ef8e26c68e", "email": "diego.paciente4@exemplo.local", "papel": "operador"}, {"id": 5, "codigo": "PAC-4360", "nome": "Elena Paciente", "status": "ativo", "valor": 193.6, "descricao": "Registro sintético de paciente #5 (fábrica)", "origem": "synthetic", "projeto_id": "prj-ef8e26c68e", "email": "elena.paciente5@exemplo.local", "papel": "admin"}, {"id": 6, "codigo": "PAC-8605", "nome": "Fábio Paciente", "status": "pendente", "valor": 36.05, "descricao": "Registro sintético de paciente #6 (fábrica)", "origem": "synthetic", "projeto_id": "prj-ef8e26c68e", "email": "fábio.paciente6@exemplo.local", "papel": "operador"}, {"id": 7, "codigo": "PAC-1400", "nome": "Gisele Paciente", "status": "ativo", "valor": 384.0, "descricao": "Registro sintético de paciente #7 (fábrica)", "origem": "synthetic", "projeto_id": "prj-ef8e26c68e", "email": "gisele.paciente7@exemplo.local", "papel": "admin"}, {"id": 8, "codigo": "PAC-4652", "nome": "Hugo Paciente", "status": "ativo", "valor": 496.52, "descricao": "Registro sintético de paciente #8 (fábrica)", "origem": "synthetic", "projeto_id": "prj-ef8e26c68e", "email": "hugo.paciente8@exemplo.local", "papel": "admin"}], "medico": [{"id": 1, "codigo": "MED-7642", "nome": "Ana Medico", "status": "concluido", "valor": 66.42, "descricao": "Registro sintético de medico #1 (fábrica)", "origem": "synthetic", "projeto_id": "prj-ef8e26c68e"}, {"id": 2, "codigo": "MED-1093", "nome": "Bruno Medico", "status": "pendente", "valor": 370.93, "descricao": "Registro sintético de medico #2 (fábrica)", "origem": "synthetic", "projeto_id": "prj-ef8e26c68e"}, {"id": 3, "codigo": "MED-1131", "nome": "Carla Medico", "status": "cancelado", "valor": 201.31, "descricao": "Registro sintético de medico #3 (fábrica)", "origem": "synthetic", "projeto_id": "prj-ef8e26c68e"}, {"id": 4, "codigo": "MED-7156", "nome": "Diego Medico", "status": "ativo", "valor": 211.56, "descricao": "Registro sintético de medico #4 (fábrica)", "origem": "synthetic", "projeto_id": "prj-ef8e26c68e"}, {"id": 5, "codigo": "MED-3173", "nome": "Elena Medico", "status": "pendente", "valor": 201.73, "descricao": "Registro sintético de medico #5 (fábrica)", "origem": "synthetic", "projeto_id": "prj-ef8e26c68e"}, {"id": 6, "codigo": "MED-3034", "nome": "Fábio Medico", "status": "concluido", "valor": 110.34, "descricao": "Registro sintético de medico #6 (fábrica)", "origem": "synthetic", "projeto_id": "prj-ef8e26c68e"}, {"id": 7, "codigo": "MED-9793", "nome": "Gisele Medico", "status": "pendente", "valor": 507.93, "descricao": "Registro sintético de medico #7 (fábrica)", "origem": "synthetic", "projeto_id": "prj-ef8e26c68e"}, {"id": 8, "codigo": "MED-4263", "nome": "Hugo Medico", "status": "cancelado", "valor": 132.63, "descricao": "Registro sintético de medico #8 (fábrica)", "origem": "synthetic", "projeto_id": "prj-ef8e26c68e"}], "horario": [{"id": 1, "codigo": "HOR-1755", "nome": "Ana Horario", "status": "cancelado", "valor": 37.55, "descricao": "Registro sintético de horario #1 (fábrica)", "origem": "synthetic", "projeto_id": "prj-ef8e26c68e"}, {"id": 2, "codigo": "HOR-2343", "nome": "Bruno Horario", "status": "cancelado", "valor": 283.43, "descricao": "Registro sintético de horario #2 (fábrica)", "origem": "synthetic", "projeto_id": "prj-ef8e26c68e"}, {"id": 3, "codigo": "HOR-6781", "nome": "Carla Horario", "status": "pendente", "valor": 297.81, "descricao": "Registro sintético de horario #3 (fábrica)", "origem": "synthetic", "projeto_id": "prj-ef8e26c68e"}, {"id": 4, "codigo": "HOR-7066", "nome": "Diego Horario", "status": "concluido", "valor": 360.66, "descricao": "Registro sintético de horario #4 (fábrica)", "origem": "synthetic", "projeto_id": "prj-ef8e26c68e"}, {"id": 5, "codigo": "HOR-6992", "nome": "Elena Horario", "status": "ativo", "valor": 509.92, "descricao": "Registro sintético de horario #5 (fábrica)", "origem": "synthetic", "projeto_id": "prj-ef8e26c68e"}, {"id": 6, "codigo": "HOR-5916", "nome": "Fábio Horario", "status": "ativo", "valor": 119.16, "descricao": "Registro sintético de horario #6 (fábrica)", "origem": "synthetic", "projeto_id": "prj-ef8e26c68e"}, {"id": 7, "codigo": "HOR-3192", "nome": "Gisele Horario", "status": "ativo", "valor": 221.92, "descricao": "Registro sintético de horario #7 (fábrica)", "origem": "synthetic", "projeto_id": "prj-ef8e26c68e"}, {"id": 8, "codigo": "HOR-4315", "nome": "Hugo Horario", "status": "cancelado", "valor": 393.15, "descricao": "Registro sintético de horario #8 (fábrica)", "origem": "synthetic", "projeto_id": "prj-ef8e26c68e"}], "especialidade": [{"id": 1, "codigo": "ESP-5500", "nome": "Ana Especialidade", "status": "ativo", "valor": 155.0, "descricao": "Registro sintético de especialidade #1 (fábrica)", "origem": "synthetic", "projeto_id": "prj-ef8e26c68e"}, {"id": 2, "codigo": "ESP-9694", "nome": "Bruno Especialidade", "status": "concluido", "valor": 486.94, "descricao": "Registro sintético de especialidade #2 (fábrica)", "origem": "synthetic", "projeto_id": "prj-ef8e26c68e"}, {"id": 3, "codigo": "ESP-1764", "nome": "Carla Especialidade", "status": "ativo", "valor": 267.64, "descricao": "Registro sintético de especialidade #3 (fábrica)", "origem": "synthetic", "projeto_id": "prj-ef8e26c68e"}, {"id": 4, "codigo": "ESP-4007", "nome": "Diego Especialidade", "status": "cancelado", "valor": 340.07, "descricao": "Registro sintético de especialidade #4 (fábrica)", "origem": "synthetic", "projeto_id": "prj-ef8e26c68e"}, {"id": 5, "codigo": "ESP-3808", "nome": "Elena Especialidade", "status": "ativo", "valor": 268.08, "descricao": "Registro sintético de especialidade #5 (fábrica)", "origem": "synthetic", "projeto_id": "prj-ef8e26c68e"}, {"id": 6, "codigo": "ESP-3994", "nome": "Fábio Especialidade", "status": "concluido", "valor": 99.94, "descricao": "Registro sintético de especialidade #6 (fábrica)", "origem": "synthetic", "projeto_id": "prj-ef8e26c68e"}, {"id": 7, "codigo": "ESP-5902", "nome": "Gisele Especialidade", "status": "concluido", "valor": 469.02, "descricao": "Registro sintético de especialidade #7 (fábrica)", "origem": "synthetic", "projeto_id": "prj-ef8e26c68e"}, {"id": 8, "codigo": "ESP-9547", "nome": "Hugo Especialidade", "status": "cancelado", "valor": 375.47, "descricao": "Registro sintético de especialidade #8 (fábrica)", "origem": "synthetic", "projeto_id": "prj-ef8e26c68e"}]}''')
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
