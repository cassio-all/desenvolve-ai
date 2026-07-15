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
      "codigo": "COL-2085",
      "nome": "Ana Colaborador",
      "status": "pendente",
      "valor": 390.85,
      "descricao": "Registro sintético de colaborador #1 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-b25ae5e50b",
      "email": "ana.colaborador1@exemplo.local",
      "papel": "operador"
    },
    {
      "id": 2,
      "codigo": "COL-5029",
      "nome": "Bruno Colaborador",
      "status": "pendente",
      "valor": 300.29,
      "descricao": "Registro sintético de colaborador #2 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-b25ae5e50b",
      "email": "bruno.colaborador2@exemplo.local",
      "papel": "operador"
    },
    {
      "id": 3,
      "codigo": "COL-1121",
      "nome": "Carla Colaborador",
      "status": "pendente",
      "valor": 151.21,
      "descricao": "Registro sintético de colaborador #3 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-b25ae5e50b",
      "email": "carla.colaborador3@exemplo.local",
      "papel": "operador"
    },
    {
      "id": 4,
      "codigo": "COL-3238",
      "nome": "Diego Colaborador",
      "status": "concluido",
      "valor": 352.38,
      "descricao": "Registro sintético de colaborador #4 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-b25ae5e50b",
      "email": "diego.colaborador4@exemplo.local",
      "papel": "gestor"
    },
    {
      "id": 5,
      "codigo": "COL-1690",
      "nome": "Elena Colaborador",
      "status": "concluido",
      "valor": 476.9,
      "descricao": "Registro sintético de colaborador #5 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-b25ae5e50b",
      "email": "elena.colaborador5@exemplo.local",
      "papel": "gestor"
    },
    {
      "id": 6,
      "codigo": "COL-3853",
      "nome": "Fábio Colaborador",
      "status": "pendente",
      "valor": 208.53,
      "descricao": "Registro sintético de colaborador #6 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-b25ae5e50b",
      "email": "fábio.colaborador6@exemplo.local",
      "papel": "operador"
    },
    {
      "id": 7,
      "codigo": "COL-5659",
      "nome": "Gisele Colaborador",
      "status": "cancelado",
      "valor": 446.59,
      "descricao": "Registro sintético de colaborador #7 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-b25ae5e50b",
      "email": "gisele.colaborador7@exemplo.local",
      "papel": "usuario"
    },
    {
      "id": 8,
      "codigo": "COL-9308",
      "nome": "Hugo Colaborador",
      "status": "ativo",
      "valor": 373.08,
      "descricao": "Registro sintético de colaborador #8 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-b25ae5e50b",
      "email": "hugo.colaborador8@exemplo.local",
      "papel": "admin"
    }
  ],
  "solicitacao": [
    {
      "id": 1,
      "codigo": "SOL-1719",
      "nome": "Ana Solicitacao",
      "status": "cancelado",
      "valor": 447.19,
      "descricao": "Registro sintético de solicitacao #1 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-b25ae5e50b",
      "referencia": "REF-43719",
      "prioridade": "alta"
    },
    {
      "id": 2,
      "codigo": "SOL-1850",
      "nome": "Bruno Solicitacao",
      "status": "concluido",
      "valor": 338.5,
      "descricao": "Registro sintético de solicitacao #2 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-b25ae5e50b",
      "referencia": "REF-32850",
      "prioridade": "media"
    },
    {
      "id": 3,
      "codigo": "SOL-1256",
      "nome": "Carla Solicitacao",
      "status": "ativo",
      "valor": 502.56,
      "descricao": "Registro sintético de solicitacao #3 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-b25ae5e50b",
      "referencia": "REF-49256",
      "prioridade": "media"
    },
    {
      "id": 4,
      "codigo": "SOL-1317",
      "nome": "Diego Solicitacao",
      "status": "pendente",
      "valor": 253.17,
      "descricao": "Registro sintético de solicitacao #4 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-b25ae5e50b",
      "referencia": "REF-24317",
      "prioridade": "alta"
    },
    {
      "id": 5,
      "codigo": "SOL-4189",
      "nome": "Elena Solicitacao",
      "status": "pendente",
      "valor": 441.89,
      "descricao": "Registro sintético de solicitacao #5 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-b25ae5e50b",
      "referencia": "REF-93189",
      "prioridade": "baixa"
    },
    {
      "id": 6,
      "codigo": "SOL-3519",
      "nome": "Fábio Solicitacao",
      "status": "cancelado",
      "valor": 125.19,
      "descricao": "Registro sintético de solicitacao #6 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-b25ae5e50b",
      "referencia": "REF-11519",
      "prioridade": "alta"
    },
    {
      "id": 7,
      "codigo": "SOL-4181",
      "nome": "Gisele Solicitacao",
      "status": "pendente",
      "valor": 131.81,
      "descricao": "Registro sintético de solicitacao #7 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-b25ae5e50b",
      "referencia": "REF-12181",
      "prioridade": "media"
    },
    {
      "id": 8,
      "codigo": "SOL-4051",
      "nome": "Hugo Solicitacao",
      "status": "cancelado",
      "valor": 140.51,
      "descricao": "Registro sintético de solicitacao #8 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-b25ae5e50b",
      "referencia": "REF-13051",
      "prioridade": "baixa"
    }
  ],
  "aprovacao": [
    {
      "id": 1,
      "codigo": "APR-1038",
      "nome": "Ana Aprovacao",
      "status": "concluido",
      "valor": 400.38,
      "descricao": "Registro sintético de aprovacao #1 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-b25ae5e50b"
    },
    {
      "id": 2,
      "codigo": "APR-9744",
      "nome": "Bruno Aprovacao",
      "status": "ativo",
      "valor": 457.44,
      "descricao": "Registro sintético de aprovacao #2 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-b25ae5e50b"
    },
    {
      "id": 3,
      "codigo": "APR-3832",
      "nome": "Carla Aprovacao",
      "status": "ativo",
      "valor": 338.32,
      "descricao": "Registro sintético de aprovacao #3 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-b25ae5e50b"
    },
    {
      "id": 4,
      "codigo": "APR-7969",
      "nome": "Diego Aprovacao",
      "status": "pendente",
      "valor": 439.69,
      "descricao": "Registro sintético de aprovacao #4 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-b25ae5e50b"
    },
    {
      "id": 5,
      "codigo": "APR-9557",
      "nome": "Elena Aprovacao",
      "status": "pendente",
      "valor": 435.57,
      "descricao": "Registro sintético de aprovacao #5 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-b25ae5e50b"
    },
    {
      "id": 6,
      "codigo": "APR-9123",
      "nome": "Fábio Aprovacao",
      "status": "cancelado",
      "valor": 71.23,
      "descricao": "Registro sintético de aprovacao #6 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-b25ae5e50b"
    },
    {
      "id": 7,
      "codigo": "APR-9800",
      "nome": "Gisele Aprovacao",
      "status": "ativo",
      "valor": 458.0,
      "descricao": "Registro sintético de aprovacao #7 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-b25ae5e50b"
    },
    {
      "id": 8,
      "codigo": "APR-5419",
      "nome": "Hugo Aprovacao",
      "status": "cancelado",
      "valor": 494.19,
      "descricao": "Registro sintético de aprovacao #8 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-b25ae5e50b"
    }
  ],
  "anexo": [
    {
      "id": 1,
      "codigo": "ANE-9201",
      "nome": "Ana Anexo",
      "status": "pendente",
      "valor": 392.01,
      "descricao": "Registro sintético de anexo #1 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-b25ae5e50b"
    },
    {
      "id": 2,
      "codigo": "ANE-3011",
      "nome": "Bruno Anexo",
      "status": "cancelado",
      "valor": 440.11,
      "descricao": "Registro sintético de anexo #2 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-b25ae5e50b"
    },
    {
      "id": 3,
      "codigo": "ANE-2592",
      "nome": "Carla Anexo",
      "status": "ativo",
      "valor": 455.92,
      "descricao": "Registro sintético de anexo #3 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-b25ae5e50b"
    },
    {
      "id": 4,
      "codigo": "ANE-8347",
      "nome": "Diego Anexo",
      "status": "cancelado",
      "valor": 163.47,
      "descricao": "Registro sintético de anexo #4 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-b25ae5e50b"
    },
    {
      "id": 5,
      "codigo": "ANE-6429",
      "nome": "Elena Anexo",
      "status": "pendente",
      "valor": 324.29,
      "descricao": "Registro sintético de anexo #5 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-b25ae5e50b"
    },
    {
      "id": 6,
      "codigo": "ANE-1077",
      "nome": "Fábio Anexo",
      "status": "pendente",
      "valor": 370.77,
      "descricao": "Registro sintético de anexo #6 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-b25ae5e50b"
    },
    {
      "id": 7,
      "codigo": "ANE-6510",
      "nome": "Gisele Anexo",
      "status": "concluido",
      "valor": 95.1,
      "descricao": "Registro sintético de anexo #7 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-b25ae5e50b"
    },
    {
      "id": 8,
      "codigo": "ANE-3661",
      "nome": "Hugo Anexo",
      "status": "pendente",
      "valor": 296.61,
      "descricao": "Registro sintético de anexo #8 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-b25ae5e50b"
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

