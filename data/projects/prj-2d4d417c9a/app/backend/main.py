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
      "codigo": "COL-4706",
      "nome": "Ana Colaborador",
      "status": "concluido",
      "valor": 107.06,
      "descricao": "Registro sintético de colaborador #1 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-2d4d417c9a",
      "email": "ana.colaborador1@exemplo.local",
      "papel": "gestor"
    },
    {
      "id": 2,
      "codigo": "COL-2513",
      "nome": "Bruno Colaborador",
      "status": "pendente",
      "valor": 165.13,
      "descricao": "Registro sintético de colaborador #2 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-2d4d417c9a",
      "email": "bruno.colaborador2@exemplo.local",
      "papel": "operador"
    },
    {
      "id": 3,
      "codigo": "COL-6076",
      "nome": "Carla Colaborador",
      "status": "ativo",
      "valor": 490.76,
      "descricao": "Registro sintético de colaborador #3 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-2d4d417c9a",
      "email": "carla.colaborador3@exemplo.local",
      "papel": "admin"
    },
    {
      "id": 4,
      "codigo": "COL-2263",
      "nome": "Diego Colaborador",
      "status": "cancelado",
      "valor": 362.63,
      "descricao": "Registro sintético de colaborador #4 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-2d4d417c9a",
      "email": "diego.colaborador4@exemplo.local",
      "papel": "usuario"
    },
    {
      "id": 5,
      "codigo": "COL-3226",
      "nome": "Elena Colaborador",
      "status": "concluido",
      "valor": 332.26,
      "descricao": "Registro sintético de colaborador #5 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-2d4d417c9a",
      "email": "elena.colaborador5@exemplo.local",
      "papel": "gestor"
    },
    {
      "id": 6,
      "codigo": "COL-2780",
      "nome": "Fábio Colaborador",
      "status": "ativo",
      "valor": 307.8,
      "descricao": "Registro sintético de colaborador #6 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-2d4d417c9a",
      "email": "fábio.colaborador6@exemplo.local",
      "papel": "admin"
    },
    {
      "id": 7,
      "codigo": "COL-5410",
      "nome": "Gisele Colaborador",
      "status": "concluido",
      "valor": 344.1,
      "descricao": "Registro sintético de colaborador #7 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-2d4d417c9a",
      "email": "gisele.colaborador7@exemplo.local",
      "papel": "gestor"
    },
    {
      "id": 8,
      "codigo": "COL-3248",
      "nome": "Hugo Colaborador",
      "status": "ativo",
      "valor": 172.48,
      "descricao": "Registro sintético de colaborador #8 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-2d4d417c9a",
      "email": "hugo.colaborador8@exemplo.local",
      "papel": "admin"
    }
  ],
  "solicitacao": [
    {
      "id": 1,
      "codigo": "SOL-3321",
      "nome": "Ana Solicitacao",
      "status": "pendente",
      "valor": 443.21,
      "descricao": "Registro sintético de solicitacao #1 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-2d4d417c9a",
      "referencia": "REF-43321",
      "prioridade": "alta"
    },
    {
      "id": 2,
      "codigo": "SOL-3636",
      "nome": "Bruno Solicitacao",
      "status": "ativo",
      "valor": 226.36,
      "descricao": "Registro sintético de solicitacao #2 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-2d4d417c9a",
      "referencia": "REF-21636",
      "prioridade": "alta"
    },
    {
      "id": 3,
      "codigo": "SOL-8331",
      "nome": "Carla Solicitacao",
      "status": "cancelado",
      "valor": 113.31,
      "descricao": "Registro sintético de solicitacao #3 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-2d4d417c9a",
      "referencia": "REF-60331",
      "prioridade": "alta"
    },
    {
      "id": 4,
      "codigo": "SOL-6315",
      "nome": "Diego Solicitacao",
      "status": "cancelado",
      "valor": 213.15,
      "descricao": "Registro sintético de solicitacao #4 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-2d4d417c9a",
      "referencia": "REF-70315",
      "prioridade": "alta"
    },
    {
      "id": 5,
      "codigo": "SOL-3629",
      "nome": "Elena Solicitacao",
      "status": "pendente",
      "valor": 206.29,
      "descricao": "Registro sintético de solicitacao #5 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-2d4d417c9a",
      "referencia": "REF-69629",
      "prioridade": "media"
    },
    {
      "id": 6,
      "codigo": "SOL-1829",
      "nome": "Fábio Solicitacao",
      "status": "pendente",
      "valor": 138.29,
      "descricao": "Registro sintético de solicitacao #6 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-2d4d417c9a",
      "referencia": "REF-12829",
      "prioridade": "media"
    },
    {
      "id": 7,
      "codigo": "SOL-5519",
      "nome": "Gisele Solicitacao",
      "status": "cancelado",
      "valor": 175.19,
      "descricao": "Registro sintético de solicitacao #7 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-2d4d417c9a",
      "referencia": "REF-66519",
      "prioridade": "media"
    },
    {
      "id": 8,
      "codigo": "SOL-8633",
      "nome": "Hugo Solicitacao",
      "status": "pendente",
      "valor": 246.33,
      "descricao": "Registro sintético de solicitacao #8 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-2d4d417c9a",
      "referencia": "REF-73633",
      "prioridade": "media"
    }
  ],
  "aprovacao": [
    {
      "id": 1,
      "codigo": "APR-1258",
      "nome": "Ana Aprovacao",
      "status": "concluido",
      "valor": 242.58,
      "descricao": "Registro sintético de aprovacao #1 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-2d4d417c9a"
    },
    {
      "id": 2,
      "codigo": "APR-8013",
      "nome": "Bruno Aprovacao",
      "status": "pendente",
      "valor": 220.13,
      "descricao": "Registro sintético de aprovacao #2 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-2d4d417c9a"
    },
    {
      "id": 3,
      "codigo": "APR-1873",
      "nome": "Carla Aprovacao",
      "status": "pendente",
      "valor": 228.73,
      "descricao": "Registro sintético de aprovacao #3 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-2d4d417c9a"
    },
    {
      "id": 4,
      "codigo": "APR-8205",
      "nome": "Diego Aprovacao",
      "status": "pendente",
      "valor": 172.05,
      "descricao": "Registro sintético de aprovacao #4 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-2d4d417c9a"
    },
    {
      "id": 5,
      "codigo": "APR-5630",
      "nome": "Elena Aprovacao",
      "status": "concluido",
      "valor": 436.3,
      "descricao": "Registro sintético de aprovacao #5 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-2d4d417c9a"
    },
    {
      "id": 6,
      "codigo": "APR-7987",
      "nome": "Fábio Aprovacao",
      "status": "cancelado",
      "valor": 309.87,
      "descricao": "Registro sintético de aprovacao #6 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-2d4d417c9a"
    },
    {
      "id": 7,
      "codigo": "APR-4744",
      "nome": "Gisele Aprovacao",
      "status": "ativo",
      "valor": 417.44,
      "descricao": "Registro sintético de aprovacao #7 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-2d4d417c9a"
    },
    {
      "id": 8,
      "codigo": "APR-6165",
      "nome": "Hugo Aprovacao",
      "status": "pendente",
      "valor": 171.65,
      "descricao": "Registro sintético de aprovacao #8 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-2d4d417c9a"
    }
  ],
  "anexo": [
    {
      "id": 1,
      "codigo": "ANE-4099",
      "nome": "Ana Anexo",
      "status": "cancelado",
      "valor": 190.99,
      "descricao": "Registro sintético de anexo #1 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-2d4d417c9a"
    },
    {
      "id": 2,
      "codigo": "ANE-2185",
      "nome": "Bruno Anexo",
      "status": "pendente",
      "valor": 131.85,
      "descricao": "Registro sintético de anexo #2 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-2d4d417c9a"
    },
    {
      "id": 3,
      "codigo": "ANE-1582",
      "nome": "Carla Anexo",
      "status": "concluido",
      "valor": 205.82,
      "descricao": "Registro sintético de anexo #3 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-2d4d417c9a"
    },
    {
      "id": 4,
      "codigo": "ANE-1490",
      "nome": "Diego Anexo",
      "status": "concluido",
      "valor": 184.9,
      "descricao": "Registro sintético de anexo #4 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-2d4d417c9a"
    },
    {
      "id": 5,
      "codigo": "ANE-9938",
      "nome": "Elena Anexo",
      "status": "concluido",
      "valor": 249.38,
      "descricao": "Registro sintético de anexo #5 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-2d4d417c9a"
    },
    {
      "id": 6,
      "codigo": "ANE-1812",
      "nome": "Fábio Anexo",
      "status": "ativo",
      "valor": 468.12,
      "descricao": "Registro sintético de anexo #6 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-2d4d417c9a"
    },
    {
      "id": 7,
      "codigo": "ANE-2672",
      "nome": "Gisele Anexo",
      "status": "ativo",
      "valor": 366.72,
      "descricao": "Registro sintético de anexo #7 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-2d4d417c9a"
    },
    {
      "id": 8,
      "codigo": "ANE-5461",
      "nome": "Hugo Anexo",
      "status": "pendente",
      "valor": 174.61,
      "descricao": "Registro sintético de anexo #8 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-2d4d417c9a"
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

