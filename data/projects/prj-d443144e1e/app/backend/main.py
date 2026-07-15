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
      "codigo": "COL-9912",
      "nome": "Ana Colaborador",
      "status": "ativo",
      "valor": 509.12,
      "descricao": "Registro sintético de colaborador #1 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-d443144e1e",
      "email": "ana.colaborador1@exemplo.local",
      "papel": "admin"
    },
    {
      "id": 2,
      "codigo": "COL-5000",
      "nome": "Bruno Colaborador",
      "status": "ativo",
      "valor": 210.0,
      "descricao": "Registro sintético de colaborador #2 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-d443144e1e",
      "email": "bruno.colaborador2@exemplo.local",
      "papel": "admin"
    },
    {
      "id": 3,
      "codigo": "COL-7841",
      "nome": "Carla Colaborador",
      "status": "pendente",
      "valor": 198.41,
      "descricao": "Registro sintético de colaborador #3 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-d443144e1e",
      "email": "carla.colaborador3@exemplo.local",
      "papel": "operador"
    },
    {
      "id": 4,
      "codigo": "COL-1636",
      "nome": "Diego Colaborador",
      "status": "ativo",
      "valor": 176.36,
      "descricao": "Registro sintético de colaborador #4 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-d443144e1e",
      "email": "diego.colaborador4@exemplo.local",
      "papel": "admin"
    },
    {
      "id": 5,
      "codigo": "COL-4322",
      "nome": "Elena Colaborador",
      "status": "concluido",
      "valor": 293.22,
      "descricao": "Registro sintético de colaborador #5 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-d443144e1e",
      "email": "elena.colaborador5@exemplo.local",
      "papel": "gestor"
    },
    {
      "id": 6,
      "codigo": "COL-6828",
      "nome": "Fábio Colaborador",
      "status": "ativo",
      "valor": 118.28,
      "descricao": "Registro sintético de colaborador #6 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-d443144e1e",
      "email": "fábio.colaborador6@exemplo.local",
      "papel": "admin"
    },
    {
      "id": 7,
      "codigo": "COL-7094",
      "nome": "Gisele Colaborador",
      "status": "concluido",
      "valor": 10.94,
      "descricao": "Registro sintético de colaborador #7 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-d443144e1e",
      "email": "gisele.colaborador7@exemplo.local",
      "papel": "gestor"
    },
    {
      "id": 8,
      "codigo": "COL-3594",
      "nome": "Hugo Colaborador",
      "status": "concluido",
      "valor": 315.94,
      "descricao": "Registro sintético de colaborador #8 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-d443144e1e",
      "email": "hugo.colaborador8@exemplo.local",
      "papel": "gestor"
    }
  ],
  "solicitacao": [
    {
      "id": 1,
      "codigo": "SOL-9939",
      "nome": "Ana Solicitacao",
      "status": "cancelado",
      "valor": 249.39,
      "descricao": "Registro sintético de solicitacao #1 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-d443144e1e",
      "referencia": "REF-23939",
      "prioridade": "alta"
    },
    {
      "id": 2,
      "codigo": "SOL-6050",
      "nome": "Bruno Solicitacao",
      "status": "concluido",
      "valor": 440.5,
      "descricao": "Registro sintético de solicitacao #2 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-d443144e1e",
      "referencia": "REF-93050",
      "prioridade": "media"
    },
    {
      "id": 3,
      "codigo": "SOL-4016",
      "nome": "Carla Solicitacao",
      "status": "ativo",
      "valor": 240.16,
      "descricao": "Registro sintético de solicitacao #3 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-d443144e1e",
      "referencia": "REF-23016",
      "prioridade": "media"
    },
    {
      "id": 4,
      "codigo": "SOL-2387",
      "nome": "Diego Solicitacao",
      "status": "cancelado",
      "valor": 473.87,
      "descricao": "Registro sintético de solicitacao #4 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-d443144e1e",
      "referencia": "REF-46387",
      "prioridade": "media"
    },
    {
      "id": 5,
      "codigo": "SOL-9738",
      "nome": "Elena Solicitacao",
      "status": "concluido",
      "valor": 297.38,
      "descricao": "Registro sintético de solicitacao #5 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-d443144e1e",
      "referencia": "REF-28738",
      "prioridade": "alta"
    },
    {
      "id": 6,
      "codigo": "SOL-9078",
      "nome": "Fábio Solicitacao",
      "status": "concluido",
      "valor": 100.78,
      "descricao": "Registro sintético de solicitacao #6 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-d443144e1e",
      "referencia": "REF-59078",
      "prioridade": "alta"
    },
    {
      "id": 7,
      "codigo": "SOL-6855",
      "nome": "Gisele Solicitacao",
      "status": "cancelado",
      "valor": 348.55,
      "descricao": "Registro sintético de solicitacao #7 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-d443144e1e",
      "referencia": "REF-33855",
      "prioridade": "alta"
    },
    {
      "id": 8,
      "codigo": "SOL-7296",
      "nome": "Hugo Solicitacao",
      "status": "ativo",
      "valor": 92.96,
      "descricao": "Registro sintético de solicitacao #8 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-d443144e1e",
      "referencia": "REF-58296",
      "prioridade": "alta"
    }
  ],
  "aprovacao": [
    {
      "id": 1,
      "codigo": "APR-3659",
      "nome": "Ana Aprovacao",
      "status": "cancelado",
      "valor": 436.59,
      "descricao": "Registro sintético de aprovacao #1 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-d443144e1e"
    },
    {
      "id": 2,
      "codigo": "APR-2949",
      "nome": "Bruno Aprovacao",
      "status": "pendente",
      "valor": 239.49,
      "descricao": "Registro sintético de aprovacao #2 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-d443144e1e"
    },
    {
      "id": 3,
      "codigo": "APR-6682",
      "nome": "Carla Aprovacao",
      "status": "concluido",
      "valor": 236.82,
      "descricao": "Registro sintético de aprovacao #3 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-d443144e1e"
    },
    {
      "id": 4,
      "codigo": "APR-1992",
      "nome": "Diego Aprovacao",
      "status": "ativo",
      "valor": 499.92,
      "descricao": "Registro sintético de aprovacao #4 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-d443144e1e"
    },
    {
      "id": 5,
      "codigo": "APR-2903",
      "nome": "Elena Aprovacao",
      "status": "cancelado",
      "valor": 159.03,
      "descricao": "Registro sintético de aprovacao #5 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-d443144e1e"
    },
    {
      "id": 6,
      "codigo": "APR-4324",
      "nome": "Fábio Aprovacao",
      "status": "ativo",
      "valor": 203.24,
      "descricao": "Registro sintético de aprovacao #6 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-d443144e1e"
    },
    {
      "id": 7,
      "codigo": "APR-9763",
      "nome": "Gisele Aprovacao",
      "status": "cancelado",
      "valor": 427.63,
      "descricao": "Registro sintético de aprovacao #7 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-d443144e1e"
    },
    {
      "id": 8,
      "codigo": "APR-2446",
      "nome": "Hugo Aprovacao",
      "status": "concluido",
      "valor": 224.46,
      "descricao": "Registro sintético de aprovacao #8 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-d443144e1e"
    }
  ],
  "anexo": [
    {
      "id": 1,
      "codigo": "ANE-4379",
      "nome": "Ana Anexo",
      "status": "cancelado",
      "valor": 153.79,
      "descricao": "Registro sintético de anexo #1 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-d443144e1e"
    },
    {
      "id": 2,
      "codigo": "ANE-4179",
      "nome": "Bruno Anexo",
      "status": "cancelado",
      "valor": 371.79,
      "descricao": "Registro sintético de anexo #2 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-d443144e1e"
    },
    {
      "id": 3,
      "codigo": "ANE-6623",
      "nome": "Carla Anexo",
      "status": "cancelado",
      "valor": 96.23,
      "descricao": "Registro sintético de anexo #3 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-d443144e1e"
    },
    {
      "id": 4,
      "codigo": "ANE-6393",
      "nome": "Diego Anexo",
      "status": "pendente",
      "valor": 183.93,
      "descricao": "Registro sintético de anexo #4 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-d443144e1e"
    },
    {
      "id": 5,
      "codigo": "ANE-7832",
      "nome": "Elena Anexo",
      "status": "ativo",
      "valor": 408.32,
      "descricao": "Registro sintético de anexo #5 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-d443144e1e"
    },
    {
      "id": 6,
      "codigo": "ANE-5417",
      "nome": "Fábio Anexo",
      "status": "pendente",
      "valor": 374.17,
      "descricao": "Registro sintético de anexo #6 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-d443144e1e"
    },
    {
      "id": 7,
      "codigo": "ANE-4296",
      "nome": "Gisele Anexo",
      "status": "ativo",
      "valor": 102.96,
      "descricao": "Registro sintético de anexo #7 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-d443144e1e"
    },
    {
      "id": 8,
      "codigo": "ANE-3585",
      "nome": "Hugo Anexo",
      "status": "pendente",
      "valor": 135.85,
      "descricao": "Registro sintético de anexo #8 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-d443144e1e"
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

