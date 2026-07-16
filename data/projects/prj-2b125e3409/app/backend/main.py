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

_SEED_EMBEDDED = json.loads(r'''{"consulta": [{"id": 1, "codigo": "CON-3205", "nome": "Ana Consulta", "status": "pendente", "valor": 222.05, "descricao": "Registro sintético de consulta #1 (fábrica)", "origem": "synthetic", "projeto_id": "prj-2b125e3409"}, {"id": 2, "codigo": "CON-3280", "nome": "Bruno Consulta", "status": "ativo", "valor": 72.8, "descricao": "Registro sintético de consulta #2 (fábrica)", "origem": "synthetic", "projeto_id": "prj-2b125e3409"}, {"id": 3, "codigo": "CON-5846", "nome": "Carla Consulta", "status": "concluido", "valor": 208.46, "descricao": "Registro sintético de consulta #3 (fábrica)", "origem": "synthetic", "projeto_id": "prj-2b125e3409"}, {"id": 4, "codigo": "CON-6078", "nome": "Diego Consulta", "status": "concluido", "valor": 60.78, "descricao": "Registro sintético de consulta #4 (fábrica)", "origem": "synthetic", "projeto_id": "prj-2b125e3409"}, {"id": 5, "codigo": "CON-8183", "nome": "Elena Consulta", "status": "cancelado", "valor": 101.83, "descricao": "Registro sintético de consulta #5 (fábrica)", "origem": "synthetic", "projeto_id": "prj-2b125e3409"}, {"id": 6, "codigo": "CON-2170", "nome": "Fábio Consulta", "status": "concluido", "valor": 61.7, "descricao": "Registro sintético de consulta #6 (fábrica)", "origem": "synthetic", "projeto_id": "prj-2b125e3409"}, {"id": 7, "codigo": "CON-3240", "nome": "Gisele Consulta", "status": "ativo", "valor": 362.4, "descricao": "Registro sintético de consulta #7 (fábrica)", "origem": "synthetic", "projeto_id": "prj-2b125e3409"}, {"id": 8, "codigo": "CON-6681", "nome": "Hugo Consulta", "status": "pendente", "valor": 36.81, "descricao": "Registro sintético de consulta #8 (fábrica)", "origem": "synthetic", "projeto_id": "prj-2b125e3409"}], "paciente": [{"id": 1, "codigo": "PAC-9281", "nome": "Ana Paciente", "status": "pendente", "valor": 222.81, "descricao": "Registro sintético de paciente #1 (fábrica)", "origem": "synthetic", "projeto_id": "prj-2b125e3409", "email": "ana.paciente1@exemplo.local", "papel": "operador"}, {"id": 2, "codigo": "PAC-8989", "nome": "Bruno Paciente", "status": "pendente", "valor": 449.89, "descricao": "Registro sintético de paciente #2 (fábrica)", "origem": "synthetic", "projeto_id": "prj-2b125e3409", "email": "bruno.paciente2@exemplo.local", "papel": "operador"}, {"id": 3, "codigo": "PAC-1219", "nome": "Carla Paciente", "status": "cancelado", "valor": 172.19, "descricao": "Registro sintético de paciente #3 (fábrica)", "origem": "synthetic", "projeto_id": "prj-2b125e3409", "email": "carla.paciente3@exemplo.local", "papel": "usuario"}, {"id": 4, "codigo": "PAC-7451", "nome": "Diego Paciente", "status": "cancelado", "valor": 184.51, "descricao": "Registro sintético de paciente #4 (fábrica)", "origem": "synthetic", "projeto_id": "prj-2b125e3409", "email": "diego.paciente4@exemplo.local", "papel": "usuario"}, {"id": 5, "codigo": "PAC-2628", "nome": "Elena Paciente", "status": "ativo", "valor": 106.28, "descricao": "Registro sintético de paciente #5 (fábrica)", "origem": "synthetic", "projeto_id": "prj-2b125e3409", "email": "elena.paciente5@exemplo.local", "papel": "admin"}, {"id": 6, "codigo": "PAC-1390", "nome": "Fábio Paciente", "status": "concluido", "valor": 63.9, "descricao": "Registro sintético de paciente #6 (fábrica)", "origem": "synthetic", "projeto_id": "prj-2b125e3409", "email": "fábio.paciente6@exemplo.local", "papel": "gestor"}, {"id": 7, "codigo": "PAC-7790", "nome": "Gisele Paciente", "status": "concluido", "valor": 237.9, "descricao": "Registro sintético de paciente #7 (fábrica)", "origem": "synthetic", "projeto_id": "prj-2b125e3409", "email": "gisele.paciente7@exemplo.local", "papel": "gestor"}, {"id": 8, "codigo": "PAC-1193", "nome": "Hugo Paciente", "status": "pendente", "valor": 71.93, "descricao": "Registro sintético de paciente #8 (fábrica)", "origem": "synthetic", "projeto_id": "prj-2b125e3409", "email": "hugo.paciente8@exemplo.local", "papel": "operador"}], "medico": [{"id": 1, "codigo": "MED-9947", "nome": "Ana Medico", "status": "cancelado", "valor": 489.47, "descricao": "Registro sintético de medico #1 (fábrica)", "origem": "synthetic", "projeto_id": "prj-2b125e3409"}, {"id": 2, "codigo": "MED-1099", "nome": "Bruno Medico", "status": "cancelado", "valor": 130.99, "descricao": "Registro sintético de medico #2 (fábrica)", "origem": "synthetic", "projeto_id": "prj-2b125e3409"}, {"id": 3, "codigo": "MED-7253", "nome": "Carla Medico", "status": "pendente", "valor": 482.53, "descricao": "Registro sintético de medico #3 (fábrica)", "origem": "synthetic", "projeto_id": "prj-2b125e3409"}, {"id": 4, "codigo": "MED-8539", "nome": "Diego Medico", "status": "cancelado", "valor": 265.39, "descricao": "Registro sintético de medico #4 (fábrica)", "origem": "synthetic", "projeto_id": "prj-2b125e3409"}, {"id": 5, "codigo": "MED-1185", "nome": "Elena Medico", "status": "pendente", "valor": 71.85, "descricao": "Registro sintético de medico #5 (fábrica)", "origem": "synthetic", "projeto_id": "prj-2b125e3409"}, {"id": 6, "codigo": "MED-7537", "nome": "Fábio Medico", "status": "pendente", "valor": 465.37, "descricao": "Registro sintético de medico #6 (fábrica)", "origem": "synthetic", "projeto_id": "prj-2b125e3409"}, {"id": 7, "codigo": "MED-3872", "nome": "Gisele Medico", "status": "ativo", "valor": 348.72, "descricao": "Registro sintético de medico #7 (fábrica)", "origem": "synthetic", "projeto_id": "prj-2b125e3409"}, {"id": 8, "codigo": "MED-8822", "nome": "Hugo Medico", "status": "concluido", "valor": 338.22, "descricao": "Registro sintético de medico #8 (fábrica)", "origem": "synthetic", "projeto_id": "prj-2b125e3409"}], "horario": [{"id": 1, "codigo": "HOR-4311", "nome": "Ana Horario", "status": "cancelado", "valor": 423.11, "descricao": "Registro sintético de horario #1 (fábrica)", "origem": "synthetic", "projeto_id": "prj-2b125e3409"}, {"id": 2, "codigo": "HOR-8275", "nome": "Bruno Horario", "status": "cancelado", "valor": 462.75, "descricao": "Registro sintético de horario #2 (fábrica)", "origem": "synthetic", "projeto_id": "prj-2b125e3409"}, {"id": 3, "codigo": "HOR-6596", "nome": "Carla Horario", "status": "ativo", "valor": 375.96, "descricao": "Registro sintético de horario #3 (fábrica)", "origem": "synthetic", "projeto_id": "prj-2b125e3409"}, {"id": 4, "codigo": "HOR-7391", "nome": "Diego Horario", "status": "cancelado", "valor": 143.91, "descricao": "Registro sintético de horario #4 (fábrica)", "origem": "synthetic", "projeto_id": "prj-2b125e3409"}, {"id": 5, "codigo": "HOR-9073", "nome": "Elena Horario", "status": "pendente", "valor": 120.73, "descricao": "Registro sintético de horario #5 (fábrica)", "origem": "synthetic", "projeto_id": "prj-2b125e3409"}, {"id": 6, "codigo": "HOR-9182", "nome": "Fábio Horario", "status": "concluido", "valor": 331.82, "descricao": "Registro sintético de horario #6 (fábrica)", "origem": "synthetic", "projeto_id": "prj-2b125e3409"}, {"id": 7, "codigo": "HOR-3191", "nome": "Gisele Horario", "status": "cancelado", "valor": 271.91, "descricao": "Registro sintético de horario #7 (fábrica)", "origem": "synthetic", "projeto_id": "prj-2b125e3409"}, {"id": 8, "codigo": "HOR-6844", "nome": "Hugo Horario", "status": "ativo", "valor": 388.44, "descricao": "Registro sintético de horario #8 (fábrica)", "origem": "synthetic", "projeto_id": "prj-2b125e3409"}], "especialidade": [{"id": 1, "codigo": "ESP-3912", "nome": "Ana Especialidade", "status": "ativo", "valor": 279.12, "descricao": "Registro sintético de especialidade #1 (fábrica)", "origem": "synthetic", "projeto_id": "prj-2b125e3409"}, {"id": 2, "codigo": "ESP-5285", "nome": "Bruno Especialidade", "status": "pendente", "valor": 212.85, "descricao": "Registro sintético de especialidade #2 (fábrica)", "origem": "synthetic", "projeto_id": "prj-2b125e3409"}, {"id": 3, "codigo": "ESP-9537", "nome": "Carla Especialidade", "status": "pendente", "valor": 185.37, "descricao": "Registro sintético de especialidade #3 (fábrica)", "origem": "synthetic", "projeto_id": "prj-2b125e3409"}, {"id": 4, "codigo": "ESP-3327", "nome": "Diego Especialidade", "status": "cancelado", "valor": 253.27, "descricao": "Registro sintético de especialidade #4 (fábrica)", "origem": "synthetic", "projeto_id": "prj-2b125e3409"}, {"id": 5, "codigo": "ESP-2432", "nome": "Elena Especialidade", "status": "ativo", "valor": 144.32, "descricao": "Registro sintético de especialidade #5 (fábrica)", "origem": "synthetic", "projeto_id": "prj-2b125e3409"}, {"id": 6, "codigo": "ESP-5618", "nome": "Fábio Especialidade", "status": "concluido", "valor": 406.18, "descricao": "Registro sintético de especialidade #6 (fábrica)", "origem": "synthetic", "projeto_id": "prj-2b125e3409"}, {"id": 7, "codigo": "ESP-9407", "nome": "Gisele Especialidade", "status": "cancelado", "valor": 154.07, "descricao": "Registro sintético de especialidade #7 (fábrica)", "origem": "synthetic", "projeto_id": "prj-2b125e3409"}, {"id": 8, "codigo": "ESP-2767", "nome": "Hugo Especialidade", "status": "cancelado", "valor": 307.67, "descricao": "Registro sintético de especialidade #8 (fábrica)", "origem": "synthetic", "projeto_id": "prj-2b125e3409"}]}''')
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
