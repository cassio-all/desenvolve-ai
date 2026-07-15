"""Backend gerado pela fábrica (FastAPI).

Camadas: rota -> serviço -> repositório (em memória com seed).
Erros: RFC 9457 (application/problem+json).
Seed: carrega app/backend/seed.json se existir; senão usa dataset embutido.
"""
from __future__ import annotations

import json
from pathlib import Path

from fastapi import FastAPI, Request
from fastapi.responses import JSONResponse

app = FastAPI(title="App gerada")

_SEED_EMBEDDED = {
  "colaborador": [
    {
      "id": 1,
      "codigo": "COL-2278",
      "nome": "Ana Colaborador",
      "status": "concluido",
      "valor": 132.78,
      "descricao": "Registro sintético de colaborador #1 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-7e25266bec",
      "email": "ana.colaborador1@exemplo.local",
      "papel": "gestor"
    },
    {
      "id": 2,
      "codigo": "COL-6972",
      "nome": "Bruno Colaborador",
      "status": "ativo",
      "valor": 319.72,
      "descricao": "Registro sintético de colaborador #2 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-7e25266bec",
      "email": "bruno.colaborador2@exemplo.local",
      "papel": "admin"
    },
    {
      "id": 3,
      "codigo": "COL-8706",
      "nome": "Carla Colaborador",
      "status": "concluido",
      "valor": 67.06,
      "descricao": "Registro sintético de colaborador #3 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-7e25266bec",
      "email": "carla.colaborador3@exemplo.local",
      "papel": "gestor"
    },
    {
      "id": 4,
      "codigo": "COL-7056",
      "nome": "Diego Colaborador",
      "status": "ativo",
      "valor": 450.56,
      "descricao": "Registro sintético de colaborador #4 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-7e25266bec",
      "email": "diego.colaborador4@exemplo.local",
      "papel": "admin"
    },
    {
      "id": 5,
      "codigo": "COL-8933",
      "nome": "Elena Colaborador",
      "status": "pendente",
      "valor": 379.33,
      "descricao": "Registro sintético de colaborador #5 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-7e25266bec",
      "email": "elena.colaborador5@exemplo.local",
      "papel": "operador"
    },
    {
      "id": 6,
      "codigo": "COL-2401",
      "nome": "Fábio Colaborador",
      "status": "pendente",
      "valor": 54.01,
      "descricao": "Registro sintético de colaborador #6 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-7e25266bec",
      "email": "fábio.colaborador6@exemplo.local",
      "papel": "operador"
    },
    {
      "id": 7,
      "codigo": "COL-4360",
      "nome": "Gisele Colaborador",
      "status": "ativo",
      "valor": 373.6,
      "descricao": "Registro sintético de colaborador #7 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-7e25266bec",
      "email": "gisele.colaborador7@exemplo.local",
      "papel": "admin"
    },
    {
      "id": 8,
      "codigo": "COL-2567",
      "nome": "Hugo Colaborador",
      "status": "cancelado",
      "valor": 215.67,
      "descricao": "Registro sintético de colaborador #8 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-7e25266bec",
      "email": "hugo.colaborador8@exemplo.local",
      "papel": "usuario"
    }
  ],
  "solicitacao": [
    {
      "id": 1,
      "codigo": "SOL-5971",
      "nome": "Ana Solicitacao",
      "status": "cancelado",
      "valor": 189.71,
      "descricao": "Registro sintético de solicitacao #1 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-7e25266bec",
      "referencia": "REF-17971",
      "prioridade": "baixa"
    },
    {
      "id": 2,
      "codigo": "SOL-5120",
      "nome": "Bruno Solicitacao",
      "status": "ativo",
      "valor": 431.2,
      "descricao": "Registro sintético de solicitacao #2 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-7e25266bec",
      "referencia": "REF-42120",
      "prioridade": "media"
    },
    {
      "id": 3,
      "codigo": "SOL-1055",
      "nome": "Carla Solicitacao",
      "status": "cancelado",
      "valor": 330.55,
      "descricao": "Registro sintético de solicitacao #3 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-7e25266bec",
      "referencia": "REF-82055",
      "prioridade": "media"
    },
    {
      "id": 4,
      "codigo": "SOL-6716",
      "nome": "Diego Solicitacao",
      "status": "ativo",
      "valor": 157.16,
      "descricao": "Registro sintético de solicitacao #4 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-7e25266bec",
      "referencia": "REF-64716",
      "prioridade": "media"
    },
    {
      "id": 5,
      "codigo": "SOL-4359",
      "nome": "Elena Solicitacao",
      "status": "cancelado",
      "valor": 323.59,
      "descricao": "Registro sintético de solicitacao #5 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-7e25266bec",
      "referencia": "REF-31359",
      "prioridade": "alta"
    },
    {
      "id": 6,
      "codigo": "SOL-6585",
      "nome": "Fábio Solicitacao",
      "status": "pendente",
      "valor": 235.85,
      "descricao": "Registro sintético de solicitacao #6 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-7e25266bec",
      "referencia": "REF-72585",
      "prioridade": "alta"
    },
    {
      "id": 7,
      "codigo": "SOL-1277",
      "nome": "Gisele Solicitacao",
      "status": "pendente",
      "valor": 432.77,
      "descricao": "Registro sintético de solicitacao #7 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-7e25266bec",
      "referencia": "REF-92277",
      "prioridade": "media"
    },
    {
      "id": 8,
      "codigo": "SOL-8163",
      "nome": "Hugo Solicitacao",
      "status": "cancelado",
      "valor": 471.63,
      "descricao": "Registro sintético de solicitacao #8 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-7e25266bec",
      "referencia": "REF-46163",
      "prioridade": "alta"
    }
  ],
  "aprovacao": [
    {
      "id": 1,
      "codigo": "APR-1754",
      "nome": "Ana Aprovacao",
      "status": "concluido",
      "valor": 237.54,
      "descricao": "Registro sintético de aprovacao #1 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-7e25266bec"
    },
    {
      "id": 2,
      "codigo": "APR-3995",
      "nome": "Bruno Aprovacao",
      "status": "cancelado",
      "valor": 19.95,
      "descricao": "Registro sintético de aprovacao #2 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-7e25266bec"
    },
    {
      "id": 3,
      "codigo": "APR-8736",
      "nome": "Carla Aprovacao",
      "status": "ativo",
      "valor": 267.36,
      "descricao": "Registro sintético de aprovacao #3 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-7e25266bec"
    },
    {
      "id": 4,
      "codigo": "APR-7811",
      "nome": "Diego Aprovacao",
      "status": "cancelado",
      "valor": 488.11,
      "descricao": "Registro sintético de aprovacao #4 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-7e25266bec"
    },
    {
      "id": 5,
      "codigo": "APR-2637",
      "nome": "Elena Aprovacao",
      "status": "pendente",
      "valor": 46.37,
      "descricao": "Registro sintético de aprovacao #5 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-7e25266bec"
    },
    {
      "id": 6,
      "codigo": "APR-5630",
      "nome": "Fábio Aprovacao",
      "status": "concluido",
      "valor": 136.3,
      "descricao": "Registro sintético de aprovacao #6 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-7e25266bec"
    },
    {
      "id": 7,
      "codigo": "APR-8906",
      "nome": "Gisele Aprovacao",
      "status": "concluido",
      "valor": 89.06,
      "descricao": "Registro sintético de aprovacao #7 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-7e25266bec"
    },
    {
      "id": 8,
      "codigo": "APR-5501",
      "nome": "Hugo Aprovacao",
      "status": "pendente",
      "valor": 355.01,
      "descricao": "Registro sintético de aprovacao #8 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-7e25266bec"
    }
  ],
  "anexo": [
    {
      "id": 1,
      "codigo": "ANE-9749",
      "nome": "Ana Anexo",
      "status": "pendente",
      "valor": 367.49,
      "descricao": "Registro sintético de anexo #1 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-7e25266bec"
    },
    {
      "id": 2,
      "codigo": "ANE-8282",
      "nome": "Bruno Anexo",
      "status": "concluido",
      "valor": 262.82,
      "descricao": "Registro sintético de anexo #2 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-7e25266bec"
    },
    {
      "id": 3,
      "codigo": "ANE-9002",
      "nome": "Carla Anexo",
      "status": "concluido",
      "valor": 110.02,
      "descricao": "Registro sintético de anexo #3 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-7e25266bec"
    },
    {
      "id": 4,
      "codigo": "ANE-8839",
      "nome": "Diego Anexo",
      "status": "cancelado",
      "valor": 148.39,
      "descricao": "Registro sintético de anexo #4 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-7e25266bec"
    },
    {
      "id": 5,
      "codigo": "ANE-1678",
      "nome": "Elena Anexo",
      "status": "concluido",
      "valor": 346.78,
      "descricao": "Registro sintético de anexo #5 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-7e25266bec"
    },
    {
      "id": 6,
      "codigo": "ANE-5717",
      "nome": "Fábio Anexo",
      "status": "pendente",
      "valor": 277.17,
      "descricao": "Registro sintético de anexo #6 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-7e25266bec"
    },
    {
      "id": 7,
      "codigo": "ANE-8385",
      "nome": "Gisele Anexo",
      "status": "pendente",
      "valor": 503.85,
      "descricao": "Registro sintético de anexo #7 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-7e25266bec"
    },
    {
      "id": 8,
      "codigo": "ANE-8605",
      "nome": "Hugo Anexo",
      "status": "pendente",
      "valor": 426.05,
      "descricao": "Registro sintético de anexo #8 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-7e25266bec"
    }
  ]
}

def _load_store() -> dict:
    path = Path(__file__).with_name("seed.json")
    if path.is_file():
        try:
            payload = json.loads(path.read_text(encoding="utf-8"))
            data = payload.get("data") or payload
            if isinstance(data, dict):
                return data
        except Exception:
            pass
    return dict(_SEED_EMBEDDED)


STORE = _load_store()


@app.exception_handler(Exception)
async def problem_handler(request: Request, exc: Exception):
    return JSONResponse(
        status_code=500,
        media_type="application/problem+json",
        content={"type": "about:blank", "title": "Internal Server Error",
                 "status": 500, "instance": str(request.url.path)},
    )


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

@app.get("/v1/colaboradors")
def list_colaboradors(limit: int = 50):
    rows = STORE.get("colaborador", [])
    return {"items": rows[: max(1, min(limit, 200))], "total": len(rows),
            "synthetic": True}

@app.get("/v1/colaboradors/{item_id}")
def get_colaborador(item_id: int):
    for row in STORE.get("colaborador", []):
        if int(row.get("id", -1)) == int(item_id):
            return row
    return JSONResponse(
        status_code=404, media_type="application/problem+json",
        content={"type": "about:blank", "title": "Not Found", "status": 404,
                 "instance": "/v1/colaboradors/" + str(item_id)},
    )

@app.get("/v1/solicitacaos")
def list_solicitacaos(limit: int = 50):
    rows = STORE.get("solicitacao", [])
    return {"items": rows[: max(1, min(limit, 200))], "total": len(rows),
            "synthetic": True}

@app.get("/v1/solicitacaos/{item_id}")
def get_solicitacao(item_id: int):
    for row in STORE.get("solicitacao", []):
        if int(row.get("id", -1)) == int(item_id):
            return row
    return JSONResponse(
        status_code=404, media_type="application/problem+json",
        content={"type": "about:blank", "title": "Not Found", "status": 404,
                 "instance": "/v1/solicitacaos/" + str(item_id)},
    )

@app.get("/v1/aprovacaos")
def list_aprovacaos(limit: int = 50):
    rows = STORE.get("aprovacao", [])
    return {"items": rows[: max(1, min(limit, 200))], "total": len(rows),
            "synthetic": True}

@app.get("/v1/aprovacaos/{item_id}")
def get_aprovacao(item_id: int):
    for row in STORE.get("aprovacao", []):
        if int(row.get("id", -1)) == int(item_id):
            return row
    return JSONResponse(
        status_code=404, media_type="application/problem+json",
        content={"type": "about:blank", "title": "Not Found", "status": 404,
                 "instance": "/v1/aprovacaos/" + str(item_id)},
    )

@app.get("/v1/anexos")
def list_anexos(limit: int = 50):
    rows = STORE.get("anexo", [])
    return {"items": rows[: max(1, min(limit, 200))], "total": len(rows),
            "synthetic": True}

@app.get("/v1/anexos/{item_id}")
def get_anexo(item_id: int):
    for row in STORE.get("anexo", []):
        if int(row.get("id", -1)) == int(item_id):
            return row
    return JSONResponse(
        status_code=404, media_type="application/problem+json",
        content={"type": "about:blank", "title": "Not Found", "status": 404,
                 "instance": "/v1/anexos/" + str(item_id)},
    )

