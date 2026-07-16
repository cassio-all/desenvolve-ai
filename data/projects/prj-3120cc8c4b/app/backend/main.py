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

_SEED_EMBEDDED = json.loads(r'''{"consulta": [{"id": 1, "codigo": "CON-4948", "nome": "Ana Consulta", "status": "ativo", "valor": 259.48, "descricao": "Registro sintético de consulta #1 (fábrica)", "origem": "synthetic", "projeto_id": "prj-3120cc8c4b"}, {"id": 2, "codigo": "CON-5513", "nome": "Bruno Consulta", "status": "pendente", "valor": 485.13, "descricao": "Registro sintético de consulta #2 (fábrica)", "origem": "synthetic", "projeto_id": "prj-3120cc8c4b"}, {"id": 3, "codigo": "CON-9500", "nome": "Carla Consulta", "status": "ativo", "valor": 115.0, "descricao": "Registro sintético de consulta #3 (fábrica)", "origem": "synthetic", "projeto_id": "prj-3120cc8c4b"}, {"id": 4, "codigo": "CON-7722", "nome": "Diego Consulta", "status": "concluido", "valor": 117.22, "descricao": "Registro sintético de consulta #4 (fábrica)", "origem": "synthetic", "projeto_id": "prj-3120cc8c4b"}, {"id": 5, "codigo": "CON-9571", "nome": "Elena Consulta", "status": "cancelado", "valor": 55.71, "descricao": "Registro sintético de consulta #5 (fábrica)", "origem": "synthetic", "projeto_id": "prj-3120cc8c4b"}, {"id": 6, "codigo": "CON-6391", "nome": "Fábio Consulta", "status": "cancelado", "valor": 303.91, "descricao": "Registro sintético de consulta #6 (fábrica)", "origem": "synthetic", "projeto_id": "prj-3120cc8c4b"}, {"id": 7, "codigo": "CON-7057", "nome": "Gisele Consulta", "status": "pendente", "valor": 360.57, "descricao": "Registro sintético de consulta #7 (fábrica)", "origem": "synthetic", "projeto_id": "prj-3120cc8c4b"}, {"id": 8, "codigo": "CON-7991", "nome": "Hugo Consulta", "status": "cancelado", "valor": 409.91, "descricao": "Registro sintético de consulta #8 (fábrica)", "origem": "synthetic", "projeto_id": "prj-3120cc8c4b"}], "paciente": [{"id": 1, "codigo": "PAC-9681", "nome": "Ana Paciente", "status": "pendente", "valor": 476.81, "descricao": "Registro sintético de paciente #1 (fábrica)", "origem": "synthetic", "projeto_id": "prj-3120cc8c4b", "email": "ana.paciente1@exemplo.local", "papel": "operador"}, {"id": 2, "codigo": "PAC-9157", "nome": "Bruno Paciente", "status": "pendente", "valor": 421.57, "descricao": "Registro sintético de paciente #2 (fábrica)", "origem": "synthetic", "projeto_id": "prj-3120cc8c4b", "email": "bruno.paciente2@exemplo.local", "papel": "operador"}, {"id": 3, "codigo": "PAC-5097", "nome": "Carla Paciente", "status": "pendente", "valor": 270.97, "descricao": "Registro sintético de paciente #3 (fábrica)", "origem": "synthetic", "projeto_id": "prj-3120cc8c4b", "email": "carla.paciente3@exemplo.local", "papel": "operador"}, {"id": 4, "codigo": "PAC-8095", "nome": "Diego Paciente", "status": "cancelado", "valor": 440.95, "descricao": "Registro sintético de paciente #4 (fábrica)", "origem": "synthetic", "projeto_id": "prj-3120cc8c4b", "email": "diego.paciente4@exemplo.local", "papel": "usuario"}, {"id": 5, "codigo": "PAC-2381", "nome": "Elena Paciente", "status": "pendente", "valor": 463.81, "descricao": "Registro sintético de paciente #5 (fábrica)", "origem": "synthetic", "projeto_id": "prj-3120cc8c4b", "email": "elena.paciente5@exemplo.local", "papel": "operador"}, {"id": 6, "codigo": "PAC-9086", "nome": "Fábio Paciente", "status": "concluido", "valor": 30.86, "descricao": "Registro sintético de paciente #6 (fábrica)", "origem": "synthetic", "projeto_id": "prj-3120cc8c4b", "email": "fábio.paciente6@exemplo.local", "papel": "gestor"}, {"id": 7, "codigo": "PAC-3070", "nome": "Gisele Paciente", "status": "concluido", "valor": 40.7, "descricao": "Registro sintético de paciente #7 (fábrica)", "origem": "synthetic", "projeto_id": "prj-3120cc8c4b", "email": "gisele.paciente7@exemplo.local", "papel": "gestor"}, {"id": 8, "codigo": "PAC-5174", "nome": "Hugo Paciente", "status": "concluido", "valor": 381.74, "descricao": "Registro sintético de paciente #8 (fábrica)", "origem": "synthetic", "projeto_id": "prj-3120cc8c4b", "email": "hugo.paciente8@exemplo.local", "papel": "gestor"}], "medico": [{"id": 1, "codigo": "MED-8367", "nome": "Ana Medico", "status": "cancelado", "valor": 453.67, "descricao": "Registro sintético de medico #1 (fábrica)", "origem": "synthetic", "projeto_id": "prj-3120cc8c4b"}, {"id": 2, "codigo": "MED-7780", "nome": "Bruno Medico", "status": "ativo", "valor": 187.8, "descricao": "Registro sintético de medico #2 (fábrica)", "origem": "synthetic", "projeto_id": "prj-3120cc8c4b"}, {"id": 3, "codigo": "MED-7797", "nome": "Carla Medico", "status": "pendente", "valor": 207.97, "descricao": "Registro sintético de medico #3 (fábrica)", "origem": "synthetic", "projeto_id": "prj-3120cc8c4b"}, {"id": 4, "codigo": "MED-2959", "nome": "Diego Medico", "status": "cancelado", "valor": 299.59, "descricao": "Registro sintético de medico #4 (fábrica)", "origem": "synthetic", "projeto_id": "prj-3120cc8c4b"}, {"id": 5, "codigo": "MED-8835", "nome": "Elena Medico", "status": "cancelado", "valor": 208.35, "descricao": "Registro sintético de medico #5 (fábrica)", "origem": "synthetic", "projeto_id": "prj-3120cc8c4b"}, {"id": 6, "codigo": "MED-3115", "nome": "Fábio Medico", "status": "cancelado", "valor": 11.15, "descricao": "Registro sintético de medico #6 (fábrica)", "origem": "synthetic", "projeto_id": "prj-3120cc8c4b"}, {"id": 7, "codigo": "MED-5949", "nome": "Gisele Medico", "status": "pendente", "valor": 499.49, "descricao": "Registro sintético de medico #7 (fábrica)", "origem": "synthetic", "projeto_id": "prj-3120cc8c4b"}, {"id": 8, "codigo": "MED-9487", "nome": "Hugo Medico", "status": "cancelado", "valor": 504.87, "descricao": "Registro sintético de medico #8 (fábrica)", "origem": "synthetic", "projeto_id": "prj-3120cc8c4b"}], "horario": [{"id": 1, "codigo": "HOR-2928", "nome": "Ana Horario", "status": "ativo", "valor": 79.28, "descricao": "Registro sintético de horario #1 (fábrica)", "origem": "synthetic", "projeto_id": "prj-3120cc8c4b"}, {"id": 2, "codigo": "HOR-4290", "nome": "Bruno Horario", "status": "concluido", "valor": 422.9, "descricao": "Registro sintético de horario #2 (fábrica)", "origem": "synthetic", "projeto_id": "prj-3120cc8c4b"}, {"id": 3, "codigo": "HOR-8720", "nome": "Carla Horario", "status": "ativo", "valor": 57.2, "descricao": "Registro sintético de horario #3 (fábrica)", "origem": "synthetic", "projeto_id": "prj-3120cc8c4b"}, {"id": 4, "codigo": "HOR-7939", "nome": "Diego Horario", "status": "cancelado", "valor": 19.39, "descricao": "Registro sintético de horario #4 (fábrica)", "origem": "synthetic", "projeto_id": "prj-3120cc8c4b"}, {"id": 5, "codigo": "HOR-9785", "nome": "Elena Horario", "status": "pendente", "valor": 197.85, "descricao": "Registro sintético de horario #5 (fábrica)", "origem": "synthetic", "projeto_id": "prj-3120cc8c4b"}, {"id": 6, "codigo": "HOR-8048", "nome": "Fábio Horario", "status": "ativo", "valor": 250.48, "descricao": "Registro sintético de horario #6 (fábrica)", "origem": "synthetic", "projeto_id": "prj-3120cc8c4b"}, {"id": 7, "codigo": "HOR-2388", "nome": "Gisele Horario", "status": "ativo", "valor": 163.88, "descricao": "Registro sintético de horario #7 (fábrica)", "origem": "synthetic", "projeto_id": "prj-3120cc8c4b"}, {"id": 8, "codigo": "HOR-2629", "nome": "Hugo Horario", "status": "pendente", "valor": 386.29, "descricao": "Registro sintético de horario #8 (fábrica)", "origem": "synthetic", "projeto_id": "prj-3120cc8c4b"}], "especialidade": [{"id": 1, "codigo": "ESP-5946", "nome": "Ana Especialidade", "status": "concluido", "valor": 209.46, "descricao": "Registro sintético de especialidade #1 (fábrica)", "origem": "synthetic", "projeto_id": "prj-3120cc8c4b"}, {"id": 2, "codigo": "ESP-5918", "nome": "Bruno Especialidade", "status": "concluido", "valor": 469.18, "descricao": "Registro sintético de especialidade #2 (fábrica)", "origem": "synthetic", "projeto_id": "prj-3120cc8c4b"}, {"id": 3, "codigo": "ESP-6532", "nome": "Carla Especialidade", "status": "ativo", "valor": 355.32, "descricao": "Registro sintético de especialidade #3 (fábrica)", "origem": "synthetic", "projeto_id": "prj-3120cc8c4b"}, {"id": 4, "codigo": "ESP-2227", "nome": "Diego Especialidade", "status": "cancelado", "valor": 482.27, "descricao": "Registro sintético de especialidade #4 (fábrica)", "origem": "synthetic", "projeto_id": "prj-3120cc8c4b"}, {"id": 5, "codigo": "ESP-9421", "nome": "Elena Especialidade", "status": "pendente", "valor": 54.21, "descricao": "Registro sintético de especialidade #5 (fábrica)", "origem": "synthetic", "projeto_id": "prj-3120cc8c4b"}, {"id": 6, "codigo": "ESP-7578", "nome": "Fábio Especialidade", "status": "concluido", "valor": 175.78, "descricao": "Registro sintético de especialidade #6 (fábrica)", "origem": "synthetic", "projeto_id": "prj-3120cc8c4b"}, {"id": 7, "codigo": "ESP-3139", "nome": "Gisele Especialidade", "status": "cancelado", "valor": 501.39, "descricao": "Registro sintético de especialidade #7 (fábrica)", "origem": "synthetic", "projeto_id": "prj-3120cc8c4b"}, {"id": 8, "codigo": "ESP-3237", "nome": "Hugo Especialidade", "status": "pendente", "valor": 202.37, "descricao": "Registro sintético de especialidade #8 (fábrica)", "origem": "synthetic", "projeto_id": "prj-3120cc8c4b"}]}''')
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
