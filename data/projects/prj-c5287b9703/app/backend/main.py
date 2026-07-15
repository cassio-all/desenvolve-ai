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
      "codigo": "COL-3954",
      "nome": "Ana Colaborador",
      "status": "concluido",
      "valor": 429.54,
      "descricao": "Registro sintético de colaborador #1 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-c5287b9703",
      "email": "ana.colaborador1@exemplo.local",
      "papel": "gestor"
    },
    {
      "id": 2,
      "codigo": "COL-5341",
      "nome": "Bruno Colaborador",
      "status": "pendente",
      "valor": 123.41,
      "descricao": "Registro sintético de colaborador #2 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-c5287b9703",
      "email": "bruno.colaborador2@exemplo.local",
      "papel": "operador"
    },
    {
      "id": 3,
      "codigo": "COL-3415",
      "nome": "Carla Colaborador",
      "status": "cancelado",
      "valor": 354.15,
      "descricao": "Registro sintético de colaborador #3 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-c5287b9703",
      "email": "carla.colaborador3@exemplo.local",
      "papel": "usuario"
    },
    {
      "id": 4,
      "codigo": "COL-7276",
      "nome": "Diego Colaborador",
      "status": "ativo",
      "valor": 182.76,
      "descricao": "Registro sintético de colaborador #4 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-c5287b9703",
      "email": "diego.colaborador4@exemplo.local",
      "papel": "admin"
    },
    {
      "id": 5,
      "codigo": "COL-7118",
      "nome": "Elena Colaborador",
      "status": "concluido",
      "valor": 11.18,
      "descricao": "Registro sintético de colaborador #5 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-c5287b9703",
      "email": "elena.colaborador5@exemplo.local",
      "papel": "gestor"
    },
    {
      "id": 6,
      "codigo": "COL-4134",
      "nome": "Fábio Colaborador",
      "status": "concluido",
      "valor": 451.34,
      "descricao": "Registro sintético de colaborador #6 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-c5287b9703",
      "email": "fábio.colaborador6@exemplo.local",
      "papel": "gestor"
    },
    {
      "id": 7,
      "codigo": "COL-2111",
      "nome": "Gisele Colaborador",
      "status": "cancelado",
      "valor": 271.11,
      "descricao": "Registro sintético de colaborador #7 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-c5287b9703",
      "email": "gisele.colaborador7@exemplo.local",
      "papel": "usuario"
    },
    {
      "id": 8,
      "codigo": "COL-1071",
      "nome": "Hugo Colaborador",
      "status": "cancelado",
      "valor": 140.71,
      "descricao": "Registro sintético de colaborador #8 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-c5287b9703",
      "email": "hugo.colaborador8@exemplo.local",
      "papel": "usuario"
    }
  ],
  "solicitacao": [
    {
      "id": 1,
      "codigo": "SOL-1030",
      "nome": "Ana Solicitacao",
      "status": "concluido",
      "valor": 330.3,
      "descricao": "Registro sintético de solicitacao #1 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-c5287b9703",
      "referencia": "REF-32030",
      "prioridade": "baixa"
    },
    {
      "id": 2,
      "codigo": "SOL-7355",
      "nome": "Bruno Solicitacao",
      "status": "cancelado",
      "valor": 283.55,
      "descricao": "Registro sintético de solicitacao #2 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-c5287b9703",
      "referencia": "REF-27355",
      "prioridade": "media"
    },
    {
      "id": 3,
      "codigo": "SOL-5861",
      "nome": "Carla Solicitacao",
      "status": "pendente",
      "valor": 108.61,
      "descricao": "Registro sintético de solicitacao #3 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-c5287b9703",
      "referencia": "REF-09861",
      "prioridade": "media"
    },
    {
      "id": 4,
      "codigo": "SOL-6338",
      "nome": "Diego Solicitacao",
      "status": "concluido",
      "valor": 283.38,
      "descricao": "Registro sintético de solicitacao #4 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-c5287b9703",
      "referencia": "REF-77338",
      "prioridade": "media"
    },
    {
      "id": 5,
      "codigo": "SOL-3195",
      "nome": "Elena Solicitacao",
      "status": "cancelado",
      "valor": 311.95,
      "descricao": "Registro sintético de solicitacao #5 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-c5287b9703",
      "referencia": "REF-30195",
      "prioridade": "alta"
    },
    {
      "id": 6,
      "codigo": "SOL-5195",
      "nome": "Fábio Solicitacao",
      "status": "cancelado",
      "valor": 351.95,
      "descricao": "Registro sintético de solicitacao #6 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-c5287b9703",
      "referencia": "REF-84195",
      "prioridade": "media"
    },
    {
      "id": 7,
      "codigo": "SOL-5927",
      "nome": "Gisele Solicitacao",
      "status": "cancelado",
      "valor": 309.27,
      "descricao": "Registro sintético de solicitacao #7 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-c5287b9703",
      "referencia": "REF-79927",
      "prioridade": "media"
    },
    {
      "id": 8,
      "codigo": "SOL-3593",
      "nome": "Hugo Solicitacao",
      "status": "pendente",
      "valor": 425.93,
      "descricao": "Registro sintético de solicitacao #8 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-c5287b9703",
      "referencia": "REF-41593",
      "prioridade": "media"
    }
  ],
  "aprovacao": [
    {
      "id": 1,
      "codigo": "APR-9578",
      "nome": "Ana Aprovacao",
      "status": "concluido",
      "valor": 495.78,
      "descricao": "Registro sintético de aprovacao #1 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-c5287b9703"
    },
    {
      "id": 2,
      "codigo": "APR-1101",
      "nome": "Bruno Aprovacao",
      "status": "pendente",
      "valor": 141.01,
      "descricao": "Registro sintético de aprovacao #2 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-c5287b9703"
    },
    {
      "id": 3,
      "codigo": "APR-8288",
      "nome": "Carla Aprovacao",
      "status": "ativo",
      "valor": 482.88,
      "descricao": "Registro sintético de aprovacao #3 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-c5287b9703"
    },
    {
      "id": 4,
      "codigo": "APR-6491",
      "nome": "Diego Aprovacao",
      "status": "cancelado",
      "valor": 104.91,
      "descricao": "Registro sintético de aprovacao #4 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-c5287b9703"
    },
    {
      "id": 5,
      "codigo": "APR-8377",
      "nome": "Elena Aprovacao",
      "status": "pendente",
      "valor": 383.77,
      "descricao": "Registro sintético de aprovacao #5 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-c5287b9703"
    },
    {
      "id": 6,
      "codigo": "APR-2522",
      "nome": "Fábio Aprovacao",
      "status": "concluido",
      "valor": 495.22,
      "descricao": "Registro sintético de aprovacao #6 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-c5287b9703"
    },
    {
      "id": 7,
      "codigo": "APR-3647",
      "nome": "Gisele Aprovacao",
      "status": "cancelado",
      "valor": 326.47,
      "descricao": "Registro sintético de aprovacao #7 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-c5287b9703"
    },
    {
      "id": 8,
      "codigo": "APR-3279",
      "nome": "Hugo Aprovacao",
      "status": "cancelado",
      "valor": 212.79,
      "descricao": "Registro sintético de aprovacao #8 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-c5287b9703"
    }
  ],
  "anexo": [
    {
      "id": 1,
      "codigo": "ANE-5422",
      "nome": "Ana Anexo",
      "status": "concluido",
      "valor": 34.22,
      "descricao": "Registro sintético de anexo #1 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-c5287b9703"
    },
    {
      "id": 2,
      "codigo": "ANE-4977",
      "nome": "Bruno Anexo",
      "status": "pendente",
      "valor": 359.77,
      "descricao": "Registro sintético de anexo #2 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-c5287b9703"
    },
    {
      "id": 3,
      "codigo": "ANE-4943",
      "nome": "Carla Anexo",
      "status": "cancelado",
      "valor": 269.43,
      "descricao": "Registro sintético de anexo #3 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-c5287b9703"
    },
    {
      "id": 4,
      "codigo": "ANE-4417",
      "nome": "Diego Anexo",
      "status": "pendente",
      "valor": 244.17,
      "descricao": "Registro sintético de anexo #4 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-c5287b9703"
    },
    {
      "id": 5,
      "codigo": "ANE-2393",
      "nome": "Elena Anexo",
      "status": "pendente",
      "valor": 323.93,
      "descricao": "Registro sintético de anexo #5 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-c5287b9703"
    },
    {
      "id": 6,
      "codigo": "ANE-2692",
      "nome": "Fábio Anexo",
      "status": "ativo",
      "valor": 416.92,
      "descricao": "Registro sintético de anexo #6 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-c5287b9703"
    },
    {
      "id": 7,
      "codigo": "ANE-2554",
      "nome": "Gisele Anexo",
      "status": "concluido",
      "valor": 265.54,
      "descricao": "Registro sintético de anexo #7 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-c5287b9703"
    },
    {
      "id": 8,
      "codigo": "ANE-5952",
      "nome": "Hugo Anexo",
      "status": "ativo",
      "valor": 239.52,
      "descricao": "Registro sintético de anexo #8 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-c5287b9703"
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

