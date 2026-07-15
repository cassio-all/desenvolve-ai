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
      "codigo": "COL-7533",
      "nome": "Ana Colaborador",
      "status": "pendente",
      "valor": 465.33,
      "descricao": "Registro sintético de colaborador #1 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-956f271726",
      "email": "ana.colaborador1@exemplo.local",
      "papel": "operador"
    },
    {
      "id": 2,
      "codigo": "COL-9056",
      "nome": "Bruno Colaborador",
      "status": "ativo",
      "valor": 410.56,
      "descricao": "Registro sintético de colaborador #2 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-956f271726",
      "email": "bruno.colaborador2@exemplo.local",
      "papel": "admin"
    },
    {
      "id": 3,
      "codigo": "COL-1688",
      "nome": "Carla Colaborador",
      "status": "ativo",
      "valor": 126.88,
      "descricao": "Registro sintético de colaborador #3 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-956f271726",
      "email": "carla.colaborador3@exemplo.local",
      "papel": "admin"
    },
    {
      "id": 4,
      "codigo": "COL-6932",
      "nome": "Diego Colaborador",
      "status": "ativo",
      "valor": 199.32,
      "descricao": "Registro sintético de colaborador #4 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-956f271726",
      "email": "diego.colaborador4@exemplo.local",
      "papel": "admin"
    },
    {
      "id": 5,
      "codigo": "COL-6248",
      "nome": "Elena Colaborador",
      "status": "ativo",
      "valor": 412.48,
      "descricao": "Registro sintético de colaborador #5 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-956f271726",
      "email": "elena.colaborador5@exemplo.local",
      "papel": "admin"
    },
    {
      "id": 6,
      "codigo": "COL-3007",
      "nome": "Fábio Colaborador",
      "status": "cancelado",
      "valor": 210.07,
      "descricao": "Registro sintético de colaborador #6 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-956f271726",
      "email": "fábio.colaborador6@exemplo.local",
      "papel": "usuario"
    },
    {
      "id": 7,
      "codigo": "COL-1697",
      "nome": "Gisele Colaborador",
      "status": "pendente",
      "valor": 336.97,
      "descricao": "Registro sintético de colaborador #7 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-956f271726",
      "email": "gisele.colaborador7@exemplo.local",
      "papel": "operador"
    },
    {
      "id": 8,
      "codigo": "COL-4714",
      "nome": "Hugo Colaborador",
      "status": "concluido",
      "valor": 127.14,
      "descricao": "Registro sintético de colaborador #8 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-956f271726",
      "email": "hugo.colaborador8@exemplo.local",
      "papel": "gestor"
    }
  ],
  "solicitacao": [
    {
      "id": 1,
      "codigo": "SOL-8158",
      "nome": "Ana Solicitacao",
      "status": "concluido",
      "valor": 101.58,
      "descricao": "Registro sintético de solicitacao #1 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-956f271726",
      "referencia": "REF-59158",
      "prioridade": "baixa"
    },
    {
      "id": 2,
      "codigo": "SOL-6057",
      "nome": "Bruno Solicitacao",
      "status": "pendente",
      "valor": 170.57,
      "descricao": "Registro sintético de solicitacao #2 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-956f271726",
      "referencia": "REF-16057",
      "prioridade": "alta"
    },
    {
      "id": 3,
      "codigo": "SOL-6678",
      "nome": "Carla Solicitacao",
      "status": "concluido",
      "valor": 356.78,
      "descricao": "Registro sintético de solicitacao #3 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-956f271726",
      "referencia": "REF-34678",
      "prioridade": "alta"
    },
    {
      "id": 4,
      "codigo": "SOL-9105",
      "nome": "Diego Solicitacao",
      "status": "pendente",
      "valor": 311.05,
      "descricao": "Registro sintético de solicitacao #4 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-956f271726",
      "referencia": "REF-30105",
      "prioridade": "alta"
    },
    {
      "id": 5,
      "codigo": "SOL-4545",
      "nome": "Elena Solicitacao",
      "status": "pendente",
      "valor": 75.45,
      "descricao": "Registro sintético de solicitacao #5 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-956f271726",
      "referencia": "REF-06545",
      "prioridade": "alta"
    },
    {
      "id": 6,
      "codigo": "SOL-2800",
      "nome": "Fábio Solicitacao",
      "status": "ativo",
      "valor": 368.0,
      "descricao": "Registro sintético de solicitacao #6 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-956f271726",
      "referencia": "REF-35800",
      "prioridade": "baixa"
    },
    {
      "id": 7,
      "codigo": "SOL-1095",
      "nome": "Gisele Solicitacao",
      "status": "cancelado",
      "valor": 440.95,
      "descricao": "Registro sintético de solicitacao #7 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-956f271726",
      "referencia": "REF-93095",
      "prioridade": "alta"
    },
    {
      "id": 8,
      "codigo": "SOL-2780",
      "nome": "Hugo Solicitacao",
      "status": "ativo",
      "valor": 497.8,
      "descricao": "Registro sintético de solicitacao #8 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-956f271726",
      "referencia": "REF-48780",
      "prioridade": "media"
    }
  ],
  "aprovacao": [
    {
      "id": 1,
      "codigo": "APR-5253",
      "nome": "Ana Aprovacao",
      "status": "pendente",
      "valor": 292.53,
      "descricao": "Registro sintético de aprovacao #1 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-956f271726"
    },
    {
      "id": 2,
      "codigo": "APR-2556",
      "nome": "Bruno Aprovacao",
      "status": "ativo",
      "valor": 455.56,
      "descricao": "Registro sintético de aprovacao #2 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-956f271726"
    },
    {
      "id": 3,
      "codigo": "APR-2475",
      "nome": "Carla Aprovacao",
      "status": "cancelado",
      "valor": 364.75,
      "descricao": "Registro sintético de aprovacao #3 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-956f271726"
    },
    {
      "id": 4,
      "codigo": "APR-5046",
      "nome": "Diego Aprovacao",
      "status": "concluido",
      "valor": 200.46,
      "descricao": "Registro sintético de aprovacao #4 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-956f271726"
    },
    {
      "id": 5,
      "codigo": "APR-7184",
      "nome": "Elena Aprovacao",
      "status": "ativo",
      "valor": 411.84,
      "descricao": "Registro sintético de aprovacao #5 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-956f271726"
    },
    {
      "id": 6,
      "codigo": "APR-5400",
      "nome": "Fábio Aprovacao",
      "status": "ativo",
      "valor": 314.0,
      "descricao": "Registro sintético de aprovacao #6 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-956f271726"
    },
    {
      "id": 7,
      "codigo": "APR-8831",
      "nome": "Gisele Aprovacao",
      "status": "cancelado",
      "valor": 358.31,
      "descricao": "Registro sintético de aprovacao #7 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-956f271726"
    },
    {
      "id": 8,
      "codigo": "APR-5651",
      "nome": "Hugo Aprovacao",
      "status": "cancelado",
      "valor": 116.51,
      "descricao": "Registro sintético de aprovacao #8 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-956f271726"
    }
  ],
  "anexo": [
    {
      "id": 1,
      "codigo": "ANE-9009",
      "nome": "Ana Anexo",
      "status": "pendente",
      "valor": 280.09,
      "descricao": "Registro sintético de anexo #1 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-956f271726"
    },
    {
      "id": 2,
      "codigo": "ANE-1090",
      "nome": "Bruno Anexo",
      "status": "concluido",
      "valor": 430.9,
      "descricao": "Registro sintético de anexo #2 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-956f271726"
    },
    {
      "id": 3,
      "codigo": "ANE-4497",
      "nome": "Carla Anexo",
      "status": "pendente",
      "valor": 324.97,
      "descricao": "Registro sintético de anexo #3 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-956f271726"
    },
    {
      "id": 4,
      "codigo": "ANE-3395",
      "nome": "Diego Anexo",
      "status": "cancelado",
      "valor": 333.95,
      "descricao": "Registro sintético de anexo #4 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-956f271726"
    },
    {
      "id": 5,
      "codigo": "ANE-7008",
      "nome": "Elena Anexo",
      "status": "ativo",
      "valor": 270.08,
      "descricao": "Registro sintético de anexo #5 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-956f271726"
    },
    {
      "id": 6,
      "codigo": "ANE-4124",
      "nome": "Fábio Anexo",
      "status": "ativo",
      "valor": 271.24,
      "descricao": "Registro sintético de anexo #6 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-956f271726"
    },
    {
      "id": 7,
      "codigo": "ANE-1031",
      "nome": "Gisele Anexo",
      "status": "cancelado",
      "valor": 20.31,
      "descricao": "Registro sintético de anexo #7 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-956f271726"
    },
    {
      "id": 8,
      "codigo": "ANE-7184",
      "nome": "Hugo Anexo",
      "status": "ativo",
      "valor": 341.84,
      "descricao": "Registro sintético de anexo #8 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-956f271726"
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

