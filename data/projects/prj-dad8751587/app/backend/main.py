"""Backend gerado por projeto (FastAPI) — CRUD do domínio sobre o seed.

Implementa o contrato: list/create/get/update/delete por entidade, com validação das
regras de negócio (obrigatórios, valor > 0) e erros em application/problem+json.
"""
from __future__ import annotations

import json
from pathlib import Path

from fastapi import FastAPI, Response
from fastapi.responses import JSONResponse

app = FastAPI(title='Agenda de Clínicas. Problema: recepção e pacientes')

_SEED_EMBEDDED = json.loads(r'''{"consulta": [{"id": 1, "codigo": "CON-3529", "nome": "Ana Consulta", "status": "pendente", "valor": 65.29, "descricao": "Registro sintético de consulta #1 (fábrica)", "origem": "synthetic", "projeto_id": "prj-dad8751587"}, {"id": 2, "codigo": "CON-4460", "nome": "Bruno Consulta", "status": "ativo", "valor": 314.6, "descricao": "Registro sintético de consulta #2 (fábrica)", "origem": "synthetic", "projeto_id": "prj-dad8751587"}, {"id": 3, "codigo": "CON-8792", "nome": "Carla Consulta", "status": "ativo", "valor": 27.92, "descricao": "Registro sintético de consulta #3 (fábrica)", "origem": "synthetic", "projeto_id": "prj-dad8751587"}, {"id": 4, "codigo": "CON-8760", "nome": "Diego Consulta", "status": "ativo", "valor": 257.6, "descricao": "Registro sintético de consulta #4 (fábrica)", "origem": "synthetic", "projeto_id": "prj-dad8751587"}, {"id": 5, "codigo": "CON-4825", "nome": "Elena Consulta", "status": "pendente", "valor": 308.25, "descricao": "Registro sintético de consulta #5 (fábrica)", "origem": "synthetic", "projeto_id": "prj-dad8751587"}, {"id": 6, "codigo": "CON-3258", "nome": "Fábio Consulta", "status": "concluido", "valor": 152.58, "descricao": "Registro sintético de consulta #6 (fábrica)", "origem": "synthetic", "projeto_id": "prj-dad8751587"}, {"id": 7, "codigo": "CON-4918", "nome": "Gisele Consulta", "status": "concluido", "valor": 69.18, "descricao": "Registro sintético de consulta #7 (fábrica)", "origem": "synthetic", "projeto_id": "prj-dad8751587"}, {"id": 8, "codigo": "CON-9825", "nome": "Hugo Consulta", "status": "pendente", "valor": 208.25, "descricao": "Registro sintético de consulta #8 (fábrica)", "origem": "synthetic", "projeto_id": "prj-dad8751587"}], "paciente": [{"id": 1, "codigo": "PAC-6237", "nome": "Ana Paciente", "status": "pendente", "valor": 392.37, "descricao": "Registro sintético de paciente #1 (fábrica)", "origem": "synthetic", "projeto_id": "prj-dad8751587", "email": "ana.paciente1@exemplo.local", "papel": "operador"}, {"id": 2, "codigo": "PAC-7718", "nome": "Bruno Paciente", "status": "concluido", "valor": 107.18, "descricao": "Registro sintético de paciente #2 (fábrica)", "origem": "synthetic", "projeto_id": "prj-dad8751587", "email": "bruno.paciente2@exemplo.local", "papel": "gestor"}, {"id": 3, "codigo": "PAC-5478", "nome": "Carla Paciente", "status": "concluido", "valor": 404.78, "descricao": "Registro sintético de paciente #3 (fábrica)", "origem": "synthetic", "projeto_id": "prj-dad8751587", "email": "carla.paciente3@exemplo.local", "papel": "gestor"}, {"id": 4, "codigo": "PAC-9062", "nome": "Diego Paciente", "status": "concluido", "valor": 370.62, "descricao": "Registro sintético de paciente #4 (fábrica)", "origem": "synthetic", "projeto_id": "prj-dad8751587", "email": "diego.paciente4@exemplo.local", "papel": "gestor"}, {"id": 5, "codigo": "PAC-4384", "nome": "Elena Paciente", "status": "ativo", "valor": 63.84, "descricao": "Registro sintético de paciente #5 (fábrica)", "origem": "synthetic", "projeto_id": "prj-dad8751587", "email": "elena.paciente5@exemplo.local", "papel": "admin"}, {"id": 6, "codigo": "PAC-7254", "nome": "Fábio Paciente", "status": "concluido", "valor": 352.54, "descricao": "Registro sintético de paciente #6 (fábrica)", "origem": "synthetic", "projeto_id": "prj-dad8751587", "email": "fábio.paciente6@exemplo.local", "papel": "gestor"}, {"id": 7, "codigo": "PAC-2238", "nome": "Gisele Paciente", "status": "concluido", "valor": 432.38, "descricao": "Registro sintético de paciente #7 (fábrica)", "origem": "synthetic", "projeto_id": "prj-dad8751587", "email": "gisele.paciente7@exemplo.local", "papel": "gestor"}, {"id": 8, "codigo": "PAC-7768", "nome": "Hugo Paciente", "status": "ativo", "valor": 357.68, "descricao": "Registro sintético de paciente #8 (fábrica)", "origem": "synthetic", "projeto_id": "prj-dad8751587", "email": "hugo.paciente8@exemplo.local", "papel": "admin"}], "medico": [{"id": 1, "codigo": "MED-6454", "nome": "Ana Medico", "status": "concluido", "valor": 14.54, "descricao": "Registro sintético de medico #1 (fábrica)", "origem": "synthetic", "projeto_id": "prj-dad8751587"}, {"id": 2, "codigo": "MED-5815", "nome": "Bruno Medico", "status": "cancelado", "valor": 78.15, "descricao": "Registro sintético de medico #2 (fábrica)", "origem": "synthetic", "projeto_id": "prj-dad8751587"}, {"id": 3, "codigo": "MED-2043", "nome": "Carla Medico", "status": "cancelado", "valor": 370.43, "descricao": "Registro sintético de medico #3 (fábrica)", "origem": "synthetic", "projeto_id": "prj-dad8751587"}, {"id": 4, "codigo": "MED-9513", "nome": "Diego Medico", "status": "pendente", "valor": 485.13, "descricao": "Registro sintético de medico #4 (fábrica)", "origem": "synthetic", "projeto_id": "prj-dad8751587"}, {"id": 5, "codigo": "MED-6571", "nome": "Elena Medico", "status": "cancelado", "valor": 265.71, "descricao": "Registro sintético de medico #5 (fábrica)", "origem": "synthetic", "projeto_id": "prj-dad8751587"}, {"id": 6, "codigo": "MED-7938", "nome": "Fábio Medico", "status": "concluido", "valor": 449.38, "descricao": "Registro sintético de medico #6 (fábrica)", "origem": "synthetic", "projeto_id": "prj-dad8751587"}, {"id": 7, "codigo": "MED-2300", "nome": "Gisele Medico", "status": "ativo", "valor": 483.0, "descricao": "Registro sintético de medico #7 (fábrica)", "origem": "synthetic", "projeto_id": "prj-dad8751587"}, {"id": 8, "codigo": "MED-6771", "nome": "Hugo Medico", "status": "cancelado", "valor": 277.71, "descricao": "Registro sintético de medico #8 (fábrica)", "origem": "synthetic", "projeto_id": "prj-dad8751587"}], "horario": [{"id": 1, "codigo": "HOR-2350", "nome": "Ana Horario", "status": "concluido", "valor": 263.5, "descricao": "Registro sintético de horario #1 (fábrica)", "origem": "synthetic", "projeto_id": "prj-dad8751587"}, {"id": 2, "codigo": "HOR-2334", "nome": "Bruno Horario", "status": "concluido", "valor": 443.34, "descricao": "Registro sintético de horario #2 (fábrica)", "origem": "synthetic", "projeto_id": "prj-dad8751587"}, {"id": 3, "codigo": "HOR-7070", "nome": "Carla Horario", "status": "concluido", "valor": 100.7, "descricao": "Registro sintético de horario #3 (fábrica)", "origem": "synthetic", "projeto_id": "prj-dad8751587"}, {"id": 4, "codigo": "HOR-9254", "nome": "Diego Horario", "status": "concluido", "valor": 132.54, "descricao": "Registro sintético de horario #4 (fábrica)", "origem": "synthetic", "projeto_id": "prj-dad8751587"}, {"id": 5, "codigo": "HOR-6449", "nome": "Elena Horario", "status": "pendente", "valor": 304.49, "descricao": "Registro sintético de horario #5 (fábrica)", "origem": "synthetic", "projeto_id": "prj-dad8751587"}, {"id": 6, "codigo": "HOR-4228", "nome": "Fábio Horario", "status": "ativo", "valor": 332.28, "descricao": "Registro sintético de horario #6 (fábrica)", "origem": "synthetic", "projeto_id": "prj-dad8751587"}, {"id": 7, "codigo": "HOR-9335", "nome": "Gisele Horario", "status": "cancelado", "valor": 333.35, "descricao": "Registro sintético de horario #7 (fábrica)", "origem": "synthetic", "projeto_id": "prj-dad8751587"}, {"id": 8, "codigo": "HOR-2161", "nome": "Hugo Horario", "status": "pendente", "valor": 341.61, "descricao": "Registro sintético de horario #8 (fábrica)", "origem": "synthetic", "projeto_id": "prj-dad8751587"}], "especialidade": [{"id": 1, "codigo": "ESP-7063", "nome": "Ana Especialidade", "status": "cancelado", "valor": 440.63, "descricao": "Registro sintético de especialidade #1 (fábrica)", "origem": "synthetic", "projeto_id": "prj-dad8751587"}, {"id": 2, "codigo": "ESP-1606", "nome": "Bruno Especialidade", "status": "concluido", "valor": 126.06, "descricao": "Registro sintético de especialidade #2 (fábrica)", "origem": "synthetic", "projeto_id": "prj-dad8751587"}, {"id": 3, "codigo": "ESP-1398", "nome": "Carla Especialidade", "status": "concluido", "valor": 393.98, "descricao": "Registro sintético de especialidade #3 (fábrica)", "origem": "synthetic", "projeto_id": "prj-dad8751587"}, {"id": 4, "codigo": "ESP-3766", "nome": "Diego Especialidade", "status": "concluido", "valor": 27.66, "descricao": "Registro sintético de especialidade #4 (fábrica)", "origem": "synthetic", "projeto_id": "prj-dad8751587"}, {"id": 5, "codigo": "ESP-5152", "nome": "Elena Especialidade", "status": "ativo", "valor": 211.52, "descricao": "Registro sintético de especialidade #5 (fábrica)", "origem": "synthetic", "projeto_id": "prj-dad8751587"}, {"id": 6, "codigo": "ESP-1846", "nome": "Fábio Especialidade", "status": "concluido", "valor": 138.46, "descricao": "Registro sintético de especialidade #6 (fábrica)", "origem": "synthetic", "projeto_id": "prj-dad8751587"}, {"id": 7, "codigo": "ESP-6477", "nome": "Gisele Especialidade", "status": "pendente", "valor": 104.77, "descricao": "Registro sintético de especialidade #7 (fábrica)", "origem": "synthetic", "projeto_id": "prj-dad8751587"}, {"id": 8, "codigo": "ESP-1298", "nome": "Hugo Especialidade", "status": "concluido", "valor": 272.98, "descricao": "Registro sintético de especialidade #8 (fábrica)", "origem": "synthetic", "projeto_id": "prj-dad8751587"}]}''')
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
