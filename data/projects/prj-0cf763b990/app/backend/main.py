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

_SEED_EMBEDDED = json.loads(r'''{"consulta": [{"id": 1, "codigo": "CON-1797", "nome": "Ana Consulta", "status": "pendente", "valor": 247.97, "descricao": "Registro sintético de consulta #1 (fábrica)", "origem": "synthetic", "projeto_id": "prj-0cf763b990"}, {"id": 2, "codigo": "CON-1692", "nome": "Bruno Consulta", "status": "ativo", "valor": 246.92, "descricao": "Registro sintético de consulta #2 (fábrica)", "origem": "synthetic", "projeto_id": "prj-0cf763b990"}, {"id": 3, "codigo": "CON-2091", "nome": "Carla Consulta", "status": "cancelado", "valor": 230.91, "descricao": "Registro sintético de consulta #3 (fábrica)", "origem": "synthetic", "projeto_id": "prj-0cf763b990"}, {"id": 4, "codigo": "CON-8767", "nome": "Diego Consulta", "status": "cancelado", "valor": 467.67, "descricao": "Registro sintético de consulta #4 (fábrica)", "origem": "synthetic", "projeto_id": "prj-0cf763b990"}, {"id": 5, "codigo": "CON-2112", "nome": "Elena Consulta", "status": "ativo", "valor": 161.12, "descricao": "Registro sintético de consulta #5 (fábrica)", "origem": "synthetic", "projeto_id": "prj-0cf763b990"}, {"id": 6, "codigo": "CON-9547", "nome": "Fábio Consulta", "status": "cancelado", "valor": 265.47, "descricao": "Registro sintético de consulta #6 (fábrica)", "origem": "synthetic", "projeto_id": "prj-0cf763b990"}, {"id": 7, "codigo": "CON-5950", "nome": "Gisele Consulta", "status": "concluido", "valor": 189.5, "descricao": "Registro sintético de consulta #7 (fábrica)", "origem": "synthetic", "projeto_id": "prj-0cf763b990"}, {"id": 8, "codigo": "CON-6860", "nome": "Hugo Consulta", "status": "ativo", "valor": 358.6, "descricao": "Registro sintético de consulta #8 (fábrica)", "origem": "synthetic", "projeto_id": "prj-0cf763b990"}], "paciente": [{"id": 1, "codigo": "PAC-6169", "nome": "Ana Paciente", "status": "pendente", "valor": 171.69, "descricao": "Registro sintético de paciente #1 (fábrica)", "origem": "synthetic", "projeto_id": "prj-0cf763b990", "email": "ana.paciente1@exemplo.local", "papel": "operador"}, {"id": 2, "codigo": "PAC-4232", "nome": "Bruno Paciente", "status": "ativo", "valor": 502.32, "descricao": "Registro sintético de paciente #2 (fábrica)", "origem": "synthetic", "projeto_id": "prj-0cf763b990", "email": "bruno.paciente2@exemplo.local", "papel": "admin"}, {"id": 3, "codigo": "PAC-6784", "nome": "Carla Paciente", "status": "ativo", "valor": 477.84, "descricao": "Registro sintético de paciente #3 (fábrica)", "origem": "synthetic", "projeto_id": "prj-0cf763b990", "email": "carla.paciente3@exemplo.local", "papel": "admin"}, {"id": 4, "codigo": "PAC-2634", "nome": "Diego Paciente", "status": "concluido", "valor": 416.34, "descricao": "Registro sintético de paciente #4 (fábrica)", "origem": "synthetic", "projeto_id": "prj-0cf763b990", "email": "diego.paciente4@exemplo.local", "papel": "gestor"}, {"id": 5, "codigo": "PAC-2675", "nome": "Elena Paciente", "status": "cancelado", "valor": 66.75, "descricao": "Registro sintético de paciente #5 (fábrica)", "origem": "synthetic", "projeto_id": "prj-0cf763b990", "email": "elena.paciente5@exemplo.local", "papel": "usuario"}, {"id": 6, "codigo": "PAC-8029", "nome": "Fábio Paciente", "status": "pendente", "valor": 480.29, "descricao": "Registro sintético de paciente #6 (fábrica)", "origem": "synthetic", "projeto_id": "prj-0cf763b990", "email": "fábio.paciente6@exemplo.local", "papel": "operador"}, {"id": 7, "codigo": "PAC-6039", "nome": "Gisele Paciente", "status": "cancelado", "valor": 420.39, "descricao": "Registro sintético de paciente #7 (fábrica)", "origem": "synthetic", "projeto_id": "prj-0cf763b990", "email": "gisele.paciente7@exemplo.local", "papel": "usuario"}, {"id": 8, "codigo": "PAC-9866", "nome": "Hugo Paciente", "status": "concluido", "valor": 248.66, "descricao": "Registro sintético de paciente #8 (fábrica)", "origem": "synthetic", "projeto_id": "prj-0cf763b990", "email": "hugo.paciente8@exemplo.local", "papel": "gestor"}], "medico": [{"id": 1, "codigo": "MED-7968", "nome": "Ana Medico", "status": "ativo", "valor": 379.68, "descricao": "Registro sintético de medico #1 (fábrica)", "origem": "synthetic", "projeto_id": "prj-0cf763b990"}, {"id": 2, "codigo": "MED-5956", "nome": "Bruno Medico", "status": "ativo", "valor": 429.56, "descricao": "Registro sintético de medico #2 (fábrica)", "origem": "synthetic", "projeto_id": "prj-0cf763b990"}, {"id": 3, "codigo": "MED-7868", "nome": "Carla Medico", "status": "ativo", "valor": 468.68, "descricao": "Registro sintético de medico #3 (fábrica)", "origem": "synthetic", "projeto_id": "prj-0cf763b990"}, {"id": 4, "codigo": "MED-1066", "nome": "Diego Medico", "status": "concluido", "valor": 450.66, "descricao": "Registro sintético de medico #4 (fábrica)", "origem": "synthetic", "projeto_id": "prj-0cf763b990"}, {"id": 5, "codigo": "MED-9553", "nome": "Elena Medico", "status": "pendente", "valor": 175.53, "descricao": "Registro sintético de medico #5 (fábrica)", "origem": "synthetic", "projeto_id": "prj-0cf763b990"}, {"id": 6, "codigo": "MED-7557", "nome": "Fábio Medico", "status": "pendente", "valor": 215.57, "descricao": "Registro sintético de medico #6 (fábrica)", "origem": "synthetic", "projeto_id": "prj-0cf763b990"}, {"id": 7, "codigo": "MED-7585", "nome": "Gisele Medico", "status": "pendente", "valor": 95.85, "descricao": "Registro sintético de medico #7 (fábrica)", "origem": "synthetic", "projeto_id": "prj-0cf763b990"}, {"id": 8, "codigo": "MED-6966", "nome": "Hugo Medico", "status": "concluido", "valor": 39.66, "descricao": "Registro sintético de medico #8 (fábrica)", "origem": "synthetic", "projeto_id": "prj-0cf763b990"}], "horario": [{"id": 1, "codigo": "HOR-6305", "nome": "Ana Horario", "status": "pendente", "valor": 263.05, "descricao": "Registro sintético de horario #1 (fábrica)", "origem": "synthetic", "projeto_id": "prj-0cf763b990"}, {"id": 2, "codigo": "HOR-9033", "nome": "Bruno Horario", "status": "pendente", "valor": 280.33, "descricao": "Registro sintético de horario #2 (fábrica)", "origem": "synthetic", "projeto_id": "prj-0cf763b990"}, {"id": 3, "codigo": "HOR-8078", "nome": "Carla Horario", "status": "concluido", "valor": 230.78, "descricao": "Registro sintético de horario #3 (fábrica)", "origem": "synthetic", "projeto_id": "prj-0cf763b990"}, {"id": 4, "codigo": "HOR-2643", "nome": "Diego Horario", "status": "cancelado", "valor": 116.43, "descricao": "Registro sintético de horario #4 (fábrica)", "origem": "synthetic", "projeto_id": "prj-0cf763b990"}, {"id": 5, "codigo": "HOR-1246", "nome": "Elena Horario", "status": "concluido", "valor": 302.46, "descricao": "Registro sintético de horario #5 (fábrica)", "origem": "synthetic", "projeto_id": "prj-0cf763b990"}, {"id": 6, "codigo": "HOR-4432", "nome": "Fábio Horario", "status": "ativo", "valor": 334.32, "descricao": "Registro sintético de horario #6 (fábrica)", "origem": "synthetic", "projeto_id": "prj-0cf763b990"}, {"id": 7, "codigo": "HOR-9044", "nome": "Gisele Horario", "status": "ativo", "valor": 380.44, "descricao": "Registro sintético de horario #7 (fábrica)", "origem": "synthetic", "projeto_id": "prj-0cf763b990"}, {"id": 8, "codigo": "HOR-3658", "nome": "Hugo Horario", "status": "concluido", "valor": 36.58, "descricao": "Registro sintético de horario #8 (fábrica)", "origem": "synthetic", "projeto_id": "prj-0cf763b990"}], "especialidade": [{"id": 1, "codigo": "ESP-4467", "nome": "Ana Especialidade", "status": "cancelado", "valor": 114.67, "descricao": "Registro sintético de especialidade #1 (fábrica)", "origem": "synthetic", "projeto_id": "prj-0cf763b990"}, {"id": 2, "codigo": "ESP-8331", "nome": "Bruno Especialidade", "status": "cancelado", "valor": 453.31, "descricao": "Registro sintético de especialidade #2 (fábrica)", "origem": "synthetic", "projeto_id": "prj-0cf763b990"}, {"id": 3, "codigo": "ESP-6505", "nome": "Carla Especialidade", "status": "pendente", "valor": 335.05, "descricao": "Registro sintético de especialidade #3 (fábrica)", "origem": "synthetic", "projeto_id": "prj-0cf763b990"}, {"id": 4, "codigo": "ESP-2188", "nome": "Diego Especialidade", "status": "ativo", "valor": 241.88, "descricao": "Registro sintético de especialidade #4 (fábrica)", "origem": "synthetic", "projeto_id": "prj-0cf763b990"}, {"id": 5, "codigo": "ESP-9301", "nome": "Elena Especialidade", "status": "pendente", "valor": 213.01, "descricao": "Registro sintético de especialidade #5 (fábrica)", "origem": "synthetic", "projeto_id": "prj-0cf763b990"}, {"id": 6, "codigo": "ESP-6143", "nome": "Fábio Especialidade", "status": "cancelado", "valor": 481.43, "descricao": "Registro sintético de especialidade #6 (fábrica)", "origem": "synthetic", "projeto_id": "prj-0cf763b990"}, {"id": 7, "codigo": "ESP-5202", "nome": "Gisele Especialidade", "status": "concluido", "valor": 402.02, "descricao": "Registro sintético de especialidade #7 (fábrica)", "origem": "synthetic", "projeto_id": "prj-0cf763b990"}, {"id": 8, "codigo": "ESP-2291", "nome": "Hugo Especialidade", "status": "cancelado", "valor": 472.91, "descricao": "Registro sintético de especialidade #8 (fábrica)", "origem": "synthetic", "projeto_id": "prj-0cf763b990"}]}''')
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
