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
      "codigo": "COL-2523",
      "nome": "Ana Colaborador",
      "status": "cancelado",
      "valor": 315.23,
      "descricao": "Registro sintético de colaborador #1 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-caeb8a3b3d",
      "email": "ana.colaborador1@exemplo.local",
      "papel": "usuario"
    },
    {
      "id": 2,
      "codigo": "COL-7925",
      "nome": "Bruno Colaborador",
      "status": "pendente",
      "valor": 509.25,
      "descricao": "Registro sintético de colaborador #2 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-caeb8a3b3d",
      "email": "bruno.colaborador2@exemplo.local",
      "papel": "operador"
    },
    {
      "id": 3,
      "codigo": "COL-8334",
      "nome": "Carla Colaborador",
      "status": "concluido",
      "valor": 483.34,
      "descricao": "Registro sintético de colaborador #3 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-caeb8a3b3d",
      "email": "carla.colaborador3@exemplo.local",
      "papel": "gestor"
    },
    {
      "id": 4,
      "codigo": "COL-5848",
      "nome": "Diego Colaborador",
      "status": "ativo",
      "valor": 128.48,
      "descricao": "Registro sintético de colaborador #4 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-caeb8a3b3d",
      "email": "diego.colaborador4@exemplo.local",
      "papel": "admin"
    },
    {
      "id": 5,
      "codigo": "COL-5285",
      "nome": "Elena Colaborador",
      "status": "pendente",
      "valor": 82.85,
      "descricao": "Registro sintético de colaborador #5 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-caeb8a3b3d",
      "email": "elena.colaborador5@exemplo.local",
      "papel": "operador"
    },
    {
      "id": 6,
      "codigo": "COL-1788",
      "nome": "Fábio Colaborador",
      "status": "ativo",
      "valor": 137.88,
      "descricao": "Registro sintético de colaborador #6 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-caeb8a3b3d",
      "email": "fábio.colaborador6@exemplo.local",
      "papel": "admin"
    },
    {
      "id": 7,
      "codigo": "COL-7672",
      "nome": "Gisele Colaborador",
      "status": "ativo",
      "valor": 136.72,
      "descricao": "Registro sintético de colaborador #7 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-caeb8a3b3d",
      "email": "gisele.colaborador7@exemplo.local",
      "papel": "admin"
    },
    {
      "id": 8,
      "codigo": "COL-1155",
      "nome": "Hugo Colaborador",
      "status": "cancelado",
      "valor": 361.55,
      "descricao": "Registro sintético de colaborador #8 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-caeb8a3b3d",
      "email": "hugo.colaborador8@exemplo.local",
      "papel": "usuario"
    }
  ],
  "solicitacao": [
    {
      "id": 1,
      "codigo": "SOL-2840",
      "nome": "Ana Solicitacao",
      "status": "ativo",
      "valor": 388.4,
      "descricao": "Registro sintético de solicitacao #1 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-caeb8a3b3d",
      "referencia": "REF-37840",
      "prioridade": "media"
    },
    {
      "id": 2,
      "codigo": "SOL-6596",
      "nome": "Bruno Solicitacao",
      "status": "ativo",
      "valor": 45.96,
      "descricao": "Registro sintético de solicitacao #2 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-caeb8a3b3d",
      "referencia": "REF-53596",
      "prioridade": "media"
    },
    {
      "id": 3,
      "codigo": "SOL-7489",
      "nome": "Carla Solicitacao",
      "status": "pendente",
      "valor": 334.89,
      "descricao": "Registro sintético de solicitacao #3 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-caeb8a3b3d",
      "referencia": "REF-82489",
      "prioridade": "baixa"
    },
    {
      "id": 4,
      "codigo": "SOL-1270",
      "nome": "Diego Solicitacao",
      "status": "concluido",
      "valor": 402.7,
      "descricao": "Registro sintético de solicitacao #4 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-caeb8a3b3d",
      "referencia": "REF-39270",
      "prioridade": "baixa"
    },
    {
      "id": 5,
      "codigo": "SOL-8754",
      "nome": "Elena Solicitacao",
      "status": "concluido",
      "valor": 67.54,
      "descricao": "Registro sintético de solicitacao #5 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-caeb8a3b3d",
      "referencia": "REF-55754",
      "prioridade": "alta"
    },
    {
      "id": 6,
      "codigo": "SOL-9414",
      "nome": "Fábio Solicitacao",
      "status": "concluido",
      "valor": 424.14,
      "descricao": "Registro sintético de solicitacao #6 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-caeb8a3b3d",
      "referencia": "REF-91414",
      "prioridade": "alta"
    },
    {
      "id": 7,
      "codigo": "SOL-1867",
      "nome": "Gisele Solicitacao",
      "status": "cancelado",
      "valor": 418.67,
      "descricao": "Registro sintético de solicitacao #7 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-caeb8a3b3d",
      "referencia": "REF-40867",
      "prioridade": "baixa"
    },
    {
      "id": 8,
      "codigo": "SOL-5838",
      "nome": "Hugo Solicitacao",
      "status": "concluido",
      "valor": 488.38,
      "descricao": "Registro sintético de solicitacao #8 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-caeb8a3b3d",
      "referencia": "REF-47838",
      "prioridade": "alta"
    }
  ],
  "aprovacao": [
    {
      "id": 1,
      "codigo": "APR-7029",
      "nome": "Ana Aprovacao",
      "status": "pendente",
      "valor": 50.29,
      "descricao": "Registro sintético de aprovacao #1 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-caeb8a3b3d"
    },
    {
      "id": 2,
      "codigo": "APR-2648",
      "nome": "Bruno Aprovacao",
      "status": "ativo",
      "valor": 16.48,
      "descricao": "Registro sintético de aprovacao #2 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-caeb8a3b3d"
    },
    {
      "id": 3,
      "codigo": "APR-9275",
      "nome": "Carla Aprovacao",
      "status": "cancelado",
      "valor": 122.75,
      "descricao": "Registro sintético de aprovacao #3 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-caeb8a3b3d"
    },
    {
      "id": 4,
      "codigo": "APR-7209",
      "nome": "Diego Aprovacao",
      "status": "pendente",
      "valor": 72.09,
      "descricao": "Registro sintético de aprovacao #4 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-caeb8a3b3d"
    },
    {
      "id": 5,
      "codigo": "APR-5879",
      "nome": "Elena Aprovacao",
      "status": "cancelado",
      "valor": 278.79,
      "descricao": "Registro sintético de aprovacao #5 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-caeb8a3b3d"
    },
    {
      "id": 6,
      "codigo": "APR-1567",
      "nome": "Fábio Aprovacao",
      "status": "cancelado",
      "valor": 505.67,
      "descricao": "Registro sintético de aprovacao #6 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-caeb8a3b3d"
    },
    {
      "id": 7,
      "codigo": "APR-2554",
      "nome": "Gisele Aprovacao",
      "status": "concluido",
      "valor": 325.54,
      "descricao": "Registro sintético de aprovacao #7 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-caeb8a3b3d"
    },
    {
      "id": 8,
      "codigo": "APR-1338",
      "nome": "Hugo Aprovacao",
      "status": "concluido",
      "valor": 283.38,
      "descricao": "Registro sintético de aprovacao #8 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-caeb8a3b3d"
    }
  ],
  "anexo": [
    {
      "id": 1,
      "codigo": "ANE-3737",
      "nome": "Ana Anexo",
      "status": "pendente",
      "valor": 377.37,
      "descricao": "Registro sintético de anexo #1 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-caeb8a3b3d"
    },
    {
      "id": 2,
      "codigo": "ANE-3729",
      "nome": "Bruno Anexo",
      "status": "pendente",
      "valor": 207.29,
      "descricao": "Registro sintético de anexo #2 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-caeb8a3b3d"
    },
    {
      "id": 3,
      "codigo": "ANE-7090",
      "nome": "Carla Anexo",
      "status": "concluido",
      "valor": 20.9,
      "descricao": "Registro sintético de anexo #3 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-caeb8a3b3d"
    },
    {
      "id": 4,
      "codigo": "ANE-7104",
      "nome": "Diego Anexo",
      "status": "ativo",
      "valor": 371.04,
      "descricao": "Registro sintético de anexo #4 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-caeb8a3b3d"
    },
    {
      "id": 5,
      "codigo": "ANE-6097",
      "nome": "Elena Anexo",
      "status": "pendente",
      "valor": 80.97,
      "descricao": "Registro sintético de anexo #5 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-caeb8a3b3d"
    },
    {
      "id": 6,
      "codigo": "ANE-3721",
      "nome": "Fábio Anexo",
      "status": "pendente",
      "valor": 377.21,
      "descricao": "Registro sintético de anexo #6 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-caeb8a3b3d"
    },
    {
      "id": 7,
      "codigo": "ANE-2179",
      "nome": "Gisele Anexo",
      "status": "cancelado",
      "valor": 91.79,
      "descricao": "Registro sintético de anexo #7 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-caeb8a3b3d"
    },
    {
      "id": 8,
      "codigo": "ANE-6154",
      "nome": "Hugo Anexo",
      "status": "concluido",
      "valor": 101.54,
      "descricao": "Registro sintético de anexo #8 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-caeb8a3b3d"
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

