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

_SEED_EMBEDDED = json.loads(r'''{"consulta": [{"id": 1, "codigo": "CON-8737", "nome": "Ana Consulta", "status": "pendente", "valor": 447.37, "descricao": "Registro sintético de consulta #1 (fábrica)", "origem": "synthetic", "projeto_id": "prj-7d2cd61f8e"}, {"id": 2, "codigo": "CON-8197", "nome": "Bruno Consulta", "status": "pendente", "valor": 251.97, "descricao": "Registro sintético de consulta #2 (fábrica)", "origem": "synthetic", "projeto_id": "prj-7d2cd61f8e"}, {"id": 3, "codigo": "CON-7158", "nome": "Carla Consulta", "status": "concluido", "valor": 351.58, "descricao": "Registro sintético de consulta #3 (fábrica)", "origem": "synthetic", "projeto_id": "prj-7d2cd61f8e"}, {"id": 4, "codigo": "CON-8570", "nome": "Diego Consulta", "status": "concluido", "valor": 325.7, "descricao": "Registro sintético de consulta #4 (fábrica)", "origem": "synthetic", "projeto_id": "prj-7d2cd61f8e"}, {"id": 5, "codigo": "CON-9984", "nome": "Elena Consulta", "status": "ativo", "valor": 459.84, "descricao": "Registro sintético de consulta #5 (fábrica)", "origem": "synthetic", "projeto_id": "prj-7d2cd61f8e"}, {"id": 6, "codigo": "CON-8264", "nome": "Fábio Consulta", "status": "ativo", "valor": 242.64, "descricao": "Registro sintético de consulta #6 (fábrica)", "origem": "synthetic", "projeto_id": "prj-7d2cd61f8e"}, {"id": 7, "codigo": "CON-7637", "nome": "Gisele Consulta", "status": "pendente", "valor": 66.37, "descricao": "Registro sintético de consulta #7 (fábrica)", "origem": "synthetic", "projeto_id": "prj-7d2cd61f8e"}, {"id": 8, "codigo": "CON-4697", "nome": "Hugo Consulta", "status": "pendente", "valor": 216.97, "descricao": "Registro sintético de consulta #8 (fábrica)", "origem": "synthetic", "projeto_id": "prj-7d2cd61f8e"}], "paciente": [{"id": 1, "codigo": "PAC-5553", "nome": "Ana Paciente", "status": "pendente", "valor": 305.53, "descricao": "Registro sintético de paciente #1 (fábrica)", "origem": "synthetic", "projeto_id": "prj-7d2cd61f8e", "email": "ana.paciente1@exemplo.local", "papel": "operador"}, {"id": 2, "codigo": "PAC-8993", "nome": "Bruno Paciente", "status": "pendente", "valor": 49.93, "descricao": "Registro sintético de paciente #2 (fábrica)", "origem": "synthetic", "projeto_id": "prj-7d2cd61f8e", "email": "bruno.paciente2@exemplo.local", "papel": "operador"}, {"id": 3, "codigo": "PAC-1998", "nome": "Carla Paciente", "status": "concluido", "valor": 129.98, "descricao": "Registro sintético de paciente #3 (fábrica)", "origem": "synthetic", "projeto_id": "prj-7d2cd61f8e", "email": "carla.paciente3@exemplo.local", "papel": "gestor"}, {"id": 4, "codigo": "PAC-1467", "nome": "Diego Paciente", "status": "cancelado", "valor": 264.67, "descricao": "Registro sintético de paciente #4 (fábrica)", "origem": "synthetic", "projeto_id": "prj-7d2cd61f8e", "email": "diego.paciente4@exemplo.local", "papel": "usuario"}, {"id": 5, "codigo": "PAC-6589", "nome": "Elena Paciente", "status": "pendente", "valor": 185.89, "descricao": "Registro sintético de paciente #5 (fábrica)", "origem": "synthetic", "projeto_id": "prj-7d2cd61f8e", "email": "elena.paciente5@exemplo.local", "papel": "operador"}, {"id": 6, "codigo": "PAC-3254", "nome": "Fábio Paciente", "status": "concluido", "valor": 322.54, "descricao": "Registro sintético de paciente #6 (fábrica)", "origem": "synthetic", "projeto_id": "prj-7d2cd61f8e", "email": "fábio.paciente6@exemplo.local", "papel": "gestor"}, {"id": 7, "codigo": "PAC-2311", "nome": "Gisele Paciente", "status": "cancelado", "valor": 223.11, "descricao": "Registro sintético de paciente #7 (fábrica)", "origem": "synthetic", "projeto_id": "prj-7d2cd61f8e", "email": "gisele.paciente7@exemplo.local", "papel": "usuario"}, {"id": 8, "codigo": "PAC-8370", "nome": "Hugo Paciente", "status": "concluido", "valor": 103.7, "descricao": "Registro sintético de paciente #8 (fábrica)", "origem": "synthetic", "projeto_id": "prj-7d2cd61f8e", "email": "hugo.paciente8@exemplo.local", "papel": "gestor"}], "medico": [{"id": 1, "codigo": "MED-7520", "nome": "Ana Medico", "status": "ativo", "valor": 15.2, "descricao": "Registro sintético de medico #1 (fábrica)", "origem": "synthetic", "projeto_id": "prj-7d2cd61f8e"}, {"id": 2, "codigo": "MED-1611", "nome": "Bruno Medico", "status": "cancelado", "valor": 316.11, "descricao": "Registro sintético de medico #2 (fábrica)", "origem": "synthetic", "projeto_id": "prj-7d2cd61f8e"}, {"id": 3, "codigo": "MED-2588", "nome": "Carla Medico", "status": "ativo", "valor": 395.88, "descricao": "Registro sintético de medico #3 (fábrica)", "origem": "synthetic", "projeto_id": "prj-7d2cd61f8e"}, {"id": 4, "codigo": "MED-7365", "nome": "Diego Medico", "status": "pendente", "valor": 383.65, "descricao": "Registro sintético de medico #4 (fábrica)", "origem": "synthetic", "projeto_id": "prj-7d2cd61f8e"}, {"id": 5, "codigo": "MED-3104", "nome": "Elena Medico", "status": "ativo", "valor": 41.04, "descricao": "Registro sintético de medico #5 (fábrica)", "origem": "synthetic", "projeto_id": "prj-7d2cd61f8e"}, {"id": 6, "codigo": "MED-3808", "nome": "Fábio Medico", "status": "ativo", "valor": 198.08, "descricao": "Registro sintético de medico #6 (fábrica)", "origem": "synthetic", "projeto_id": "prj-7d2cd61f8e"}, {"id": 7, "codigo": "MED-4023", "nome": "Gisele Medico", "status": "cancelado", "valor": 440.23, "descricao": "Registro sintético de medico #7 (fábrica)", "origem": "synthetic", "projeto_id": "prj-7d2cd61f8e"}, {"id": 8, "codigo": "MED-2830", "nome": "Hugo Medico", "status": "concluido", "valor": 358.3, "descricao": "Registro sintético de medico #8 (fábrica)", "origem": "synthetic", "projeto_id": "prj-7d2cd61f8e"}], "horario": [{"id": 1, "codigo": "HOR-1495", "nome": "Ana Horario", "status": "cancelado", "valor": 174.95, "descricao": "Registro sintético de horario #1 (fábrica)", "origem": "synthetic", "projeto_id": "prj-7d2cd61f8e"}, {"id": 2, "codigo": "HOR-7347", "nome": "Bruno Horario", "status": "cancelado", "valor": 333.47, "descricao": "Registro sintético de horario #2 (fábrica)", "origem": "synthetic", "projeto_id": "prj-7d2cd61f8e"}, {"id": 3, "codigo": "HOR-8685", "nome": "Carla Horario", "status": "pendente", "valor": 456.85, "descricao": "Registro sintético de horario #3 (fábrica)", "origem": "synthetic", "projeto_id": "prj-7d2cd61f8e"}, {"id": 4, "codigo": "HOR-6539", "nome": "Diego Horario", "status": "cancelado", "valor": 95.39, "descricao": "Registro sintético de horario #4 (fábrica)", "origem": "synthetic", "projeto_id": "prj-7d2cd61f8e"}, {"id": 5, "codigo": "HOR-5936", "nome": "Elena Horario", "status": "ativo", "valor": 499.36, "descricao": "Registro sintético de horario #5 (fábrica)", "origem": "synthetic", "projeto_id": "prj-7d2cd61f8e"}, {"id": 6, "codigo": "HOR-3841", "nome": "Fábio Horario", "status": "pendente", "valor": 218.41, "descricao": "Registro sintético de horario #6 (fábrica)", "origem": "synthetic", "projeto_id": "prj-7d2cd61f8e"}, {"id": 7, "codigo": "HOR-9677", "nome": "Gisele Horario", "status": "pendente", "valor": 256.77, "descricao": "Registro sintético de horario #7 (fábrica)", "origem": "synthetic", "projeto_id": "prj-7d2cd61f8e"}, {"id": 8, "codigo": "HOR-9094", "nome": "Hugo Horario", "status": "concluido", "valor": 110.94, "descricao": "Registro sintético de horario #8 (fábrica)", "origem": "synthetic", "projeto_id": "prj-7d2cd61f8e"}], "especialidade": [{"id": 1, "codigo": "ESP-5320", "nome": "Ana Especialidade", "status": "ativo", "valor": 423.2, "descricao": "Registro sintético de especialidade #1 (fábrica)", "origem": "synthetic", "projeto_id": "prj-7d2cd61f8e"}, {"id": 2, "codigo": "ESP-9435", "nome": "Bruno Especialidade", "status": "cancelado", "valor": 54.35, "descricao": "Registro sintético de especialidade #2 (fábrica)", "origem": "synthetic", "projeto_id": "prj-7d2cd61f8e"}, {"id": 3, "codigo": "ESP-3163", "nome": "Carla Especialidade", "status": "cancelado", "valor": 431.63, "descricao": "Registro sintético de especialidade #3 (fábrica)", "origem": "synthetic", "projeto_id": "prj-7d2cd61f8e"}, {"id": 4, "codigo": "ESP-3957", "nome": "Diego Especialidade", "status": "pendente", "valor": 129.57, "descricao": "Registro sintético de especialidade #4 (fábrica)", "origem": "synthetic", "projeto_id": "prj-7d2cd61f8e"}, {"id": 5, "codigo": "ESP-1253", "nome": "Elena Especialidade", "status": "pendente", "valor": 42.53, "descricao": "Registro sintético de especialidade #5 (fábrica)", "origem": "synthetic", "projeto_id": "prj-7d2cd61f8e"}, {"id": 6, "codigo": "ESP-8617", "nome": "Fábio Especialidade", "status": "pendente", "valor": 96.17, "descricao": "Registro sintético de especialidade #6 (fábrica)", "origem": "synthetic", "projeto_id": "prj-7d2cd61f8e"}, {"id": 7, "codigo": "ESP-9460", "nome": "Gisele Especialidade", "status": "ativo", "valor": 364.6, "descricao": "Registro sintético de especialidade #7 (fábrica)", "origem": "synthetic", "projeto_id": "prj-7d2cd61f8e"}, {"id": 8, "codigo": "ESP-3153", "nome": "Hugo Especialidade", "status": "pendente", "valor": 161.53, "descricao": "Registro sintético de especialidade #8 (fábrica)", "origem": "synthetic", "projeto_id": "prj-7d2cd61f8e"}]}''')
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
