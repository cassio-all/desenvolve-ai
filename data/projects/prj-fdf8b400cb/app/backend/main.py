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

_SEED_EMBEDDED = json.loads(r'''{"consulta": [{"id": 1, "codigo": "CON-7260", "nome": "Ana Consulta", "status": "ativo", "valor": 392.6, "descricao": "Registro sintético de consulta #1 (fábrica)", "origem": "synthetic", "projeto_id": "prj-fdf8b400cb"}, {"id": 2, "codigo": "CON-1868", "nome": "Bruno Consulta", "status": "ativo", "valor": 338.68, "descricao": "Registro sintético de consulta #2 (fábrica)", "origem": "synthetic", "projeto_id": "prj-fdf8b400cb"}, {"id": 3, "codigo": "CON-3129", "nome": "Carla Consulta", "status": "pendente", "valor": 191.29, "descricao": "Registro sintético de consulta #3 (fábrica)", "origem": "synthetic", "projeto_id": "prj-fdf8b400cb"}, {"id": 4, "codigo": "CON-2735", "nome": "Diego Consulta", "status": "cancelado", "valor": 177.35, "descricao": "Registro sintético de consulta #4 (fábrica)", "origem": "synthetic", "projeto_id": "prj-fdf8b400cb"}, {"id": 5, "codigo": "CON-1697", "nome": "Elena Consulta", "status": "pendente", "valor": 386.97, "descricao": "Registro sintético de consulta #5 (fábrica)", "origem": "synthetic", "projeto_id": "prj-fdf8b400cb"}, {"id": 6, "codigo": "CON-4611", "nome": "Fábio Consulta", "status": "cancelado", "valor": 376.11, "descricao": "Registro sintético de consulta #6 (fábrica)", "origem": "synthetic", "projeto_id": "prj-fdf8b400cb"}, {"id": 7, "codigo": "CON-9769", "nome": "Gisele Consulta", "status": "pendente", "valor": 357.69, "descricao": "Registro sintético de consulta #7 (fábrica)", "origem": "synthetic", "projeto_id": "prj-fdf8b400cb"}, {"id": 8, "codigo": "CON-7973", "nome": "Hugo Consulta", "status": "pendente", "valor": 309.73, "descricao": "Registro sintético de consulta #8 (fábrica)", "origem": "synthetic", "projeto_id": "prj-fdf8b400cb"}], "paciente": [{"id": 1, "codigo": "PAC-3221", "nome": "Ana Paciente", "status": "pendente", "valor": 492.21, "descricao": "Registro sintético de paciente #1 (fábrica)", "origem": "synthetic", "projeto_id": "prj-fdf8b400cb", "email": "ana.paciente1@exemplo.local", "papel": "operador"}, {"id": 2, "codigo": "PAC-3144", "nome": "Bruno Paciente", "status": "ativo", "valor": 211.44, "descricao": "Registro sintético de paciente #2 (fábrica)", "origem": "synthetic", "projeto_id": "prj-fdf8b400cb", "email": "bruno.paciente2@exemplo.local", "papel": "admin"}, {"id": 3, "codigo": "PAC-6371", "nome": "Carla Paciente", "status": "cancelado", "valor": 13.71, "descricao": "Registro sintético de paciente #3 (fábrica)", "origem": "synthetic", "projeto_id": "prj-fdf8b400cb", "email": "carla.paciente3@exemplo.local", "papel": "usuario"}, {"id": 4, "codigo": "PAC-6859", "nome": "Diego Paciente", "status": "cancelado", "valor": 28.59, "descricao": "Registro sintético de paciente #4 (fábrica)", "origem": "synthetic", "projeto_id": "prj-fdf8b400cb", "email": "diego.paciente4@exemplo.local", "papel": "usuario"}, {"id": 5, "codigo": "PAC-9937", "nome": "Elena Paciente", "status": "pendente", "valor": 239.37, "descricao": "Registro sintético de paciente #5 (fábrica)", "origem": "synthetic", "projeto_id": "prj-fdf8b400cb", "email": "elena.paciente5@exemplo.local", "papel": "operador"}, {"id": 6, "codigo": "PAC-9724", "nome": "Fábio Paciente", "status": "ativo", "valor": 477.24, "descricao": "Registro sintético de paciente #6 (fábrica)", "origem": "synthetic", "projeto_id": "prj-fdf8b400cb", "email": "fábio.paciente6@exemplo.local", "papel": "admin"}, {"id": 7, "codigo": "PAC-3424", "nome": "Gisele Paciente", "status": "ativo", "valor": 494.24, "descricao": "Registro sintético de paciente #7 (fábrica)", "origem": "synthetic", "projeto_id": "prj-fdf8b400cb", "email": "gisele.paciente7@exemplo.local", "papel": "admin"}, {"id": 8, "codigo": "PAC-2666", "nome": "Hugo Paciente", "status": "concluido", "valor": 356.66, "descricao": "Registro sintético de paciente #8 (fábrica)", "origem": "synthetic", "projeto_id": "prj-fdf8b400cb", "email": "hugo.paciente8@exemplo.local", "papel": "gestor"}], "medico": [{"id": 1, "codigo": "MED-6074", "nome": "Ana Medico", "status": "concluido", "valor": 110.74, "descricao": "Registro sintético de medico #1 (fábrica)", "origem": "synthetic", "projeto_id": "prj-fdf8b400cb"}, {"id": 2, "codigo": "MED-1922", "nome": "Bruno Medico", "status": "concluido", "valor": 139.22, "descricao": "Registro sintético de medico #2 (fábrica)", "origem": "synthetic", "projeto_id": "prj-fdf8b400cb"}, {"id": 3, "codigo": "MED-1983", "nome": "Carla Medico", "status": "cancelado", "valor": 449.83, "descricao": "Registro sintético de medico #3 (fábrica)", "origem": "synthetic", "projeto_id": "prj-fdf8b400cb"}, {"id": 4, "codigo": "MED-3693", "nome": "Diego Medico", "status": "pendente", "valor": 366.93, "descricao": "Registro sintético de medico #4 (fábrica)", "origem": "synthetic", "projeto_id": "prj-fdf8b400cb"}, {"id": 5, "codigo": "MED-7584", "nome": "Elena Medico", "status": "ativo", "valor": 375.84, "descricao": "Registro sintético de medico #5 (fábrica)", "origem": "synthetic", "projeto_id": "prj-fdf8b400cb"}, {"id": 6, "codigo": "MED-3818", "nome": "Fábio Medico", "status": "concluido", "valor": 288.18, "descricao": "Registro sintético de medico #6 (fábrica)", "origem": "synthetic", "projeto_id": "prj-fdf8b400cb"}, {"id": 7, "codigo": "MED-1328", "nome": "Gisele Medico", "status": "ativo", "valor": 393.28, "descricao": "Registro sintético de medico #7 (fábrica)", "origem": "synthetic", "projeto_id": "prj-fdf8b400cb"}, {"id": 8, "codigo": "MED-9536", "nome": "Hugo Medico", "status": "ativo", "valor": 405.36, "descricao": "Registro sintético de medico #8 (fábrica)", "origem": "synthetic", "projeto_id": "prj-fdf8b400cb"}], "horario": [{"id": 1, "codigo": "HOR-6394", "nome": "Ana Horario", "status": "concluido", "valor": 413.94, "descricao": "Registro sintético de horario #1 (fábrica)", "origem": "synthetic", "projeto_id": "prj-fdf8b400cb"}, {"id": 2, "codigo": "HOR-4322", "nome": "Bruno Horario", "status": "concluido", "valor": 243.22, "descricao": "Registro sintético de horario #2 (fábrica)", "origem": "synthetic", "projeto_id": "prj-fdf8b400cb"}, {"id": 3, "codigo": "HOR-1280", "nome": "Carla Horario", "status": "ativo", "valor": 372.8, "descricao": "Registro sintético de horario #3 (fábrica)", "origem": "synthetic", "projeto_id": "prj-fdf8b400cb"}, {"id": 4, "codigo": "HOR-7774", "nome": "Diego Horario", "status": "concluido", "valor": 497.74, "descricao": "Registro sintético de horario #4 (fábrica)", "origem": "synthetic", "projeto_id": "prj-fdf8b400cb"}, {"id": 5, "codigo": "HOR-1521", "nome": "Elena Horario", "status": "pendente", "valor": 225.21, "descricao": "Registro sintético de horario #5 (fábrica)", "origem": "synthetic", "projeto_id": "prj-fdf8b400cb"}, {"id": 6, "codigo": "HOR-2357", "nome": "Fábio Horario", "status": "pendente", "valor": 313.57, "descricao": "Registro sintético de horario #6 (fábrica)", "origem": "synthetic", "projeto_id": "prj-fdf8b400cb"}, {"id": 7, "codigo": "HOR-5405", "nome": "Gisele Horario", "status": "pendente", "valor": 54.05, "descricao": "Registro sintético de horario #7 (fábrica)", "origem": "synthetic", "projeto_id": "prj-fdf8b400cb"}, {"id": 8, "codigo": "HOR-2519", "nome": "Hugo Horario", "status": "cancelado", "valor": 15.19, "descricao": "Registro sintético de horario #8 (fábrica)", "origem": "synthetic", "projeto_id": "prj-fdf8b400cb"}], "especialidade": [{"id": 1, "codigo": "ESP-8980", "nome": "Ana Especialidade", "status": "ativo", "valor": 419.8, "descricao": "Registro sintético de especialidade #1 (fábrica)", "origem": "synthetic", "projeto_id": "prj-fdf8b400cb"}, {"id": 2, "codigo": "ESP-9657", "nome": "Bruno Especialidade", "status": "pendente", "valor": 286.57, "descricao": "Registro sintético de especialidade #2 (fábrica)", "origem": "synthetic", "projeto_id": "prj-fdf8b400cb"}, {"id": 3, "codigo": "ESP-3160", "nome": "Carla Especialidade", "status": "ativo", "valor": 411.6, "descricao": "Registro sintético de especialidade #3 (fábrica)", "origem": "synthetic", "projeto_id": "prj-fdf8b400cb"}, {"id": 4, "codigo": "ESP-7149", "nome": "Diego Especialidade", "status": "pendente", "valor": 401.49, "descricao": "Registro sintético de especialidade #4 (fábrica)", "origem": "synthetic", "projeto_id": "prj-fdf8b400cb"}, {"id": 5, "codigo": "ESP-1297", "nome": "Elena Especialidade", "status": "pendente", "valor": 192.97, "descricao": "Registro sintético de especialidade #5 (fábrica)", "origem": "synthetic", "projeto_id": "prj-fdf8b400cb"}, {"id": 6, "codigo": "ESP-2269", "nome": "Fábio Especialidade", "status": "pendente", "valor": 72.69, "descricao": "Registro sintético de especialidade #6 (fábrica)", "origem": "synthetic", "projeto_id": "prj-fdf8b400cb"}, {"id": 7, "codigo": "ESP-9886", "nome": "Gisele Especialidade", "status": "concluido", "valor": 318.86, "descricao": "Registro sintético de especialidade #7 (fábrica)", "origem": "synthetic", "projeto_id": "prj-fdf8b400cb"}, {"id": 8, "codigo": "ESP-1073", "nome": "Hugo Especialidade", "status": "pendente", "valor": 170.73, "descricao": "Registro sintético de especialidade #8 (fábrica)", "origem": "synthetic", "projeto_id": "prj-fdf8b400cb"}]}''')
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
