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
      "codigo": "COL-4600",
      "nome": "Ana Colaborador",
      "status": "ativo",
      "valor": 286.0,
      "descricao": "Registro sintético de colaborador #1 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-81a041b05d",
      "email": "ana.colaborador1@exemplo.local",
      "papel": "admin"
    },
    {
      "id": 2,
      "codigo": "COL-1596",
      "nome": "Bruno Colaborador",
      "status": "ativo",
      "valor": 245.96,
      "descricao": "Registro sintético de colaborador #2 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-81a041b05d",
      "email": "bruno.colaborador2@exemplo.local",
      "papel": "admin"
    },
    {
      "id": 3,
      "codigo": "COL-9630",
      "nome": "Carla Colaborador",
      "status": "concluido",
      "valor": 386.3,
      "descricao": "Registro sintético de colaborador #3 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-81a041b05d",
      "email": "carla.colaborador3@exemplo.local",
      "papel": "gestor"
    },
    {
      "id": 4,
      "codigo": "COL-8017",
      "nome": "Diego Colaborador",
      "status": "pendente",
      "valor": 140.17,
      "descricao": "Registro sintético de colaborador #4 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-81a041b05d",
      "email": "diego.colaborador4@exemplo.local",
      "papel": "operador"
    },
    {
      "id": 5,
      "codigo": "COL-9157",
      "nome": "Elena Colaborador",
      "status": "pendente",
      "valor": 261.57,
      "descricao": "Registro sintético de colaborador #5 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-81a041b05d",
      "email": "elena.colaborador5@exemplo.local",
      "papel": "operador"
    },
    {
      "id": 6,
      "codigo": "COL-7318",
      "nome": "Fábio Colaborador",
      "status": "concluido",
      "valor": 183.18,
      "descricao": "Registro sintético de colaborador #6 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-81a041b05d",
      "email": "fábio.colaborador6@exemplo.local",
      "papel": "gestor"
    },
    {
      "id": 7,
      "codigo": "COL-1255",
      "nome": "Gisele Colaborador",
      "status": "cancelado",
      "valor": 12.55,
      "descricao": "Registro sintético de colaborador #7 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-81a041b05d",
      "email": "gisele.colaborador7@exemplo.local",
      "papel": "usuario"
    },
    {
      "id": 8,
      "codigo": "COL-5381",
      "nome": "Hugo Colaborador",
      "status": "pendente",
      "valor": 403.81,
      "descricao": "Registro sintético de colaborador #8 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-81a041b05d",
      "email": "hugo.colaborador8@exemplo.local",
      "papel": "operador"
    }
  ],
  "solicitacao": [
    {
      "id": 1,
      "codigo": "SOL-1986",
      "nome": "Ana Solicitacao",
      "status": "concluido",
      "valor": 269.86,
      "descricao": "Registro sintético de solicitacao #1 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-81a041b05d",
      "referencia": "REF-75986",
      "prioridade": "alta"
    },
    {
      "id": 2,
      "codigo": "SOL-8629",
      "nome": "Bruno Solicitacao",
      "status": "pendente",
      "valor": 306.29,
      "descricao": "Registro sintético de solicitacao #2 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-81a041b05d",
      "referencia": "REF-29629",
      "prioridade": "baixa"
    },
    {
      "id": 3,
      "codigo": "SOL-6397",
      "nome": "Carla Solicitacao",
      "status": "pendente",
      "valor": 83.97,
      "descricao": "Registro sintético de solicitacao #3 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-81a041b05d",
      "referencia": "REF-57397",
      "prioridade": "baixa"
    },
    {
      "id": 4,
      "codigo": "SOL-9556",
      "nome": "Diego Solicitacao",
      "status": "ativo",
      "valor": 55.56,
      "descricao": "Registro sintético de solicitacao #4 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-81a041b05d",
      "referencia": "REF-54556",
      "prioridade": "baixa"
    },
    {
      "id": 5,
      "codigo": "SOL-1342",
      "nome": "Elena Solicitacao",
      "status": "concluido",
      "valor": 13.42,
      "descricao": "Registro sintético de solicitacao #5 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-81a041b05d",
      "referencia": "REF-50342",
      "prioridade": "baixa"
    },
    {
      "id": 6,
      "codigo": "SOL-1710",
      "nome": "Fábio Solicitacao",
      "status": "concluido",
      "valor": 507.1,
      "descricao": "Registro sintético de solicitacao #6 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-81a041b05d",
      "referencia": "REF-49710",
      "prioridade": "alta"
    },
    {
      "id": 7,
      "codigo": "SOL-8389",
      "nome": "Gisele Solicitacao",
      "status": "pendente",
      "valor": 433.89,
      "descricao": "Registro sintético de solicitacao #7 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-81a041b05d",
      "referencia": "REF-92389",
      "prioridade": "baixa"
    },
    {
      "id": 8,
      "codigo": "SOL-3863",
      "nome": "Hugo Solicitacao",
      "status": "cancelado",
      "valor": 328.63,
      "descricao": "Registro sintético de solicitacao #8 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-81a041b05d",
      "referencia": "REF-81863",
      "prioridade": "media"
    }
  ],
  "aprovacao": [
    {
      "id": 1,
      "codigo": "APR-9946",
      "nome": "Ana Aprovacao",
      "status": "concluido",
      "valor": 319.46,
      "descricao": "Registro sintético de aprovacao #1 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-81a041b05d"
    },
    {
      "id": 2,
      "codigo": "APR-4992",
      "nome": "Bruno Aprovacao",
      "status": "ativo",
      "valor": 319.92,
      "descricao": "Registro sintético de aprovacao #2 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-81a041b05d"
    },
    {
      "id": 3,
      "codigo": "APR-1451",
      "nome": "Carla Aprovacao",
      "status": "cancelado",
      "valor": 34.51,
      "descricao": "Registro sintético de aprovacao #3 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-81a041b05d"
    },
    {
      "id": 4,
      "codigo": "APR-4474",
      "nome": "Diego Aprovacao",
      "status": "concluido",
      "valor": 434.74,
      "descricao": "Registro sintético de aprovacao #4 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-81a041b05d"
    },
    {
      "id": 5,
      "codigo": "APR-8261",
      "nome": "Elena Aprovacao",
      "status": "pendente",
      "valor": 472.61,
      "descricao": "Registro sintético de aprovacao #5 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-81a041b05d"
    },
    {
      "id": 6,
      "codigo": "APR-9219",
      "nome": "Fábio Aprovacao",
      "status": "cancelado",
      "valor": 352.19,
      "descricao": "Registro sintético de aprovacao #6 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-81a041b05d"
    },
    {
      "id": 7,
      "codigo": "APR-5836",
      "nome": "Gisele Aprovacao",
      "status": "ativo",
      "valor": 438.36,
      "descricao": "Registro sintético de aprovacao #7 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-81a041b05d"
    },
    {
      "id": 8,
      "codigo": "APR-2780",
      "nome": "Hugo Aprovacao",
      "status": "ativo",
      "valor": 337.8,
      "descricao": "Registro sintético de aprovacao #8 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-81a041b05d"
    }
  ],
  "anexo": [
    {
      "id": 1,
      "codigo": "ANE-2099",
      "nome": "Ana Anexo",
      "status": "cancelado",
      "valor": 200.99,
      "descricao": "Registro sintético de anexo #1 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-81a041b05d"
    },
    {
      "id": 2,
      "codigo": "ANE-9483",
      "nome": "Bruno Anexo",
      "status": "cancelado",
      "valor": 134.83,
      "descricao": "Registro sintético de anexo #2 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-81a041b05d"
    },
    {
      "id": 3,
      "codigo": "ANE-1177",
      "nome": "Carla Anexo",
      "status": "pendente",
      "valor": 81.77,
      "descricao": "Registro sintético de anexo #3 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-81a041b05d"
    },
    {
      "id": 4,
      "codigo": "ANE-9943",
      "nome": "Diego Anexo",
      "status": "cancelado",
      "valor": 229.43,
      "descricao": "Registro sintético de anexo #4 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-81a041b05d"
    },
    {
      "id": 5,
      "codigo": "ANE-4608",
      "nome": "Elena Anexo",
      "status": "ativo",
      "valor": 46.08,
      "descricao": "Registro sintético de anexo #5 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-81a041b05d"
    },
    {
      "id": 6,
      "codigo": "ANE-4055",
      "nome": "Fábio Anexo",
      "status": "cancelado",
      "valor": 390.55,
      "descricao": "Registro sintético de anexo #6 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-81a041b05d"
    },
    {
      "id": 7,
      "codigo": "ANE-1508",
      "nome": "Gisele Anexo",
      "status": "ativo",
      "valor": 345.08,
      "descricao": "Registro sintético de anexo #7 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-81a041b05d"
    },
    {
      "id": 8,
      "codigo": "ANE-1776",
      "nome": "Hugo Anexo",
      "status": "ativo",
      "valor": 317.76,
      "descricao": "Registro sintético de anexo #8 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-81a041b05d"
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

