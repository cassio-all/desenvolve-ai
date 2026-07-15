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

_SEED_EMBEDDED = json.loads(r'''{"consulta": [{"id": 1, "codigo": "CON-3792", "nome": "Ana Consulta", "status": "ativo", "valor": 347.92, "descricao": "Registro sintético de consulta #1 (fábrica)", "origem": "synthetic", "projeto_id": "prj-646e1eaf9e"}, {"id": 2, "codigo": "CON-8722", "nome": "Bruno Consulta", "status": "concluido", "valor": 327.22, "descricao": "Registro sintético de consulta #2 (fábrica)", "origem": "synthetic", "projeto_id": "prj-646e1eaf9e"}, {"id": 3, "codigo": "CON-6847", "nome": "Carla Consulta", "status": "cancelado", "valor": 488.47, "descricao": "Registro sintético de consulta #3 (fábrica)", "origem": "synthetic", "projeto_id": "prj-646e1eaf9e"}, {"id": 4, "codigo": "CON-9373", "nome": "Diego Consulta", "status": "pendente", "valor": 223.73, "descricao": "Registro sintético de consulta #4 (fábrica)", "origem": "synthetic", "projeto_id": "prj-646e1eaf9e"}, {"id": 5, "codigo": "CON-6036", "nome": "Elena Consulta", "status": "ativo", "valor": 480.36, "descricao": "Registro sintético de consulta #5 (fábrica)", "origem": "synthetic", "projeto_id": "prj-646e1eaf9e"}, {"id": 6, "codigo": "CON-5846", "nome": "Fábio Consulta", "status": "concluido", "valor": 28.46, "descricao": "Registro sintético de consulta #6 (fábrica)", "origem": "synthetic", "projeto_id": "prj-646e1eaf9e"}, {"id": 7, "codigo": "CON-6475", "nome": "Gisele Consulta", "status": "cancelado", "valor": 174.75, "descricao": "Registro sintético de consulta #7 (fábrica)", "origem": "synthetic", "projeto_id": "prj-646e1eaf9e"}, {"id": 8, "codigo": "CON-9939", "nome": "Hugo Consulta", "status": "cancelado", "valor": 479.39, "descricao": "Registro sintético de consulta #8 (fábrica)", "origem": "synthetic", "projeto_id": "prj-646e1eaf9e"}], "paciente": [{"id": 1, "codigo": "PAC-4219", "nome": "Ana Paciente", "status": "cancelado", "valor": 212.19, "descricao": "Registro sintético de paciente #1 (fábrica)", "origem": "synthetic", "projeto_id": "prj-646e1eaf9e", "email": "ana.paciente1@exemplo.local", "papel": "usuario"}, {"id": 2, "codigo": "PAC-5933", "nome": "Bruno Paciente", "status": "pendente", "valor": 189.33, "descricao": "Registro sintético de paciente #2 (fábrica)", "origem": "synthetic", "projeto_id": "prj-646e1eaf9e", "email": "bruno.paciente2@exemplo.local", "papel": "operador"}, {"id": 3, "codigo": "PAC-5064", "nome": "Carla Paciente", "status": "ativo", "valor": 100.64, "descricao": "Registro sintético de paciente #3 (fábrica)", "origem": "synthetic", "projeto_id": "prj-646e1eaf9e", "email": "carla.paciente3@exemplo.local", "papel": "admin"}, {"id": 4, "codigo": "PAC-2319", "nome": "Diego Paciente", "status": "cancelado", "valor": 33.19, "descricao": "Registro sintético de paciente #4 (fábrica)", "origem": "synthetic", "projeto_id": "prj-646e1eaf9e", "email": "diego.paciente4@exemplo.local", "papel": "usuario"}, {"id": 5, "codigo": "PAC-4674", "nome": "Elena Paciente", "status": "concluido", "valor": 216.74, "descricao": "Registro sintético de paciente #5 (fábrica)", "origem": "synthetic", "projeto_id": "prj-646e1eaf9e", "email": "elena.paciente5@exemplo.local", "papel": "gestor"}, {"id": 6, "codigo": "PAC-3688", "nome": "Fábio Paciente", "status": "ativo", "valor": 196.88, "descricao": "Registro sintético de paciente #6 (fábrica)", "origem": "synthetic", "projeto_id": "prj-646e1eaf9e", "email": "fábio.paciente6@exemplo.local", "papel": "admin"}, {"id": 7, "codigo": "PAC-9690", "nome": "Gisele Paciente", "status": "concluido", "valor": 456.9, "descricao": "Registro sintético de paciente #7 (fábrica)", "origem": "synthetic", "projeto_id": "prj-646e1eaf9e", "email": "gisele.paciente7@exemplo.local", "papel": "gestor"}, {"id": 8, "codigo": "PAC-8456", "nome": "Hugo Paciente", "status": "ativo", "valor": 394.56, "descricao": "Registro sintético de paciente #8 (fábrica)", "origem": "synthetic", "projeto_id": "prj-646e1eaf9e", "email": "hugo.paciente8@exemplo.local", "papel": "admin"}], "medico": [{"id": 1, "codigo": "MED-3969", "nome": "Ana Medico", "status": "pendente", "valor": 449.69, "descricao": "Registro sintético de medico #1 (fábrica)", "origem": "synthetic", "projeto_id": "prj-646e1eaf9e"}, {"id": 2, "codigo": "MED-2696", "nome": "Bruno Medico", "status": "ativo", "valor": 96.96, "descricao": "Registro sintético de medico #2 (fábrica)", "origem": "synthetic", "projeto_id": "prj-646e1eaf9e"}, {"id": 3, "codigo": "MED-3076", "nome": "Carla Medico", "status": "ativo", "valor": 290.76, "descricao": "Registro sintético de medico #3 (fábrica)", "origem": "synthetic", "projeto_id": "prj-646e1eaf9e"}, {"id": 4, "codigo": "MED-4656", "nome": "Diego Medico", "status": "ativo", "valor": 406.56, "descricao": "Registro sintético de medico #4 (fábrica)", "origem": "synthetic", "projeto_id": "prj-646e1eaf9e"}, {"id": 5, "codigo": "MED-7927", "nome": "Elena Medico", "status": "cancelado", "valor": 299.27, "descricao": "Registro sintético de medico #5 (fábrica)", "origem": "synthetic", "projeto_id": "prj-646e1eaf9e"}, {"id": 6, "codigo": "MED-5116", "nome": "Fábio Medico", "status": "ativo", "valor": 161.16, "descricao": "Registro sintético de medico #6 (fábrica)", "origem": "synthetic", "projeto_id": "prj-646e1eaf9e"}, {"id": 7, "codigo": "MED-6976", "nome": "Gisele Medico", "status": "ativo", "valor": 219.76, "descricao": "Registro sintético de medico #7 (fábrica)", "origem": "synthetic", "projeto_id": "prj-646e1eaf9e"}, {"id": 8, "codigo": "MED-8679", "nome": "Hugo Medico", "status": "cancelado", "valor": 406.79, "descricao": "Registro sintético de medico #8 (fábrica)", "origem": "synthetic", "projeto_id": "prj-646e1eaf9e"}], "horario": [{"id": 1, "codigo": "HOR-9524", "nome": "Ana Horario", "status": "ativo", "valor": 235.24, "descricao": "Registro sintético de horario #1 (fábrica)", "origem": "synthetic", "projeto_id": "prj-646e1eaf9e"}, {"id": 2, "codigo": "HOR-6243", "nome": "Bruno Horario", "status": "cancelado", "valor": 382.43, "descricao": "Registro sintético de horario #2 (fábrica)", "origem": "synthetic", "projeto_id": "prj-646e1eaf9e"}, {"id": 3, "codigo": "HOR-2185", "nome": "Carla Horario", "status": "pendente", "valor": 271.85, "descricao": "Registro sintético de horario #3 (fábrica)", "origem": "synthetic", "projeto_id": "prj-646e1eaf9e"}, {"id": 4, "codigo": "HOR-6986", "nome": "Diego Horario", "status": "concluido", "valor": 189.86, "descricao": "Registro sintético de horario #4 (fábrica)", "origem": "synthetic", "projeto_id": "prj-646e1eaf9e"}, {"id": 5, "codigo": "HOR-3723", "nome": "Elena Horario", "status": "cancelado", "valor": 407.23, "descricao": "Registro sintético de horario #5 (fábrica)", "origem": "synthetic", "projeto_id": "prj-646e1eaf9e"}, {"id": 6, "codigo": "HOR-2581", "nome": "Fábio Horario", "status": "pendente", "valor": 465.81, "descricao": "Registro sintético de horario #6 (fábrica)", "origem": "synthetic", "projeto_id": "prj-646e1eaf9e"}, {"id": 7, "codigo": "HOR-2082", "nome": "Gisele Horario", "status": "concluido", "valor": 10.82, "descricao": "Registro sintético de horario #7 (fábrica)", "origem": "synthetic", "projeto_id": "prj-646e1eaf9e"}, {"id": 8, "codigo": "HOR-6158", "nome": "Hugo Horario", "status": "concluido", "valor": 151.58, "descricao": "Registro sintético de horario #8 (fábrica)", "origem": "synthetic", "projeto_id": "prj-646e1eaf9e"}], "especialidade": [{"id": 1, "codigo": "ESP-1835", "nome": "Ana Especialidade", "status": "cancelado", "valor": 208.35, "descricao": "Registro sintético de especialidade #1 (fábrica)", "origem": "synthetic", "projeto_id": "prj-646e1eaf9e"}, {"id": 2, "codigo": "ESP-7053", "nome": "Bruno Especialidade", "status": "pendente", "valor": 450.53, "descricao": "Registro sintético de especialidade #2 (fábrica)", "origem": "synthetic", "projeto_id": "prj-646e1eaf9e"}, {"id": 3, "codigo": "ESP-1739", "nome": "Carla Especialidade", "status": "cancelado", "valor": 67.39, "descricao": "Registro sintético de especialidade #3 (fábrica)", "origem": "synthetic", "projeto_id": "prj-646e1eaf9e"}, {"id": 4, "codigo": "ESP-5595", "nome": "Diego Especialidade", "status": "cancelado", "valor": 415.95, "descricao": "Registro sintético de especialidade #4 (fábrica)", "origem": "synthetic", "projeto_id": "prj-646e1eaf9e"}, {"id": 5, "codigo": "ESP-8265", "nome": "Elena Especialidade", "status": "pendente", "valor": 452.65, "descricao": "Registro sintético de especialidade #5 (fábrica)", "origem": "synthetic", "projeto_id": "prj-646e1eaf9e"}, {"id": 6, "codigo": "ESP-8362", "nome": "Fábio Especialidade", "status": "concluido", "valor": 23.62, "descricao": "Registro sintético de especialidade #6 (fábrica)", "origem": "synthetic", "projeto_id": "prj-646e1eaf9e"}, {"id": 7, "codigo": "ESP-1212", "nome": "Gisele Especialidade", "status": "ativo", "valor": 82.12, "descricao": "Registro sintético de especialidade #7 (fábrica)", "origem": "synthetic", "projeto_id": "prj-646e1eaf9e"}, {"id": 8, "codigo": "ESP-8035", "nome": "Hugo Especialidade", "status": "cancelado", "valor": 370.35, "descricao": "Registro sintético de especialidade #8 (fábrica)", "origem": "synthetic", "projeto_id": "prj-646e1eaf9e"}]}''')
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
