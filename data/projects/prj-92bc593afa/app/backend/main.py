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
      "codigo": "COL-2232",
      "nome": "Ana Colaborador",
      "status": "ativo",
      "valor": 262.32,
      "descricao": "Registro sintético de colaborador #1 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-92bc593afa",
      "email": "ana.colaborador1@exemplo.local",
      "papel": "admin"
    },
    {
      "id": 2,
      "codigo": "COL-3627",
      "nome": "Bruno Colaborador",
      "status": "cancelado",
      "valor": 26.27,
      "descricao": "Registro sintético de colaborador #2 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-92bc593afa",
      "email": "bruno.colaborador2@exemplo.local",
      "papel": "usuario"
    },
    {
      "id": 3,
      "codigo": "COL-8801",
      "nome": "Carla Colaborador",
      "status": "pendente",
      "valor": 218.01,
      "descricao": "Registro sintético de colaborador #3 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-92bc593afa",
      "email": "carla.colaborador3@exemplo.local",
      "papel": "operador"
    },
    {
      "id": 4,
      "codigo": "COL-4547",
      "nome": "Diego Colaborador",
      "status": "cancelado",
      "valor": 105.47,
      "descricao": "Registro sintético de colaborador #4 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-92bc593afa",
      "email": "diego.colaborador4@exemplo.local",
      "papel": "usuario"
    },
    {
      "id": 5,
      "codigo": "COL-7632",
      "nome": "Elena Colaborador",
      "status": "ativo",
      "valor": 486.32,
      "descricao": "Registro sintético de colaborador #5 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-92bc593afa",
      "email": "elena.colaborador5@exemplo.local",
      "papel": "admin"
    },
    {
      "id": 6,
      "codigo": "COL-8684",
      "nome": "Fábio Colaborador",
      "status": "ativo",
      "valor": 56.84,
      "descricao": "Registro sintético de colaborador #6 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-92bc593afa",
      "email": "fábio.colaborador6@exemplo.local",
      "papel": "admin"
    },
    {
      "id": 7,
      "codigo": "COL-7211",
      "nome": "Gisele Colaborador",
      "status": "cancelado",
      "valor": 382.11,
      "descricao": "Registro sintético de colaborador #7 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-92bc593afa",
      "email": "gisele.colaborador7@exemplo.local",
      "papel": "usuario"
    },
    {
      "id": 8,
      "codigo": "COL-5326",
      "nome": "Hugo Colaborador",
      "status": "concluido",
      "valor": 353.26,
      "descricao": "Registro sintético de colaborador #8 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-92bc593afa",
      "email": "hugo.colaborador8@exemplo.local",
      "papel": "gestor"
    }
  ],
  "solicitacao": [
    {
      "id": 1,
      "codigo": "SOL-3545",
      "nome": "Ana Solicitacao",
      "status": "pendente",
      "valor": 345.45,
      "descricao": "Registro sintético de solicitacao #1 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-92bc593afa",
      "referencia": "REF-33545",
      "prioridade": "media"
    },
    {
      "id": 2,
      "codigo": "SOL-1899",
      "nome": "Bruno Solicitacao",
      "status": "cancelado",
      "valor": 118.99,
      "descricao": "Registro sintético de solicitacao #2 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-92bc593afa",
      "referencia": "REF-10899",
      "prioridade": "alta"
    },
    {
      "id": 3,
      "codigo": "SOL-3594",
      "nome": "Carla Solicitacao",
      "status": "concluido",
      "valor": 485.94,
      "descricao": "Registro sintético de solicitacao #3 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-92bc593afa",
      "referencia": "REF-47594",
      "prioridade": "alta"
    },
    {
      "id": 4,
      "codigo": "SOL-9975",
      "nome": "Diego Solicitacao",
      "status": "cancelado",
      "valor": 309.75,
      "descricao": "Registro sintético de solicitacao #4 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-92bc593afa",
      "referencia": "REF-79975",
      "prioridade": "alta"
    },
    {
      "id": 5,
      "codigo": "SOL-2811",
      "nome": "Elena Solicitacao",
      "status": "cancelado",
      "valor": 418.11,
      "descricao": "Registro sintético de solicitacao #5 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-92bc593afa",
      "referencia": "REF-90811",
      "prioridade": "alta"
    },
    {
      "id": 6,
      "codigo": "SOL-9348",
      "nome": "Fábio Solicitacao",
      "status": "ativo",
      "valor": 393.48,
      "descricao": "Registro sintético de solicitacao #6 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-92bc593afa",
      "referencia": "REF-88348",
      "prioridade": "alta"
    },
    {
      "id": 7,
      "codigo": "SOL-6529",
      "nome": "Gisele Solicitacao",
      "status": "pendente",
      "valor": 225.29,
      "descricao": "Registro sintético de solicitacao #7 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-92bc593afa",
      "referencia": "REF-71529",
      "prioridade": "baixa"
    },
    {
      "id": 8,
      "codigo": "SOL-7808",
      "nome": "Hugo Solicitacao",
      "status": "ativo",
      "valor": 258.08,
      "descricao": "Registro sintético de solicitacao #8 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-92bc593afa",
      "referencia": "REF-24808",
      "prioridade": "media"
    }
  ],
  "aprovacao": [
    {
      "id": 1,
      "codigo": "APR-1759",
      "nome": "Ana Aprovacao",
      "status": "cancelado",
      "valor": 177.59,
      "descricao": "Registro sintético de aprovacao #1 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-92bc593afa"
    },
    {
      "id": 2,
      "codigo": "APR-8697",
      "nome": "Bruno Aprovacao",
      "status": "pendente",
      "valor": 366.97,
      "descricao": "Registro sintético de aprovacao #2 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-92bc593afa"
    },
    {
      "id": 3,
      "codigo": "APR-2491",
      "nome": "Carla Aprovacao",
      "status": "cancelado",
      "valor": 194.91,
      "descricao": "Registro sintético de aprovacao #3 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-92bc593afa"
    },
    {
      "id": 4,
      "codigo": "APR-7028",
      "nome": "Diego Aprovacao",
      "status": "ativo",
      "valor": 210.28,
      "descricao": "Registro sintético de aprovacao #4 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-92bc593afa"
    },
    {
      "id": 5,
      "codigo": "APR-6277",
      "nome": "Elena Aprovacao",
      "status": "pendente",
      "valor": 272.77,
      "descricao": "Registro sintético de aprovacao #5 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-92bc593afa"
    },
    {
      "id": 6,
      "codigo": "APR-7060",
      "nome": "Fábio Aprovacao",
      "status": "ativo",
      "valor": 180.6,
      "descricao": "Registro sintético de aprovacao #6 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-92bc593afa"
    },
    {
      "id": 7,
      "codigo": "APR-7363",
      "nome": "Gisele Aprovacao",
      "status": "cancelado",
      "valor": 73.63,
      "descricao": "Registro sintético de aprovacao #7 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-92bc593afa"
    },
    {
      "id": 8,
      "codigo": "APR-4136",
      "nome": "Hugo Aprovacao",
      "status": "ativo",
      "valor": 31.36,
      "descricao": "Registro sintético de aprovacao #8 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-92bc593afa"
    }
  ],
  "anexo": [
    {
      "id": 1,
      "codigo": "ANE-6065",
      "nome": "Ana Anexo",
      "status": "pendente",
      "valor": 230.65,
      "descricao": "Registro sintético de anexo #1 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-92bc593afa"
    },
    {
      "id": 2,
      "codigo": "ANE-2841",
      "nome": "Bruno Anexo",
      "status": "pendente",
      "valor": 258.41,
      "descricao": "Registro sintético de anexo #2 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-92bc593afa"
    },
    {
      "id": 3,
      "codigo": "ANE-3776",
      "nome": "Carla Anexo",
      "status": "ativo",
      "valor": 277.76,
      "descricao": "Registro sintético de anexo #3 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-92bc593afa"
    },
    {
      "id": 4,
      "codigo": "ANE-2892",
      "nome": "Diego Anexo",
      "status": "ativo",
      "valor": 448.92,
      "descricao": "Registro sintético de anexo #4 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-92bc593afa"
    },
    {
      "id": 5,
      "codigo": "ANE-2481",
      "nome": "Elena Anexo",
      "status": "pendente",
      "valor": 354.81,
      "descricao": "Registro sintético de anexo #5 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-92bc593afa"
    },
    {
      "id": 6,
      "codigo": "ANE-2471",
      "nome": "Fábio Anexo",
      "status": "cancelado",
      "valor": 144.71,
      "descricao": "Registro sintético de anexo #6 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-92bc593afa"
    },
    {
      "id": 7,
      "codigo": "ANE-6916",
      "nome": "Gisele Anexo",
      "status": "ativo",
      "valor": 89.16,
      "descricao": "Registro sintético de anexo #7 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-92bc593afa"
    },
    {
      "id": 8,
      "codigo": "ANE-8742",
      "nome": "Hugo Anexo",
      "status": "concluido",
      "valor": 317.42,
      "descricao": "Registro sintético de anexo #8 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-92bc593afa"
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

