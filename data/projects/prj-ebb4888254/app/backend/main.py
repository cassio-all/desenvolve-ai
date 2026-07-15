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
      "codigo": "COL-7772",
      "nome": "Ana Colaborador",
      "status": "ativo",
      "valor": 227.72,
      "descricao": "Registro sintético de colaborador #1 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-ebb4888254",
      "email": "ana.colaborador1@exemplo.local",
      "papel": "admin"
    },
    {
      "id": 2,
      "codigo": "COL-8989",
      "nome": "Bruno Colaborador",
      "status": "pendente",
      "valor": 229.89,
      "descricao": "Registro sintético de colaborador #2 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-ebb4888254",
      "email": "bruno.colaborador2@exemplo.local",
      "papel": "operador"
    },
    {
      "id": 3,
      "codigo": "COL-5263",
      "nome": "Carla Colaborador",
      "status": "cancelado",
      "valor": 322.63,
      "descricao": "Registro sintético de colaborador #3 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-ebb4888254",
      "email": "carla.colaborador3@exemplo.local",
      "papel": "usuario"
    },
    {
      "id": 4,
      "codigo": "COL-1760",
      "nome": "Diego Colaborador",
      "status": "ativo",
      "valor": 387.6,
      "descricao": "Registro sintético de colaborador #4 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-ebb4888254",
      "email": "diego.colaborador4@exemplo.local",
      "papel": "admin"
    },
    {
      "id": 5,
      "codigo": "COL-5117",
      "nome": "Elena Colaborador",
      "status": "pendente",
      "valor": 151.17,
      "descricao": "Registro sintético de colaborador #5 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-ebb4888254",
      "email": "elena.colaborador5@exemplo.local",
      "papel": "operador"
    },
    {
      "id": 6,
      "codigo": "COL-6094",
      "nome": "Fábio Colaborador",
      "status": "concluido",
      "valor": 170.94,
      "descricao": "Registro sintético de colaborador #6 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-ebb4888254",
      "email": "fábio.colaborador6@exemplo.local",
      "papel": "gestor"
    },
    {
      "id": 7,
      "codigo": "COL-8412",
      "nome": "Gisele Colaborador",
      "status": "ativo",
      "valor": 214.12,
      "descricao": "Registro sintético de colaborador #7 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-ebb4888254",
      "email": "gisele.colaborador7@exemplo.local",
      "papel": "admin"
    },
    {
      "id": 8,
      "codigo": "COL-2650",
      "nome": "Hugo Colaborador",
      "status": "concluido",
      "valor": 346.5,
      "descricao": "Registro sintético de colaborador #8 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-ebb4888254",
      "email": "hugo.colaborador8@exemplo.local",
      "papel": "gestor"
    }
  ],
  "solicitacao": [
    {
      "id": 1,
      "codigo": "SOL-9955",
      "nome": "Ana Solicitacao",
      "status": "cancelado",
      "valor": 509.55,
      "descricao": "Registro sintético de solicitacao #1 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-ebb4888254",
      "referencia": "REF-99955",
      "prioridade": "baixa"
    },
    {
      "id": 2,
      "codigo": "SOL-3261",
      "nome": "Bruno Solicitacao",
      "status": "pendente",
      "valor": 252.61,
      "descricao": "Registro sintético de solicitacao #2 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-ebb4888254",
      "referencia": "REF-24261",
      "prioridade": "alta"
    },
    {
      "id": 3,
      "codigo": "SOL-2607",
      "nome": "Carla Solicitacao",
      "status": "cancelado",
      "valor": 396.07,
      "descricao": "Registro sintético de solicitacao #3 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-ebb4888254",
      "referencia": "REF-38607",
      "prioridade": "alta"
    },
    {
      "id": 4,
      "codigo": "SOL-7471",
      "nome": "Diego Solicitacao",
      "status": "cancelado",
      "valor": 24.71,
      "descricao": "Registro sintético de solicitacao #4 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-ebb4888254",
      "referencia": "REF-01471",
      "prioridade": "baixa"
    },
    {
      "id": 5,
      "codigo": "SOL-4634",
      "nome": "Elena Solicitacao",
      "status": "concluido",
      "valor": 106.34,
      "descricao": "Registro sintético de solicitacao #5 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-ebb4888254",
      "referencia": "REF-59634",
      "prioridade": "media"
    },
    {
      "id": 6,
      "codigo": "SOL-7741",
      "nome": "Fábio Solicitacao",
      "status": "pendente",
      "valor": 97.41,
      "descricao": "Registro sintético de solicitacao #6 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-ebb4888254",
      "referencia": "REF-58741",
      "prioridade": "baixa"
    },
    {
      "id": 7,
      "codigo": "SOL-7535",
      "nome": "Gisele Solicitacao",
      "status": "cancelado",
      "valor": 115.35,
      "descricao": "Registro sintético de solicitacao #7 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-ebb4888254",
      "referencia": "REF-10535",
      "prioridade": "media"
    },
    {
      "id": 8,
      "codigo": "SOL-7089",
      "nome": "Hugo Solicitacao",
      "status": "pendente",
      "valor": 370.89,
      "descricao": "Registro sintético de solicitacao #8 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-ebb4888254",
      "referencia": "REF-86089",
      "prioridade": "alta"
    }
  ],
  "aprovacao": [
    {
      "id": 1,
      "codigo": "APR-1636",
      "nome": "Ana Aprovacao",
      "status": "ativo",
      "valor": 416.36,
      "descricao": "Registro sintético de aprovacao #1 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-ebb4888254"
    },
    {
      "id": 2,
      "codigo": "APR-4675",
      "nome": "Bruno Aprovacao",
      "status": "cancelado",
      "valor": 156.75,
      "descricao": "Registro sintético de aprovacao #2 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-ebb4888254"
    },
    {
      "id": 3,
      "codigo": "APR-1004",
      "nome": "Carla Aprovacao",
      "status": "ativo",
      "valor": 480.04,
      "descricao": "Registro sintético de aprovacao #3 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-ebb4888254"
    },
    {
      "id": 4,
      "codigo": "APR-4219",
      "nome": "Diego Aprovacao",
      "status": "cancelado",
      "valor": 152.19,
      "descricao": "Registro sintético de aprovacao #4 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-ebb4888254"
    },
    {
      "id": 5,
      "codigo": "APR-1960",
      "nome": "Elena Aprovacao",
      "status": "ativo",
      "valor": 299.6,
      "descricao": "Registro sintético de aprovacao #5 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-ebb4888254"
    },
    {
      "id": 6,
      "codigo": "APR-2711",
      "nome": "Fábio Aprovacao",
      "status": "cancelado",
      "valor": 357.11,
      "descricao": "Registro sintético de aprovacao #6 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-ebb4888254"
    },
    {
      "id": 7,
      "codigo": "APR-9061",
      "nome": "Gisele Aprovacao",
      "status": "pendente",
      "valor": 180.61,
      "descricao": "Registro sintético de aprovacao #7 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-ebb4888254"
    },
    {
      "id": 8,
      "codigo": "APR-6321",
      "nome": "Hugo Aprovacao",
      "status": "pendente",
      "valor": 273.21,
      "descricao": "Registro sintético de aprovacao #8 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-ebb4888254"
    }
  ],
  "anexo": [
    {
      "id": 1,
      "codigo": "ANE-3202",
      "nome": "Ana Anexo",
      "status": "concluido",
      "valor": 122.02,
      "descricao": "Registro sintético de anexo #1 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-ebb4888254"
    },
    {
      "id": 2,
      "codigo": "ANE-5577",
      "nome": "Bruno Anexo",
      "status": "pendente",
      "valor": 435.77,
      "descricao": "Registro sintético de anexo #2 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-ebb4888254"
    },
    {
      "id": 3,
      "codigo": "ANE-9584",
      "nome": "Carla Anexo",
      "status": "ativo",
      "valor": 145.84,
      "descricao": "Registro sintético de anexo #3 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-ebb4888254"
    },
    {
      "id": 4,
      "codigo": "ANE-1994",
      "nome": "Diego Anexo",
      "status": "concluido",
      "valor": 429.94,
      "descricao": "Registro sintético de anexo #4 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-ebb4888254"
    },
    {
      "id": 5,
      "codigo": "ANE-3415",
      "nome": "Elena Anexo",
      "status": "cancelado",
      "valor": 344.15,
      "descricao": "Registro sintético de anexo #5 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-ebb4888254"
    },
    {
      "id": 6,
      "codigo": "ANE-7155",
      "nome": "Fábio Anexo",
      "status": "cancelado",
      "valor": 471.55,
      "descricao": "Registro sintético de anexo #6 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-ebb4888254"
    },
    {
      "id": 7,
      "codigo": "ANE-3053",
      "nome": "Gisele Anexo",
      "status": "pendente",
      "valor": 310.53,
      "descricao": "Registro sintético de anexo #7 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-ebb4888254"
    },
    {
      "id": 8,
      "codigo": "ANE-7294",
      "nome": "Hugo Anexo",
      "status": "concluido",
      "valor": 262.94,
      "descricao": "Registro sintético de anexo #8 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-ebb4888254"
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

