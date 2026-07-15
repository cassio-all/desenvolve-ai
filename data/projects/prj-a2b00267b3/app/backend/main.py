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
      "codigo": "COL-4624",
      "nome": "Ana Colaborador",
      "status": "ativo",
      "valor": 236.24,
      "descricao": "Registro sintético de colaborador #1 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-a2b00267b3",
      "email": "ana.colaborador1@exemplo.local",
      "papel": "admin"
    },
    {
      "id": 2,
      "codigo": "COL-1622",
      "nome": "Bruno Colaborador",
      "status": "concluido",
      "valor": 466.22,
      "descricao": "Registro sintético de colaborador #2 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-a2b00267b3",
      "email": "bruno.colaborador2@exemplo.local",
      "papel": "gestor"
    },
    {
      "id": 3,
      "codigo": "COL-5670",
      "nome": "Carla Colaborador",
      "status": "concluido",
      "valor": 286.7,
      "descricao": "Registro sintético de colaborador #3 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-a2b00267b3",
      "email": "carla.colaborador3@exemplo.local",
      "papel": "gestor"
    },
    {
      "id": 4,
      "codigo": "COL-2086",
      "nome": "Diego Colaborador",
      "status": "concluido",
      "valor": 60.86,
      "descricao": "Registro sintético de colaborador #4 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-a2b00267b3",
      "email": "diego.colaborador4@exemplo.local",
      "papel": "gestor"
    },
    {
      "id": 5,
      "codigo": "COL-6337",
      "nome": "Elena Colaborador",
      "status": "pendente",
      "valor": 263.37,
      "descricao": "Registro sintético de colaborador #5 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-a2b00267b3",
      "email": "elena.colaborador5@exemplo.local",
      "papel": "operador"
    },
    {
      "id": 6,
      "codigo": "COL-2193",
      "nome": "Fábio Colaborador",
      "status": "pendente",
      "valor": 51.93,
      "descricao": "Registro sintético de colaborador #6 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-a2b00267b3",
      "email": "fábio.colaborador6@exemplo.local",
      "papel": "operador"
    },
    {
      "id": 7,
      "codigo": "COL-6128",
      "nome": "Gisele Colaborador",
      "status": "ativo",
      "valor": 211.28,
      "descricao": "Registro sintético de colaborador #7 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-a2b00267b3",
      "email": "gisele.colaborador7@exemplo.local",
      "papel": "admin"
    },
    {
      "id": 8,
      "codigo": "COL-8315",
      "nome": "Hugo Colaborador",
      "status": "cancelado",
      "valor": 413.15,
      "descricao": "Registro sintético de colaborador #8 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-a2b00267b3",
      "email": "hugo.colaborador8@exemplo.local",
      "papel": "usuario"
    }
  ],
  "solicitacao": [
    {
      "id": 1,
      "codigo": "SOL-9654",
      "nome": "Ana Solicitacao",
      "status": "concluido",
      "valor": 356.54,
      "descricao": "Registro sintético de solicitacao #1 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-a2b00267b3",
      "referencia": "REF-84654",
      "prioridade": "alta"
    },
    {
      "id": 2,
      "codigo": "SOL-2631",
      "nome": "Bruno Solicitacao",
      "status": "cancelado",
      "valor": 306.31,
      "descricao": "Registro sintético de solicitacao #2 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-a2b00267b3",
      "referencia": "REF-79631",
      "prioridade": "alta"
    },
    {
      "id": 3,
      "codigo": "SOL-6183",
      "nome": "Carla Solicitacao",
      "status": "cancelado",
      "valor": 381.83,
      "descricao": "Registro sintético de solicitacao #3 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-a2b00267b3",
      "referencia": "REF-87183",
      "prioridade": "alta"
    },
    {
      "id": 4,
      "codigo": "SOL-3142",
      "nome": "Diego Solicitacao",
      "status": "concluido",
      "valor": 351.42,
      "descricao": "Registro sintético de solicitacao #4 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-a2b00267b3",
      "referencia": "REF-84142",
      "prioridade": "baixa"
    },
    {
      "id": 5,
      "codigo": "SOL-1470",
      "nome": "Elena Solicitacao",
      "status": "concluido",
      "valor": 264.7,
      "descricao": "Registro sintético de solicitacao #5 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-a2b00267b3",
      "referencia": "REF-75470",
      "prioridade": "alta"
    },
    {
      "id": 6,
      "codigo": "SOL-8505",
      "nome": "Fábio Solicitacao",
      "status": "pendente",
      "valor": 175.05,
      "descricao": "Registro sintético de solicitacao #6 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-a2b00267b3",
      "referencia": "REF-16505",
      "prioridade": "alta"
    },
    {
      "id": 7,
      "codigo": "SOL-7919",
      "nome": "Gisele Solicitacao",
      "status": "cancelado",
      "valor": 89.19,
      "descricao": "Registro sintético de solicitacao #7 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-a2b00267b3",
      "referencia": "REF-57919",
      "prioridade": "media"
    },
    {
      "id": 8,
      "codigo": "SOL-6649",
      "nome": "Hugo Solicitacao",
      "status": "pendente",
      "valor": 46.49,
      "descricao": "Registro sintético de solicitacao #8 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-a2b00267b3",
      "referencia": "REF-53649",
      "prioridade": "baixa"
    }
  ],
  "aprovacao": [
    {
      "id": 1,
      "codigo": "APR-3435",
      "nome": "Ana Aprovacao",
      "status": "cancelado",
      "valor": 424.35,
      "descricao": "Registro sintético de aprovacao #1 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-a2b00267b3"
    },
    {
      "id": 2,
      "codigo": "APR-3813",
      "nome": "Bruno Aprovacao",
      "status": "pendente",
      "valor": 388.13,
      "descricao": "Registro sintético de aprovacao #2 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-a2b00267b3"
    },
    {
      "id": 3,
      "codigo": "APR-8789",
      "nome": "Carla Aprovacao",
      "status": "pendente",
      "valor": 467.89,
      "descricao": "Registro sintético de aprovacao #3 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-a2b00267b3"
    },
    {
      "id": 4,
      "codigo": "APR-3181",
      "nome": "Diego Aprovacao",
      "status": "pendente",
      "valor": 291.81,
      "descricao": "Registro sintético de aprovacao #4 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-a2b00267b3"
    },
    {
      "id": 5,
      "codigo": "APR-2269",
      "nome": "Elena Aprovacao",
      "status": "pendente",
      "valor": 372.69,
      "descricao": "Registro sintético de aprovacao #5 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-a2b00267b3"
    },
    {
      "id": 6,
      "codigo": "APR-7682",
      "nome": "Fábio Aprovacao",
      "status": "concluido",
      "valor": 276.82,
      "descricao": "Registro sintético de aprovacao #6 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-a2b00267b3"
    },
    {
      "id": 7,
      "codigo": "APR-6378",
      "nome": "Gisele Aprovacao",
      "status": "concluido",
      "valor": 183.78,
      "descricao": "Registro sintético de aprovacao #7 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-a2b00267b3"
    },
    {
      "id": 8,
      "codigo": "APR-8528",
      "nome": "Hugo Aprovacao",
      "status": "ativo",
      "valor": 445.28,
      "descricao": "Registro sintético de aprovacao #8 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-a2b00267b3"
    }
  ],
  "anexo": [
    {
      "id": 1,
      "codigo": "ANE-9977",
      "nome": "Ana Anexo",
      "status": "pendente",
      "valor": 459.77,
      "descricao": "Registro sintético de anexo #1 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-a2b00267b3"
    },
    {
      "id": 2,
      "codigo": "ANE-5064",
      "nome": "Bruno Anexo",
      "status": "ativo",
      "valor": 30.64,
      "descricao": "Registro sintético de anexo #2 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-a2b00267b3"
    },
    {
      "id": 3,
      "codigo": "ANE-1701",
      "nome": "Carla Anexo",
      "status": "pendente",
      "valor": 347.01,
      "descricao": "Registro sintético de anexo #3 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-a2b00267b3"
    },
    {
      "id": 4,
      "codigo": "ANE-9018",
      "nome": "Diego Anexo",
      "status": "concluido",
      "valor": 380.18,
      "descricao": "Registro sintético de anexo #4 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-a2b00267b3"
    },
    {
      "id": 5,
      "codigo": "ANE-6179",
      "nome": "Elena Anexo",
      "status": "cancelado",
      "valor": 491.79,
      "descricao": "Registro sintético de anexo #5 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-a2b00267b3"
    },
    {
      "id": 6,
      "codigo": "ANE-1509",
      "nome": "Fábio Anexo",
      "status": "pendente",
      "valor": 35.09,
      "descricao": "Registro sintético de anexo #6 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-a2b00267b3"
    },
    {
      "id": 7,
      "codigo": "ANE-6285",
      "nome": "Gisele Anexo",
      "status": "pendente",
      "valor": 182.85,
      "descricao": "Registro sintético de anexo #7 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-a2b00267b3"
    },
    {
      "id": 8,
      "codigo": "ANE-8070",
      "nome": "Hugo Anexo",
      "status": "concluido",
      "valor": 30.7,
      "descricao": "Registro sintético de anexo #8 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-a2b00267b3"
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

