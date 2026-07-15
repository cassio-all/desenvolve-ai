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
      "codigo": "COL-6662",
      "nome": "Ana Colaborador",
      "status": "concluido",
      "valor": 336.62,
      "descricao": "Registro sintético de colaborador #1 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-9ba8c3dc7a",
      "email": "ana.colaborador1@exemplo.local",
      "papel": "gestor"
    },
    {
      "id": 2,
      "codigo": "COL-2456",
      "nome": "Bruno Colaborador",
      "status": "ativo",
      "valor": 454.56,
      "descricao": "Registro sintético de colaborador #2 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-9ba8c3dc7a",
      "email": "bruno.colaborador2@exemplo.local",
      "papel": "admin"
    },
    {
      "id": 3,
      "codigo": "COL-6992",
      "nome": "Carla Colaborador",
      "status": "ativo",
      "valor": 399.92,
      "descricao": "Registro sintético de colaborador #3 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-9ba8c3dc7a",
      "email": "carla.colaborador3@exemplo.local",
      "papel": "admin"
    },
    {
      "id": 4,
      "codigo": "COL-9355",
      "nome": "Diego Colaborador",
      "status": "cancelado",
      "valor": 143.55,
      "descricao": "Registro sintético de colaborador #4 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-9ba8c3dc7a",
      "email": "diego.colaborador4@exemplo.local",
      "papel": "usuario"
    },
    {
      "id": 5,
      "codigo": "COL-2293",
      "nome": "Elena Colaborador",
      "status": "pendente",
      "valor": 62.93,
      "descricao": "Registro sintético de colaborador #5 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-9ba8c3dc7a",
      "email": "elena.colaborador5@exemplo.local",
      "papel": "operador"
    },
    {
      "id": 6,
      "codigo": "COL-1812",
      "nome": "Fábio Colaborador",
      "status": "ativo",
      "valor": 418.12,
      "descricao": "Registro sintético de colaborador #6 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-9ba8c3dc7a",
      "email": "fábio.colaborador6@exemplo.local",
      "papel": "admin"
    },
    {
      "id": 7,
      "codigo": "COL-4764",
      "nome": "Gisele Colaborador",
      "status": "ativo",
      "valor": 307.64,
      "descricao": "Registro sintético de colaborador #7 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-9ba8c3dc7a",
      "email": "gisele.colaborador7@exemplo.local",
      "papel": "admin"
    },
    {
      "id": 8,
      "codigo": "COL-4383",
      "nome": "Hugo Colaborador",
      "status": "cancelado",
      "valor": 133.83,
      "descricao": "Registro sintético de colaborador #8 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-9ba8c3dc7a",
      "email": "hugo.colaborador8@exemplo.local",
      "papel": "usuario"
    }
  ],
  "solicitacao": [
    {
      "id": 1,
      "codigo": "SOL-1395",
      "nome": "Ana Solicitacao",
      "status": "cancelado",
      "valor": 123.95,
      "descricao": "Registro sintético de solicitacao #1 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-9ba8c3dc7a",
      "referencia": "REF-61395",
      "prioridade": "alta"
    },
    {
      "id": 2,
      "codigo": "SOL-2122",
      "nome": "Bruno Solicitacao",
      "status": "concluido",
      "valor": 171.22,
      "descricao": "Registro sintético de solicitacao #2 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-9ba8c3dc7a",
      "referencia": "REF-66122",
      "prioridade": "baixa"
    },
    {
      "id": 3,
      "codigo": "SOL-2256",
      "nome": "Carla Solicitacao",
      "status": "ativo",
      "valor": 22.56,
      "descricao": "Registro sintético de solicitacao #3 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-9ba8c3dc7a",
      "referencia": "REF-51256",
      "prioridade": "alta"
    },
    {
      "id": 4,
      "codigo": "SOL-2926",
      "nome": "Diego Solicitacao",
      "status": "concluido",
      "valor": 219.26,
      "descricao": "Registro sintético de solicitacao #4 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-9ba8c3dc7a",
      "referencia": "REF-70926",
      "prioridade": "baixa"
    },
    {
      "id": 5,
      "codigo": "SOL-5718",
      "nome": "Elena Solicitacao",
      "status": "concluido",
      "valor": 417.18,
      "descricao": "Registro sintético de solicitacao #5 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-9ba8c3dc7a",
      "referencia": "REF-90718",
      "prioridade": "alta"
    },
    {
      "id": 6,
      "codigo": "SOL-2501",
      "nome": "Fábio Solicitacao",
      "status": "pendente",
      "valor": 495.01,
      "descricao": "Registro sintético de solicitacao #6 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-9ba8c3dc7a",
      "referencia": "REF-48501",
      "prioridade": "media"
    },
    {
      "id": 7,
      "codigo": "SOL-4262",
      "nome": "Gisele Solicitacao",
      "status": "concluido",
      "valor": 242.62,
      "descricao": "Registro sintético de solicitacao #7 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-9ba8c3dc7a",
      "referencia": "REF-73262",
      "prioridade": "media"
    },
    {
      "id": 8,
      "codigo": "SOL-5993",
      "nome": "Hugo Solicitacao",
      "status": "pendente",
      "valor": 159.93,
      "descricao": "Registro sintético de solicitacao #8 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-9ba8c3dc7a",
      "referencia": "REF-14993",
      "prioridade": "media"
    }
  ],
  "aprovacao": [
    {
      "id": 1,
      "codigo": "APR-2512",
      "nome": "Ana Aprovacao",
      "status": "ativo",
      "valor": 135.12,
      "descricao": "Registro sintético de aprovacao #1 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-9ba8c3dc7a"
    },
    {
      "id": 2,
      "codigo": "APR-2387",
      "nome": "Bruno Aprovacao",
      "status": "cancelado",
      "valor": 233.87,
      "descricao": "Registro sintético de aprovacao #2 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-9ba8c3dc7a"
    },
    {
      "id": 3,
      "codigo": "APR-2872",
      "nome": "Carla Aprovacao",
      "status": "ativo",
      "valor": 358.72,
      "descricao": "Registro sintético de aprovacao #3 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-9ba8c3dc7a"
    },
    {
      "id": 4,
      "codigo": "APR-3719",
      "nome": "Diego Aprovacao",
      "status": "cancelado",
      "valor": 27.19,
      "descricao": "Registro sintético de aprovacao #4 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-9ba8c3dc7a"
    },
    {
      "id": 5,
      "codigo": "APR-1807",
      "nome": "Elena Aprovacao",
      "status": "cancelado",
      "valor": 158.07,
      "descricao": "Registro sintético de aprovacao #5 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-9ba8c3dc7a"
    },
    {
      "id": 6,
      "codigo": "APR-1364",
      "nome": "Fábio Aprovacao",
      "status": "ativo",
      "valor": 53.64,
      "descricao": "Registro sintético de aprovacao #6 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-9ba8c3dc7a"
    },
    {
      "id": 7,
      "codigo": "APR-6631",
      "nome": "Gisele Aprovacao",
      "status": "cancelado",
      "valor": 466.31,
      "descricao": "Registro sintético de aprovacao #7 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-9ba8c3dc7a"
    },
    {
      "id": 8,
      "codigo": "APR-8499",
      "nome": "Hugo Aprovacao",
      "status": "cancelado",
      "valor": 404.99,
      "descricao": "Registro sintético de aprovacao #8 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-9ba8c3dc7a"
    }
  ],
  "anexo": [
    {
      "id": 1,
      "codigo": "ANE-2113",
      "nome": "Ana Anexo",
      "status": "pendente",
      "valor": 431.13,
      "descricao": "Registro sintético de anexo #1 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-9ba8c3dc7a"
    },
    {
      "id": 2,
      "codigo": "ANE-5965",
      "nome": "Bruno Anexo",
      "status": "pendente",
      "valor": 19.65,
      "descricao": "Registro sintético de anexo #2 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-9ba8c3dc7a"
    },
    {
      "id": 3,
      "codigo": "ANE-4927",
      "nome": "Carla Anexo",
      "status": "cancelado",
      "valor": 359.27,
      "descricao": "Registro sintético de anexo #3 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-9ba8c3dc7a"
    },
    {
      "id": 4,
      "codigo": "ANE-2791",
      "nome": "Diego Anexo",
      "status": "cancelado",
      "valor": 367.91,
      "descricao": "Registro sintético de anexo #4 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-9ba8c3dc7a"
    },
    {
      "id": 5,
      "codigo": "ANE-3113",
      "nome": "Elena Anexo",
      "status": "pendente",
      "valor": 121.13,
      "descricao": "Registro sintético de anexo #5 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-9ba8c3dc7a"
    },
    {
      "id": 6,
      "codigo": "ANE-5171",
      "nome": "Fábio Anexo",
      "status": "cancelado",
      "valor": 161.71,
      "descricao": "Registro sintético de anexo #6 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-9ba8c3dc7a"
    },
    {
      "id": 7,
      "codigo": "ANE-2169",
      "nome": "Gisele Anexo",
      "status": "pendente",
      "valor": 371.69,
      "descricao": "Registro sintético de anexo #7 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-9ba8c3dc7a"
    },
    {
      "id": 8,
      "codigo": "ANE-7494",
      "nome": "Hugo Anexo",
      "status": "concluido",
      "valor": 64.94,
      "descricao": "Registro sintético de anexo #8 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-9ba8c3dc7a"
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

