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
      "codigo": "COL-1404",
      "nome": "Ana Colaborador",
      "status": "ativo",
      "valor": 334.04,
      "descricao": "Registro sintético de colaborador #1 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-33995e08a4",
      "email": "ana.colaborador1@exemplo.local",
      "papel": "admin"
    },
    {
      "id": 2,
      "codigo": "COL-2634",
      "nome": "Bruno Colaborador",
      "status": "concluido",
      "valor": 376.34,
      "descricao": "Registro sintético de colaborador #2 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-33995e08a4",
      "email": "bruno.colaborador2@exemplo.local",
      "papel": "gestor"
    },
    {
      "id": 3,
      "codigo": "COL-8253",
      "nome": "Carla Colaborador",
      "status": "pendente",
      "valor": 382.53,
      "descricao": "Registro sintético de colaborador #3 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-33995e08a4",
      "email": "carla.colaborador3@exemplo.local",
      "papel": "operador"
    },
    {
      "id": 4,
      "codigo": "COL-7957",
      "nome": "Diego Colaborador",
      "status": "pendente",
      "valor": 329.57,
      "descricao": "Registro sintético de colaborador #4 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-33995e08a4",
      "email": "diego.colaborador4@exemplo.local",
      "papel": "operador"
    },
    {
      "id": 5,
      "codigo": "COL-2853",
      "nome": "Elena Colaborador",
      "status": "pendente",
      "valor": 88.53,
      "descricao": "Registro sintético de colaborador #5 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-33995e08a4",
      "email": "elena.colaborador5@exemplo.local",
      "papel": "operador"
    },
    {
      "id": 6,
      "codigo": "COL-8480",
      "nome": "Fábio Colaborador",
      "status": "ativo",
      "valor": 354.8,
      "descricao": "Registro sintético de colaborador #6 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-33995e08a4",
      "email": "fábio.colaborador6@exemplo.local",
      "papel": "admin"
    },
    {
      "id": 7,
      "codigo": "COL-3494",
      "nome": "Gisele Colaborador",
      "status": "concluido",
      "valor": 174.94,
      "descricao": "Registro sintético de colaborador #7 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-33995e08a4",
      "email": "gisele.colaborador7@exemplo.local",
      "papel": "gestor"
    },
    {
      "id": 8,
      "codigo": "COL-6982",
      "nome": "Hugo Colaborador",
      "status": "concluido",
      "valor": 29.82,
      "descricao": "Registro sintético de colaborador #8 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-33995e08a4",
      "email": "hugo.colaborador8@exemplo.local",
      "papel": "gestor"
    }
  ],
  "solicitacao": [
    {
      "id": 1,
      "codigo": "SOL-7433",
      "nome": "Ana Solicitacao",
      "status": "pendente",
      "valor": 374.33,
      "descricao": "Registro sintético de solicitacao #1 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-33995e08a4",
      "referencia": "REF-36433",
      "prioridade": "media"
    },
    {
      "id": 2,
      "codigo": "SOL-8747",
      "nome": "Bruno Solicitacao",
      "status": "cancelado",
      "valor": 157.47,
      "descricao": "Registro sintético de solicitacao #2 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-33995e08a4",
      "referencia": "REF-64747",
      "prioridade": "media"
    },
    {
      "id": 3,
      "codigo": "SOL-7868",
      "nome": "Carla Solicitacao",
      "status": "ativo",
      "valor": 408.68,
      "descricao": "Registro sintético de solicitacao #3 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-33995e08a4",
      "referencia": "REF-89868",
      "prioridade": "media"
    },
    {
      "id": 4,
      "codigo": "SOL-2824",
      "nome": "Diego Solicitacao",
      "status": "ativo",
      "valor": 218.24,
      "descricao": "Registro sintético de solicitacao #4 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-33995e08a4",
      "referencia": "REF-20824",
      "prioridade": "baixa"
    },
    {
      "id": 5,
      "codigo": "SOL-7789",
      "nome": "Elena Solicitacao",
      "status": "pendente",
      "valor": 67.89,
      "descricao": "Registro sintético de solicitacao #5 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-33995e08a4",
      "referencia": "REF-05789",
      "prioridade": "baixa"
    },
    {
      "id": 6,
      "codigo": "SOL-8074",
      "nome": "Fábio Solicitacao",
      "status": "concluido",
      "valor": 200.74,
      "descricao": "Registro sintético de solicitacao #6 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-33995e08a4",
      "referencia": "REF-69074",
      "prioridade": "baixa"
    },
    {
      "id": 7,
      "codigo": "SOL-8346",
      "nome": "Gisele Solicitacao",
      "status": "concluido",
      "valor": 13.46,
      "descricao": "Registro sintético de solicitacao #7 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-33995e08a4",
      "referencia": "REF-50346",
      "prioridade": "alta"
    },
    {
      "id": 8,
      "codigo": "SOL-4138",
      "nome": "Hugo Solicitacao",
      "status": "concluido",
      "valor": 201.38,
      "descricao": "Registro sintético de solicitacao #8 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-33995e08a4",
      "referencia": "REF-69138",
      "prioridade": "baixa"
    }
  ],
  "aprovacao": [
    {
      "id": 1,
      "codigo": "APR-3172",
      "nome": "Ana Aprovacao",
      "status": "ativo",
      "valor": 41.72,
      "descricao": "Registro sintético de aprovacao #1 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-33995e08a4"
    },
    {
      "id": 2,
      "codigo": "APR-1138",
      "nome": "Bruno Aprovacao",
      "status": "concluido",
      "valor": 151.38,
      "descricao": "Registro sintético de aprovacao #2 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-33995e08a4"
    },
    {
      "id": 3,
      "codigo": "APR-4446",
      "nome": "Carla Aprovacao",
      "status": "concluido",
      "valor": 304.46,
      "descricao": "Registro sintético de aprovacao #3 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-33995e08a4"
    },
    {
      "id": 4,
      "codigo": "APR-7690",
      "nome": "Diego Aprovacao",
      "status": "concluido",
      "valor": 106.9,
      "descricao": "Registro sintético de aprovacao #4 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-33995e08a4"
    },
    {
      "id": 5,
      "codigo": "APR-3743",
      "nome": "Elena Aprovacao",
      "status": "cancelado",
      "valor": 507.43,
      "descricao": "Registro sintético de aprovacao #5 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-33995e08a4"
    },
    {
      "id": 6,
      "codigo": "APR-3345",
      "nome": "Fábio Aprovacao",
      "status": "pendente",
      "valor": 363.45,
      "descricao": "Registro sintético de aprovacao #6 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-33995e08a4"
    },
    {
      "id": 7,
      "codigo": "APR-6435",
      "nome": "Gisele Aprovacao",
      "status": "cancelado",
      "valor": 494.35,
      "descricao": "Registro sintético de aprovacao #7 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-33995e08a4"
    },
    {
      "id": 8,
      "codigo": "APR-8667",
      "nome": "Hugo Aprovacao",
      "status": "cancelado",
      "valor": 136.67,
      "descricao": "Registro sintético de aprovacao #8 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-33995e08a4"
    }
  ],
  "anexo": [
    {
      "id": 1,
      "codigo": "ANE-2247",
      "nome": "Ana Anexo",
      "status": "cancelado",
      "valor": 302.47,
      "descricao": "Registro sintético de anexo #1 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-33995e08a4"
    },
    {
      "id": 2,
      "codigo": "ANE-2660",
      "nome": "Bruno Anexo",
      "status": "ativo",
      "valor": 256.6,
      "descricao": "Registro sintético de anexo #2 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-33995e08a4"
    },
    {
      "id": 3,
      "codigo": "ANE-5212",
      "nome": "Carla Anexo",
      "status": "ativo",
      "valor": 312.12,
      "descricao": "Registro sintético de anexo #3 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-33995e08a4"
    },
    {
      "id": 4,
      "codigo": "ANE-5951",
      "nome": "Diego Anexo",
      "status": "cancelado",
      "valor": 459.51,
      "descricao": "Registro sintético de anexo #4 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-33995e08a4"
    },
    {
      "id": 5,
      "codigo": "ANE-7416",
      "nome": "Elena Anexo",
      "status": "ativo",
      "valor": 54.16,
      "descricao": "Registro sintético de anexo #5 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-33995e08a4"
    },
    {
      "id": 6,
      "codigo": "ANE-8386",
      "nome": "Fábio Anexo",
      "status": "concluido",
      "valor": 173.86,
      "descricao": "Registro sintético de anexo #6 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-33995e08a4"
    },
    {
      "id": 7,
      "codigo": "ANE-3400",
      "nome": "Gisele Anexo",
      "status": "ativo",
      "valor": 104.0,
      "descricao": "Registro sintético de anexo #7 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-33995e08a4"
    },
    {
      "id": 8,
      "codigo": "ANE-2478",
      "nome": "Hugo Anexo",
      "status": "concluido",
      "valor": 314.78,
      "descricao": "Registro sintético de anexo #8 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-33995e08a4"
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

