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
      "codigo": "COL-1339",
      "nome": "Ana Colaborador",
      "status": "cancelado",
      "valor": 303.39,
      "descricao": "Registro sintético de colaborador #1 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-b943fcd223",
      "email": "ana.colaborador1@exemplo.local",
      "papel": "usuario"
    },
    {
      "id": 2,
      "codigo": "COL-8073",
      "nome": "Bruno Colaborador",
      "status": "pendente",
      "valor": 430.73,
      "descricao": "Registro sintético de colaborador #2 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-b943fcd223",
      "email": "bruno.colaborador2@exemplo.local",
      "papel": "operador"
    },
    {
      "id": 3,
      "codigo": "COL-1142",
      "nome": "Carla Colaborador",
      "status": "concluido",
      "valor": 281.42,
      "descricao": "Registro sintético de colaborador #3 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-b943fcd223",
      "email": "carla.colaborador3@exemplo.local",
      "papel": "gestor"
    },
    {
      "id": 4,
      "codigo": "COL-5436",
      "nome": "Diego Colaborador",
      "status": "ativo",
      "valor": 184.36,
      "descricao": "Registro sintético de colaborador #4 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-b943fcd223",
      "email": "diego.colaborador4@exemplo.local",
      "papel": "admin"
    },
    {
      "id": 5,
      "codigo": "COL-4338",
      "nome": "Elena Colaborador",
      "status": "concluido",
      "valor": 273.38,
      "descricao": "Registro sintético de colaborador #5 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-b943fcd223",
      "email": "elena.colaborador5@exemplo.local",
      "papel": "gestor"
    },
    {
      "id": 6,
      "codigo": "COL-4244",
      "nome": "Fábio Colaborador",
      "status": "ativo",
      "valor": 482.44,
      "descricao": "Registro sintético de colaborador #6 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-b943fcd223",
      "email": "fábio.colaborador6@exemplo.local",
      "papel": "admin"
    },
    {
      "id": 7,
      "codigo": "COL-2987",
      "nome": "Gisele Colaborador",
      "status": "cancelado",
      "valor": 339.87,
      "descricao": "Registro sintético de colaborador #7 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-b943fcd223",
      "email": "gisele.colaborador7@exemplo.local",
      "papel": "usuario"
    },
    {
      "id": 8,
      "codigo": "COL-1338",
      "nome": "Hugo Colaborador",
      "status": "concluido",
      "valor": 333.38,
      "descricao": "Registro sintético de colaborador #8 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-b943fcd223",
      "email": "hugo.colaborador8@exemplo.local",
      "papel": "gestor"
    }
  ],
  "solicitacao": [
    {
      "id": 1,
      "codigo": "SOL-4613",
      "nome": "Ana Solicitacao",
      "status": "pendente",
      "valor": 96.13,
      "descricao": "Registro sintético de solicitacao #1 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-b943fcd223",
      "referencia": "REF-08613",
      "prioridade": "media"
    },
    {
      "id": 2,
      "codigo": "SOL-1164",
      "nome": "Bruno Solicitacao",
      "status": "ativo",
      "valor": 191.64,
      "descricao": "Registro sintético de solicitacao #2 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-b943fcd223",
      "referencia": "REF-18164",
      "prioridade": "alta"
    },
    {
      "id": 3,
      "codigo": "SOL-3347",
      "nome": "Carla Solicitacao",
      "status": "cancelado",
      "valor": 383.47,
      "descricao": "Registro sintético de solicitacao #3 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-b943fcd223",
      "referencia": "REF-87347",
      "prioridade": "media"
    },
    {
      "id": 4,
      "codigo": "SOL-3841",
      "nome": "Diego Solicitacao",
      "status": "pendente",
      "valor": 378.41,
      "descricao": "Registro sintético de solicitacao #4 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-b943fcd223",
      "referencia": "REF-36841",
      "prioridade": "baixa"
    },
    {
      "id": 5,
      "codigo": "SOL-9705",
      "nome": "Elena Solicitacao",
      "status": "pendente",
      "valor": 397.05,
      "descricao": "Registro sintético de solicitacao #5 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-b943fcd223",
      "referencia": "REF-88705",
      "prioridade": "alta"
    },
    {
      "id": 6,
      "codigo": "SOL-9390",
      "nome": "Fábio Solicitacao",
      "status": "concluido",
      "valor": 33.9,
      "descricao": "Registro sintético de solicitacao #6 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-b943fcd223",
      "referencia": "REF-52390",
      "prioridade": "alta"
    },
    {
      "id": 7,
      "codigo": "SOL-2511",
      "nome": "Gisele Solicitacao",
      "status": "cancelado",
      "valor": 205.11,
      "descricao": "Registro sintético de solicitacao #7 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-b943fcd223",
      "referencia": "REF-19511",
      "prioridade": "alta"
    },
    {
      "id": 8,
      "codigo": "SOL-5656",
      "nome": "Hugo Solicitacao",
      "status": "ativo",
      "valor": 326.56,
      "descricao": "Registro sintético de solicitacao #8 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-b943fcd223",
      "referencia": "REF-81656",
      "prioridade": "baixa"
    }
  ],
  "aprovacao": [
    {
      "id": 1,
      "codigo": "APR-8290",
      "nome": "Ana Aprovacao",
      "status": "concluido",
      "valor": 492.9,
      "descricao": "Registro sintético de aprovacao #1 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-b943fcd223"
    },
    {
      "id": 2,
      "codigo": "APR-7778",
      "nome": "Bruno Aprovacao",
      "status": "concluido",
      "valor": 157.78,
      "descricao": "Registro sintético de aprovacao #2 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-b943fcd223"
    },
    {
      "id": 3,
      "codigo": "APR-5009",
      "nome": "Carla Aprovacao",
      "status": "pendente",
      "valor": 450.09,
      "descricao": "Registro sintético de aprovacao #3 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-b943fcd223"
    },
    {
      "id": 4,
      "codigo": "APR-7151",
      "nome": "Diego Aprovacao",
      "status": "cancelado",
      "valor": 141.51,
      "descricao": "Registro sintético de aprovacao #4 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-b943fcd223"
    },
    {
      "id": 5,
      "codigo": "APR-9438",
      "nome": "Elena Aprovacao",
      "status": "concluido",
      "valor": 324.38,
      "descricao": "Registro sintético de aprovacao #5 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-b943fcd223"
    },
    {
      "id": 6,
      "codigo": "APR-9838",
      "nome": "Fábio Aprovacao",
      "status": "concluido",
      "valor": 178.38,
      "descricao": "Registro sintético de aprovacao #6 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-b943fcd223"
    },
    {
      "id": 7,
      "codigo": "APR-3625",
      "nome": "Gisele Aprovacao",
      "status": "pendente",
      "valor": 376.25,
      "descricao": "Registro sintético de aprovacao #7 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-b943fcd223"
    },
    {
      "id": 8,
      "codigo": "APR-1707",
      "nome": "Hugo Aprovacao",
      "status": "cancelado",
      "valor": 507.07,
      "descricao": "Registro sintético de aprovacao #8 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-b943fcd223"
    }
  ],
  "anexo": [
    {
      "id": 1,
      "codigo": "ANE-5782",
      "nome": "Ana Anexo",
      "status": "concluido",
      "valor": 107.82,
      "descricao": "Registro sintético de anexo #1 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-b943fcd223"
    },
    {
      "id": 2,
      "codigo": "ANE-6713",
      "nome": "Bruno Anexo",
      "status": "pendente",
      "valor": 167.13,
      "descricao": "Registro sintético de anexo #2 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-b943fcd223"
    },
    {
      "id": 3,
      "codigo": "ANE-2389",
      "nome": "Carla Anexo",
      "status": "pendente",
      "valor": 203.89,
      "descricao": "Registro sintético de anexo #3 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-b943fcd223"
    },
    {
      "id": 4,
      "codigo": "ANE-3685",
      "nome": "Diego Anexo",
      "status": "pendente",
      "valor": 146.85,
      "descricao": "Registro sintético de anexo #4 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-b943fcd223"
    },
    {
      "id": 5,
      "codigo": "ANE-5490",
      "nome": "Elena Anexo",
      "status": "concluido",
      "valor": 84.9,
      "descricao": "Registro sintético de anexo #5 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-b943fcd223"
    },
    {
      "id": 6,
      "codigo": "ANE-4820",
      "nome": "Fábio Anexo",
      "status": "ativo",
      "valor": 318.2,
      "descricao": "Registro sintético de anexo #6 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-b943fcd223"
    },
    {
      "id": 7,
      "codigo": "ANE-6406",
      "nome": "Gisele Anexo",
      "status": "concluido",
      "valor": 404.06,
      "descricao": "Registro sintético de anexo #7 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-b943fcd223"
    },
    {
      "id": 8,
      "codigo": "ANE-8752",
      "nome": "Hugo Anexo",
      "status": "ativo",
      "valor": 297.52,
      "descricao": "Registro sintético de anexo #8 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-b943fcd223"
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

