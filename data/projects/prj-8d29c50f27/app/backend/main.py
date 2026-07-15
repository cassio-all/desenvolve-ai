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
      "codigo": "COL-9857",
      "nome": "Ana Colaborador",
      "status": "pendente",
      "valor": 188.57,
      "descricao": "Registro sintético de colaborador #1 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-8d29c50f27",
      "email": "ana.colaborador1@exemplo.local",
      "papel": "operador"
    },
    {
      "id": 2,
      "codigo": "COL-3874",
      "nome": "Bruno Colaborador",
      "status": "concluido",
      "valor": 178.74,
      "descricao": "Registro sintético de colaborador #2 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-8d29c50f27",
      "email": "bruno.colaborador2@exemplo.local",
      "papel": "gestor"
    },
    {
      "id": 3,
      "codigo": "COL-9880",
      "nome": "Carla Colaborador",
      "status": "ativo",
      "valor": 88.8,
      "descricao": "Registro sintético de colaborador #3 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-8d29c50f27",
      "email": "carla.colaborador3@exemplo.local",
      "papel": "admin"
    },
    {
      "id": 4,
      "codigo": "COL-7869",
      "nome": "Diego Colaborador",
      "status": "pendente",
      "valor": 88.69,
      "descricao": "Registro sintético de colaborador #4 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-8d29c50f27",
      "email": "diego.colaborador4@exemplo.local",
      "papel": "operador"
    },
    {
      "id": 5,
      "codigo": "COL-6643",
      "nome": "Elena Colaborador",
      "status": "cancelado",
      "valor": 136.43,
      "descricao": "Registro sintético de colaborador #5 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-8d29c50f27",
      "email": "elena.colaborador5@exemplo.local",
      "papel": "usuario"
    },
    {
      "id": 6,
      "codigo": "COL-9074",
      "nome": "Fábio Colaborador",
      "status": "concluido",
      "valor": 70.74,
      "descricao": "Registro sintético de colaborador #6 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-8d29c50f27",
      "email": "fábio.colaborador6@exemplo.local",
      "papel": "gestor"
    },
    {
      "id": 7,
      "codigo": "COL-8979",
      "nome": "Gisele Colaborador",
      "status": "cancelado",
      "valor": 269.79,
      "descricao": "Registro sintético de colaborador #7 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-8d29c50f27",
      "email": "gisele.colaborador7@exemplo.local",
      "papel": "usuario"
    },
    {
      "id": 8,
      "codigo": "COL-3563",
      "nome": "Hugo Colaborador",
      "status": "cancelado",
      "valor": 435.63,
      "descricao": "Registro sintético de colaborador #8 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-8d29c50f27",
      "email": "hugo.colaborador8@exemplo.local",
      "papel": "usuario"
    }
  ],
  "solicitacao": [
    {
      "id": 1,
      "codigo": "SOL-3711",
      "nome": "Ana Solicitacao",
      "status": "cancelado",
      "valor": 167.11,
      "descricao": "Registro sintético de solicitacao #1 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-8d29c50f27",
      "referencia": "REF-15711",
      "prioridade": "alta"
    },
    {
      "id": 2,
      "codigo": "SOL-5216",
      "nome": "Bruno Solicitacao",
      "status": "ativo",
      "valor": 142.16,
      "descricao": "Registro sintético de solicitacao #2 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-8d29c50f27",
      "referencia": "REF-13216",
      "prioridade": "media"
    },
    {
      "id": 3,
      "codigo": "SOL-2275",
      "nome": "Carla Solicitacao",
      "status": "cancelado",
      "valor": 172.75,
      "descricao": "Registro sintético de solicitacao #3 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-8d29c50f27",
      "referencia": "REF-66275",
      "prioridade": "baixa"
    },
    {
      "id": 4,
      "codigo": "SOL-3604",
      "nome": "Diego Solicitacao",
      "status": "ativo",
      "valor": 66.04,
      "descricao": "Registro sintético de solicitacao #4 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-8d29c50f27",
      "referencia": "REF-05604",
      "prioridade": "baixa"
    },
    {
      "id": 5,
      "codigo": "SOL-4433",
      "nome": "Elena Solicitacao",
      "status": "pendente",
      "valor": 254.33,
      "descricao": "Registro sintético de solicitacao #5 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-8d29c50f27",
      "referencia": "REF-24433",
      "prioridade": "media"
    },
    {
      "id": 6,
      "codigo": "SOL-8844",
      "nome": "Fábio Solicitacao",
      "status": "ativo",
      "valor": 418.44,
      "descricao": "Registro sintético de solicitacao #6 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-8d29c50f27",
      "referencia": "REF-90844",
      "prioridade": "alta"
    },
    {
      "id": 7,
      "codigo": "SOL-8191",
      "nome": "Gisele Solicitacao",
      "status": "cancelado",
      "valor": 201.91,
      "descricao": "Registro sintético de solicitacao #7 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-8d29c50f27",
      "referencia": "REF-19191",
      "prioridade": "baixa"
    },
    {
      "id": 8,
      "codigo": "SOL-1711",
      "nome": "Hugo Solicitacao",
      "status": "cancelado",
      "valor": 107.11,
      "descricao": "Registro sintético de solicitacao #8 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-8d29c50f27",
      "referencia": "REF-59711",
      "prioridade": "baixa"
    }
  ],
  "aprovacao": [
    {
      "id": 1,
      "codigo": "APR-7181",
      "nome": "Ana Aprovacao",
      "status": "pendente",
      "valor": 161.81,
      "descricao": "Registro sintético de aprovacao #1 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-8d29c50f27"
    },
    {
      "id": 2,
      "codigo": "APR-8588",
      "nome": "Bruno Aprovacao",
      "status": "ativo",
      "valor": 195.88,
      "descricao": "Registro sintético de aprovacao #2 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-8d29c50f27"
    },
    {
      "id": 3,
      "codigo": "APR-7017",
      "nome": "Carla Aprovacao",
      "status": "pendente",
      "valor": 50.17,
      "descricao": "Registro sintético de aprovacao #3 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-8d29c50f27"
    },
    {
      "id": 4,
      "codigo": "APR-6406",
      "nome": "Diego Aprovacao",
      "status": "concluido",
      "valor": 384.06,
      "descricao": "Registro sintético de aprovacao #4 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-8d29c50f27"
    },
    {
      "id": 5,
      "codigo": "APR-1766",
      "nome": "Elena Aprovacao",
      "status": "concluido",
      "valor": 327.66,
      "descricao": "Registro sintético de aprovacao #5 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-8d29c50f27"
    },
    {
      "id": 6,
      "codigo": "APR-4537",
      "nome": "Fábio Aprovacao",
      "status": "pendente",
      "valor": 315.37,
      "descricao": "Registro sintético de aprovacao #6 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-8d29c50f27"
    },
    {
      "id": 7,
      "codigo": "APR-7166",
      "nome": "Gisele Aprovacao",
      "status": "concluido",
      "valor": 361.66,
      "descricao": "Registro sintético de aprovacao #7 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-8d29c50f27"
    },
    {
      "id": 8,
      "codigo": "APR-2763",
      "nome": "Hugo Aprovacao",
      "status": "cancelado",
      "valor": 457.63,
      "descricao": "Registro sintético de aprovacao #8 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-8d29c50f27"
    }
  ],
  "anexo": [
    {
      "id": 1,
      "codigo": "ANE-5973",
      "nome": "Ana Anexo",
      "status": "pendente",
      "valor": 129.73,
      "descricao": "Registro sintético de anexo #1 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-8d29c50f27"
    },
    {
      "id": 2,
      "codigo": "ANE-7183",
      "nome": "Bruno Anexo",
      "status": "cancelado",
      "valor": 461.83,
      "descricao": "Registro sintético de anexo #2 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-8d29c50f27"
    },
    {
      "id": 3,
      "codigo": "ANE-6089",
      "nome": "Carla Anexo",
      "status": "pendente",
      "valor": 10.89,
      "descricao": "Registro sintético de anexo #3 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-8d29c50f27"
    },
    {
      "id": 4,
      "codigo": "ANE-9381",
      "nome": "Diego Anexo",
      "status": "pendente",
      "valor": 403.81,
      "descricao": "Registro sintético de anexo #4 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-8d29c50f27"
    },
    {
      "id": 5,
      "codigo": "ANE-3431",
      "nome": "Elena Anexo",
      "status": "cancelado",
      "valor": 484.31,
      "descricao": "Registro sintético de anexo #5 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-8d29c50f27"
    },
    {
      "id": 6,
      "codigo": "ANE-3361",
      "nome": "Fábio Anexo",
      "status": "pendente",
      "valor": 273.61,
      "descricao": "Registro sintético de anexo #6 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-8d29c50f27"
    },
    {
      "id": 7,
      "codigo": "ANE-9109",
      "nome": "Gisele Anexo",
      "status": "pendente",
      "valor": 461.09,
      "descricao": "Registro sintético de anexo #7 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-8d29c50f27"
    },
    {
      "id": 8,
      "codigo": "ANE-1414",
      "nome": "Hugo Anexo",
      "status": "concluido",
      "valor": 494.14,
      "descricao": "Registro sintético de anexo #8 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-8d29c50f27"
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

