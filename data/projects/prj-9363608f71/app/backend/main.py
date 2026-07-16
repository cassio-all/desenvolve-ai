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

_SEED_EMBEDDED = json.loads(r'''{"consulta": [{"id": 1, "codigo": "CON-5299", "nome": "Ana Consulta", "status": "cancelado", "valor": 272.99, "descricao": "Registro sintético de consulta #1 (fábrica)", "origem": "synthetic", "projeto_id": "prj-9363608f71"}, {"id": 2, "codigo": "CON-9718", "nome": "Bruno Consulta", "status": "concluido", "valor": 397.18, "descricao": "Registro sintético de consulta #2 (fábrica)", "origem": "synthetic", "projeto_id": "prj-9363608f71"}, {"id": 3, "codigo": "CON-8011", "nome": "Carla Consulta", "status": "cancelado", "valor": 200.11, "descricao": "Registro sintético de consulta #3 (fábrica)", "origem": "synthetic", "projeto_id": "prj-9363608f71"}, {"id": 4, "codigo": "CON-9544", "nome": "Diego Consulta", "status": "ativo", "valor": 495.44, "descricao": "Registro sintético de consulta #4 (fábrica)", "origem": "synthetic", "projeto_id": "prj-9363608f71"}, {"id": 5, "codigo": "CON-5183", "nome": "Elena Consulta", "status": "cancelado", "valor": 261.83, "descricao": "Registro sintético de consulta #5 (fábrica)", "origem": "synthetic", "projeto_id": "prj-9363608f71"}, {"id": 6, "codigo": "CON-9479", "nome": "Fábio Consulta", "status": "cancelado", "valor": 314.79, "descricao": "Registro sintético de consulta #6 (fábrica)", "origem": "synthetic", "projeto_id": "prj-9363608f71"}, {"id": 7, "codigo": "CON-6622", "nome": "Gisele Consulta", "status": "concluido", "valor": 146.22, "descricao": "Registro sintético de consulta #7 (fábrica)", "origem": "synthetic", "projeto_id": "prj-9363608f71"}, {"id": 8, "codigo": "CON-8380", "nome": "Hugo Consulta", "status": "ativo", "valor": 403.8, "descricao": "Registro sintético de consulta #8 (fábrica)", "origem": "synthetic", "projeto_id": "prj-9363608f71"}], "paciente": [{"id": 1, "codigo": "PAC-8371", "nome": "Ana Paciente", "status": "cancelado", "valor": 263.71, "descricao": "Registro sintético de paciente #1 (fábrica)", "origem": "synthetic", "projeto_id": "prj-9363608f71", "email": "ana.paciente1@exemplo.local", "papel": "usuario"}, {"id": 2, "codigo": "PAC-4334", "nome": "Bruno Paciente", "status": "concluido", "valor": 303.34, "descricao": "Registro sintético de paciente #2 (fábrica)", "origem": "synthetic", "projeto_id": "prj-9363608f71", "email": "bruno.paciente2@exemplo.local", "papel": "gestor"}, {"id": 3, "codigo": "PAC-1537", "nome": "Carla Paciente", "status": "pendente", "valor": 465.37, "descricao": "Registro sintético de paciente #3 (fábrica)", "origem": "synthetic", "projeto_id": "prj-9363608f71", "email": "carla.paciente3@exemplo.local", "papel": "operador"}, {"id": 4, "codigo": "PAC-7669", "nome": "Diego Paciente", "status": "pendente", "valor": 336.69, "descricao": "Registro sintético de paciente #4 (fábrica)", "origem": "synthetic", "projeto_id": "prj-9363608f71", "email": "diego.paciente4@exemplo.local", "papel": "operador"}, {"id": 5, "codigo": "PAC-2186", "nome": "Elena Paciente", "status": "concluido", "valor": 411.86, "descricao": "Registro sintético de paciente #5 (fábrica)", "origem": "synthetic", "projeto_id": "prj-9363608f71", "email": "elena.paciente5@exemplo.local", "papel": "gestor"}, {"id": 6, "codigo": "PAC-9639", "nome": "Fábio Paciente", "status": "cancelado", "valor": 106.39, "descricao": "Registro sintético de paciente #6 (fábrica)", "origem": "synthetic", "projeto_id": "prj-9363608f71", "email": "fábio.paciente6@exemplo.local", "papel": "usuario"}, {"id": 7, "codigo": "PAC-3041", "nome": "Gisele Paciente", "status": "pendente", "valor": 280.41, "descricao": "Registro sintético de paciente #7 (fábrica)", "origem": "synthetic", "projeto_id": "prj-9363608f71", "email": "gisele.paciente7@exemplo.local", "papel": "operador"}, {"id": 8, "codigo": "PAC-1929", "nome": "Hugo Paciente", "status": "pendente", "valor": 409.29, "descricao": "Registro sintético de paciente #8 (fábrica)", "origem": "synthetic", "projeto_id": "prj-9363608f71", "email": "hugo.paciente8@exemplo.local", "papel": "operador"}], "medico": [{"id": 1, "codigo": "MED-6874", "nome": "Ana Medico", "status": "concluido", "valor": 348.74, "descricao": "Registro sintético de medico #1 (fábrica)", "origem": "synthetic", "projeto_id": "prj-9363608f71"}, {"id": 2, "codigo": "MED-8642", "nome": "Bruno Medico", "status": "concluido", "valor": 86.42, "descricao": "Registro sintético de medico #2 (fábrica)", "origem": "synthetic", "projeto_id": "prj-9363608f71"}, {"id": 3, "codigo": "MED-2829", "nome": "Carla Medico", "status": "pendente", "valor": 338.29, "descricao": "Registro sintético de medico #3 (fábrica)", "origem": "synthetic", "projeto_id": "prj-9363608f71"}, {"id": 4, "codigo": "MED-4991", "nome": "Diego Medico", "status": "cancelado", "valor": 159.91, "descricao": "Registro sintético de medico #4 (fábrica)", "origem": "synthetic", "projeto_id": "prj-9363608f71"}, {"id": 5, "codigo": "MED-1223", "nome": "Elena Medico", "status": "cancelado", "valor": 292.23, "descricao": "Registro sintético de medico #5 (fábrica)", "origem": "synthetic", "projeto_id": "prj-9363608f71"}, {"id": 6, "codigo": "MED-3945", "nome": "Fábio Medico", "status": "pendente", "valor": 489.45, "descricao": "Registro sintético de medico #6 (fábrica)", "origem": "synthetic", "projeto_id": "prj-9363608f71"}, {"id": 7, "codigo": "MED-7068", "nome": "Gisele Medico", "status": "ativo", "valor": 470.68, "descricao": "Registro sintético de medico #7 (fábrica)", "origem": "synthetic", "projeto_id": "prj-9363608f71"}, {"id": 8, "codigo": "MED-1344", "nome": "Hugo Medico", "status": "ativo", "valor": 333.44, "descricao": "Registro sintético de medico #8 (fábrica)", "origem": "synthetic", "projeto_id": "prj-9363608f71"}], "horario": [{"id": 1, "codigo": "HOR-9400", "nome": "Ana Horario", "status": "ativo", "valor": 114.0, "descricao": "Registro sintético de horario #1 (fábrica)", "origem": "synthetic", "projeto_id": "prj-9363608f71"}, {"id": 2, "codigo": "HOR-6944", "nome": "Bruno Horario", "status": "ativo", "valor": 439.44, "descricao": "Registro sintético de horario #2 (fábrica)", "origem": "synthetic", "projeto_id": "prj-9363608f71"}, {"id": 3, "codigo": "HOR-1797", "nome": "Carla Horario", "status": "pendente", "valor": 497.97, "descricao": "Registro sintético de horario #3 (fábrica)", "origem": "synthetic", "projeto_id": "prj-9363608f71"}, {"id": 4, "codigo": "HOR-3917", "nome": "Diego Horario", "status": "pendente", "valor": 139.17, "descricao": "Registro sintético de horario #4 (fábrica)", "origem": "synthetic", "projeto_id": "prj-9363608f71"}, {"id": 5, "codigo": "HOR-5532", "nome": "Elena Horario", "status": "ativo", "valor": 495.32, "descricao": "Registro sintético de horario #5 (fábrica)", "origem": "synthetic", "projeto_id": "prj-9363608f71"}, {"id": 6, "codigo": "HOR-9336", "nome": "Fábio Horario", "status": "ativo", "valor": 283.36, "descricao": "Registro sintético de horario #6 (fábrica)", "origem": "synthetic", "projeto_id": "prj-9363608f71"}, {"id": 7, "codigo": "HOR-5609", "nome": "Gisele Horario", "status": "pendente", "valor": 186.09, "descricao": "Registro sintético de horario #7 (fábrica)", "origem": "synthetic", "projeto_id": "prj-9363608f71"}, {"id": 8, "codigo": "HOR-9039", "nome": "Hugo Horario", "status": "cancelado", "valor": 360.39, "descricao": "Registro sintético de horario #8 (fábrica)", "origem": "synthetic", "projeto_id": "prj-9363608f71"}], "especialidade": [{"id": 1, "codigo": "ESP-8649", "nome": "Ana Especialidade", "status": "pendente", "valor": 226.49, "descricao": "Registro sintético de especialidade #1 (fábrica)", "origem": "synthetic", "projeto_id": "prj-9363608f71"}, {"id": 2, "codigo": "ESP-7755", "nome": "Bruno Especialidade", "status": "cancelado", "valor": 167.55, "descricao": "Registro sintético de especialidade #2 (fábrica)", "origem": "synthetic", "projeto_id": "prj-9363608f71"}, {"id": 3, "codigo": "ESP-2820", "nome": "Carla Especialidade", "status": "ativo", "valor": 58.2, "descricao": "Registro sintético de especialidade #3 (fábrica)", "origem": "synthetic", "projeto_id": "prj-9363608f71"}, {"id": 4, "codigo": "ESP-5364", "nome": "Diego Especialidade", "status": "ativo", "valor": 243.64, "descricao": "Registro sintético de especialidade #4 (fábrica)", "origem": "synthetic", "projeto_id": "prj-9363608f71"}, {"id": 5, "codigo": "ESP-7425", "nome": "Elena Especialidade", "status": "pendente", "valor": 454.25, "descricao": "Registro sintético de especialidade #5 (fábrica)", "origem": "synthetic", "projeto_id": "prj-9363608f71"}, {"id": 6, "codigo": "ESP-3622", "nome": "Fábio Especialidade", "status": "concluido", "valor": 376.22, "descricao": "Registro sintético de especialidade #6 (fábrica)", "origem": "synthetic", "projeto_id": "prj-9363608f71"}, {"id": 7, "codigo": "ESP-3337", "nome": "Gisele Especialidade", "status": "pendente", "valor": 373.37, "descricao": "Registro sintético de especialidade #7 (fábrica)", "origem": "synthetic", "projeto_id": "prj-9363608f71"}, {"id": 8, "codigo": "ESP-9425", "nome": "Hugo Especialidade", "status": "pendente", "valor": 124.25, "descricao": "Registro sintético de especialidade #8 (fábrica)", "origem": "synthetic", "projeto_id": "prj-9363608f71"}]}''')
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
