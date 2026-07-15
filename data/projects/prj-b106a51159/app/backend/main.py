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

_SEED_EMBEDDED = json.loads(r'''{"consulta": [{"id": 1, "codigo": "CON-1800", "nome": "Ana Consulta", "status": "ativo", "valor": 448.0, "descricao": "Registro sintético de consulta #1 (fábrica)", "origem": "synthetic", "projeto_id": "prj-b106a51159"}, {"id": 2, "codigo": "CON-9286", "nome": "Bruno Consulta", "status": "concluido", "valor": 482.86, "descricao": "Registro sintético de consulta #2 (fábrica)", "origem": "synthetic", "projeto_id": "prj-b106a51159"}, {"id": 3, "codigo": "CON-9447", "nome": "Carla Consulta", "status": "cancelado", "valor": 194.47, "descricao": "Registro sintético de consulta #3 (fábrica)", "origem": "synthetic", "projeto_id": "prj-b106a51159"}, {"id": 4, "codigo": "CON-5732", "nome": "Diego Consulta", "status": "ativo", "valor": 87.32, "descricao": "Registro sintético de consulta #4 (fábrica)", "origem": "synthetic", "projeto_id": "prj-b106a51159"}, {"id": 5, "codigo": "CON-6987", "nome": "Elena Consulta", "status": "cancelado", "valor": 349.87, "descricao": "Registro sintético de consulta #5 (fábrica)", "origem": "synthetic", "projeto_id": "prj-b106a51159"}, {"id": 6, "codigo": "CON-6037", "nome": "Fábio Consulta", "status": "pendente", "valor": 150.37, "descricao": "Registro sintético de consulta #6 (fábrica)", "origem": "synthetic", "projeto_id": "prj-b106a51159"}, {"id": 7, "codigo": "CON-5145", "nome": "Gisele Consulta", "status": "pendente", "valor": 191.45, "descricao": "Registro sintético de consulta #7 (fábrica)", "origem": "synthetic", "projeto_id": "prj-b106a51159"}, {"id": 8, "codigo": "CON-8922", "nome": "Hugo Consulta", "status": "concluido", "valor": 149.22, "descricao": "Registro sintético de consulta #8 (fábrica)", "origem": "synthetic", "projeto_id": "prj-b106a51159"}], "paciente": [{"id": 1, "codigo": "PAC-6649", "nome": "Ana Paciente", "status": "pendente", "valor": 66.49, "descricao": "Registro sintético de paciente #1 (fábrica)", "origem": "synthetic", "projeto_id": "prj-b106a51159", "email": "ana.paciente1@exemplo.local", "papel": "operador"}, {"id": 2, "codigo": "PAC-9387", "nome": "Bruno Paciente", "status": "cancelado", "valor": 13.87, "descricao": "Registro sintético de paciente #2 (fábrica)", "origem": "synthetic", "projeto_id": "prj-b106a51159", "email": "bruno.paciente2@exemplo.local", "papel": "usuario"}, {"id": 3, "codigo": "PAC-8838", "nome": "Carla Paciente", "status": "concluido", "valor": 28.38, "descricao": "Registro sintético de paciente #3 (fábrica)", "origem": "synthetic", "projeto_id": "prj-b106a51159", "email": "carla.paciente3@exemplo.local", "papel": "gestor"}, {"id": 4, "codigo": "PAC-8200", "nome": "Diego Paciente", "status": "ativo", "valor": 82.0, "descricao": "Registro sintético de paciente #4 (fábrica)", "origem": "synthetic", "projeto_id": "prj-b106a51159", "email": "diego.paciente4@exemplo.local", "papel": "admin"}, {"id": 5, "codigo": "PAC-6095", "nome": "Elena Paciente", "status": "cancelado", "valor": 160.95, "descricao": "Registro sintético de paciente #5 (fábrica)", "origem": "synthetic", "projeto_id": "prj-b106a51159", "email": "elena.paciente5@exemplo.local", "papel": "usuario"}, {"id": 6, "codigo": "PAC-6828", "nome": "Fábio Paciente", "status": "ativo", "valor": 328.28, "descricao": "Registro sintético de paciente #6 (fábrica)", "origem": "synthetic", "projeto_id": "prj-b106a51159", "email": "fábio.paciente6@exemplo.local", "papel": "admin"}, {"id": 7, "codigo": "PAC-6904", "nome": "Gisele Paciente", "status": "ativo", "valor": 469.04, "descricao": "Registro sintético de paciente #7 (fábrica)", "origem": "synthetic", "projeto_id": "prj-b106a51159", "email": "gisele.paciente7@exemplo.local", "papel": "admin"}, {"id": 8, "codigo": "PAC-8229", "nome": "Hugo Paciente", "status": "pendente", "valor": 422.29, "descricao": "Registro sintético de paciente #8 (fábrica)", "origem": "synthetic", "projeto_id": "prj-b106a51159", "email": "hugo.paciente8@exemplo.local", "papel": "operador"}], "medico": [{"id": 1, "codigo": "MED-8523", "nome": "Ana Medico", "status": "cancelado", "valor": 135.23, "descricao": "Registro sintético de medico #1 (fábrica)", "origem": "synthetic", "projeto_id": "prj-b106a51159"}, {"id": 2, "codigo": "MED-8800", "nome": "Bruno Medico", "status": "ativo", "valor": 478.0, "descricao": "Registro sintético de medico #2 (fábrica)", "origem": "synthetic", "projeto_id": "prj-b106a51159"}, {"id": 3, "codigo": "MED-6601", "nome": "Carla Medico", "status": "pendente", "valor": 26.01, "descricao": "Registro sintético de medico #3 (fábrica)", "origem": "synthetic", "projeto_id": "prj-b106a51159"}, {"id": 4, "codigo": "MED-8341", "nome": "Diego Medico", "status": "pendente", "valor": 463.41, "descricao": "Registro sintético de medico #4 (fábrica)", "origem": "synthetic", "projeto_id": "prj-b106a51159"}, {"id": 5, "codigo": "MED-6133", "nome": "Elena Medico", "status": "pendente", "valor": 131.33, "descricao": "Registro sintético de medico #5 (fábrica)", "origem": "synthetic", "projeto_id": "prj-b106a51159"}, {"id": 6, "codigo": "MED-1656", "nome": "Fábio Medico", "status": "ativo", "valor": 376.56, "descricao": "Registro sintético de medico #6 (fábrica)", "origem": "synthetic", "projeto_id": "prj-b106a51159"}, {"id": 7, "codigo": "MED-4935", "nome": "Gisele Medico", "status": "cancelado", "valor": 329.35, "descricao": "Registro sintético de medico #7 (fábrica)", "origem": "synthetic", "projeto_id": "prj-b106a51159"}, {"id": 8, "codigo": "MED-6704", "nome": "Hugo Medico", "status": "ativo", "valor": 207.04, "descricao": "Registro sintético de medico #8 (fábrica)", "origem": "synthetic", "projeto_id": "prj-b106a51159"}], "horario": [{"id": 1, "codigo": "HOR-2930", "nome": "Ana Horario", "status": "concluido", "valor": 489.3, "descricao": "Registro sintético de horario #1 (fábrica)", "origem": "synthetic", "projeto_id": "prj-b106a51159"}, {"id": 2, "codigo": "HOR-4278", "nome": "Bruno Horario", "status": "concluido", "valor": 72.78, "descricao": "Registro sintético de horario #2 (fábrica)", "origem": "synthetic", "projeto_id": "prj-b106a51159"}, {"id": 3, "codigo": "HOR-1157", "nome": "Carla Horario", "status": "pendente", "valor": 251.57, "descricao": "Registro sintético de horario #3 (fábrica)", "origem": "synthetic", "projeto_id": "prj-b106a51159"}, {"id": 4, "codigo": "HOR-6421", "nome": "Diego Horario", "status": "pendente", "valor": 144.21, "descricao": "Registro sintético de horario #4 (fábrica)", "origem": "synthetic", "projeto_id": "prj-b106a51159"}, {"id": 5, "codigo": "HOR-9283", "nome": "Elena Horario", "status": "cancelado", "valor": 102.83, "descricao": "Registro sintético de horario #5 (fábrica)", "origem": "synthetic", "projeto_id": "prj-b106a51159"}, {"id": 6, "codigo": "HOR-5282", "nome": "Fábio Horario", "status": "concluido", "valor": 322.82, "descricao": "Registro sintético de horario #6 (fábrica)", "origem": "synthetic", "projeto_id": "prj-b106a51159"}, {"id": 7, "codigo": "HOR-4642", "nome": "Gisele Horario", "status": "concluido", "valor": 216.42, "descricao": "Registro sintético de horario #7 (fábrica)", "origem": "synthetic", "projeto_id": "prj-b106a51159"}, {"id": 8, "codigo": "HOR-6737", "nome": "Hugo Horario", "status": "pendente", "valor": 337.37, "descricao": "Registro sintético de horario #8 (fábrica)", "origem": "synthetic", "projeto_id": "prj-b106a51159"}], "especialidade": [{"id": 1, "codigo": "ESP-7524", "nome": "Ana Especialidade", "status": "ativo", "valor": 105.24, "descricao": "Registro sintético de especialidade #1 (fábrica)", "origem": "synthetic", "projeto_id": "prj-b106a51159"}, {"id": 2, "codigo": "ESP-9604", "nome": "Bruno Especialidade", "status": "ativo", "valor": 316.04, "descricao": "Registro sintético de especialidade #2 (fábrica)", "origem": "synthetic", "projeto_id": "prj-b106a51159"}, {"id": 3, "codigo": "ESP-7767", "nome": "Carla Especialidade", "status": "cancelado", "valor": 307.67, "descricao": "Registro sintético de especialidade #3 (fábrica)", "origem": "synthetic", "projeto_id": "prj-b106a51159"}, {"id": 4, "codigo": "ESP-8720", "nome": "Diego Especialidade", "status": "ativo", "valor": 147.2, "descricao": "Registro sintético de especialidade #4 (fábrica)", "origem": "synthetic", "projeto_id": "prj-b106a51159"}, {"id": 5, "codigo": "ESP-9303", "nome": "Elena Especialidade", "status": "cancelado", "valor": 373.03, "descricao": "Registro sintético de especialidade #5 (fábrica)", "origem": "synthetic", "projeto_id": "prj-b106a51159"}, {"id": 6, "codigo": "ESP-8220", "nome": "Fábio Especialidade", "status": "ativo", "valor": 32.2, "descricao": "Registro sintético de especialidade #6 (fábrica)", "origem": "synthetic", "projeto_id": "prj-b106a51159"}, {"id": 7, "codigo": "ESP-7972", "nome": "Gisele Especialidade", "status": "ativo", "valor": 259.72, "descricao": "Registro sintético de especialidade #7 (fábrica)", "origem": "synthetic", "projeto_id": "prj-b106a51159"}, {"id": 8, "codigo": "ESP-7935", "nome": "Hugo Especialidade", "status": "cancelado", "valor": 279.35, "descricao": "Registro sintético de especialidade #8 (fábrica)", "origem": "synthetic", "projeto_id": "prj-b106a51159"}]}''')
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
