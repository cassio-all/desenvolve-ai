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
      "codigo": "COL-2765",
      "nome": "Ana Colaborador",
      "status": "pendente",
      "valor": 107.65,
      "descricao": "Registro sintético de colaborador #1 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-7f422631f3",
      "email": "ana.colaborador1@exemplo.local",
      "papel": "operador"
    },
    {
      "id": 2,
      "codigo": "COL-1151",
      "nome": "Bruno Colaborador",
      "status": "cancelado",
      "valor": 451.51,
      "descricao": "Registro sintético de colaborador #2 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-7f422631f3",
      "email": "bruno.colaborador2@exemplo.local",
      "papel": "usuario"
    },
    {
      "id": 3,
      "codigo": "COL-2146",
      "nome": "Carla Colaborador",
      "status": "concluido",
      "valor": 11.46,
      "descricao": "Registro sintético de colaborador #3 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-7f422631f3",
      "email": "carla.colaborador3@exemplo.local",
      "papel": "gestor"
    },
    {
      "id": 4,
      "codigo": "COL-8530",
      "nome": "Diego Colaborador",
      "status": "concluido",
      "valor": 445.3,
      "descricao": "Registro sintético de colaborador #4 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-7f422631f3",
      "email": "diego.colaborador4@exemplo.local",
      "papel": "gestor"
    },
    {
      "id": 5,
      "codigo": "COL-5563",
      "nome": "Elena Colaborador",
      "status": "cancelado",
      "valor": 245.63,
      "descricao": "Registro sintético de colaborador #5 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-7f422631f3",
      "email": "elena.colaborador5@exemplo.local",
      "papel": "usuario"
    },
    {
      "id": 6,
      "codigo": "COL-6932",
      "nome": "Fábio Colaborador",
      "status": "ativo",
      "valor": 109.32,
      "descricao": "Registro sintético de colaborador #6 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-7f422631f3",
      "email": "fábio.colaborador6@exemplo.local",
      "papel": "admin"
    },
    {
      "id": 7,
      "codigo": "COL-2129",
      "nome": "Gisele Colaborador",
      "status": "pendente",
      "valor": 161.29,
      "descricao": "Registro sintético de colaborador #7 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-7f422631f3",
      "email": "gisele.colaborador7@exemplo.local",
      "papel": "operador"
    },
    {
      "id": 8,
      "codigo": "COL-5005",
      "nome": "Hugo Colaborador",
      "status": "pendente",
      "valor": 150.05,
      "descricao": "Registro sintético de colaborador #8 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-7f422631f3",
      "email": "hugo.colaborador8@exemplo.local",
      "papel": "operador"
    }
  ],
  "solicitacao": [
    {
      "id": 1,
      "codigo": "SOL-5990",
      "nome": "Ana Solicitacao",
      "status": "concluido",
      "valor": 219.9,
      "descricao": "Registro sintético de solicitacao #1 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-7f422631f3",
      "referencia": "REF-70990",
      "prioridade": "media"
    },
    {
      "id": 2,
      "codigo": "SOL-1011",
      "nome": "Bruno Solicitacao",
      "status": "cancelado",
      "valor": 330.11,
      "descricao": "Registro sintético de solicitacao #2 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-7f422631f3",
      "referencia": "REF-32011",
      "prioridade": "alta"
    },
    {
      "id": 3,
      "codigo": "SOL-9659",
      "nome": "Carla Solicitacao",
      "status": "cancelado",
      "valor": 186.59,
      "descricao": "Registro sintético de solicitacao #3 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-7f422631f3",
      "referencia": "REF-17659",
      "prioridade": "media"
    },
    {
      "id": 4,
      "codigo": "SOL-7486",
      "nome": "Diego Solicitacao",
      "status": "concluido",
      "valor": 334.86,
      "descricao": "Registro sintético de solicitacao #4 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-7f422631f3",
      "referencia": "REF-82486",
      "prioridade": "baixa"
    },
    {
      "id": 5,
      "codigo": "SOL-2397",
      "nome": "Elena Solicitacao",
      "status": "pendente",
      "valor": 413.97,
      "descricao": "Registro sintético de solicitacao #5 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-7f422631f3",
      "referencia": "REF-40397",
      "prioridade": "alta"
    },
    {
      "id": 6,
      "codigo": "SOL-6316",
      "nome": "Fábio Solicitacao",
      "status": "ativo",
      "valor": 13.16,
      "descricao": "Registro sintético de solicitacao #6 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-7f422631f3",
      "referencia": "REF-50316",
      "prioridade": "baixa"
    },
    {
      "id": 7,
      "codigo": "SOL-3493",
      "nome": "Gisele Solicitacao",
      "status": "pendente",
      "valor": 94.93,
      "descricao": "Registro sintético de solicitacao #7 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-7f422631f3",
      "referencia": "REF-08493",
      "prioridade": "baixa"
    },
    {
      "id": 8,
      "codigo": "SOL-2700",
      "nome": "Hugo Solicitacao",
      "status": "ativo",
      "valor": 67.0,
      "descricao": "Registro sintético de solicitacao #8 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-7f422631f3",
      "referencia": "REF-05700",
      "prioridade": "alta"
    }
  ],
  "aprovacao": [
    {
      "id": 1,
      "codigo": "APR-9183",
      "nome": "Ana Aprovacao",
      "status": "cancelado",
      "valor": 311.83,
      "descricao": "Registro sintético de aprovacao #1 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-7f422631f3"
    },
    {
      "id": 2,
      "codigo": "APR-8157",
      "nome": "Bruno Aprovacao",
      "status": "pendente",
      "valor": 91.57,
      "descricao": "Registro sintético de aprovacao #2 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-7f422631f3"
    },
    {
      "id": 3,
      "codigo": "APR-6363",
      "nome": "Carla Aprovacao",
      "status": "cancelado",
      "valor": 223.63,
      "descricao": "Registro sintético de aprovacao #3 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-7f422631f3"
    },
    {
      "id": 4,
      "codigo": "APR-9248",
      "nome": "Diego Aprovacao",
      "status": "ativo",
      "valor": 132.48,
      "descricao": "Registro sintético de aprovacao #4 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-7f422631f3"
    },
    {
      "id": 5,
      "codigo": "APR-3896",
      "nome": "Elena Aprovacao",
      "status": "ativo",
      "valor": 508.96,
      "descricao": "Registro sintético de aprovacao #5 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-7f422631f3"
    },
    {
      "id": 6,
      "codigo": "APR-9302",
      "nome": "Fábio Aprovacao",
      "status": "concluido",
      "valor": 203.02,
      "descricao": "Registro sintético de aprovacao #6 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-7f422631f3"
    },
    {
      "id": 7,
      "codigo": "APR-9220",
      "nome": "Gisele Aprovacao",
      "status": "ativo",
      "valor": 212.2,
      "descricao": "Registro sintético de aprovacao #7 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-7f422631f3"
    },
    {
      "id": 8,
      "codigo": "APR-7582",
      "nome": "Hugo Aprovacao",
      "status": "concluido",
      "valor": 305.82,
      "descricao": "Registro sintético de aprovacao #8 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-7f422631f3"
    }
  ],
  "anexo": [
    {
      "id": 1,
      "codigo": "ANE-5823",
      "nome": "Ana Anexo",
      "status": "cancelado",
      "valor": 358.23,
      "descricao": "Registro sintético de anexo #1 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-7f422631f3"
    },
    {
      "id": 2,
      "codigo": "ANE-4805",
      "nome": "Bruno Anexo",
      "status": "pendente",
      "valor": 268.05,
      "descricao": "Registro sintético de anexo #2 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-7f422631f3"
    },
    {
      "id": 3,
      "codigo": "ANE-7009",
      "nome": "Carla Anexo",
      "status": "pendente",
      "valor": 430.09,
      "descricao": "Registro sintético de anexo #3 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-7f422631f3"
    },
    {
      "id": 4,
      "codigo": "ANE-8200",
      "nome": "Diego Anexo",
      "status": "ativo",
      "valor": 62.0,
      "descricao": "Registro sintético de anexo #4 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-7f422631f3"
    },
    {
      "id": 5,
      "codigo": "ANE-7992",
      "nome": "Elena Anexo",
      "status": "ativo",
      "valor": 269.92,
      "descricao": "Registro sintético de anexo #5 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-7f422631f3"
    },
    {
      "id": 6,
      "codigo": "ANE-1189",
      "nome": "Fábio Anexo",
      "status": "pendente",
      "valor": 111.89,
      "descricao": "Registro sintético de anexo #6 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-7f422631f3"
    },
    {
      "id": 7,
      "codigo": "ANE-1134",
      "nome": "Gisele Anexo",
      "status": "concluido",
      "valor": 441.34,
      "descricao": "Registro sintético de anexo #7 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-7f422631f3"
    },
    {
      "id": 8,
      "codigo": "ANE-2364",
      "nome": "Hugo Anexo",
      "status": "ativo",
      "valor": 203.64,
      "descricao": "Registro sintético de anexo #8 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-7f422631f3"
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

