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

_SEED_EMBEDDED = json.loads(r'''{"consulta": [{"id": 1, "codigo": "CON-3894", "nome": "Ana Consulta", "status": "concluido", "valor": 108.94, "descricao": "Registro sintético de consulta #1 (fábrica)", "origem": "synthetic", "projeto_id": "prj-0d63633bb2"}, {"id": 2, "codigo": "CON-7445", "nome": "Bruno Consulta", "status": "pendente", "valor": 64.45, "descricao": "Registro sintético de consulta #2 (fábrica)", "origem": "synthetic", "projeto_id": "prj-0d63633bb2"}, {"id": 3, "codigo": "CON-5562", "nome": "Carla Consulta", "status": "concluido", "valor": 365.62, "descricao": "Registro sintético de consulta #3 (fábrica)", "origem": "synthetic", "projeto_id": "prj-0d63633bb2"}, {"id": 4, "codigo": "CON-5923", "nome": "Diego Consulta", "status": "cancelado", "valor": 509.23, "descricao": "Registro sintético de consulta #4 (fábrica)", "origem": "synthetic", "projeto_id": "prj-0d63633bb2"}, {"id": 5, "codigo": "CON-8674", "nome": "Elena Consulta", "status": "concluido", "valor": 386.74, "descricao": "Registro sintético de consulta #5 (fábrica)", "origem": "synthetic", "projeto_id": "prj-0d63633bb2"}, {"id": 6, "codigo": "CON-1995", "nome": "Fábio Consulta", "status": "cancelado", "valor": 449.95, "descricao": "Registro sintético de consulta #6 (fábrica)", "origem": "synthetic", "projeto_id": "prj-0d63633bb2"}, {"id": 7, "codigo": "CON-2605", "nome": "Gisele Consulta", "status": "pendente", "valor": 246.05, "descricao": "Registro sintético de consulta #7 (fábrica)", "origem": "synthetic", "projeto_id": "prj-0d63633bb2"}, {"id": 8, "codigo": "CON-4143", "nome": "Hugo Consulta", "status": "cancelado", "valor": 161.43, "descricao": "Registro sintético de consulta #8 (fábrica)", "origem": "synthetic", "projeto_id": "prj-0d63633bb2"}], "paciente": [{"id": 1, "codigo": "PAC-4562", "nome": "Ana Paciente", "status": "concluido", "valor": 195.62, "descricao": "Registro sintético de paciente #1 (fábrica)", "origem": "synthetic", "projeto_id": "prj-0d63633bb2", "email": "ana.paciente1@exemplo.local", "papel": "gestor"}, {"id": 2, "codigo": "PAC-2933", "nome": "Bruno Paciente", "status": "pendente", "valor": 419.33, "descricao": "Registro sintético de paciente #2 (fábrica)", "origem": "synthetic", "projeto_id": "prj-0d63633bb2", "email": "bruno.paciente2@exemplo.local", "papel": "operador"}, {"id": 3, "codigo": "PAC-3675", "nome": "Carla Paciente", "status": "cancelado", "valor": 56.75, "descricao": "Registro sintético de paciente #3 (fábrica)", "origem": "synthetic", "projeto_id": "prj-0d63633bb2", "email": "carla.paciente3@exemplo.local", "papel": "usuario"}, {"id": 4, "codigo": "PAC-8290", "nome": "Diego Paciente", "status": "concluido", "valor": 302.9, "descricao": "Registro sintético de paciente #4 (fábrica)", "origem": "synthetic", "projeto_id": "prj-0d63633bb2", "email": "diego.paciente4@exemplo.local", "papel": "gestor"}, {"id": 5, "codigo": "PAC-4285", "nome": "Elena Paciente", "status": "pendente", "valor": 302.85, "descricao": "Registro sintético de paciente #5 (fábrica)", "origem": "synthetic", "projeto_id": "prj-0d63633bb2", "email": "elena.paciente5@exemplo.local", "papel": "operador"}, {"id": 6, "codigo": "PAC-1067", "nome": "Fábio Paciente", "status": "cancelado", "valor": 110.67, "descricao": "Registro sintético de paciente #6 (fábrica)", "origem": "synthetic", "projeto_id": "prj-0d63633bb2", "email": "fábio.paciente6@exemplo.local", "papel": "usuario"}, {"id": 7, "codigo": "PAC-8152", "nome": "Gisele Paciente", "status": "ativo", "valor": 341.52, "descricao": "Registro sintético de paciente #7 (fábrica)", "origem": "synthetic", "projeto_id": "prj-0d63633bb2", "email": "gisele.paciente7@exemplo.local", "papel": "admin"}, {"id": 8, "codigo": "PAC-6307", "nome": "Hugo Paciente", "status": "cancelado", "valor": 273.07, "descricao": "Registro sintético de paciente #8 (fábrica)", "origem": "synthetic", "projeto_id": "prj-0d63633bb2", "email": "hugo.paciente8@exemplo.local", "papel": "usuario"}], "medico": [{"id": 1, "codigo": "MED-7226", "nome": "Ana Medico", "status": "concluido", "valor": 182.26, "descricao": "Registro sintético de medico #1 (fábrica)", "origem": "synthetic", "projeto_id": "prj-0d63633bb2"}, {"id": 2, "codigo": "MED-7578", "nome": "Bruno Medico", "status": "concluido", "valor": 145.78, "descricao": "Registro sintético de medico #2 (fábrica)", "origem": "synthetic", "projeto_id": "prj-0d63633bb2"}, {"id": 3, "codigo": "MED-2411", "nome": "Carla Medico", "status": "cancelado", "valor": 214.11, "descricao": "Registro sintético de medico #3 (fábrica)", "origem": "synthetic", "projeto_id": "prj-0d63633bb2"}, {"id": 4, "codigo": "MED-9863", "nome": "Diego Medico", "status": "cancelado", "valor": 128.63, "descricao": "Registro sintético de medico #4 (fábrica)", "origem": "synthetic", "projeto_id": "prj-0d63633bb2"}, {"id": 5, "codigo": "MED-7167", "nome": "Elena Medico", "status": "cancelado", "valor": 301.67, "descricao": "Registro sintético de medico #5 (fábrica)", "origem": "synthetic", "projeto_id": "prj-0d63633bb2"}, {"id": 6, "codigo": "MED-6387", "nome": "Fábio Medico", "status": "cancelado", "valor": 173.87, "descricao": "Registro sintético de medico #6 (fábrica)", "origem": "synthetic", "projeto_id": "prj-0d63633bb2"}, {"id": 7, "codigo": "MED-4915", "nome": "Gisele Medico", "status": "cancelado", "valor": 189.15, "descricao": "Registro sintético de medico #7 (fábrica)", "origem": "synthetic", "projeto_id": "prj-0d63633bb2"}, {"id": 8, "codigo": "MED-4619", "nome": "Hugo Medico", "status": "cancelado", "valor": 246.19, "descricao": "Registro sintético de medico #8 (fábrica)", "origem": "synthetic", "projeto_id": "prj-0d63633bb2"}], "horario": [{"id": 1, "codigo": "HOR-8298", "nome": "Ana Horario", "status": "concluido", "valor": 392.98, "descricao": "Registro sintético de horario #1 (fábrica)", "origem": "synthetic", "projeto_id": "prj-0d63633bb2"}, {"id": 2, "codigo": "HOR-3924", "nome": "Bruno Horario", "status": "ativo", "valor": 129.24, "descricao": "Registro sintético de horario #2 (fábrica)", "origem": "synthetic", "projeto_id": "prj-0d63633bb2"}, {"id": 3, "codigo": "HOR-4523", "nome": "Carla Horario", "status": "cancelado", "valor": 185.23, "descricao": "Registro sintético de horario #3 (fábrica)", "origem": "synthetic", "projeto_id": "prj-0d63633bb2"}, {"id": 4, "codigo": "HOR-9327", "nome": "Diego Horario", "status": "cancelado", "valor": 283.27, "descricao": "Registro sintético de horario #4 (fábrica)", "origem": "synthetic", "projeto_id": "prj-0d63633bb2"}, {"id": 5, "codigo": "HOR-2896", "nome": "Elena Horario", "status": "ativo", "valor": 178.96, "descricao": "Registro sintético de horario #5 (fábrica)", "origem": "synthetic", "projeto_id": "prj-0d63633bb2"}, {"id": 6, "codigo": "HOR-8305", "nome": "Fábio Horario", "status": "pendente", "valor": 63.05, "descricao": "Registro sintético de horario #6 (fábrica)", "origem": "synthetic", "projeto_id": "prj-0d63633bb2"}, {"id": 7, "codigo": "HOR-9777", "nome": "Gisele Horario", "status": "pendente", "valor": 307.77, "descricao": "Registro sintético de horario #7 (fábrica)", "origem": "synthetic", "projeto_id": "prj-0d63633bb2"}, {"id": 8, "codigo": "HOR-7324", "nome": "Hugo Horario", "status": "ativo", "valor": 413.24, "descricao": "Registro sintético de horario #8 (fábrica)", "origem": "synthetic", "projeto_id": "prj-0d63633bb2"}], "especialidade": [{"id": 1, "codigo": "ESP-7874", "nome": "Ana Especialidade", "status": "concluido", "valor": 388.74, "descricao": "Registro sintético de especialidade #1 (fábrica)", "origem": "synthetic", "projeto_id": "prj-0d63633bb2"}, {"id": 2, "codigo": "ESP-1580", "nome": "Bruno Especialidade", "status": "ativo", "valor": 485.8, "descricao": "Registro sintético de especialidade #2 (fábrica)", "origem": "synthetic", "projeto_id": "prj-0d63633bb2"}, {"id": 3, "codigo": "ESP-2089", "nome": "Carla Especialidade", "status": "pendente", "valor": 280.89, "descricao": "Registro sintético de especialidade #3 (fábrica)", "origem": "synthetic", "projeto_id": "prj-0d63633bb2"}, {"id": 4, "codigo": "ESP-4906", "nome": "Diego Especialidade", "status": "concluido", "valor": 79.06, "descricao": "Registro sintético de especialidade #4 (fábrica)", "origem": "synthetic", "projeto_id": "prj-0d63633bb2"}, {"id": 5, "codigo": "ESP-3993", "nome": "Elena Especialidade", "status": "pendente", "valor": 489.93, "descricao": "Registro sintético de especialidade #5 (fábrica)", "origem": "synthetic", "projeto_id": "prj-0d63633bb2"}, {"id": 6, "codigo": "ESP-1451", "nome": "Fábio Especialidade", "status": "cancelado", "valor": 14.51, "descricao": "Registro sintético de especialidade #6 (fábrica)", "origem": "synthetic", "projeto_id": "prj-0d63633bb2"}, {"id": 7, "codigo": "ESP-4559", "nome": "Gisele Especialidade", "status": "cancelado", "valor": 245.59, "descricao": "Registro sintético de especialidade #7 (fábrica)", "origem": "synthetic", "projeto_id": "prj-0d63633bb2"}, {"id": 8, "codigo": "ESP-2884", "nome": "Hugo Especialidade", "status": "ativo", "valor": 228.84, "descricao": "Registro sintético de especialidade #8 (fábrica)", "origem": "synthetic", "projeto_id": "prj-0d63633bb2"}]}''')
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
