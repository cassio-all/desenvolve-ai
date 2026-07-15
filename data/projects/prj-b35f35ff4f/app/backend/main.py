"""Backend gerado por projeto (FastAPI) — CRUD do domínio sobre o seed.

Implementa o contrato: list/create/get/update/delete por entidade, com validação das
regras de negócio (obrigatórios, valor > 0) e erros em application/problem+json.
"""
from __future__ import annotations

import json
from pathlib import Path

from fastapi import FastAPI, Response
from fastapi.responses import JSONResponse

app = FastAPI(title='Portal de Reembolsos. Problema: colaboradores perdem horas')

_SEED_EMBEDDED = json.loads(r'''{"colaborador": [{"id": 1, "codigo": "COL-3461", "nome": "Ana Colaborador", "status": "pendente", "valor": 304.61, "descricao": "Registro sintético de colaborador #1 (fábrica)", "origem": "synthetic", "projeto_id": "prj-b35f35ff4f", "email": "ana.colaborador1@exemplo.local", "papel": "operador"}, {"id": 2, "codigo": "COL-8693", "nome": "Bruno Colaborador", "status": "pendente", "valor": 186.93, "descricao": "Registro sintético de colaborador #2 (fábrica)", "origem": "synthetic", "projeto_id": "prj-b35f35ff4f", "email": "bruno.colaborador2@exemplo.local", "papel": "operador"}, {"id": 3, "codigo": "COL-3647", "nome": "Carla Colaborador", "status": "cancelado", "valor": 226.47, "descricao": "Registro sintético de colaborador #3 (fábrica)", "origem": "synthetic", "projeto_id": "prj-b35f35ff4f", "email": "carla.colaborador3@exemplo.local", "papel": "usuario"}, {"id": 4, "codigo": "COL-4051", "nome": "Diego Colaborador", "status": "cancelado", "valor": 140.51, "descricao": "Registro sintético de colaborador #4 (fábrica)", "origem": "synthetic", "projeto_id": "prj-b35f35ff4f", "email": "diego.colaborador4@exemplo.local", "papel": "usuario"}, {"id": 5, "codigo": "COL-7569", "nome": "Elena Colaborador", "status": "pendente", "valor": 355.69, "descricao": "Registro sintético de colaborador #5 (fábrica)", "origem": "synthetic", "projeto_id": "prj-b35f35ff4f", "email": "elena.colaborador5@exemplo.local", "papel": "operador"}, {"id": 6, "codigo": "COL-3522", "nome": "Fábio Colaborador", "status": "concluido", "valor": 465.22, "descricao": "Registro sintético de colaborador #6 (fábrica)", "origem": "synthetic", "projeto_id": "prj-b35f35ff4f", "email": "fábio.colaborador6@exemplo.local", "papel": "gestor"}, {"id": 7, "codigo": "COL-6529", "nome": "Gisele Colaborador", "status": "pendente", "valor": 385.29, "descricao": "Registro sintético de colaborador #7 (fábrica)", "origem": "synthetic", "projeto_id": "prj-b35f35ff4f", "email": "gisele.colaborador7@exemplo.local", "papel": "operador"}, {"id": 8, "codigo": "COL-6267", "nome": "Hugo Colaborador", "status": "cancelado", "valor": 262.67, "descricao": "Registro sintético de colaborador #8 (fábrica)", "origem": "synthetic", "projeto_id": "prj-b35f35ff4f", "email": "hugo.colaborador8@exemplo.local", "papel": "usuario"}], "solicitacao": [{"id": 1, "codigo": "SOL-9329", "nome": "Ana Solicitacao", "status": "pendente", "valor": 483.29, "descricao": "Registro sintético de solicitacao #1 (fábrica)", "origem": "synthetic", "projeto_id": "prj-b35f35ff4f", "referencia": "REF-47329", "prioridade": "media"}, {"id": 2, "codigo": "SOL-5430", "nome": "Bruno Solicitacao", "status": "concluido", "valor": 494.3, "descricao": "Registro sintético de solicitacao #2 (fábrica)", "origem": "synthetic", "projeto_id": "prj-b35f35ff4f", "referencia": "REF-98430", "prioridade": "alta"}, {"id": 3, "codigo": "SOL-5286", "nome": "Carla Solicitacao", "status": "concluido", "valor": 372.86, "descricao": "Registro sintético de solicitacao #3 (fábrica)", "origem": "synthetic", "projeto_id": "prj-b35f35ff4f", "referencia": "REF-86286", "prioridade": "alta"}, {"id": 4, "codigo": "SOL-7138", "nome": "Diego Solicitacao", "status": "concluido", "valor": 271.38, "descricao": "Registro sintético de solicitacao #4 (fábrica)", "origem": "synthetic", "projeto_id": "prj-b35f35ff4f", "referencia": "REF-76138", "prioridade": "baixa"}, {"id": 5, "codigo": "SOL-2048", "nome": "Elena Solicitacao", "status": "ativo", "valor": 320.48, "descricao": "Registro sintético de solicitacao #5 (fábrica)", "origem": "synthetic", "projeto_id": "prj-b35f35ff4f", "referencia": "REF-31048", "prioridade": "media"}, {"id": 6, "codigo": "SOL-9484", "nome": "Fábio Solicitacao", "status": "ativo", "valor": 314.84, "descricao": "Registro sintético de solicitacao #6 (fábrica)", "origem": "synthetic", "projeto_id": "prj-b35f35ff4f", "referencia": "REF-30484", "prioridade": "baixa"}, {"id": 7, "codigo": "SOL-5659", "nome": "Gisele Solicitacao", "status": "cancelado", "valor": 336.59, "descricao": "Registro sintético de solicitacao #7 (fábrica)", "origem": "synthetic", "projeto_id": "prj-b35f35ff4f", "referencia": "REF-32659", "prioridade": "baixa"}, {"id": 8, "codigo": "SOL-8362", "nome": "Hugo Solicitacao", "status": "concluido", "valor": 203.62, "descricao": "Registro sintético de solicitacao #8 (fábrica)", "origem": "synthetic", "projeto_id": "prj-b35f35ff4f", "referencia": "REF-69362", "prioridade": "baixa"}], "aprovacao": [{"id": 1, "codigo": "APR-4015", "nome": "Ana Aprovacao", "status": "cancelado", "valor": 430.15, "descricao": "Registro sintético de aprovacao #1 (fábrica)", "origem": "synthetic", "projeto_id": "prj-b35f35ff4f"}, {"id": 2, "codigo": "APR-8815", "nome": "Bruno Aprovacao", "status": "cancelado", "valor": 178.15, "descricao": "Registro sintético de aprovacao #2 (fábrica)", "origem": "synthetic", "projeto_id": "prj-b35f35ff4f"}, {"id": 3, "codigo": "APR-1810", "nome": "Carla Aprovacao", "status": "concluido", "valor": 478.1, "descricao": "Registro sintético de aprovacao #3 (fábrica)", "origem": "synthetic", "projeto_id": "prj-b35f35ff4f"}, {"id": 4, "codigo": "APR-1945", "nome": "Diego Aprovacao", "status": "pendente", "valor": 19.45, "descricao": "Registro sintético de aprovacao #4 (fábrica)", "origem": "synthetic", "projeto_id": "prj-b35f35ff4f"}, {"id": 5, "codigo": "APR-9808", "nome": "Elena Aprovacao", "status": "ativo", "valor": 238.08, "descricao": "Registro sintético de aprovacao #5 (fábrica)", "origem": "synthetic", "projeto_id": "prj-b35f35ff4f"}, {"id": 6, "codigo": "APR-9230", "nome": "Fábio Aprovacao", "status": "concluido", "valor": 312.3, "descricao": "Registro sintético de aprovacao #6 (fábrica)", "origem": "synthetic", "projeto_id": "prj-b35f35ff4f"}, {"id": 7, "codigo": "APR-1761", "nome": "Gisele Aprovacao", "status": "pendente", "valor": 347.61, "descricao": "Registro sintético de aprovacao #7 (fábrica)", "origem": "synthetic", "projeto_id": "prj-b35f35ff4f"}, {"id": 8, "codigo": "APR-9159", "nome": "Hugo Aprovacao", "status": "cancelado", "valor": 271.59, "descricao": "Registro sintético de aprovacao #8 (fábrica)", "origem": "synthetic", "projeto_id": "prj-b35f35ff4f"}], "anexo": [{"id": 1, "codigo": "ANE-3878", "nome": "Ana Anexo", "status": "concluido", "valor": 148.78, "descricao": "Registro sintético de anexo #1 (fábrica)", "origem": "synthetic", "projeto_id": "prj-b35f35ff4f"}, {"id": 2, "codigo": "ANE-6497", "nome": "Bruno Anexo", "status": "pendente", "valor": 414.97, "descricao": "Registro sintético de anexo #2 (fábrica)", "origem": "synthetic", "projeto_id": "prj-b35f35ff4f"}, {"id": 3, "codigo": "ANE-1667", "nome": "Carla Anexo", "status": "cancelado", "valor": 296.67, "descricao": "Registro sintético de anexo #3 (fábrica)", "origem": "synthetic", "projeto_id": "prj-b35f35ff4f"}, {"id": 4, "codigo": "ANE-6991", "nome": "Diego Anexo", "status": "cancelado", "valor": 169.91, "descricao": "Registro sintético de anexo #4 (fábrica)", "origem": "synthetic", "projeto_id": "prj-b35f35ff4f"}, {"id": 5, "codigo": "ANE-6305", "nome": "Elena Anexo", "status": "pendente", "valor": 83.05, "descricao": "Registro sintético de anexo #5 (fábrica)", "origem": "synthetic", "projeto_id": "prj-b35f35ff4f"}, {"id": 6, "codigo": "ANE-8299", "nome": "Fábio Anexo", "status": "cancelado", "valor": 112.99, "descricao": "Registro sintético de anexo #6 (fábrica)", "origem": "synthetic", "projeto_id": "prj-b35f35ff4f"}, {"id": 7, "codigo": "ANE-6486", "nome": "Gisele Anexo", "status": "concluido", "valor": 334.86, "descricao": "Registro sintético de anexo #7 (fábrica)", "origem": "synthetic", "projeto_id": "prj-b35f35ff4f"}, {"id": 8, "codigo": "ANE-9711", "nome": "Hugo Anexo", "status": "cancelado", "valor": 497.11, "descricao": "Registro sintético de anexo #8 (fábrica)", "origem": "synthetic", "projeto_id": "prj-b35f35ff4f"}]}''')
_VALIDATION = json.loads(r'''{"colaborador": {"required": ["nome", "valor", "email"], "positive": ["valor"]}, "solicitacao": {"required": ["nome", "valor"], "positive": ["valor"]}, "aprovacao": {"required": ["nome", "valor"], "positive": ["valor"]}, "anexo": {"required": ["nome", "valor"], "positive": ["valor"]}}''')
ENTITY_SLUGS = json.loads(r'''[["colaborador", "colaborador"], ["solicitacao", "solicitacao"], ["aprovacao", "aprovacao"], ["anexo", "anexo"]]''')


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
