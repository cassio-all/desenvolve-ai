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

_SEED_EMBEDDED = json.loads(r'''{"consulta": [{"id": 1, "codigo": "CON-1482", "nome": "Ana Consulta", "status": "concluido", "valor": 364.82, "descricao": "Registro sintético de consulta #1 (fábrica)", "origem": "synthetic", "projeto_id": "prj-291c581d18"}, {"id": 2, "codigo": "CON-5657", "nome": "Bruno Consulta", "status": "pendente", "valor": 496.57, "descricao": "Registro sintético de consulta #2 (fábrica)", "origem": "synthetic", "projeto_id": "prj-291c581d18"}, {"id": 3, "codigo": "CON-9471", "nome": "Carla Consulta", "status": "cancelado", "valor": 164.71, "descricao": "Registro sintético de consulta #3 (fábrica)", "origem": "synthetic", "projeto_id": "prj-291c581d18"}, {"id": 4, "codigo": "CON-1689", "nome": "Diego Consulta", "status": "pendente", "valor": 296.89, "descricao": "Registro sintético de consulta #4 (fábrica)", "origem": "synthetic", "projeto_id": "prj-291c581d18"}, {"id": 5, "codigo": "CON-2549", "nome": "Elena Consulta", "status": "pendente", "valor": 365.49, "descricao": "Registro sintético de consulta #5 (fábrica)", "origem": "synthetic", "projeto_id": "prj-291c581d18"}, {"id": 6, "codigo": "CON-8448", "nome": "Fábio Consulta", "status": "ativo", "valor": 134.48, "descricao": "Registro sintético de consulta #6 (fábrica)", "origem": "synthetic", "projeto_id": "prj-291c581d18"}, {"id": 7, "codigo": "CON-7538", "nome": "Gisele Consulta", "status": "concluido", "valor": 435.38, "descricao": "Registro sintético de consulta #7 (fábrica)", "origem": "synthetic", "projeto_id": "prj-291c581d18"}, {"id": 8, "codigo": "CON-4577", "nome": "Hugo Consulta", "status": "pendente", "valor": 315.77, "descricao": "Registro sintético de consulta #8 (fábrica)", "origem": "synthetic", "projeto_id": "prj-291c581d18"}], "paciente": [{"id": 1, "codigo": "PAC-5900", "nome": "Ana Paciente", "status": "ativo", "valor": 149.0, "descricao": "Registro sintético de paciente #1 (fábrica)", "origem": "synthetic", "projeto_id": "prj-291c581d18", "email": "ana.paciente1@exemplo.local", "papel": "admin"}, {"id": 2, "codigo": "PAC-6907", "nome": "Bruno Paciente", "status": "cancelado", "valor": 29.07, "descricao": "Registro sintético de paciente #2 (fábrica)", "origem": "synthetic", "projeto_id": "prj-291c581d18", "email": "bruno.paciente2@exemplo.local", "papel": "usuario"}, {"id": 3, "codigo": "PAC-9777", "nome": "Carla Paciente", "status": "pendente", "valor": 207.77, "descricao": "Registro sintético de paciente #3 (fábrica)", "origem": "synthetic", "projeto_id": "prj-291c581d18", "email": "carla.paciente3@exemplo.local", "papel": "operador"}, {"id": 4, "codigo": "PAC-1636", "nome": "Diego Paciente", "status": "ativo", "valor": 86.36, "descricao": "Registro sintético de paciente #4 (fábrica)", "origem": "synthetic", "projeto_id": "prj-291c581d18", "email": "diego.paciente4@exemplo.local", "papel": "admin"}, {"id": 5, "codigo": "PAC-1500", "nome": "Elena Paciente", "status": "ativo", "valor": 145.0, "descricao": "Registro sintético de paciente #5 (fábrica)", "origem": "synthetic", "projeto_id": "prj-291c581d18", "email": "elena.paciente5@exemplo.local", "papel": "admin"}, {"id": 6, "codigo": "PAC-2701", "nome": "Fábio Paciente", "status": "pendente", "valor": 467.01, "descricao": "Registro sintético de paciente #6 (fábrica)", "origem": "synthetic", "projeto_id": "prj-291c581d18", "email": "fábio.paciente6@exemplo.local", "papel": "operador"}, {"id": 7, "codigo": "PAC-6293", "nome": "Gisele Paciente", "status": "pendente", "valor": 412.93, "descricao": "Registro sintético de paciente #7 (fábrica)", "origem": "synthetic", "projeto_id": "prj-291c581d18", "email": "gisele.paciente7@exemplo.local", "papel": "operador"}, {"id": 8, "codigo": "PAC-5007", "nome": "Hugo Paciente", "status": "cancelado", "valor": 160.07, "descricao": "Registro sintético de paciente #8 (fábrica)", "origem": "synthetic", "projeto_id": "prj-291c581d18", "email": "hugo.paciente8@exemplo.local", "papel": "usuario"}], "medico": [{"id": 1, "codigo": "MED-6925", "nome": "Ana Medico", "status": "pendente", "valor": 239.25, "descricao": "Registro sintético de medico #1 (fábrica)", "origem": "synthetic", "projeto_id": "prj-291c581d18"}, {"id": 2, "codigo": "MED-8470", "nome": "Bruno Medico", "status": "concluido", "valor": 264.7, "descricao": "Registro sintético de medico #2 (fábrica)", "origem": "synthetic", "projeto_id": "prj-291c581d18"}, {"id": 3, "codigo": "MED-7972", "nome": "Carla Medico", "status": "ativo", "valor": 489.72, "descricao": "Registro sintético de medico #3 (fábrica)", "origem": "synthetic", "projeto_id": "prj-291c581d18"}, {"id": 4, "codigo": "MED-2040", "nome": "Diego Medico", "status": "ativo", "valor": 150.4, "descricao": "Registro sintético de medico #4 (fábrica)", "origem": "synthetic", "projeto_id": "prj-291c581d18"}, {"id": 5, "codigo": "MED-1711", "nome": "Elena Medico", "status": "cancelado", "valor": 137.11, "descricao": "Registro sintético de medico #5 (fábrica)", "origem": "synthetic", "projeto_id": "prj-291c581d18"}, {"id": 6, "codigo": "MED-9194", "nome": "Fábio Medico", "status": "concluido", "valor": 351.94, "descricao": "Registro sintético de medico #6 (fábrica)", "origem": "synthetic", "projeto_id": "prj-291c581d18"}, {"id": 7, "codigo": "MED-7393", "nome": "Gisele Medico", "status": "pendente", "valor": 173.93, "descricao": "Registro sintético de medico #7 (fábrica)", "origem": "synthetic", "projeto_id": "prj-291c581d18"}, {"id": 8, "codigo": "MED-1488", "nome": "Hugo Medico", "status": "ativo", "valor": 124.88, "descricao": "Registro sintético de medico #8 (fábrica)", "origem": "synthetic", "projeto_id": "prj-291c581d18"}], "horario": [{"id": 1, "codigo": "HOR-7402", "nome": "Ana Horario", "status": "concluido", "valor": 424.02, "descricao": "Registro sintético de horario #1 (fábrica)", "origem": "synthetic", "projeto_id": "prj-291c581d18"}, {"id": 2, "codigo": "HOR-4168", "nome": "Bruno Horario", "status": "ativo", "valor": 261.68, "descricao": "Registro sintético de horario #2 (fábrica)", "origem": "synthetic", "projeto_id": "prj-291c581d18"}, {"id": 3, "codigo": "HOR-4767", "nome": "Carla Horario", "status": "cancelado", "valor": 27.67, "descricao": "Registro sintético de horario #3 (fábrica)", "origem": "synthetic", "projeto_id": "prj-291c581d18"}, {"id": 4, "codigo": "HOR-6200", "nome": "Diego Horario", "status": "ativo", "valor": 232.0, "descricao": "Registro sintético de horario #4 (fábrica)", "origem": "synthetic", "projeto_id": "prj-291c581d18"}, {"id": 5, "codigo": "HOR-4887", "nome": "Elena Horario", "status": "cancelado", "valor": 508.87, "descricao": "Registro sintético de horario #5 (fábrica)", "origem": "synthetic", "projeto_id": "prj-291c581d18"}, {"id": 6, "codigo": "HOR-7029", "nome": "Fábio Horario", "status": "pendente", "valor": 400.29, "descricao": "Registro sintético de horario #6 (fábrica)", "origem": "synthetic", "projeto_id": "prj-291c581d18"}, {"id": 7, "codigo": "HOR-3699", "nome": "Gisele Horario", "status": "cancelado", "valor": 336.99, "descricao": "Registro sintético de horario #7 (fábrica)", "origem": "synthetic", "projeto_id": "prj-291c581d18"}, {"id": 8, "codigo": "HOR-3358", "nome": "Hugo Horario", "status": "concluido", "valor": 503.58, "descricao": "Registro sintético de horario #8 (fábrica)", "origem": "synthetic", "projeto_id": "prj-291c581d18"}], "especialidade": [{"id": 1, "codigo": "ESP-5605", "nome": "Ana Especialidade", "status": "pendente", "valor": 506.05, "descricao": "Registro sintético de especialidade #1 (fábrica)", "origem": "synthetic", "projeto_id": "prj-291c581d18"}, {"id": 2, "codigo": "ESP-5195", "nome": "Bruno Especialidade", "status": "cancelado", "valor": 441.95, "descricao": "Registro sintético de especialidade #2 (fábrica)", "origem": "synthetic", "projeto_id": "prj-291c581d18"}, {"id": 3, "codigo": "ESP-5766", "nome": "Carla Especialidade", "status": "concluido", "valor": 47.66, "descricao": "Registro sintético de especialidade #3 (fábrica)", "origem": "synthetic", "projeto_id": "prj-291c581d18"}, {"id": 4, "codigo": "ESP-3159", "nome": "Diego Especialidade", "status": "cancelado", "valor": 411.59, "descricao": "Registro sintético de especialidade #4 (fábrica)", "origem": "synthetic", "projeto_id": "prj-291c581d18"}, {"id": 5, "codigo": "ESP-3512", "nome": "Elena Especialidade", "status": "ativo", "valor": 355.12, "descricao": "Registro sintético de especialidade #5 (fábrica)", "origem": "synthetic", "projeto_id": "prj-291c581d18"}, {"id": 6, "codigo": "ESP-7406", "nome": "Fábio Especialidade", "status": "concluido", "valor": 444.06, "descricao": "Registro sintético de especialidade #6 (fábrica)", "origem": "synthetic", "projeto_id": "prj-291c581d18"}, {"id": 7, "codigo": "ESP-8018", "nome": "Gisele Especialidade", "status": "concluido", "valor": 60.18, "descricao": "Registro sintético de especialidade #7 (fábrica)", "origem": "synthetic", "projeto_id": "prj-291c581d18"}, {"id": 8, "codigo": "ESP-7574", "nome": "Hugo Especialidade", "status": "concluido", "valor": 115.74, "descricao": "Registro sintético de especialidade #8 (fábrica)", "origem": "synthetic", "projeto_id": "prj-291c581d18"}]}''')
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
