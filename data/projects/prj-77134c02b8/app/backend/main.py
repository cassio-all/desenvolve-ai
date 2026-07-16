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

_SEED_EMBEDDED = json.loads(r'''{"consulta": [{"id": 1, "codigo": "CON-3454", "nome": "Ana Consulta", "status": "concluido", "valor": 124.54, "descricao": "Registro sintético de consulta #1 (fábrica)", "origem": "synthetic", "projeto_id": "prj-77134c02b8"}, {"id": 2, "codigo": "CON-4090", "nome": "Bruno Consulta", "status": "concluido", "valor": 100.9, "descricao": "Registro sintético de consulta #2 (fábrica)", "origem": "synthetic", "projeto_id": "prj-77134c02b8"}, {"id": 3, "codigo": "CON-8463", "nome": "Carla Consulta", "status": "cancelado", "valor": 164.63, "descricao": "Registro sintético de consulta #3 (fábrica)", "origem": "synthetic", "projeto_id": "prj-77134c02b8"}, {"id": 4, "codigo": "CON-1189", "nome": "Diego Consulta", "status": "pendente", "valor": 401.89, "descricao": "Registro sintético de consulta #4 (fábrica)", "origem": "synthetic", "projeto_id": "prj-77134c02b8"}, {"id": 5, "codigo": "CON-9821", "nome": "Elena Consulta", "status": "pendente", "valor": 348.21, "descricao": "Registro sintético de consulta #5 (fábrica)", "origem": "synthetic", "projeto_id": "prj-77134c02b8"}, {"id": 6, "codigo": "CON-7191", "nome": "Fábio Consulta", "status": "cancelado", "valor": 251.91, "descricao": "Registro sintético de consulta #6 (fábrica)", "origem": "synthetic", "projeto_id": "prj-77134c02b8"}, {"id": 7, "codigo": "CON-2762", "nome": "Gisele Consulta", "status": "concluido", "valor": 117.62, "descricao": "Registro sintético de consulta #7 (fábrica)", "origem": "synthetic", "projeto_id": "prj-77134c02b8"}, {"id": 8, "codigo": "CON-2991", "nome": "Hugo Consulta", "status": "cancelado", "valor": 339.91, "descricao": "Registro sintético de consulta #8 (fábrica)", "origem": "synthetic", "projeto_id": "prj-77134c02b8"}], "paciente": [{"id": 1, "codigo": "PAC-1852", "nome": "Ana Paciente", "status": "ativo", "valor": 388.52, "descricao": "Registro sintético de paciente #1 (fábrica)", "origem": "synthetic", "projeto_id": "prj-77134c02b8", "email": "ana.paciente1@exemplo.local", "papel": "admin"}, {"id": 2, "codigo": "PAC-8937", "nome": "Bruno Paciente", "status": "pendente", "valor": 429.37, "descricao": "Registro sintético de paciente #2 (fábrica)", "origem": "synthetic", "projeto_id": "prj-77134c02b8", "email": "bruno.paciente2@exemplo.local", "papel": "operador"}, {"id": 3, "codigo": "PAC-3309", "nome": "Carla Paciente", "status": "pendente", "valor": 103.09, "descricao": "Registro sintético de paciente #3 (fábrica)", "origem": "synthetic", "projeto_id": "prj-77134c02b8", "email": "carla.paciente3@exemplo.local", "papel": "operador"}, {"id": 4, "codigo": "PAC-2014", "nome": "Diego Paciente", "status": "concluido", "valor": 380.14, "descricao": "Registro sintético de paciente #4 (fábrica)", "origem": "synthetic", "projeto_id": "prj-77134c02b8", "email": "diego.paciente4@exemplo.local", "papel": "gestor"}, {"id": 5, "codigo": "PAC-8828", "nome": "Elena Paciente", "status": "ativo", "valor": 438.28, "descricao": "Registro sintético de paciente #5 (fábrica)", "origem": "synthetic", "projeto_id": "prj-77134c02b8", "email": "elena.paciente5@exemplo.local", "papel": "admin"}, {"id": 6, "codigo": "PAC-1244", "nome": "Fábio Paciente", "status": "ativo", "valor": 412.44, "descricao": "Registro sintético de paciente #6 (fábrica)", "origem": "synthetic", "projeto_id": "prj-77134c02b8", "email": "fábio.paciente6@exemplo.local", "papel": "admin"}, {"id": 7, "codigo": "PAC-8373", "nome": "Gisele Paciente", "status": "pendente", "valor": 223.73, "descricao": "Registro sintético de paciente #7 (fábrica)", "origem": "synthetic", "projeto_id": "prj-77134c02b8", "email": "gisele.paciente7@exemplo.local", "papel": "operador"}, {"id": 8, "codigo": "PAC-2891", "nome": "Hugo Paciente", "status": "cancelado", "valor": 168.91, "descricao": "Registro sintético de paciente #8 (fábrica)", "origem": "synthetic", "projeto_id": "prj-77134c02b8", "email": "hugo.paciente8@exemplo.local", "papel": "usuario"}], "medico": [{"id": 1, "codigo": "MED-4814", "nome": "Ana Medico", "status": "concluido", "valor": 138.14, "descricao": "Registro sintético de medico #1 (fábrica)", "origem": "synthetic", "projeto_id": "prj-77134c02b8"}, {"id": 2, "codigo": "MED-7862", "nome": "Bruno Medico", "status": "concluido", "valor": 368.62, "descricao": "Registro sintético de medico #2 (fábrica)", "origem": "synthetic", "projeto_id": "prj-77134c02b8"}, {"id": 3, "codigo": "MED-4815", "nome": "Carla Medico", "status": "cancelado", "valor": 58.15, "descricao": "Registro sintético de medico #3 (fábrica)", "origem": "synthetic", "projeto_id": "prj-77134c02b8"}, {"id": 4, "codigo": "MED-3635", "nome": "Diego Medico", "status": "cancelado", "valor": 206.35, "descricao": "Registro sintético de medico #4 (fábrica)", "origem": "synthetic", "projeto_id": "prj-77134c02b8"}, {"id": 5, "codigo": "MED-8808", "nome": "Elena Medico", "status": "ativo", "valor": 168.08, "descricao": "Registro sintético de medico #5 (fábrica)", "origem": "synthetic", "projeto_id": "prj-77134c02b8"}, {"id": 6, "codigo": "MED-3939", "nome": "Fábio Medico", "status": "cancelado", "valor": 259.39, "descricao": "Registro sintético de medico #6 (fábrica)", "origem": "synthetic", "projeto_id": "prj-77134c02b8"}, {"id": 7, "codigo": "MED-9828", "nome": "Gisele Medico", "status": "ativo", "valor": 328.28, "descricao": "Registro sintético de medico #7 (fábrica)", "origem": "synthetic", "projeto_id": "prj-77134c02b8"}, {"id": 8, "codigo": "MED-3471", "nome": "Hugo Medico", "status": "cancelado", "valor": 404.71, "descricao": "Registro sintético de medico #8 (fábrica)", "origem": "synthetic", "projeto_id": "prj-77134c02b8"}], "horario": [{"id": 1, "codigo": "HOR-2954", "nome": "Ana Horario", "status": "concluido", "valor": 379.54, "descricao": "Registro sintético de horario #1 (fábrica)", "origem": "synthetic", "projeto_id": "prj-77134c02b8"}, {"id": 2, "codigo": "HOR-4669", "nome": "Bruno Horario", "status": "pendente", "valor": 216.69, "descricao": "Registro sintético de horario #2 (fábrica)", "origem": "synthetic", "projeto_id": "prj-77134c02b8"}, {"id": 3, "codigo": "HOR-7229", "nome": "Carla Horario", "status": "pendente", "valor": 422.29, "descricao": "Registro sintético de horario #3 (fábrica)", "origem": "synthetic", "projeto_id": "prj-77134c02b8"}, {"id": 4, "codigo": "HOR-2943", "nome": "Diego Horario", "status": "cancelado", "valor": 29.43, "descricao": "Registro sintético de horario #4 (fábrica)", "origem": "synthetic", "projeto_id": "prj-77134c02b8"}, {"id": 5, "codigo": "HOR-4645", "nome": "Elena Horario", "status": "pendente", "valor": 336.45, "descricao": "Registro sintético de horario #5 (fábrica)", "origem": "synthetic", "projeto_id": "prj-77134c02b8"}, {"id": 6, "codigo": "HOR-8385", "nome": "Fábio Horario", "status": "pendente", "valor": 323.85, "descricao": "Registro sintético de horario #6 (fábrica)", "origem": "synthetic", "projeto_id": "prj-77134c02b8"}, {"id": 7, "codigo": "HOR-1474", "nome": "Gisele Horario", "status": "concluido", "valor": 374.74, "descricao": "Registro sintético de horario #7 (fábrica)", "origem": "synthetic", "projeto_id": "prj-77134c02b8"}, {"id": 8, "codigo": "HOR-2924", "nome": "Hugo Horario", "status": "ativo", "valor": 329.24, "descricao": "Registro sintético de horario #8 (fábrica)", "origem": "synthetic", "projeto_id": "prj-77134c02b8"}], "especialidade": [{"id": 1, "codigo": "ESP-7306", "nome": "Ana Especialidade", "status": "concluido", "valor": 123.06, "descricao": "Registro sintético de especialidade #1 (fábrica)", "origem": "synthetic", "projeto_id": "prj-77134c02b8"}, {"id": 2, "codigo": "ESP-1536", "nome": "Bruno Especialidade", "status": "ativo", "valor": 215.36, "descricao": "Registro sintético de especialidade #2 (fábrica)", "origem": "synthetic", "projeto_id": "prj-77134c02b8"}, {"id": 3, "codigo": "ESP-2782", "nome": "Carla Especialidade", "status": "concluido", "valor": 197.82, "descricao": "Registro sintético de especialidade #3 (fábrica)", "origem": "synthetic", "projeto_id": "prj-77134c02b8"}, {"id": 4, "codigo": "ESP-4265", "nome": "Diego Especialidade", "status": "pendente", "valor": 182.65, "descricao": "Registro sintético de especialidade #4 (fábrica)", "origem": "synthetic", "projeto_id": "prj-77134c02b8"}, {"id": 5, "codigo": "ESP-2048", "nome": "Elena Especialidade", "status": "ativo", "valor": 460.48, "descricao": "Registro sintético de especialidade #5 (fábrica)", "origem": "synthetic", "projeto_id": "prj-77134c02b8"}, {"id": 6, "codigo": "ESP-2881", "nome": "Fábio Especialidade", "status": "pendente", "valor": 448.81, "descricao": "Registro sintético de especialidade #6 (fábrica)", "origem": "synthetic", "projeto_id": "prj-77134c02b8"}, {"id": 7, "codigo": "ESP-1671", "nome": "Gisele Especialidade", "status": "cancelado", "valor": 236.71, "descricao": "Registro sintético de especialidade #7 (fábrica)", "origem": "synthetic", "projeto_id": "prj-77134c02b8"}, {"id": 8, "codigo": "ESP-1841", "nome": "Hugo Especialidade", "status": "pendente", "valor": 268.41, "descricao": "Registro sintético de especialidade #8 (fábrica)", "origem": "synthetic", "projeto_id": "prj-77134c02b8"}]}''')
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
