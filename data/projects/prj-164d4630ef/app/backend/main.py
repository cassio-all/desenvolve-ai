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

_SEED_EMBEDDED = json.loads(r'''{"consulta": [{"id": 1, "codigo": "CON-7940", "nome": "Ana Consulta", "status": "ativo", "valor": 389.4, "descricao": "Registro sintético de consulta #1 (fábrica)", "origem": "synthetic", "projeto_id": "prj-164d4630ef"}, {"id": 2, "codigo": "CON-2956", "nome": "Bruno Consulta", "status": "ativo", "valor": 419.56, "descricao": "Registro sintético de consulta #2 (fábrica)", "origem": "synthetic", "projeto_id": "prj-164d4630ef"}, {"id": 3, "codigo": "CON-4506", "nome": "Carla Consulta", "status": "concluido", "valor": 435.06, "descricao": "Registro sintético de consulta #3 (fábrica)", "origem": "synthetic", "projeto_id": "prj-164d4630ef"}, {"id": 4, "codigo": "CON-6320", "nome": "Diego Consulta", "status": "ativo", "valor": 323.2, "descricao": "Registro sintético de consulta #4 (fábrica)", "origem": "synthetic", "projeto_id": "prj-164d4630ef"}, {"id": 5, "codigo": "CON-6604", "nome": "Elena Consulta", "status": "ativo", "valor": 366.04, "descricao": "Registro sintético de consulta #5 (fábrica)", "origem": "synthetic", "projeto_id": "prj-164d4630ef"}, {"id": 6, "codigo": "CON-5458", "nome": "Fábio Consulta", "status": "concluido", "valor": 244.58, "descricao": "Registro sintético de consulta #6 (fábrica)", "origem": "synthetic", "projeto_id": "prj-164d4630ef"}, {"id": 7, "codigo": "CON-7696", "nome": "Gisele Consulta", "status": "ativo", "valor": 356.96, "descricao": "Registro sintético de consulta #7 (fábrica)", "origem": "synthetic", "projeto_id": "prj-164d4630ef"}, {"id": 8, "codigo": "CON-6023", "nome": "Hugo Consulta", "status": "cancelado", "valor": 120.23, "descricao": "Registro sintético de consulta #8 (fábrica)", "origem": "synthetic", "projeto_id": "prj-164d4630ef"}], "paciente": [{"id": 1, "codigo": "PAC-3824", "nome": "Ana Paciente", "status": "ativo", "valor": 238.24, "descricao": "Registro sintético de paciente #1 (fábrica)", "origem": "synthetic", "projeto_id": "prj-164d4630ef", "email": "ana.paciente1@exemplo.local", "papel": "admin"}, {"id": 2, "codigo": "PAC-8859", "nome": "Bruno Paciente", "status": "cancelado", "valor": 238.59, "descricao": "Registro sintético de paciente #2 (fábrica)", "origem": "synthetic", "projeto_id": "prj-164d4630ef", "email": "bruno.paciente2@exemplo.local", "papel": "usuario"}, {"id": 3, "codigo": "PAC-7152", "nome": "Carla Paciente", "status": "ativo", "valor": 171.52, "descricao": "Registro sintético de paciente #3 (fábrica)", "origem": "synthetic", "projeto_id": "prj-164d4630ef", "email": "carla.paciente3@exemplo.local", "papel": "admin"}, {"id": 4, "codigo": "PAC-6835", "nome": "Diego Paciente", "status": "cancelado", "valor": 308.35, "descricao": "Registro sintético de paciente #4 (fábrica)", "origem": "synthetic", "projeto_id": "prj-164d4630ef", "email": "diego.paciente4@exemplo.local", "papel": "usuario"}, {"id": 5, "codigo": "PAC-9484", "nome": "Elena Paciente", "status": "ativo", "valor": 304.84, "descricao": "Registro sintético de paciente #5 (fábrica)", "origem": "synthetic", "projeto_id": "prj-164d4630ef", "email": "elena.paciente5@exemplo.local", "papel": "admin"}, {"id": 6, "codigo": "PAC-8757", "nome": "Fábio Paciente", "status": "pendente", "valor": 147.57, "descricao": "Registro sintético de paciente #6 (fábrica)", "origem": "synthetic", "projeto_id": "prj-164d4630ef", "email": "fábio.paciente6@exemplo.local", "papel": "operador"}, {"id": 7, "codigo": "PAC-7087", "nome": "Gisele Paciente", "status": "cancelado", "valor": 500.87, "descricao": "Registro sintético de paciente #7 (fábrica)", "origem": "synthetic", "projeto_id": "prj-164d4630ef", "email": "gisele.paciente7@exemplo.local", "papel": "usuario"}, {"id": 8, "codigo": "PAC-7875", "nome": "Hugo Paciente", "status": "cancelado", "valor": 78.75, "descricao": "Registro sintético de paciente #8 (fábrica)", "origem": "synthetic", "projeto_id": "prj-164d4630ef", "email": "hugo.paciente8@exemplo.local", "papel": "usuario"}], "medico": [{"id": 1, "codigo": "MED-2938", "nome": "Ana Medico", "status": "concluido", "valor": 169.38, "descricao": "Registro sintético de medico #1 (fábrica)", "origem": "synthetic", "projeto_id": "prj-164d4630ef"}, {"id": 2, "codigo": "MED-3399", "nome": "Bruno Medico", "status": "cancelado", "valor": 453.99, "descricao": "Registro sintético de medico #2 (fábrica)", "origem": "synthetic", "projeto_id": "prj-164d4630ef"}, {"id": 3, "codigo": "MED-2962", "nome": "Carla Medico", "status": "concluido", "valor": 319.62, "descricao": "Registro sintético de medico #3 (fábrica)", "origem": "synthetic", "projeto_id": "prj-164d4630ef"}, {"id": 4, "codigo": "MED-4153", "nome": "Diego Medico", "status": "pendente", "valor": 91.53, "descricao": "Registro sintético de medico #4 (fábrica)", "origem": "synthetic", "projeto_id": "prj-164d4630ef"}, {"id": 5, "codigo": "MED-5250", "nome": "Elena Medico", "status": "concluido", "valor": 402.5, "descricao": "Registro sintético de medico #5 (fábrica)", "origem": "synthetic", "projeto_id": "prj-164d4630ef"}, {"id": 6, "codigo": "MED-1702", "nome": "Fábio Medico", "status": "concluido", "valor": 287.02, "descricao": "Registro sintético de medico #6 (fábrica)", "origem": "synthetic", "projeto_id": "prj-164d4630ef"}, {"id": 7, "codigo": "MED-6588", "nome": "Gisele Medico", "status": "ativo", "valor": 225.88, "descricao": "Registro sintético de medico #7 (fábrica)", "origem": "synthetic", "projeto_id": "prj-164d4630ef"}, {"id": 8, "codigo": "MED-2291", "nome": "Hugo Medico", "status": "cancelado", "valor": 462.91, "descricao": "Registro sintético de medico #8 (fábrica)", "origem": "synthetic", "projeto_id": "prj-164d4630ef"}], "horario": [{"id": 1, "codigo": "HOR-2767", "nome": "Ana Horario", "status": "cancelado", "valor": 297.67, "descricao": "Registro sintético de horario #1 (fábrica)", "origem": "synthetic", "projeto_id": "prj-164d4630ef"}, {"id": 2, "codigo": "HOR-9561", "nome": "Bruno Horario", "status": "pendente", "valor": 185.61, "descricao": "Registro sintético de horario #2 (fábrica)", "origem": "synthetic", "projeto_id": "prj-164d4630ef"}, {"id": 3, "codigo": "HOR-1800", "nome": "Carla Horario", "status": "ativo", "valor": 18.0, "descricao": "Registro sintético de horario #3 (fábrica)", "origem": "synthetic", "projeto_id": "prj-164d4630ef"}, {"id": 4, "codigo": "HOR-6736", "nome": "Diego Horario", "status": "ativo", "valor": 157.36, "descricao": "Registro sintético de horario #4 (fábrica)", "origem": "synthetic", "projeto_id": "prj-164d4630ef"}, {"id": 5, "codigo": "HOR-6766", "nome": "Elena Horario", "status": "concluido", "valor": 227.66, "descricao": "Registro sintético de horario #5 (fábrica)", "origem": "synthetic", "projeto_id": "prj-164d4630ef"}, {"id": 6, "codigo": "HOR-4614", "nome": "Fábio Horario", "status": "concluido", "valor": 146.14, "descricao": "Registro sintético de horario #6 (fábrica)", "origem": "synthetic", "projeto_id": "prj-164d4630ef"}, {"id": 7, "codigo": "HOR-9430", "nome": "Gisele Horario", "status": "concluido", "valor": 294.3, "descricao": "Registro sintético de horario #7 (fábrica)", "origem": "synthetic", "projeto_id": "prj-164d4630ef"}, {"id": 8, "codigo": "HOR-5579", "nome": "Hugo Horario", "status": "cancelado", "valor": 215.79, "descricao": "Registro sintético de horario #8 (fábrica)", "origem": "synthetic", "projeto_id": "prj-164d4630ef"}], "especialidade": [{"id": 1, "codigo": "ESP-4781", "nome": "Ana Especialidade", "status": "pendente", "valor": 197.81, "descricao": "Registro sintético de especialidade #1 (fábrica)", "origem": "synthetic", "projeto_id": "prj-164d4630ef"}, {"id": 2, "codigo": "ESP-8839", "nome": "Bruno Especialidade", "status": "cancelado", "valor": 128.39, "descricao": "Registro sintético de especialidade #2 (fábrica)", "origem": "synthetic", "projeto_id": "prj-164d4630ef"}, {"id": 3, "codigo": "ESP-6588", "nome": "Carla Especialidade", "status": "ativo", "valor": 15.88, "descricao": "Registro sintético de especialidade #3 (fábrica)", "origem": "synthetic", "projeto_id": "prj-164d4630ef"}, {"id": 4, "codigo": "ESP-6418", "nome": "Diego Especialidade", "status": "concluido", "valor": 464.18, "descricao": "Registro sintético de especialidade #4 (fábrica)", "origem": "synthetic", "projeto_id": "prj-164d4630ef"}, {"id": 5, "codigo": "ESP-4835", "nome": "Elena Especialidade", "status": "cancelado", "valor": 138.35, "descricao": "Registro sintético de especialidade #5 (fábrica)", "origem": "synthetic", "projeto_id": "prj-164d4630ef"}, {"id": 6, "codigo": "ESP-5028", "nome": "Fábio Especialidade", "status": "ativo", "valor": 50.28, "descricao": "Registro sintético de especialidade #6 (fábrica)", "origem": "synthetic", "projeto_id": "prj-164d4630ef"}, {"id": 7, "codigo": "ESP-3532", "nome": "Gisele Especialidade", "status": "ativo", "valor": 355.32, "descricao": "Registro sintético de especialidade #7 (fábrica)", "origem": "synthetic", "projeto_id": "prj-164d4630ef"}, {"id": 8, "codigo": "ESP-8525", "nome": "Hugo Especialidade", "status": "pendente", "valor": 125.25, "descricao": "Registro sintético de especialidade #8 (fábrica)", "origem": "synthetic", "projeto_id": "prj-164d4630ef"}]}''')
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
