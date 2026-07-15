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

_SEED_EMBEDDED = json.loads(r'''{"consulta": [{"id": 1, "codigo": "CON-4430", "nome": "Ana Consulta", "status": "concluido", "valor": 374.3, "descricao": "Registro sintético de consulta #1 (fábrica)", "origem": "synthetic", "projeto_id": "prj-e46224bd18"}, {"id": 2, "codigo": "CON-1101", "nome": "Bruno Consulta", "status": "pendente", "valor": 141.01, "descricao": "Registro sintético de consulta #2 (fábrica)", "origem": "synthetic", "projeto_id": "prj-e46224bd18"}, {"id": 3, "codigo": "CON-3202", "nome": "Carla Consulta", "status": "concluido", "valor": 262.02, "descricao": "Registro sintético de consulta #3 (fábrica)", "origem": "synthetic", "projeto_id": "prj-e46224bd18"}, {"id": 4, "codigo": "CON-4181", "nome": "Diego Consulta", "status": "pendente", "valor": 311.81, "descricao": "Registro sintético de consulta #4 (fábrica)", "origem": "synthetic", "projeto_id": "prj-e46224bd18"}, {"id": 5, "codigo": "CON-7294", "nome": "Elena Consulta", "status": "concluido", "valor": 32.94, "descricao": "Registro sintético de consulta #5 (fábrica)", "origem": "synthetic", "projeto_id": "prj-e46224bd18"}, {"id": 6, "codigo": "CON-3744", "nome": "Fábio Consulta", "status": "ativo", "valor": 97.44, "descricao": "Registro sintético de consulta #6 (fábrica)", "origem": "synthetic", "projeto_id": "prj-e46224bd18"}, {"id": 7, "codigo": "CON-8048", "nome": "Gisele Consulta", "status": "ativo", "valor": 30.48, "descricao": "Registro sintético de consulta #7 (fábrica)", "origem": "synthetic", "projeto_id": "prj-e46224bd18"}, {"id": 8, "codigo": "CON-8531", "nome": "Hugo Consulta", "status": "cancelado", "valor": 255.31, "descricao": "Registro sintético de consulta #8 (fábrica)", "origem": "synthetic", "projeto_id": "prj-e46224bd18"}], "paciente": [{"id": 1, "codigo": "PAC-3207", "nome": "Ana Paciente", "status": "cancelado", "valor": 352.07, "descricao": "Registro sintético de paciente #1 (fábrica)", "origem": "synthetic", "projeto_id": "prj-e46224bd18", "email": "ana.paciente1@exemplo.local", "papel": "usuario"}, {"id": 2, "codigo": "PAC-8912", "nome": "Bruno Paciente", "status": "ativo", "valor": 339.12, "descricao": "Registro sintético de paciente #2 (fábrica)", "origem": "synthetic", "projeto_id": "prj-e46224bd18", "email": "bruno.paciente2@exemplo.local", "papel": "admin"}, {"id": 3, "codigo": "PAC-2800", "nome": "Carla Paciente", "status": "ativo", "valor": 98.0, "descricao": "Registro sintético de paciente #3 (fábrica)", "origem": "synthetic", "projeto_id": "prj-e46224bd18", "email": "carla.paciente3@exemplo.local", "papel": "admin"}, {"id": 4, "codigo": "PAC-3291", "nome": "Diego Paciente", "status": "cancelado", "valor": 502.91, "descricao": "Registro sintético de paciente #4 (fábrica)", "origem": "synthetic", "projeto_id": "prj-e46224bd18", "email": "diego.paciente4@exemplo.local", "papel": "usuario"}, {"id": 5, "codigo": "PAC-3329", "nome": "Elena Paciente", "status": "pendente", "valor": 213.29, "descricao": "Registro sintético de paciente #5 (fábrica)", "origem": "synthetic", "projeto_id": "prj-e46224bd18", "email": "elena.paciente5@exemplo.local", "papel": "operador"}, {"id": 6, "codigo": "PAC-5378", "nome": "Fábio Paciente", "status": "concluido", "valor": 103.78, "descricao": "Registro sintético de paciente #6 (fábrica)", "origem": "synthetic", "projeto_id": "prj-e46224bd18", "email": "fábio.paciente6@exemplo.local", "papel": "gestor"}, {"id": 7, "codigo": "PAC-1955", "nome": "Gisele Paciente", "status": "cancelado", "valor": 109.55, "descricao": "Registro sintético de paciente #7 (fábrica)", "origem": "synthetic", "projeto_id": "prj-e46224bd18", "email": "gisele.paciente7@exemplo.local", "papel": "usuario"}, {"id": 8, "codigo": "PAC-9203", "nome": "Hugo Paciente", "status": "cancelado", "valor": 412.03, "descricao": "Registro sintético de paciente #8 (fábrica)", "origem": "synthetic", "projeto_id": "prj-e46224bd18", "email": "hugo.paciente8@exemplo.local", "papel": "usuario"}], "medico": [{"id": 1, "codigo": "MED-7413", "nome": "Ana Medico", "status": "pendente", "valor": 164.13, "descricao": "Registro sintético de medico #1 (fábrica)", "origem": "synthetic", "projeto_id": "prj-e46224bd18"}, {"id": 2, "codigo": "MED-7765", "nome": "Bruno Medico", "status": "pendente", "valor": 317.65, "descricao": "Registro sintético de medico #2 (fábrica)", "origem": "synthetic", "projeto_id": "prj-e46224bd18"}, {"id": 3, "codigo": "MED-5089", "nome": "Carla Medico", "status": "pendente", "valor": 430.89, "descricao": "Registro sintético de medico #3 (fábrica)", "origem": "synthetic", "projeto_id": "prj-e46224bd18"}, {"id": 4, "codigo": "MED-6714", "nome": "Diego Medico", "status": "concluido", "valor": 227.14, "descricao": "Registro sintético de medico #4 (fábrica)", "origem": "synthetic", "projeto_id": "prj-e46224bd18"}, {"id": 5, "codigo": "MED-3701", "nome": "Elena Medico", "status": "pendente", "valor": 47.01, "descricao": "Registro sintético de medico #5 (fábrica)", "origem": "synthetic", "projeto_id": "prj-e46224bd18"}, {"id": 6, "codigo": "MED-4371", "nome": "Fábio Medico", "status": "cancelado", "valor": 463.71, "descricao": "Registro sintético de medico #6 (fábrica)", "origem": "synthetic", "projeto_id": "prj-e46224bd18"}, {"id": 7, "codigo": "MED-6391", "nome": "Gisele Medico", "status": "cancelado", "valor": 43.91, "descricao": "Registro sintético de medico #7 (fábrica)", "origem": "synthetic", "projeto_id": "prj-e46224bd18"}, {"id": 8, "codigo": "MED-8054", "nome": "Hugo Medico", "status": "concluido", "valor": 170.54, "descricao": "Registro sintético de medico #8 (fábrica)", "origem": "synthetic", "projeto_id": "prj-e46224bd18"}], "horario": [{"id": 1, "codigo": "HOR-9688", "nome": "Ana Horario", "status": "ativo", "valor": 246.88, "descricao": "Registro sintético de horario #1 (fábrica)", "origem": "synthetic", "projeto_id": "prj-e46224bd18"}, {"id": 2, "codigo": "HOR-3378", "nome": "Bruno Horario", "status": "concluido", "valor": 33.78, "descricao": "Registro sintético de horario #2 (fábrica)", "origem": "synthetic", "projeto_id": "prj-e46224bd18"}, {"id": 3, "codigo": "HOR-4437", "nome": "Carla Horario", "status": "pendente", "valor": 244.37, "descricao": "Registro sintético de horario #3 (fábrica)", "origem": "synthetic", "projeto_id": "prj-e46224bd18"}, {"id": 4, "codigo": "HOR-8647", "nome": "Diego Horario", "status": "cancelado", "valor": 406.47, "descricao": "Registro sintético de horario #4 (fábrica)", "origem": "synthetic", "projeto_id": "prj-e46224bd18"}, {"id": 5, "codigo": "HOR-1413", "nome": "Elena Horario", "status": "pendente", "valor": 24.13, "descricao": "Registro sintético de horario #5 (fábrica)", "origem": "synthetic", "projeto_id": "prj-e46224bd18"}, {"id": 6, "codigo": "HOR-3663", "nome": "Fábio Horario", "status": "cancelado", "valor": 126.63, "descricao": "Registro sintético de horario #6 (fábrica)", "origem": "synthetic", "projeto_id": "prj-e46224bd18"}, {"id": 7, "codigo": "HOR-2087", "nome": "Gisele Horario", "status": "cancelado", "valor": 110.87, "descricao": "Registro sintético de horario #7 (fábrica)", "origem": "synthetic", "projeto_id": "prj-e46224bd18"}, {"id": 8, "codigo": "HOR-3667", "nome": "Hugo Horario", "status": "cancelado", "valor": 236.67, "descricao": "Registro sintético de horario #8 (fábrica)", "origem": "synthetic", "projeto_id": "prj-e46224bd18"}], "especialidade": [{"id": 1, "codigo": "ESP-8133", "nome": "Ana Especialidade", "status": "pendente", "valor": 301.33, "descricao": "Registro sintético de especialidade #1 (fábrica)", "origem": "synthetic", "projeto_id": "prj-e46224bd18"}, {"id": 2, "codigo": "ESP-6452", "nome": "Bruno Especialidade", "status": "ativo", "valor": 54.52, "descricao": "Registro sintético de especialidade #2 (fábrica)", "origem": "synthetic", "projeto_id": "prj-e46224bd18"}, {"id": 3, "codigo": "ESP-5675", "nome": "Carla Especialidade", "status": "cancelado", "valor": 276.75, "descricao": "Registro sintético de especialidade #3 (fábrica)", "origem": "synthetic", "projeto_id": "prj-e46224bd18"}, {"id": 4, "codigo": "ESP-8669", "nome": "Diego Especialidade", "status": "pendente", "valor": 366.69, "descricao": "Registro sintético de especialidade #4 (fábrica)", "origem": "synthetic", "projeto_id": "prj-e46224bd18"}, {"id": 5, "codigo": "ESP-3011", "nome": "Elena Especialidade", "status": "cancelado", "valor": 390.11, "descricao": "Registro sintético de especialidade #5 (fábrica)", "origem": "synthetic", "projeto_id": "prj-e46224bd18"}, {"id": 6, "codigo": "ESP-9491", "nome": "Fábio Especialidade", "status": "cancelado", "valor": 324.91, "descricao": "Registro sintético de especialidade #6 (fábrica)", "origem": "synthetic", "projeto_id": "prj-e46224bd18"}, {"id": 7, "codigo": "ESP-8983", "nome": "Gisele Especialidade", "status": "cancelado", "valor": 439.83, "descricao": "Registro sintético de especialidade #7 (fábrica)", "origem": "synthetic", "projeto_id": "prj-e46224bd18"}, {"id": 8, "codigo": "ESP-2634", "nome": "Hugo Especialidade", "status": "concluido", "valor": 306.34, "descricao": "Registro sintético de especialidade #8 (fábrica)", "origem": "synthetic", "projeto_id": "prj-e46224bd18"}]}''')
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
