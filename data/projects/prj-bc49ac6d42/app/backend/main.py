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
      "codigo": "COL-6471",
      "nome": "Ana Colaborador",
      "status": "cancelado",
      "valor": 434.71,
      "descricao": "Registro sintético de colaborador #1 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-bc49ac6d42",
      "email": "ana.colaborador1@exemplo.local",
      "papel": "usuario"
    },
    {
      "id": 2,
      "codigo": "COL-1262",
      "nome": "Bruno Colaborador",
      "status": "concluido",
      "valor": 202.62,
      "descricao": "Registro sintético de colaborador #2 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-bc49ac6d42",
      "email": "bruno.colaborador2@exemplo.local",
      "papel": "gestor"
    },
    {
      "id": 3,
      "codigo": "COL-3834",
      "nome": "Carla Colaborador",
      "status": "concluido",
      "valor": 428.34,
      "descricao": "Registro sintético de colaborador #3 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-bc49ac6d42",
      "email": "carla.colaborador3@exemplo.local",
      "papel": "gestor"
    },
    {
      "id": 4,
      "codigo": "COL-7845",
      "nome": "Diego Colaborador",
      "status": "pendente",
      "valor": 308.45,
      "descricao": "Registro sintético de colaborador #4 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-bc49ac6d42",
      "email": "diego.colaborador4@exemplo.local",
      "papel": "operador"
    },
    {
      "id": 5,
      "codigo": "COL-2186",
      "nome": "Elena Colaborador",
      "status": "concluido",
      "valor": 91.86,
      "descricao": "Registro sintético de colaborador #5 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-bc49ac6d42",
      "email": "elena.colaborador5@exemplo.local",
      "papel": "gestor"
    },
    {
      "id": 6,
      "codigo": "COL-3885",
      "nome": "Fábio Colaborador",
      "status": "pendente",
      "valor": 438.85,
      "descricao": "Registro sintético de colaborador #6 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-bc49ac6d42",
      "email": "fábio.colaborador6@exemplo.local",
      "papel": "operador"
    },
    {
      "id": 7,
      "codigo": "COL-4320",
      "nome": "Gisele Colaborador",
      "status": "ativo",
      "valor": 63.2,
      "descricao": "Registro sintético de colaborador #7 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-bc49ac6d42",
      "email": "gisele.colaborador7@exemplo.local",
      "papel": "admin"
    },
    {
      "id": 8,
      "codigo": "COL-9753",
      "nome": "Hugo Colaborador",
      "status": "pendente",
      "valor": 377.53,
      "descricao": "Registro sintético de colaborador #8 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-bc49ac6d42",
      "email": "hugo.colaborador8@exemplo.local",
      "papel": "operador"
    }
  ],
  "solicitacao": [
    {
      "id": 1,
      "codigo": "SOL-7199",
      "nome": "Ana Solicitacao",
      "status": "cancelado",
      "valor": 411.99,
      "descricao": "Registro sintético de solicitacao #1 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-bc49ac6d42",
      "referencia": "REF-40199",
      "prioridade": "media"
    },
    {
      "id": 2,
      "codigo": "SOL-1859",
      "nome": "Bruno Solicitacao",
      "status": "cancelado",
      "valor": 228.59,
      "descricao": "Registro sintético de solicitacao #2 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-bc49ac6d42",
      "referencia": "REF-71859",
      "prioridade": "media"
    },
    {
      "id": 3,
      "codigo": "SOL-6526",
      "nome": "Carla Solicitacao",
      "status": "concluido",
      "valor": 375.26,
      "descricao": "Registro sintético de solicitacao #3 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-bc49ac6d42",
      "referencia": "REF-86526",
      "prioridade": "baixa"
    },
    {
      "id": 4,
      "codigo": "SOL-2804",
      "nome": "Diego Solicitacao",
      "status": "ativo",
      "valor": 508.04,
      "descricao": "Registro sintético de solicitacao #4 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-bc49ac6d42",
      "referencia": "REF-99804",
      "prioridade": "media"
    },
    {
      "id": 5,
      "codigo": "SOL-2631",
      "nome": "Elena Solicitacao",
      "status": "cancelado",
      "valor": 306.31,
      "descricao": "Registro sintético de solicitacao #5 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-bc49ac6d42",
      "referencia": "REF-29631",
      "prioridade": "alta"
    },
    {
      "id": 6,
      "codigo": "SOL-7198",
      "nome": "Fábio Solicitacao",
      "status": "concluido",
      "valor": 81.98,
      "descricao": "Registro sintético de solicitacao #6 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-bc49ac6d42",
      "referencia": "REF-07198",
      "prioridade": "baixa"
    },
    {
      "id": 7,
      "codigo": "SOL-9416",
      "nome": "Gisele Solicitacao",
      "status": "ativo",
      "valor": 84.16,
      "descricao": "Registro sintético de solicitacao #7 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-bc49ac6d42",
      "referencia": "REF-57416",
      "prioridade": "media"
    },
    {
      "id": 8,
      "codigo": "SOL-9942",
      "nome": "Hugo Solicitacao",
      "status": "concluido",
      "valor": 479.42,
      "descricao": "Registro sintético de solicitacao #8 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-bc49ac6d42",
      "referencia": "REF-46942",
      "prioridade": "alta"
    }
  ],
  "aprovacao": [
    {
      "id": 1,
      "codigo": "APR-4154",
      "nome": "Ana Aprovacao",
      "status": "concluido",
      "valor": 371.54,
      "descricao": "Registro sintético de aprovacao #1 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-bc49ac6d42"
    },
    {
      "id": 2,
      "codigo": "APR-5469",
      "nome": "Bruno Aprovacao",
      "status": "pendente",
      "valor": 174.69,
      "descricao": "Registro sintético de aprovacao #2 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-bc49ac6d42"
    },
    {
      "id": 3,
      "codigo": "APR-5222",
      "nome": "Carla Aprovacao",
      "status": "concluido",
      "valor": 502.22,
      "descricao": "Registro sintético de aprovacao #3 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-bc49ac6d42"
    },
    {
      "id": 4,
      "codigo": "APR-7617",
      "nome": "Diego Aprovacao",
      "status": "pendente",
      "valor": 336.17,
      "descricao": "Registro sintético de aprovacao #4 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-bc49ac6d42"
    },
    {
      "id": 5,
      "codigo": "APR-3919",
      "nome": "Elena Aprovacao",
      "status": "cancelado",
      "valor": 179.19,
      "descricao": "Registro sintético de aprovacao #5 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-bc49ac6d42"
    },
    {
      "id": 6,
      "codigo": "APR-3984",
      "nome": "Fábio Aprovacao",
      "status": "ativo",
      "valor": 349.84,
      "descricao": "Registro sintético de aprovacao #6 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-bc49ac6d42"
    },
    {
      "id": 7,
      "codigo": "APR-4576",
      "nome": "Gisele Aprovacao",
      "status": "ativo",
      "valor": 45.76,
      "descricao": "Registro sintético de aprovacao #7 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-bc49ac6d42"
    },
    {
      "id": 8,
      "codigo": "APR-3297",
      "nome": "Hugo Aprovacao",
      "status": "pendente",
      "valor": 132.97,
      "descricao": "Registro sintético de aprovacao #8 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-bc49ac6d42"
    }
  ],
  "anexo": [
    {
      "id": 1,
      "codigo": "ANE-9551",
      "nome": "Ana Anexo",
      "status": "cancelado",
      "valor": 325.51,
      "descricao": "Registro sintético de anexo #1 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-bc49ac6d42"
    },
    {
      "id": 2,
      "codigo": "ANE-1896",
      "nome": "Bruno Anexo",
      "status": "ativo",
      "valor": 108.96,
      "descricao": "Registro sintético de anexo #2 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-bc49ac6d42"
    },
    {
      "id": 3,
      "codigo": "ANE-8762",
      "nome": "Carla Anexo",
      "status": "concluido",
      "valor": 397.62,
      "descricao": "Registro sintético de anexo #3 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-bc49ac6d42"
    },
    {
      "id": 4,
      "codigo": "ANE-3848",
      "nome": "Diego Anexo",
      "status": "ativo",
      "valor": 138.48,
      "descricao": "Registro sintético de anexo #4 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-bc49ac6d42"
    },
    {
      "id": 5,
      "codigo": "ANE-9370",
      "nome": "Elena Anexo",
      "status": "concluido",
      "valor": 433.7,
      "descricao": "Registro sintético de anexo #5 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-bc49ac6d42"
    },
    {
      "id": 6,
      "codigo": "ANE-2041",
      "nome": "Fábio Anexo",
      "status": "pendente",
      "valor": 120.41,
      "descricao": "Registro sintético de anexo #6 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-bc49ac6d42"
    },
    {
      "id": 7,
      "codigo": "ANE-9454",
      "nome": "Gisele Anexo",
      "status": "concluido",
      "valor": 254.54,
      "descricao": "Registro sintético de anexo #7 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-bc49ac6d42"
    },
    {
      "id": 8,
      "codigo": "ANE-2349",
      "nome": "Hugo Anexo",
      "status": "pendente",
      "valor": 83.49,
      "descricao": "Registro sintético de anexo #8 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-bc49ac6d42"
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

