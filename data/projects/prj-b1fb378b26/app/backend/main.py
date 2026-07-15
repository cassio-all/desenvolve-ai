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

_SEED_EMBEDDED = json.loads(r'''{"consulta": [{"id": 1, "codigo": "CON-5698", "nome": "Ana Consulta", "status": "concluido", "valor": 316.98, "descricao": "Registro sintético de consulta #1 (fábrica)", "origem": "synthetic", "projeto_id": "prj-b1fb378b26"}, {"id": 2, "codigo": "CON-6551", "nome": "Bruno Consulta", "status": "cancelado", "valor": 115.51, "descricao": "Registro sintético de consulta #2 (fábrica)", "origem": "synthetic", "projeto_id": "prj-b1fb378b26"}, {"id": 3, "codigo": "CON-9129", "nome": "Carla Consulta", "status": "pendente", "valor": 231.29, "descricao": "Registro sintético de consulta #3 (fábrica)", "origem": "synthetic", "projeto_id": "prj-b1fb378b26"}, {"id": 4, "codigo": "CON-5692", "nome": "Diego Consulta", "status": "ativo", "valor": 326.92, "descricao": "Registro sintético de consulta #4 (fábrica)", "origem": "synthetic", "projeto_id": "prj-b1fb378b26"}, {"id": 5, "codigo": "CON-2761", "nome": "Elena Consulta", "status": "pendente", "valor": 267.61, "descricao": "Registro sintético de consulta #5 (fábrica)", "origem": "synthetic", "projeto_id": "prj-b1fb378b26"}, {"id": 6, "codigo": "CON-4654", "nome": "Fábio Consulta", "status": "concluido", "valor": 406.54, "descricao": "Registro sintético de consulta #6 (fábrica)", "origem": "synthetic", "projeto_id": "prj-b1fb378b26"}, {"id": 7, "codigo": "CON-9482", "nome": "Gisele Consulta", "status": "concluido", "valor": 34.82, "descricao": "Registro sintético de consulta #7 (fábrica)", "origem": "synthetic", "projeto_id": "prj-b1fb378b26"}, {"id": 8, "codigo": "CON-7133", "nome": "Hugo Consulta", "status": "pendente", "valor": 91.33, "descricao": "Registro sintético de consulta #8 (fábrica)", "origem": "synthetic", "projeto_id": "prj-b1fb378b26"}], "paciente": [{"id": 1, "codigo": "PAC-6516", "nome": "Ana Paciente", "status": "ativo", "valor": 55.16, "descricao": "Registro sintético de paciente #1 (fábrica)", "origem": "synthetic", "projeto_id": "prj-b1fb378b26", "email": "ana.paciente1@exemplo.local", "papel": "admin"}, {"id": 2, "codigo": "PAC-2103", "nome": "Bruno Paciente", "status": "cancelado", "valor": 371.03, "descricao": "Registro sintético de paciente #2 (fábrica)", "origem": "synthetic", "projeto_id": "prj-b1fb378b26", "email": "bruno.paciente2@exemplo.local", "papel": "usuario"}, {"id": 3, "codigo": "PAC-3529", "nome": "Carla Paciente", "status": "pendente", "valor": 505.29, "descricao": "Registro sintético de paciente #3 (fábrica)", "origem": "synthetic", "projeto_id": "prj-b1fb378b26", "email": "carla.paciente3@exemplo.local", "papel": "operador"}, {"id": 4, "codigo": "PAC-1075", "nome": "Diego Paciente", "status": "cancelado", "valor": 290.75, "descricao": "Registro sintético de paciente #4 (fábrica)", "origem": "synthetic", "projeto_id": "prj-b1fb378b26", "email": "diego.paciente4@exemplo.local", "papel": "usuario"}, {"id": 5, "codigo": "PAC-1000", "nome": "Elena Paciente", "status": "ativo", "valor": 440.0, "descricao": "Registro sintético de paciente #5 (fábrica)", "origem": "synthetic", "projeto_id": "prj-b1fb378b26", "email": "elena.paciente5@exemplo.local", "papel": "admin"}, {"id": 6, "codigo": "PAC-8243", "nome": "Fábio Paciente", "status": "cancelado", "valor": 452.43, "descricao": "Registro sintético de paciente #6 (fábrica)", "origem": "synthetic", "projeto_id": "prj-b1fb378b26", "email": "fábio.paciente6@exemplo.local", "papel": "usuario"}, {"id": 7, "codigo": "PAC-5958", "nome": "Gisele Paciente", "status": "concluido", "valor": 19.58, "descricao": "Registro sintético de paciente #7 (fábrica)", "origem": "synthetic", "projeto_id": "prj-b1fb378b26", "email": "gisele.paciente7@exemplo.local", "papel": "gestor"}, {"id": 8, "codigo": "PAC-9736", "nome": "Hugo Paciente", "status": "ativo", "valor": 217.36, "descricao": "Registro sintético de paciente #8 (fábrica)", "origem": "synthetic", "projeto_id": "prj-b1fb378b26", "email": "hugo.paciente8@exemplo.local", "papel": "admin"}], "medico": [{"id": 1, "codigo": "MED-9042", "nome": "Ana Medico", "status": "concluido", "valor": 30.42, "descricao": "Registro sintético de medico #1 (fábrica)", "origem": "synthetic", "projeto_id": "prj-b1fb378b26"}, {"id": 2, "codigo": "MED-3276", "nome": "Bruno Medico", "status": "ativo", "valor": 172.76, "descricao": "Registro sintético de medico #2 (fábrica)", "origem": "synthetic", "projeto_id": "prj-b1fb378b26"}, {"id": 3, "codigo": "MED-3143", "nome": "Carla Medico", "status": "cancelado", "valor": 431.43, "descricao": "Registro sintético de medico #3 (fábrica)", "origem": "synthetic", "projeto_id": "prj-b1fb378b26"}, {"id": 4, "codigo": "MED-4397", "nome": "Diego Medico", "status": "pendente", "valor": 223.97, "descricao": "Registro sintético de medico #4 (fábrica)", "origem": "synthetic", "projeto_id": "prj-b1fb378b26"}, {"id": 5, "codigo": "MED-2480", "nome": "Elena Medico", "status": "ativo", "valor": 244.8, "descricao": "Registro sintético de medico #5 (fábrica)", "origem": "synthetic", "projeto_id": "prj-b1fb378b26"}, {"id": 6, "codigo": "MED-3612", "nome": "Fábio Medico", "status": "ativo", "valor": 476.12, "descricao": "Registro sintético de medico #6 (fábrica)", "origem": "synthetic", "projeto_id": "prj-b1fb378b26"}, {"id": 7, "codigo": "MED-5435", "nome": "Gisele Medico", "status": "cancelado", "valor": 324.35, "descricao": "Registro sintético de medico #7 (fábrica)", "origem": "synthetic", "projeto_id": "prj-b1fb378b26"}, {"id": 8, "codigo": "MED-2795", "nome": "Hugo Medico", "status": "cancelado", "valor": 387.95, "descricao": "Registro sintético de medico #8 (fábrica)", "origem": "synthetic", "projeto_id": "prj-b1fb378b26"}], "horario": [{"id": 1, "codigo": "HOR-3947", "nome": "Ana Horario", "status": "cancelado", "valor": 219.47, "descricao": "Registro sintético de horario #1 (fábrica)", "origem": "synthetic", "projeto_id": "prj-b1fb378b26"}, {"id": 2, "codigo": "HOR-4871", "nome": "Bruno Horario", "status": "cancelado", "valor": 98.71, "descricao": "Registro sintético de horario #2 (fábrica)", "origem": "synthetic", "projeto_id": "prj-b1fb378b26"}, {"id": 3, "codigo": "HOR-7562", "nome": "Carla Horario", "status": "concluido", "valor": 505.62, "descricao": "Registro sintético de horario #3 (fábrica)", "origem": "synthetic", "projeto_id": "prj-b1fb378b26"}, {"id": 4, "codigo": "HOR-8353", "nome": "Diego Horario", "status": "pendente", "valor": 23.53, "descricao": "Registro sintético de horario #4 (fábrica)", "origem": "synthetic", "projeto_id": "prj-b1fb378b26"}, {"id": 5, "codigo": "HOR-7767", "nome": "Elena Horario", "status": "cancelado", "valor": 67.67, "descricao": "Registro sintético de horario #5 (fábrica)", "origem": "synthetic", "projeto_id": "prj-b1fb378b26"}, {"id": 6, "codigo": "HOR-8394", "nome": "Fábio Horario", "status": "concluido", "valor": 253.94, "descricao": "Registro sintético de horario #6 (fábrica)", "origem": "synthetic", "projeto_id": "prj-b1fb378b26"}, {"id": 7, "codigo": "HOR-7245", "nome": "Gisele Horario", "status": "pendente", "valor": 162.45, "descricao": "Registro sintético de horario #7 (fábrica)", "origem": "synthetic", "projeto_id": "prj-b1fb378b26"}, {"id": 8, "codigo": "HOR-9635", "nome": "Hugo Horario", "status": "cancelado", "valor": 356.35, "descricao": "Registro sintético de horario #8 (fábrica)", "origem": "synthetic", "projeto_id": "prj-b1fb378b26"}], "especialidade": [{"id": 1, "codigo": "ESP-3043", "nome": "Ana Especialidade", "status": "cancelado", "valor": 70.43, "descricao": "Registro sintético de especialidade #1 (fábrica)", "origem": "synthetic", "projeto_id": "prj-b1fb378b26"}, {"id": 2, "codigo": "ESP-1690", "nome": "Bruno Especialidade", "status": "concluido", "valor": 106.9, "descricao": "Registro sintético de especialidade #2 (fábrica)", "origem": "synthetic", "projeto_id": "prj-b1fb378b26"}, {"id": 3, "codigo": "ESP-7907", "nome": "Carla Especialidade", "status": "cancelado", "valor": 369.07, "descricao": "Registro sintético de especialidade #3 (fábrica)", "origem": "synthetic", "projeto_id": "prj-b1fb378b26"}, {"id": 4, "codigo": "ESP-1374", "nome": "Diego Especialidade", "status": "concluido", "valor": 33.74, "descricao": "Registro sintético de especialidade #4 (fábrica)", "origem": "synthetic", "projeto_id": "prj-b1fb378b26"}, {"id": 5, "codigo": "ESP-3073", "nome": "Elena Especialidade", "status": "pendente", "valor": 390.73, "descricao": "Registro sintético de especialidade #5 (fábrica)", "origem": "synthetic", "projeto_id": "prj-b1fb378b26"}, {"id": 6, "codigo": "ESP-8906", "nome": "Fábio Especialidade", "status": "concluido", "valor": 229.06, "descricao": "Registro sintético de especialidade #6 (fábrica)", "origem": "synthetic", "projeto_id": "prj-b1fb378b26"}, {"id": 7, "codigo": "ESP-5443", "nome": "Gisele Especialidade", "status": "cancelado", "valor": 224.43, "descricao": "Registro sintético de especialidade #7 (fábrica)", "origem": "synthetic", "projeto_id": "prj-b1fb378b26"}, {"id": 8, "codigo": "ESP-6815", "nome": "Hugo Especialidade", "status": "cancelado", "valor": 68.15, "descricao": "Registro sintético de especialidade #8 (fábrica)", "origem": "synthetic", "projeto_id": "prj-b1fb378b26"}]}''')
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
