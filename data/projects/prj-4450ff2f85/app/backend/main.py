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
      "codigo": "COL-5628",
      "nome": "Ana Colaborador",
      "status": "ativo",
      "valor": 296.28,
      "descricao": "Registro sintético de colaborador #1 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-4450ff2f85",
      "email": "ana.colaborador1@exemplo.local",
      "papel": "admin"
    },
    {
      "id": 2,
      "codigo": "COL-8637",
      "nome": "Bruno Colaborador",
      "status": "pendente",
      "valor": 136.37,
      "descricao": "Registro sintético de colaborador #2 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-4450ff2f85",
      "email": "bruno.colaborador2@exemplo.local",
      "papel": "operador"
    },
    {
      "id": 3,
      "codigo": "COL-1998",
      "nome": "Carla Colaborador",
      "status": "concluido",
      "valor": 449.98,
      "descricao": "Registro sintético de colaborador #3 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-4450ff2f85",
      "email": "carla.colaborador3@exemplo.local",
      "papel": "gestor"
    },
    {
      "id": 4,
      "codigo": "COL-6637",
      "nome": "Diego Colaborador",
      "status": "pendente",
      "valor": 136.37,
      "descricao": "Registro sintético de colaborador #4 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-4450ff2f85",
      "email": "diego.colaborador4@exemplo.local",
      "papel": "operador"
    },
    {
      "id": 5,
      "codigo": "COL-6481",
      "nome": "Elena Colaborador",
      "status": "pendente",
      "valor": 34.81,
      "descricao": "Registro sintético de colaborador #5 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-4450ff2f85",
      "email": "elena.colaborador5@exemplo.local",
      "papel": "operador"
    },
    {
      "id": 6,
      "codigo": "COL-5610",
      "nome": "Fábio Colaborador",
      "status": "concluido",
      "valor": 366.1,
      "descricao": "Registro sintético de colaborador #6 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-4450ff2f85",
      "email": "fábio.colaborador6@exemplo.local",
      "papel": "gestor"
    },
    {
      "id": 7,
      "codigo": "COL-3472",
      "nome": "Gisele Colaborador",
      "status": "ativo",
      "valor": 224.72,
      "descricao": "Registro sintético de colaborador #7 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-4450ff2f85",
      "email": "gisele.colaborador7@exemplo.local",
      "papel": "admin"
    },
    {
      "id": 8,
      "codigo": "COL-8655",
      "nome": "Hugo Colaborador",
      "status": "cancelado",
      "valor": 36.55,
      "descricao": "Registro sintético de colaborador #8 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-4450ff2f85",
      "email": "hugo.colaborador8@exemplo.local",
      "papel": "usuario"
    }
  ],
  "solicitacao": [
    {
      "id": 1,
      "codigo": "SOL-6422",
      "nome": "Ana Solicitacao",
      "status": "concluido",
      "valor": 154.22,
      "descricao": "Registro sintético de solicitacao #1 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-4450ff2f85",
      "referencia": "REF-14422",
      "prioridade": "media"
    },
    {
      "id": 2,
      "codigo": "SOL-8529",
      "nome": "Bruno Solicitacao",
      "status": "pendente",
      "valor": 245.29,
      "descricao": "Registro sintético de solicitacao #2 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-4450ff2f85",
      "referencia": "REF-73529",
      "prioridade": "alta"
    },
    {
      "id": 3,
      "codigo": "SOL-3661",
      "nome": "Carla Solicitacao",
      "status": "pendente",
      "valor": 366.61,
      "descricao": "Registro sintético de solicitacao #3 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-4450ff2f85",
      "referencia": "REF-35661",
      "prioridade": "baixa"
    },
    {
      "id": 4,
      "codigo": "SOL-8080",
      "nome": "Diego Solicitacao",
      "status": "ativo",
      "valor": 300.8,
      "descricao": "Registro sintético de solicitacao #4 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-4450ff2f85",
      "referencia": "REF-29080",
      "prioridade": "baixa"
    },
    {
      "id": 5,
      "codigo": "SOL-1397",
      "nome": "Elena Solicitacao",
      "status": "pendente",
      "valor": 443.97,
      "descricao": "Registro sintético de solicitacao #5 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-4450ff2f85",
      "referencia": "REF-43397",
      "prioridade": "media"
    },
    {
      "id": 6,
      "codigo": "SOL-9412",
      "nome": "Fábio Solicitacao",
      "status": "ativo",
      "valor": 34.12,
      "descricao": "Registro sintético de solicitacao #6 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-4450ff2f85",
      "referencia": "REF-52412",
      "prioridade": "baixa"
    },
    {
      "id": 7,
      "codigo": "SOL-7861",
      "nome": "Gisele Solicitacao",
      "status": "pendente",
      "valor": 218.61,
      "descricao": "Registro sintético de solicitacao #7 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-4450ff2f85",
      "referencia": "REF-70861",
      "prioridade": "baixa"
    },
    {
      "id": 8,
      "codigo": "SOL-7340",
      "nome": "Hugo Solicitacao",
      "status": "ativo",
      "valor": 263.4,
      "descricao": "Registro sintético de solicitacao #8 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-4450ff2f85",
      "referencia": "REF-25340",
      "prioridade": "media"
    }
  ],
  "aprovacao": [
    {
      "id": 1,
      "codigo": "APR-8085",
      "nome": "Ana Aprovacao",
      "status": "pendente",
      "valor": 280.85,
      "descricao": "Registro sintético de aprovacao #1 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-4450ff2f85"
    },
    {
      "id": 2,
      "codigo": "APR-6203",
      "nome": "Bruno Aprovacao",
      "status": "cancelado",
      "valor": 412.03,
      "descricao": "Registro sintético de aprovacao #2 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-4450ff2f85"
    },
    {
      "id": 3,
      "codigo": "APR-2057",
      "nome": "Carla Aprovacao",
      "status": "pendente",
      "valor": 470.57,
      "descricao": "Registro sintético de aprovacao #3 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-4450ff2f85"
    },
    {
      "id": 4,
      "codigo": "APR-3500",
      "nome": "Diego Aprovacao",
      "status": "ativo",
      "valor": 295.0,
      "descricao": "Registro sintético de aprovacao #4 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-4450ff2f85"
    },
    {
      "id": 5,
      "codigo": "APR-4178",
      "nome": "Elena Aprovacao",
      "status": "concluido",
      "valor": 251.78,
      "descricao": "Registro sintético de aprovacao #5 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-4450ff2f85"
    },
    {
      "id": 6,
      "codigo": "APR-8122",
      "nome": "Fábio Aprovacao",
      "status": "concluido",
      "valor": 351.22,
      "descricao": "Registro sintético de aprovacao #6 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-4450ff2f85"
    },
    {
      "id": 7,
      "codigo": "APR-6505",
      "nome": "Gisele Aprovacao",
      "status": "pendente",
      "valor": 15.05,
      "descricao": "Registro sintético de aprovacao #7 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-4450ff2f85"
    },
    {
      "id": 8,
      "codigo": "APR-9948",
      "nome": "Hugo Aprovacao",
      "status": "ativo",
      "valor": 469.48,
      "descricao": "Registro sintético de aprovacao #8 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-4450ff2f85"
    }
  ],
  "anexo": [
    {
      "id": 1,
      "codigo": "ANE-9333",
      "nome": "Ana Anexo",
      "status": "pendente",
      "valor": 113.33,
      "descricao": "Registro sintético de anexo #1 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-4450ff2f85"
    },
    {
      "id": 2,
      "codigo": "ANE-9355",
      "nome": "Bruno Anexo",
      "status": "cancelado",
      "valor": 183.55,
      "descricao": "Registro sintético de anexo #2 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-4450ff2f85"
    },
    {
      "id": 3,
      "codigo": "ANE-8794",
      "nome": "Carla Anexo",
      "status": "concluido",
      "valor": 227.94,
      "descricao": "Registro sintético de anexo #3 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-4450ff2f85"
    },
    {
      "id": 4,
      "codigo": "ANE-3369",
      "nome": "Diego Anexo",
      "status": "pendente",
      "valor": 443.69,
      "descricao": "Registro sintético de anexo #4 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-4450ff2f85"
    },
    {
      "id": 5,
      "codigo": "ANE-5678",
      "nome": "Elena Anexo",
      "status": "concluido",
      "valor": 356.78,
      "descricao": "Registro sintético de anexo #5 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-4450ff2f85"
    },
    {
      "id": 6,
      "codigo": "ANE-7753",
      "nome": "Fábio Anexo",
      "status": "pendente",
      "valor": 87.53,
      "descricao": "Registro sintético de anexo #6 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-4450ff2f85"
    },
    {
      "id": 7,
      "codigo": "ANE-9179",
      "nome": "Gisele Anexo",
      "status": "cancelado",
      "valor": 11.79,
      "descricao": "Registro sintético de anexo #7 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-4450ff2f85"
    },
    {
      "id": 8,
      "codigo": "ANE-5752",
      "nome": "Hugo Anexo",
      "status": "ativo",
      "valor": 327.52,
      "descricao": "Registro sintético de anexo #8 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-4450ff2f85"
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

