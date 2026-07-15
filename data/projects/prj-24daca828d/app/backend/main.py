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
      "codigo": "COL-7057",
      "nome": "Ana Colaborador",
      "status": "pendente",
      "valor": 400.57,
      "descricao": "Registro sintético de colaborador #1 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-24daca828d",
      "email": "ana.colaborador1@exemplo.local",
      "papel": "operador"
    },
    {
      "id": 2,
      "codigo": "COL-2874",
      "nome": "Bruno Colaborador",
      "status": "concluido",
      "valor": 188.74,
      "descricao": "Registro sintético de colaborador #2 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-24daca828d",
      "email": "bruno.colaborador2@exemplo.local",
      "papel": "gestor"
    },
    {
      "id": 3,
      "codigo": "COL-9087",
      "nome": "Carla Colaborador",
      "status": "cancelado",
      "valor": 480.87,
      "descricao": "Registro sintético de colaborador #3 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-24daca828d",
      "email": "carla.colaborador3@exemplo.local",
      "papel": "usuario"
    },
    {
      "id": 4,
      "codigo": "COL-2795",
      "nome": "Diego Colaborador",
      "status": "cancelado",
      "valor": 317.95,
      "descricao": "Registro sintético de colaborador #4 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-24daca828d",
      "email": "diego.colaborador4@exemplo.local",
      "papel": "usuario"
    },
    {
      "id": 5,
      "codigo": "COL-4911",
      "nome": "Elena Colaborador",
      "status": "cancelado",
      "valor": 179.11,
      "descricao": "Registro sintético de colaborador #5 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-24daca828d",
      "email": "elena.colaborador5@exemplo.local",
      "papel": "usuario"
    },
    {
      "id": 6,
      "codigo": "COL-8236",
      "nome": "Fábio Colaborador",
      "status": "ativo",
      "valor": 252.36,
      "descricao": "Registro sintético de colaborador #6 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-24daca828d",
      "email": "fábio.colaborador6@exemplo.local",
      "papel": "admin"
    },
    {
      "id": 7,
      "codigo": "COL-3506",
      "nome": "Gisele Colaborador",
      "status": "concluido",
      "valor": 275.06,
      "descricao": "Registro sintético de colaborador #7 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-24daca828d",
      "email": "gisele.colaborador7@exemplo.local",
      "papel": "gestor"
    },
    {
      "id": 8,
      "codigo": "COL-9115",
      "nome": "Hugo Colaborador",
      "status": "cancelado",
      "valor": 491.15,
      "descricao": "Registro sintético de colaborador #8 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-24daca828d",
      "email": "hugo.colaborador8@exemplo.local",
      "papel": "usuario"
    }
  ],
  "solicitacao": [
    {
      "id": 1,
      "codigo": "SOL-7961",
      "nome": "Ana Solicitacao",
      "status": "pendente",
      "valor": 389.61,
      "descricao": "Registro sintético de solicitacao #1 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-24daca828d",
      "referencia": "REF-87961",
      "prioridade": "media"
    },
    {
      "id": 2,
      "codigo": "SOL-1732",
      "nome": "Bruno Solicitacao",
      "status": "ativo",
      "valor": 87.32,
      "descricao": "Registro sintético de solicitacao #2 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-24daca828d",
      "referencia": "REF-57732",
      "prioridade": "baixa"
    },
    {
      "id": 3,
      "codigo": "SOL-3883",
      "nome": "Carla Solicitacao",
      "status": "cancelado",
      "valor": 368.83,
      "descricao": "Registro sintético de solicitacao #3 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-24daca828d",
      "referencia": "REF-35883",
      "prioridade": "baixa"
    },
    {
      "id": 4,
      "codigo": "SOL-3037",
      "nome": "Diego Solicitacao",
      "status": "pendente",
      "valor": 380.37,
      "descricao": "Registro sintético de solicitacao #4 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-24daca828d",
      "referencia": "REF-87037",
      "prioridade": "baixa"
    },
    {
      "id": 5,
      "codigo": "SOL-5355",
      "nome": "Elena Solicitacao",
      "status": "cancelado",
      "valor": 203.55,
      "descricao": "Registro sintético de solicitacao #5 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-24daca828d",
      "referencia": "REF-19355",
      "prioridade": "alta"
    },
    {
      "id": 6,
      "codigo": "SOL-3052",
      "nome": "Fábio Solicitacao",
      "status": "ativo",
      "valor": 10.52,
      "descricao": "Registro sintético de solicitacao #6 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-24daca828d",
      "referencia": "REF-50052",
      "prioridade": "baixa"
    },
    {
      "id": 7,
      "codigo": "SOL-8487",
      "nome": "Gisele Solicitacao",
      "status": "cancelado",
      "valor": 274.87,
      "descricao": "Registro sintético de solicitacao #7 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-24daca828d",
      "referencia": "REF-76487",
      "prioridade": "alta"
    },
    {
      "id": 8,
      "codigo": "SOL-3505",
      "nome": "Hugo Solicitacao",
      "status": "pendente",
      "valor": 415.05,
      "descricao": "Registro sintético de solicitacao #8 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-24daca828d",
      "referencia": "REF-90505",
      "prioridade": "baixa"
    }
  ],
  "aprovacao": [
    {
      "id": 1,
      "codigo": "APR-9124",
      "nome": "Ana Aprovacao",
      "status": "ativo",
      "valor": 391.24,
      "descricao": "Registro sintético de aprovacao #1 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-24daca828d"
    },
    {
      "id": 2,
      "codigo": "APR-5352",
      "nome": "Bruno Aprovacao",
      "status": "ativo",
      "valor": 223.52,
      "descricao": "Registro sintético de aprovacao #2 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-24daca828d"
    },
    {
      "id": 3,
      "codigo": "APR-2437",
      "nome": "Carla Aprovacao",
      "status": "pendente",
      "valor": 224.37,
      "descricao": "Registro sintético de aprovacao #3 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-24daca828d"
    },
    {
      "id": 4,
      "codigo": "APR-9080",
      "nome": "Diego Aprovacao",
      "status": "ativo",
      "valor": 350.8,
      "descricao": "Registro sintético de aprovacao #4 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-24daca828d"
    },
    {
      "id": 5,
      "codigo": "APR-7633",
      "nome": "Elena Aprovacao",
      "status": "pendente",
      "valor": 426.33,
      "descricao": "Registro sintético de aprovacao #5 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-24daca828d"
    },
    {
      "id": 6,
      "codigo": "APR-1593",
      "nome": "Fábio Aprovacao",
      "status": "pendente",
      "valor": 335.93,
      "descricao": "Registro sintético de aprovacao #6 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-24daca828d"
    },
    {
      "id": 7,
      "codigo": "APR-3353",
      "nome": "Gisele Aprovacao",
      "status": "pendente",
      "valor": 273.53,
      "descricao": "Registro sintético de aprovacao #7 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-24daca828d"
    },
    {
      "id": 8,
      "codigo": "APR-7392",
      "nome": "Hugo Aprovacao",
      "status": "ativo",
      "valor": 403.92,
      "descricao": "Registro sintético de aprovacao #8 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-24daca828d"
    }
  ],
  "anexo": [
    {
      "id": 1,
      "codigo": "ANE-3005",
      "nome": "Ana Anexo",
      "status": "pendente",
      "valor": 400.05,
      "descricao": "Registro sintético de anexo #1 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-24daca828d"
    },
    {
      "id": 2,
      "codigo": "ANE-9638",
      "nome": "Bruno Anexo",
      "status": "concluido",
      "valor": 286.38,
      "descricao": "Registro sintético de anexo #2 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-24daca828d"
    },
    {
      "id": 3,
      "codigo": "ANE-4340",
      "nome": "Carla Anexo",
      "status": "ativo",
      "valor": 353.4,
      "descricao": "Registro sintético de anexo #3 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-24daca828d"
    },
    {
      "id": 4,
      "codigo": "ANE-4481",
      "nome": "Diego Anexo",
      "status": "pendente",
      "valor": 384.81,
      "descricao": "Registro sintético de anexo #4 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-24daca828d"
    },
    {
      "id": 5,
      "codigo": "ANE-3577",
      "nome": "Elena Anexo",
      "status": "pendente",
      "valor": 205.77,
      "descricao": "Registro sintético de anexo #5 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-24daca828d"
    },
    {
      "id": 6,
      "codigo": "ANE-9162",
      "nome": "Fábio Anexo",
      "status": "concluido",
      "valor": 91.62,
      "descricao": "Registro sintético de anexo #6 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-24daca828d"
    },
    {
      "id": 7,
      "codigo": "ANE-7654",
      "nome": "Gisele Anexo",
      "status": "concluido",
      "valor": 256.54,
      "descricao": "Registro sintético de anexo #7 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-24daca828d"
    },
    {
      "id": 8,
      "codigo": "ANE-6648",
      "nome": "Hugo Anexo",
      "status": "ativo",
      "valor": 326.48,
      "descricao": "Registro sintético de anexo #8 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-24daca828d"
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

