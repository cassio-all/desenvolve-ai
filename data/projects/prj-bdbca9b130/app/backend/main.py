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

_SEED_EMBEDDED = json.loads(r'''{"consulta": [{"id": 1, "codigo": "CON-8826", "nome": "Ana Consulta", "status": "concluido", "valor": 198.26, "descricao": "Registro sintético de consulta #1 (fábrica)", "origem": "synthetic", "projeto_id": "prj-bdbca9b130"}, {"id": 2, "codigo": "CON-2569", "nome": "Bruno Consulta", "status": "pendente", "valor": 35.69, "descricao": "Registro sintético de consulta #2 (fábrica)", "origem": "synthetic", "projeto_id": "prj-bdbca9b130"}, {"id": 3, "codigo": "CON-3670", "nome": "Carla Consulta", "status": "concluido", "valor": 56.7, "descricao": "Registro sintético de consulta #3 (fábrica)", "origem": "synthetic", "projeto_id": "prj-bdbca9b130"}, {"id": 4, "codigo": "CON-2351", "nome": "Diego Consulta", "status": "cancelado", "valor": 83.51, "descricao": "Registro sintético de consulta #4 (fábrica)", "origem": "synthetic", "projeto_id": "prj-bdbca9b130"}, {"id": 5, "codigo": "CON-6831", "nome": "Elena Consulta", "status": "cancelado", "valor": 218.31, "descricao": "Registro sintético de consulta #5 (fábrica)", "origem": "synthetic", "projeto_id": "prj-bdbca9b130"}, {"id": 6, "codigo": "CON-6547", "nome": "Fábio Consulta", "status": "cancelado", "valor": 15.47, "descricao": "Registro sintético de consulta #6 (fábrica)", "origem": "synthetic", "projeto_id": "prj-bdbca9b130"}, {"id": 7, "codigo": "CON-6432", "nome": "Gisele Consulta", "status": "ativo", "valor": 394.32, "descricao": "Registro sintético de consulta #7 (fábrica)", "origem": "synthetic", "projeto_id": "prj-bdbca9b130"}, {"id": 8, "codigo": "CON-2686", "nome": "Hugo Consulta", "status": "concluido", "valor": 386.86, "descricao": "Registro sintético de consulta #8 (fábrica)", "origem": "synthetic", "projeto_id": "prj-bdbca9b130"}], "paciente": [{"id": 1, "codigo": "PAC-4148", "nome": "Ana Paciente", "status": "ativo", "valor": 451.48, "descricao": "Registro sintético de paciente #1 (fábrica)", "origem": "synthetic", "projeto_id": "prj-bdbca9b130", "email": "ana.paciente1@exemplo.local", "papel": "admin"}, {"id": 2, "codigo": "PAC-9666", "nome": "Bruno Paciente", "status": "concluido", "valor": 66.66, "descricao": "Registro sintético de paciente #2 (fábrica)", "origem": "synthetic", "projeto_id": "prj-bdbca9b130", "email": "bruno.paciente2@exemplo.local", "papel": "gestor"}, {"id": 3, "codigo": "PAC-9315", "nome": "Carla Paciente", "status": "cancelado", "valor": 103.15, "descricao": "Registro sintético de paciente #3 (fábrica)", "origem": "synthetic", "projeto_id": "prj-bdbca9b130", "email": "carla.paciente3@exemplo.local", "papel": "usuario"}, {"id": 4, "codigo": "PAC-1076", "nome": "Diego Paciente", "status": "ativo", "valor": 30.76, "descricao": "Registro sintético de paciente #4 (fábrica)", "origem": "synthetic", "projeto_id": "prj-bdbca9b130", "email": "diego.paciente4@exemplo.local", "papel": "admin"}, {"id": 5, "codigo": "PAC-9699", "nome": "Elena Paciente", "status": "cancelado", "valor": 466.99, "descricao": "Registro sintético de paciente #5 (fábrica)", "origem": "synthetic", "projeto_id": "prj-bdbca9b130", "email": "elena.paciente5@exemplo.local", "papel": "usuario"}, {"id": 6, "codigo": "PAC-8293", "nome": "Fábio Paciente", "status": "pendente", "valor": 412.93, "descricao": "Registro sintético de paciente #6 (fábrica)", "origem": "synthetic", "projeto_id": "prj-bdbca9b130", "email": "fábio.paciente6@exemplo.local", "papel": "operador"}, {"id": 7, "codigo": "PAC-5230", "nome": "Gisele Paciente", "status": "concluido", "valor": 12.3, "descricao": "Registro sintético de paciente #7 (fábrica)", "origem": "synthetic", "projeto_id": "prj-bdbca9b130", "email": "gisele.paciente7@exemplo.local", "papel": "gestor"}, {"id": 8, "codigo": "PAC-1364", "nome": "Hugo Paciente", "status": "ativo", "valor": 413.64, "descricao": "Registro sintético de paciente #8 (fábrica)", "origem": "synthetic", "projeto_id": "prj-bdbca9b130", "email": "hugo.paciente8@exemplo.local", "papel": "admin"}], "medico": [{"id": 1, "codigo": "MED-2081", "nome": "Ana Medico", "status": "pendente", "valor": 140.81, "descricao": "Registro sintético de medico #1 (fábrica)", "origem": "synthetic", "projeto_id": "prj-bdbca9b130"}, {"id": 2, "codigo": "MED-5780", "nome": "Bruno Medico", "status": "ativo", "valor": 157.8, "descricao": "Registro sintético de medico #2 (fábrica)", "origem": "synthetic", "projeto_id": "prj-bdbca9b130"}, {"id": 3, "codigo": "MED-4020", "nome": "Carla Medico", "status": "ativo", "valor": 90.2, "descricao": "Registro sintético de medico #3 (fábrica)", "origem": "synthetic", "projeto_id": "prj-bdbca9b130"}, {"id": 4, "codigo": "MED-2435", "nome": "Diego Medico", "status": "cancelado", "valor": 74.35, "descricao": "Registro sintético de medico #4 (fábrica)", "origem": "synthetic", "projeto_id": "prj-bdbca9b130"}, {"id": 5, "codigo": "MED-5341", "nome": "Elena Medico", "status": "pendente", "valor": 173.41, "descricao": "Registro sintético de medico #5 (fábrica)", "origem": "synthetic", "projeto_id": "prj-bdbca9b130"}, {"id": 6, "codigo": "MED-2822", "nome": "Fábio Medico", "status": "concluido", "valor": 68.22, "descricao": "Registro sintético de medico #6 (fábrica)", "origem": "synthetic", "projeto_id": "prj-bdbca9b130"}, {"id": 7, "codigo": "MED-2587", "nome": "Gisele Medico", "status": "cancelado", "valor": 415.87, "descricao": "Registro sintético de medico #7 (fábrica)", "origem": "synthetic", "projeto_id": "prj-bdbca9b130"}, {"id": 8, "codigo": "MED-4489", "nome": "Hugo Medico", "status": "pendente", "valor": 44.89, "descricao": "Registro sintético de medico #8 (fábrica)", "origem": "synthetic", "projeto_id": "prj-bdbca9b130"}], "horario": [{"id": 1, "codigo": "HOR-1416", "nome": "Ana Horario", "status": "ativo", "valor": 84.16, "descricao": "Registro sintético de horario #1 (fábrica)", "origem": "synthetic", "projeto_id": "prj-bdbca9b130"}, {"id": 2, "codigo": "HOR-3032", "nome": "Bruno Horario", "status": "ativo", "valor": 440.32, "descricao": "Registro sintético de horario #2 (fábrica)", "origem": "synthetic", "projeto_id": "prj-bdbca9b130"}, {"id": 3, "codigo": "HOR-5307", "nome": "Carla Horario", "status": "cancelado", "valor": 403.07, "descricao": "Registro sintético de horario #3 (fábrica)", "origem": "synthetic", "projeto_id": "prj-bdbca9b130"}, {"id": 4, "codigo": "HOR-5368", "nome": "Diego Horario", "status": "ativo", "valor": 43.68, "descricao": "Registro sintético de horario #4 (fábrica)", "origem": "synthetic", "projeto_id": "prj-bdbca9b130"}, {"id": 5, "codigo": "HOR-3620", "nome": "Elena Horario", "status": "ativo", "valor": 156.2, "descricao": "Registro sintético de horario #5 (fábrica)", "origem": "synthetic", "projeto_id": "prj-bdbca9b130"}, {"id": 6, "codigo": "HOR-4709", "nome": "Fábio Horario", "status": "pendente", "valor": 227.09, "descricao": "Registro sintético de horario #6 (fábrica)", "origem": "synthetic", "projeto_id": "prj-bdbca9b130"}, {"id": 7, "codigo": "HOR-5631", "nome": "Gisele Horario", "status": "cancelado", "valor": 266.31, "descricao": "Registro sintético de horario #7 (fábrica)", "origem": "synthetic", "projeto_id": "prj-bdbca9b130"}, {"id": 8, "codigo": "HOR-5624", "nome": "Hugo Horario", "status": "ativo", "valor": 466.24, "descricao": "Registro sintético de horario #8 (fábrica)", "origem": "synthetic", "projeto_id": "prj-bdbca9b130"}], "especialidade": [{"id": 1, "codigo": "ESP-8069", "nome": "Ana Especialidade", "status": "pendente", "valor": 500.69, "descricao": "Registro sintético de especialidade #1 (fábrica)", "origem": "synthetic", "projeto_id": "prj-bdbca9b130"}, {"id": 2, "codigo": "ESP-4563", "nome": "Bruno Especialidade", "status": "cancelado", "valor": 45.63, "descricao": "Registro sintético de especialidade #2 (fábrica)", "origem": "synthetic", "projeto_id": "prj-bdbca9b130"}, {"id": 3, "codigo": "ESP-2106", "nome": "Carla Especialidade", "status": "concluido", "valor": 361.06, "descricao": "Registro sintético de especialidade #3 (fábrica)", "origem": "synthetic", "projeto_id": "prj-bdbca9b130"}, {"id": 4, "codigo": "ESP-1619", "nome": "Diego Especialidade", "status": "cancelado", "valor": 206.19, "descricao": "Registro sintético de especialidade #4 (fábrica)", "origem": "synthetic", "projeto_id": "prj-bdbca9b130"}, {"id": 5, "codigo": "ESP-8926", "nome": "Elena Especialidade", "status": "concluido", "valor": 89.26, "descricao": "Registro sintético de especialidade #5 (fábrica)", "origem": "synthetic", "projeto_id": "prj-bdbca9b130"}, {"id": 6, "codigo": "ESP-3170", "nome": "Fábio Especialidade", "status": "concluido", "valor": 161.7, "descricao": "Registro sintético de especialidade #6 (fábrica)", "origem": "synthetic", "projeto_id": "prj-bdbca9b130"}, {"id": 7, "codigo": "ESP-4243", "nome": "Gisele Especialidade", "status": "cancelado", "valor": 242.43, "descricao": "Registro sintético de especialidade #7 (fábrica)", "origem": "synthetic", "projeto_id": "prj-bdbca9b130"}, {"id": 8, "codigo": "ESP-5294", "nome": "Hugo Especialidade", "status": "concluido", "valor": 302.94, "descricao": "Registro sintético de especialidade #8 (fábrica)", "origem": "synthetic", "projeto_id": "prj-bdbca9b130"}]}''')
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
