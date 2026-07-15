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
      "codigo": "COL-2647",
      "nome": "Ana Colaborador",
      "status": "cancelado",
      "valor": 26.47,
      "descricao": "Registro sintético de colaborador #1 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-e7b041c442",
      "email": "ana.colaborador1@exemplo.local",
      "papel": "usuario"
    },
    {
      "id": 2,
      "codigo": "COL-5058",
      "nome": "Bruno Colaborador",
      "status": "concluido",
      "valor": 300.58,
      "descricao": "Registro sintético de colaborador #2 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-e7b041c442",
      "email": "bruno.colaborador2@exemplo.local",
      "papel": "gestor"
    },
    {
      "id": 3,
      "codigo": "COL-7891",
      "nome": "Carla Colaborador",
      "status": "cancelado",
      "valor": 418.91,
      "descricao": "Registro sintético de colaborador #3 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-e7b041c442",
      "email": "carla.colaborador3@exemplo.local",
      "papel": "usuario"
    },
    {
      "id": 4,
      "codigo": "COL-3710",
      "nome": "Diego Colaborador",
      "status": "concluido",
      "valor": 187.1,
      "descricao": "Registro sintético de colaborador #4 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-e7b041c442",
      "email": "diego.colaborador4@exemplo.local",
      "papel": "gestor"
    },
    {
      "id": 5,
      "codigo": "COL-9471",
      "nome": "Elena Colaborador",
      "status": "cancelado",
      "valor": 324.71,
      "descricao": "Registro sintético de colaborador #5 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-e7b041c442",
      "email": "elena.colaborador5@exemplo.local",
      "papel": "usuario"
    },
    {
      "id": 6,
      "codigo": "COL-9202",
      "nome": "Fábio Colaborador",
      "status": "concluido",
      "valor": 32.02,
      "descricao": "Registro sintético de colaborador #6 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-e7b041c442",
      "email": "fábio.colaborador6@exemplo.local",
      "papel": "gestor"
    },
    {
      "id": 7,
      "codigo": "COL-1731",
      "nome": "Gisele Colaborador",
      "status": "cancelado",
      "valor": 147.31,
      "descricao": "Registro sintético de colaborador #7 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-e7b041c442",
      "email": "gisele.colaborador7@exemplo.local",
      "papel": "usuario"
    },
    {
      "id": 8,
      "codigo": "COL-9439",
      "nome": "Hugo Colaborador",
      "status": "cancelado",
      "valor": 374.39,
      "descricao": "Registro sintético de colaborador #8 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-e7b041c442",
      "email": "hugo.colaborador8@exemplo.local",
      "papel": "usuario"
    }
  ],
  "solicitacao": [
    {
      "id": 1,
      "codigo": "SOL-3970",
      "nome": "Ana Solicitacao",
      "status": "concluido",
      "valor": 119.7,
      "descricao": "Registro sintético de solicitacao #1 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-e7b041c442",
      "referencia": "REF-60970",
      "prioridade": "baixa"
    },
    {
      "id": 2,
      "codigo": "SOL-4468",
      "nome": "Bruno Solicitacao",
      "status": "ativo",
      "valor": 384.68,
      "descricao": "Registro sintético de solicitacao #2 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-e7b041c442",
      "referencia": "REF-37468",
      "prioridade": "baixa"
    },
    {
      "id": 3,
      "codigo": "SOL-7996",
      "nome": "Carla Solicitacao",
      "status": "ativo",
      "valor": 509.96,
      "descricao": "Registro sintético de solicitacao #3 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-e7b041c442",
      "referencia": "REF-49996",
      "prioridade": "baixa"
    },
    {
      "id": 4,
      "codigo": "SOL-7754",
      "nome": "Diego Solicitacao",
      "status": "concluido",
      "valor": 237.54,
      "descricao": "Registro sintético de solicitacao #4 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-e7b041c442",
      "referencia": "REF-22754",
      "prioridade": "media"
    },
    {
      "id": 5,
      "codigo": "SOL-5205",
      "nome": "Elena Solicitacao",
      "status": "pendente",
      "valor": 392.05,
      "descricao": "Registro sintético de solicitacao #5 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-e7b041c442",
      "referencia": "REF-88205",
      "prioridade": "alta"
    },
    {
      "id": 6,
      "codigo": "SOL-4253",
      "nome": "Fábio Solicitacao",
      "status": "pendente",
      "valor": 432.53,
      "descricao": "Registro sintético de solicitacao #6 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-e7b041c442",
      "referencia": "REF-42253",
      "prioridade": "media"
    },
    {
      "id": 7,
      "codigo": "SOL-4467",
      "nome": "Gisele Solicitacao",
      "status": "cancelado",
      "valor": 384.67,
      "descricao": "Registro sintético de solicitacao #7 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-e7b041c442",
      "referencia": "REF-37467",
      "prioridade": "alta"
    },
    {
      "id": 8,
      "codigo": "SOL-9823",
      "nome": "Hugo Solicitacao",
      "status": "cancelado",
      "valor": 68.23,
      "descricao": "Registro sintético de solicitacao #8 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-e7b041c442",
      "referencia": "REF-05823",
      "prioridade": "baixa"
    }
  ],
  "aprovacao": [
    {
      "id": 1,
      "codigo": "APR-1344",
      "nome": "Ana Aprovacao",
      "status": "ativo",
      "valor": 153.44,
      "descricao": "Registro sintético de aprovacao #1 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-e7b041c442"
    },
    {
      "id": 2,
      "codigo": "APR-9223",
      "nome": "Bruno Aprovacao",
      "status": "cancelado",
      "valor": 462.23,
      "descricao": "Registro sintético de aprovacao #2 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-e7b041c442"
    },
    {
      "id": 3,
      "codigo": "APR-9084",
      "nome": "Carla Aprovacao",
      "status": "ativo",
      "valor": 80.84,
      "descricao": "Registro sintético de aprovacao #3 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-e7b041c442"
    },
    {
      "id": 4,
      "codigo": "APR-8984",
      "nome": "Diego Aprovacao",
      "status": "ativo",
      "valor": 399.84,
      "descricao": "Registro sintético de aprovacao #4 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-e7b041c442"
    },
    {
      "id": 5,
      "codigo": "APR-3338",
      "nome": "Elena Aprovacao",
      "status": "concluido",
      "valor": 153.38,
      "descricao": "Registro sintético de aprovacao #5 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-e7b041c442"
    },
    {
      "id": 6,
      "codigo": "APR-5721",
      "nome": "Fábio Aprovacao",
      "status": "pendente",
      "valor": 377.21,
      "descricao": "Registro sintético de aprovacao #6 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-e7b041c442"
    },
    {
      "id": 7,
      "codigo": "APR-9500",
      "nome": "Gisele Aprovacao",
      "status": "ativo",
      "valor": 485.0,
      "descricao": "Registro sintético de aprovacao #7 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-e7b041c442"
    },
    {
      "id": 8,
      "codigo": "APR-9954",
      "nome": "Hugo Aprovacao",
      "status": "concluido",
      "valor": 149.54,
      "descricao": "Registro sintético de aprovacao #8 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-e7b041c442"
    }
  ],
  "anexo": [
    {
      "id": 1,
      "codigo": "ANE-5697",
      "nome": "Ana Anexo",
      "status": "pendente",
      "valor": 26.97,
      "descricao": "Registro sintético de anexo #1 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-e7b041c442"
    },
    {
      "id": 2,
      "codigo": "ANE-2028",
      "nome": "Bruno Anexo",
      "status": "ativo",
      "valor": 300.28,
      "descricao": "Registro sintético de anexo #2 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-e7b041c442"
    },
    {
      "id": 3,
      "codigo": "ANE-2519",
      "nome": "Carla Anexo",
      "status": "cancelado",
      "valor": 145.19,
      "descricao": "Registro sintético de anexo #3 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-e7b041c442"
    },
    {
      "id": 4,
      "codigo": "ANE-7239",
      "nome": "Diego Anexo",
      "status": "cancelado",
      "valor": 462.39,
      "descricao": "Registro sintético de anexo #4 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-e7b041c442"
    },
    {
      "id": 5,
      "codigo": "ANE-5919",
      "nome": "Elena Anexo",
      "status": "cancelado",
      "valor": 179.19,
      "descricao": "Registro sintético de anexo #5 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-e7b041c442"
    },
    {
      "id": 6,
      "codigo": "ANE-7770",
      "nome": "Fábio Anexo",
      "status": "concluido",
      "valor": 127.7,
      "descricao": "Registro sintético de anexo #6 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-e7b041c442"
    },
    {
      "id": 7,
      "codigo": "ANE-2138",
      "nome": "Gisele Anexo",
      "status": "concluido",
      "valor": 271.38,
      "descricao": "Registro sintético de anexo #7 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-e7b041c442"
    },
    {
      "id": 8,
      "codigo": "ANE-8050",
      "nome": "Hugo Anexo",
      "status": "concluido",
      "valor": 450.5,
      "descricao": "Registro sintético de anexo #8 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-e7b041c442"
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

