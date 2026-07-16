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

_SEED_EMBEDDED = json.loads(r'''{"consulta": [{"id": 1, "codigo": "CON-4039", "nome": "Ana Consulta", "status": "cancelado", "valor": 160.39, "descricao": "Registro sintético de consulta #1 (fábrica)", "origem": "synthetic", "projeto_id": "prj-0a4e0518bc"}, {"id": 2, "codigo": "CON-6600", "nome": "Bruno Consulta", "status": "ativo", "valor": 306.0, "descricao": "Registro sintético de consulta #2 (fábrica)", "origem": "synthetic", "projeto_id": "prj-0a4e0518bc"}, {"id": 3, "codigo": "CON-7609", "nome": "Carla Consulta", "status": "pendente", "valor": 246.09, "descricao": "Registro sintético de consulta #3 (fábrica)", "origem": "synthetic", "projeto_id": "prj-0a4e0518bc"}, {"id": 4, "codigo": "CON-7030", "nome": "Diego Consulta", "status": "concluido", "valor": 50.3, "descricao": "Registro sintético de consulta #4 (fábrica)", "origem": "synthetic", "projeto_id": "prj-0a4e0518bc"}, {"id": 5, "codigo": "CON-2725", "nome": "Elena Consulta", "status": "pendente", "valor": 307.25, "descricao": "Registro sintético de consulta #5 (fábrica)", "origem": "synthetic", "projeto_id": "prj-0a4e0518bc"}, {"id": 6, "codigo": "CON-4165", "nome": "Fábio Consulta", "status": "pendente", "valor": 391.65, "descricao": "Registro sintético de consulta #6 (fábrica)", "origem": "synthetic", "projeto_id": "prj-0a4e0518bc"}, {"id": 7, "codigo": "CON-5325", "nome": "Gisele Consulta", "status": "pendente", "valor": 63.25, "descricao": "Registro sintético de consulta #7 (fábrica)", "origem": "synthetic", "projeto_id": "prj-0a4e0518bc"}, {"id": 8, "codigo": "CON-6256", "nome": "Hugo Consulta", "status": "ativo", "valor": 272.56, "descricao": "Registro sintético de consulta #8 (fábrica)", "origem": "synthetic", "projeto_id": "prj-0a4e0518bc"}], "paciente": [{"id": 1, "codigo": "PAC-5188", "nome": "Ana Paciente", "status": "ativo", "valor": 181.88, "descricao": "Registro sintético de paciente #1 (fábrica)", "origem": "synthetic", "projeto_id": "prj-0a4e0518bc", "email": "ana.paciente1@exemplo.local", "papel": "admin"}, {"id": 2, "codigo": "PAC-7629", "nome": "Bruno Paciente", "status": "pendente", "valor": 166.29, "descricao": "Registro sintético de paciente #2 (fábrica)", "origem": "synthetic", "projeto_id": "prj-0a4e0518bc", "email": "bruno.paciente2@exemplo.local", "papel": "operador"}, {"id": 3, "codigo": "PAC-9775", "nome": "Carla Paciente", "status": "cancelado", "valor": 457.75, "descricao": "Registro sintético de paciente #3 (fábrica)", "origem": "synthetic", "projeto_id": "prj-0a4e0518bc", "email": "carla.paciente3@exemplo.local", "papel": "usuario"}, {"id": 4, "codigo": "PAC-4915", "nome": "Diego Paciente", "status": "cancelado", "valor": 429.15, "descricao": "Registro sintético de paciente #4 (fábrica)", "origem": "synthetic", "projeto_id": "prj-0a4e0518bc", "email": "diego.paciente4@exemplo.local", "papel": "usuario"}, {"id": 5, "codigo": "PAC-5489", "nome": "Elena Paciente", "status": "pendente", "valor": 334.89, "descricao": "Registro sintético de paciente #5 (fábrica)", "origem": "synthetic", "projeto_id": "prj-0a4e0518bc", "email": "elena.paciente5@exemplo.local", "papel": "operador"}, {"id": 6, "codigo": "PAC-6360", "nome": "Fábio Paciente", "status": "ativo", "valor": 33.6, "descricao": "Registro sintético de paciente #6 (fábrica)", "origem": "synthetic", "projeto_id": "prj-0a4e0518bc", "email": "fábio.paciente6@exemplo.local", "papel": "admin"}, {"id": 7, "codigo": "PAC-4802", "nome": "Gisele Paciente", "status": "concluido", "valor": 498.02, "descricao": "Registro sintético de paciente #7 (fábrica)", "origem": "synthetic", "projeto_id": "prj-0a4e0518bc", "email": "gisele.paciente7@exemplo.local", "papel": "gestor"}, {"id": 8, "codigo": "PAC-1529", "nome": "Hugo Paciente", "status": "pendente", "valor": 205.29, "descricao": "Registro sintético de paciente #8 (fábrica)", "origem": "synthetic", "projeto_id": "prj-0a4e0518bc", "email": "hugo.paciente8@exemplo.local", "papel": "operador"}], "medico": [{"id": 1, "codigo": "MED-3737", "nome": "Ana Medico", "status": "pendente", "valor": 27.37, "descricao": "Registro sintético de medico #1 (fábrica)", "origem": "synthetic", "projeto_id": "prj-0a4e0518bc"}, {"id": 2, "codigo": "MED-6881", "nome": "Bruno Medico", "status": "pendente", "valor": 448.81, "descricao": "Registro sintético de medico #2 (fábrica)", "origem": "synthetic", "projeto_id": "prj-0a4e0518bc"}, {"id": 3, "codigo": "MED-9941", "nome": "Carla Medico", "status": "pendente", "valor": 169.41, "descricao": "Registro sintético de medico #3 (fábrica)", "origem": "synthetic", "projeto_id": "prj-0a4e0518bc"}, {"id": 4, "codigo": "MED-6737", "nome": "Diego Medico", "status": "pendente", "valor": 167.37, "descricao": "Registro sintético de medico #4 (fábrica)", "origem": "synthetic", "projeto_id": "prj-0a4e0518bc"}, {"id": 5, "codigo": "MED-8135", "nome": "Elena Medico", "status": "cancelado", "valor": 491.35, "descricao": "Registro sintético de medico #5 (fábrica)", "origem": "synthetic", "projeto_id": "prj-0a4e0518bc"}, {"id": 6, "codigo": "MED-3312", "nome": "Fábio Medico", "status": "ativo", "valor": 463.12, "descricao": "Registro sintético de medico #6 (fábrica)", "origem": "synthetic", "projeto_id": "prj-0a4e0518bc"}, {"id": 7, "codigo": "MED-4537", "nome": "Gisele Medico", "status": "pendente", "valor": 125.37, "descricao": "Registro sintético de medico #7 (fábrica)", "origem": "synthetic", "projeto_id": "prj-0a4e0518bc"}, {"id": 8, "codigo": "MED-4453", "nome": "Hugo Medico", "status": "pendente", "valor": 334.53, "descricao": "Registro sintético de medico #8 (fábrica)", "origem": "synthetic", "projeto_id": "prj-0a4e0518bc"}], "horario": [{"id": 1, "codigo": "HOR-2082", "nome": "Ana Horario", "status": "concluido", "valor": 190.82, "descricao": "Registro sintético de horario #1 (fábrica)", "origem": "synthetic", "projeto_id": "prj-0a4e0518bc"}, {"id": 2, "codigo": "HOR-8593", "nome": "Bruno Horario", "status": "pendente", "valor": 225.93, "descricao": "Registro sintético de horario #2 (fábrica)", "origem": "synthetic", "projeto_id": "prj-0a4e0518bc"}, {"id": 3, "codigo": "HOR-9986", "nome": "Carla Horario", "status": "concluido", "valor": 209.86, "descricao": "Registro sintético de horario #3 (fábrica)", "origem": "synthetic", "projeto_id": "prj-0a4e0518bc"}, {"id": 4, "codigo": "HOR-1548", "nome": "Diego Horario", "status": "ativo", "valor": 415.48, "descricao": "Registro sintético de horario #4 (fábrica)", "origem": "synthetic", "projeto_id": "prj-0a4e0518bc"}, {"id": 5, "codigo": "HOR-7228", "nome": "Elena Horario", "status": "ativo", "valor": 192.28, "descricao": "Registro sintético de horario #5 (fábrica)", "origem": "synthetic", "projeto_id": "prj-0a4e0518bc"}, {"id": 6, "codigo": "HOR-2714", "nome": "Fábio Horario", "status": "concluido", "valor": 187.14, "descricao": "Registro sintético de horario #6 (fábrica)", "origem": "synthetic", "projeto_id": "prj-0a4e0518bc"}, {"id": 7, "codigo": "HOR-4767", "nome": "Gisele Horario", "status": "cancelado", "valor": 197.67, "descricao": "Registro sintético de horario #7 (fábrica)", "origem": "synthetic", "projeto_id": "prj-0a4e0518bc"}, {"id": 8, "codigo": "HOR-3089", "nome": "Hugo Horario", "status": "pendente", "valor": 340.89, "descricao": "Registro sintético de horario #8 (fábrica)", "origem": "synthetic", "projeto_id": "prj-0a4e0518bc"}], "especialidade": [{"id": 1, "codigo": "ESP-9666", "nome": "Ana Especialidade", "status": "concluido", "valor": 496.66, "descricao": "Registro sintético de especialidade #1 (fábrica)", "origem": "synthetic", "projeto_id": "prj-0a4e0518bc"}, {"id": 2, "codigo": "ESP-7369", "nome": "Bruno Especialidade", "status": "pendente", "valor": 113.69, "descricao": "Registro sintético de especialidade #2 (fábrica)", "origem": "synthetic", "projeto_id": "prj-0a4e0518bc"}, {"id": 3, "codigo": "ESP-9508", "nome": "Carla Especialidade", "status": "ativo", "valor": 25.08, "descricao": "Registro sintético de especialidade #3 (fábrica)", "origem": "synthetic", "projeto_id": "prj-0a4e0518bc"}, {"id": 4, "codigo": "ESP-8813", "nome": "Diego Especialidade", "status": "pendente", "valor": 78.13, "descricao": "Registro sintético de especialidade #4 (fábrica)", "origem": "synthetic", "projeto_id": "prj-0a4e0518bc"}, {"id": 5, "codigo": "ESP-4426", "nome": "Elena Especialidade", "status": "concluido", "valor": 194.26, "descricao": "Registro sintético de especialidade #5 (fábrica)", "origem": "synthetic", "projeto_id": "prj-0a4e0518bc"}, {"id": 6, "codigo": "ESP-5096", "nome": "Fábio Especialidade", "status": "ativo", "valor": 100.96, "descricao": "Registro sintético de especialidade #6 (fábrica)", "origem": "synthetic", "projeto_id": "prj-0a4e0518bc"}, {"id": 7, "codigo": "ESP-4548", "nome": "Gisele Especialidade", "status": "ativo", "valor": 465.48, "descricao": "Registro sintético de especialidade #7 (fábrica)", "origem": "synthetic", "projeto_id": "prj-0a4e0518bc"}, {"id": 8, "codigo": "ESP-8531", "nome": "Hugo Especialidade", "status": "cancelado", "valor": 305.31, "descricao": "Registro sintético de especialidade #8 (fábrica)", "origem": "synthetic", "projeto_id": "prj-0a4e0518bc"}]}''')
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
