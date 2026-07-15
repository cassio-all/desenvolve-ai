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

_SEED_EMBEDDED = json.loads(r'''{"consulta": [{"id": 1, "codigo": "CON-3396", "nome": "Ana Consulta", "status": "ativo", "valor": 13.96, "descricao": "Registro sintético de consulta #1 (fábrica)", "origem": "synthetic", "projeto_id": "prj-e3c708fa28"}, {"id": 2, "codigo": "CON-2426", "nome": "Bruno Consulta", "status": "concluido", "valor": 424.26, "descricao": "Registro sintético de consulta #2 (fábrica)", "origem": "synthetic", "projeto_id": "prj-e3c708fa28"}, {"id": 3, "codigo": "CON-5291", "nome": "Carla Consulta", "status": "cancelado", "valor": 52.91, "descricao": "Registro sintético de consulta #3 (fábrica)", "origem": "synthetic", "projeto_id": "prj-e3c708fa28"}, {"id": 4, "codigo": "CON-2007", "nome": "Diego Consulta", "status": "cancelado", "valor": 140.07, "descricao": "Registro sintético de consulta #4 (fábrica)", "origem": "synthetic", "projeto_id": "prj-e3c708fa28"}, {"id": 5, "codigo": "CON-2213", "nome": "Elena Consulta", "status": "pendente", "valor": 122.13, "descricao": "Registro sintético de consulta #5 (fábrica)", "origem": "synthetic", "projeto_id": "prj-e3c708fa28"}, {"id": 6, "codigo": "CON-3402", "nome": "Fábio Consulta", "status": "concluido", "valor": 314.02, "descricao": "Registro sintético de consulta #6 (fábrica)", "origem": "synthetic", "projeto_id": "prj-e3c708fa28"}, {"id": 7, "codigo": "CON-2852", "nome": "Gisele Consulta", "status": "ativo", "valor": 338.52, "descricao": "Registro sintético de consulta #7 (fábrica)", "origem": "synthetic", "projeto_id": "prj-e3c708fa28"}, {"id": 8, "codigo": "CON-5649", "nome": "Hugo Consulta", "status": "pendente", "valor": 86.49, "descricao": "Registro sintético de consulta #8 (fábrica)", "origem": "synthetic", "projeto_id": "prj-e3c708fa28"}], "paciente": [{"id": 1, "codigo": "PAC-1257", "nome": "Ana Paciente", "status": "pendente", "valor": 322.57, "descricao": "Registro sintético de paciente #1 (fábrica)", "origem": "synthetic", "projeto_id": "prj-e3c708fa28", "email": "ana.paciente1@exemplo.local", "papel": "operador"}, {"id": 2, "codigo": "PAC-5714", "nome": "Bruno Paciente", "status": "concluido", "valor": 457.14, "descricao": "Registro sintético de paciente #2 (fábrica)", "origem": "synthetic", "projeto_id": "prj-e3c708fa28", "email": "bruno.paciente2@exemplo.local", "papel": "gestor"}, {"id": 3, "codigo": "PAC-3470", "nome": "Carla Paciente", "status": "concluido", "valor": 54.7, "descricao": "Registro sintético de paciente #3 (fábrica)", "origem": "synthetic", "projeto_id": "prj-e3c708fa28", "email": "carla.paciente3@exemplo.local", "papel": "gestor"}, {"id": 4, "codigo": "PAC-8702", "nome": "Diego Paciente", "status": "concluido", "valor": 307.02, "descricao": "Registro sintético de paciente #4 (fábrica)", "origem": "synthetic", "projeto_id": "prj-e3c708fa28", "email": "diego.paciente4@exemplo.local", "papel": "gestor"}, {"id": 5, "codigo": "PAC-4983", "nome": "Elena Paciente", "status": "cancelado", "valor": 499.83, "descricao": "Registro sintético de paciente #5 (fábrica)", "origem": "synthetic", "projeto_id": "prj-e3c708fa28", "email": "elena.paciente5@exemplo.local", "papel": "usuario"}, {"id": 6, "codigo": "PAC-4866", "nome": "Fábio Paciente", "status": "concluido", "valor": 378.66, "descricao": "Registro sintético de paciente #6 (fábrica)", "origem": "synthetic", "projeto_id": "prj-e3c708fa28", "email": "fábio.paciente6@exemplo.local", "papel": "gestor"}, {"id": 7, "codigo": "PAC-9265", "nome": "Gisele Paciente", "status": "pendente", "valor": 382.65, "descricao": "Registro sintético de paciente #7 (fábrica)", "origem": "synthetic", "projeto_id": "prj-e3c708fa28", "email": "gisele.paciente7@exemplo.local", "papel": "operador"}, {"id": 8, "codigo": "PAC-5445", "nome": "Hugo Paciente", "status": "pendente", "valor": 474.45, "descricao": "Registro sintético de paciente #8 (fábrica)", "origem": "synthetic", "projeto_id": "prj-e3c708fa28", "email": "hugo.paciente8@exemplo.local", "papel": "operador"}], "medico": [{"id": 1, "codigo": "MED-7831", "nome": "Ana Medico", "status": "cancelado", "valor": 388.31, "descricao": "Registro sintético de medico #1 (fábrica)", "origem": "synthetic", "projeto_id": "prj-e3c708fa28"}, {"id": 2, "codigo": "MED-5880", "nome": "Bruno Medico", "status": "ativo", "valor": 468.8, "descricao": "Registro sintético de medico #2 (fábrica)", "origem": "synthetic", "projeto_id": "prj-e3c708fa28"}, {"id": 3, "codigo": "MED-3446", "nome": "Carla Medico", "status": "concluido", "valor": 194.46, "descricao": "Registro sintético de medico #3 (fábrica)", "origem": "synthetic", "projeto_id": "prj-e3c708fa28"}, {"id": 4, "codigo": "MED-9506", "nome": "Diego Medico", "status": "concluido", "valor": 445.06, "descricao": "Registro sintético de medico #4 (fábrica)", "origem": "synthetic", "projeto_id": "prj-e3c708fa28"}, {"id": 5, "codigo": "MED-9138", "nome": "Elena Medico", "status": "concluido", "valor": 371.38, "descricao": "Registro sintético de medico #5 (fábrica)", "origem": "synthetic", "projeto_id": "prj-e3c708fa28"}, {"id": 6, "codigo": "MED-1930", "nome": "Fábio Medico", "status": "concluido", "valor": 289.3, "descricao": "Registro sintético de medico #6 (fábrica)", "origem": "synthetic", "projeto_id": "prj-e3c708fa28"}, {"id": 7, "codigo": "MED-7234", "nome": "Gisele Medico", "status": "concluido", "valor": 202.34, "descricao": "Registro sintético de medico #7 (fábrica)", "origem": "synthetic", "projeto_id": "prj-e3c708fa28"}, {"id": 8, "codigo": "MED-5758", "nome": "Hugo Medico", "status": "concluido", "valor": 277.58, "descricao": "Registro sintético de medico #8 (fábrica)", "origem": "synthetic", "projeto_id": "prj-e3c708fa28"}], "horario": [{"id": 1, "codigo": "HOR-8796", "nome": "Ana Horario", "status": "ativo", "valor": 157.96, "descricao": "Registro sintético de horario #1 (fábrica)", "origem": "synthetic", "projeto_id": "prj-e3c708fa28"}, {"id": 2, "codigo": "HOR-1632", "nome": "Bruno Horario", "status": "ativo", "valor": 166.32, "descricao": "Registro sintético de horario #2 (fábrica)", "origem": "synthetic", "projeto_id": "prj-e3c708fa28"}, {"id": 3, "codigo": "HOR-3306", "nome": "Carla Horario", "status": "concluido", "valor": 223.06, "descricao": "Registro sintético de horario #3 (fábrica)", "origem": "synthetic", "projeto_id": "prj-e3c708fa28"}, {"id": 4, "codigo": "HOR-7608", "nome": "Diego Horario", "status": "ativo", "valor": 206.08, "descricao": "Registro sintético de horario #4 (fábrica)", "origem": "synthetic", "projeto_id": "prj-e3c708fa28"}, {"id": 5, "codigo": "HOR-3040", "nome": "Elena Horario", "status": "ativo", "valor": 290.4, "descricao": "Registro sintético de horario #5 (fábrica)", "origem": "synthetic", "projeto_id": "prj-e3c708fa28"}, {"id": 6, "codigo": "HOR-7598", "nome": "Fábio Horario", "status": "concluido", "valor": 425.98, "descricao": "Registro sintético de horario #6 (fábrica)", "origem": "synthetic", "projeto_id": "prj-e3c708fa28"}, {"id": 7, "codigo": "HOR-5553", "nome": "Gisele Horario", "status": "pendente", "valor": 265.53, "descricao": "Registro sintético de horario #7 (fábrica)", "origem": "synthetic", "projeto_id": "prj-e3c708fa28"}, {"id": 8, "codigo": "HOR-5209", "nome": "Hugo Horario", "status": "pendente", "valor": 22.09, "descricao": "Registro sintético de horario #8 (fábrica)", "origem": "synthetic", "projeto_id": "prj-e3c708fa28"}], "especialidade": [{"id": 1, "codigo": "ESP-9844", "nome": "Ana Especialidade", "status": "ativo", "valor": 418.44, "descricao": "Registro sintético de especialidade #1 (fábrica)", "origem": "synthetic", "projeto_id": "prj-e3c708fa28"}, {"id": 2, "codigo": "ESP-3034", "nome": "Bruno Especialidade", "status": "concluido", "valor": 70.34, "descricao": "Registro sintético de especialidade #2 (fábrica)", "origem": "synthetic", "projeto_id": "prj-e3c708fa28"}, {"id": 3, "codigo": "ESP-8416", "nome": "Carla Especialidade", "status": "ativo", "valor": 74.16, "descricao": "Registro sintético de especialidade #3 (fábrica)", "origem": "synthetic", "projeto_id": "prj-e3c708fa28"}, {"id": 4, "codigo": "ESP-1927", "nome": "Diego Especialidade", "status": "cancelado", "valor": 239.27, "descricao": "Registro sintético de especialidade #4 (fábrica)", "origem": "synthetic", "projeto_id": "prj-e3c708fa28"}, {"id": 5, "codigo": "ESP-1745", "nome": "Elena Especialidade", "status": "pendente", "valor": 397.45, "descricao": "Registro sintético de especialidade #5 (fábrica)", "origem": "synthetic", "projeto_id": "prj-e3c708fa28"}, {"id": 6, "codigo": "ESP-3694", "nome": "Fábio Especialidade", "status": "concluido", "valor": 156.94, "descricao": "Registro sintético de especialidade #6 (fábrica)", "origem": "synthetic", "projeto_id": "prj-e3c708fa28"}, {"id": 7, "codigo": "ESP-4842", "nome": "Gisele Especialidade", "status": "concluido", "valor": 138.42, "descricao": "Registro sintético de especialidade #7 (fábrica)", "origem": "synthetic", "projeto_id": "prj-e3c708fa28"}, {"id": 8, "codigo": "ESP-6817", "nome": "Hugo Especialidade", "status": "pendente", "valor": 358.17, "descricao": "Registro sintético de especialidade #8 (fábrica)", "origem": "synthetic", "projeto_id": "prj-e3c708fa28"}]}''')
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
