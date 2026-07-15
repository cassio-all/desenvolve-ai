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
      "codigo": "COL-6812",
      "nome": "Ana Colaborador",
      "status": "ativo",
      "valor": 488.12,
      "descricao": "Registro sintético de colaborador #1 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-ca221cd7b8",
      "email": "ana.colaborador1@exemplo.local",
      "papel": "admin"
    },
    {
      "id": 2,
      "codigo": "COL-8782",
      "nome": "Bruno Colaborador",
      "status": "concluido",
      "valor": 177.82,
      "descricao": "Registro sintético de colaborador #2 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-ca221cd7b8",
      "email": "bruno.colaborador2@exemplo.local",
      "papel": "gestor"
    },
    {
      "id": 3,
      "codigo": "COL-7724",
      "nome": "Carla Colaborador",
      "status": "ativo",
      "valor": 257.24,
      "descricao": "Registro sintético de colaborador #3 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-ca221cd7b8",
      "email": "carla.colaborador3@exemplo.local",
      "papel": "admin"
    },
    {
      "id": 4,
      "codigo": "COL-3407",
      "nome": "Diego Colaborador",
      "status": "cancelado",
      "valor": 444.07,
      "descricao": "Registro sintético de colaborador #4 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-ca221cd7b8",
      "email": "diego.colaborador4@exemplo.local",
      "papel": "usuario"
    },
    {
      "id": 5,
      "codigo": "COL-2170",
      "nome": "Elena Colaborador",
      "status": "concluido",
      "valor": 171.7,
      "descricao": "Registro sintético de colaborador #5 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-ca221cd7b8",
      "email": "elena.colaborador5@exemplo.local",
      "papel": "gestor"
    },
    {
      "id": 6,
      "codigo": "COL-1857",
      "nome": "Fábio Colaborador",
      "status": "pendente",
      "valor": 498.57,
      "descricao": "Registro sintético de colaborador #6 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-ca221cd7b8",
      "email": "fábio.colaborador6@exemplo.local",
      "papel": "operador"
    },
    {
      "id": 7,
      "codigo": "COL-7250",
      "nome": "Gisele Colaborador",
      "status": "concluido",
      "valor": 272.5,
      "descricao": "Registro sintético de colaborador #7 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-ca221cd7b8",
      "email": "gisele.colaborador7@exemplo.local",
      "papel": "gestor"
    },
    {
      "id": 8,
      "codigo": "COL-1679",
      "nome": "Hugo Colaborador",
      "status": "cancelado",
      "valor": 446.79,
      "descricao": "Registro sintético de colaborador #8 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-ca221cd7b8",
      "email": "hugo.colaborador8@exemplo.local",
      "papel": "usuario"
    }
  ],
  "solicitacao": [
    {
      "id": 1,
      "codigo": "SOL-7944",
      "nome": "Ana Solicitacao",
      "status": "ativo",
      "valor": 259.44,
      "descricao": "Registro sintético de solicitacao #1 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-ca221cd7b8",
      "referencia": "REF-24944",
      "prioridade": "alta"
    },
    {
      "id": 2,
      "codigo": "SOL-1100",
      "nome": "Bruno Solicitacao",
      "status": "ativo",
      "valor": 481.0,
      "descricao": "Registro sintético de solicitacao #2 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-ca221cd7b8",
      "referencia": "REF-97100",
      "prioridade": "media"
    },
    {
      "id": 3,
      "codigo": "SOL-3815",
      "nome": "Carla Solicitacao",
      "status": "cancelado",
      "valor": 418.15,
      "descricao": "Registro sintético de solicitacao #3 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-ca221cd7b8",
      "referencia": "REF-40815",
      "prioridade": "media"
    },
    {
      "id": 4,
      "codigo": "SOL-1628",
      "nome": "Diego Solicitacao",
      "status": "ativo",
      "valor": 186.28,
      "descricao": "Registro sintético de solicitacao #4 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-ca221cd7b8",
      "referencia": "REF-67628",
      "prioridade": "media"
    },
    {
      "id": 5,
      "codigo": "SOL-8439",
      "nome": "Elena Solicitacao",
      "status": "cancelado",
      "valor": 164.39,
      "descricao": "Registro sintético de solicitacao #5 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-ca221cd7b8",
      "referencia": "REF-65439",
      "prioridade": "alta"
    },
    {
      "id": 6,
      "codigo": "SOL-2653",
      "nome": "Fábio Solicitacao",
      "status": "pendente",
      "valor": 486.53,
      "descricao": "Registro sintético de solicitacao #6 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-ca221cd7b8",
      "referencia": "REF-47653",
      "prioridade": "baixa"
    },
    {
      "id": 7,
      "codigo": "SOL-6193",
      "nome": "Gisele Solicitacao",
      "status": "pendente",
      "valor": 301.93,
      "descricao": "Registro sintético de solicitacao #7 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-ca221cd7b8",
      "referencia": "REF-29193",
      "prioridade": "baixa"
    },
    {
      "id": 8,
      "codigo": "SOL-3008",
      "nome": "Hugo Solicitacao",
      "status": "ativo",
      "valor": 500.08,
      "descricao": "Registro sintético de solicitacao #8 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-ca221cd7b8",
      "referencia": "REF-99008",
      "prioridade": "media"
    }
  ],
  "aprovacao": [
    {
      "id": 1,
      "codigo": "APR-8718",
      "nome": "Ana Aprovacao",
      "status": "concluido",
      "valor": 177.18,
      "descricao": "Registro sintético de aprovacao #1 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-ca221cd7b8"
    },
    {
      "id": 2,
      "codigo": "APR-7311",
      "nome": "Bruno Aprovacao",
      "status": "cancelado",
      "valor": 453.11,
      "descricao": "Registro sintético de aprovacao #2 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-ca221cd7b8"
    },
    {
      "id": 3,
      "codigo": "APR-7117",
      "nome": "Carla Aprovacao",
      "status": "pendente",
      "valor": 471.17,
      "descricao": "Registro sintético de aprovacao #3 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-ca221cd7b8"
    },
    {
      "id": 4,
      "codigo": "APR-7656",
      "nome": "Diego Aprovacao",
      "status": "ativo",
      "valor": 136.56,
      "descricao": "Registro sintético de aprovacao #4 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-ca221cd7b8"
    },
    {
      "id": 5,
      "codigo": "APR-8499",
      "nome": "Elena Aprovacao",
      "status": "cancelado",
      "valor": 424.99,
      "descricao": "Registro sintético de aprovacao #5 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-ca221cd7b8"
    },
    {
      "id": 6,
      "codigo": "APR-5240",
      "nome": "Fábio Aprovacao",
      "status": "ativo",
      "valor": 42.4,
      "descricao": "Registro sintético de aprovacao #6 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-ca221cd7b8"
    },
    {
      "id": 7,
      "codigo": "APR-7669",
      "nome": "Gisele Aprovacao",
      "status": "pendente",
      "valor": 466.69,
      "descricao": "Registro sintético de aprovacao #7 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-ca221cd7b8"
    },
    {
      "id": 8,
      "codigo": "APR-7464",
      "nome": "Hugo Aprovacao",
      "status": "ativo",
      "valor": 244.64,
      "descricao": "Registro sintético de aprovacao #8 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-ca221cd7b8"
    }
  ],
  "anexo": [
    {
      "id": 1,
      "codigo": "ANE-1536",
      "nome": "Ana Anexo",
      "status": "ativo",
      "valor": 425.36,
      "descricao": "Registro sintético de anexo #1 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-ca221cd7b8"
    },
    {
      "id": 2,
      "codigo": "ANE-6453",
      "nome": "Bruno Anexo",
      "status": "pendente",
      "valor": 434.53,
      "descricao": "Registro sintético de anexo #2 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-ca221cd7b8"
    },
    {
      "id": 3,
      "codigo": "ANE-8946",
      "nome": "Carla Anexo",
      "status": "concluido",
      "valor": 449.46,
      "descricao": "Registro sintético de anexo #3 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-ca221cd7b8"
    },
    {
      "id": 4,
      "codigo": "ANE-9175",
      "nome": "Diego Anexo",
      "status": "cancelado",
      "valor": 431.75,
      "descricao": "Registro sintético de anexo #4 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-ca221cd7b8"
    },
    {
      "id": 5,
      "codigo": "ANE-6832",
      "nome": "Elena Anexo",
      "status": "ativo",
      "valor": 478.32,
      "descricao": "Registro sintético de anexo #5 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-ca221cd7b8"
    },
    {
      "id": 6,
      "codigo": "ANE-2069",
      "nome": "Fábio Anexo",
      "status": "pendente",
      "valor": 260.69,
      "descricao": "Registro sintético de anexo #6 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-ca221cd7b8"
    },
    {
      "id": 7,
      "codigo": "ANE-7971",
      "nome": "Gisele Anexo",
      "status": "cancelado",
      "valor": 449.71,
      "descricao": "Registro sintético de anexo #7 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-ca221cd7b8"
    },
    {
      "id": 8,
      "codigo": "ANE-3664",
      "nome": "Hugo Anexo",
      "status": "ativo",
      "valor": 196.64,
      "descricao": "Registro sintético de anexo #8 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-ca221cd7b8"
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

