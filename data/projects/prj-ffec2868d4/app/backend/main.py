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
      "codigo": "COL-4412",
      "nome": "Ana Colaborador",
      "status": "ativo",
      "valor": 394.12,
      "descricao": "Registro sintético de colaborador #1 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-ffec2868d4",
      "email": "ana.colaborador1@exemplo.local",
      "papel": "admin"
    },
    {
      "id": 2,
      "codigo": "COL-5647",
      "nome": "Bruno Colaborador",
      "status": "cancelado",
      "valor": 36.47,
      "descricao": "Registro sintético de colaborador #2 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-ffec2868d4",
      "email": "bruno.colaborador2@exemplo.local",
      "papel": "usuario"
    },
    {
      "id": 3,
      "codigo": "COL-9497",
      "nome": "Carla Colaborador",
      "status": "pendente",
      "valor": 474.97,
      "descricao": "Registro sintético de colaborador #3 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-ffec2868d4",
      "email": "carla.colaborador3@exemplo.local",
      "papel": "operador"
    },
    {
      "id": 4,
      "codigo": "COL-5044",
      "nome": "Diego Colaborador",
      "status": "ativo",
      "valor": 310.44,
      "descricao": "Registro sintético de colaborador #4 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-ffec2868d4",
      "email": "diego.colaborador4@exemplo.local",
      "papel": "admin"
    },
    {
      "id": 5,
      "codigo": "COL-5092",
      "nome": "Elena Colaborador",
      "status": "ativo",
      "valor": 250.92,
      "descricao": "Registro sintético de colaborador #5 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-ffec2868d4",
      "email": "elena.colaborador5@exemplo.local",
      "papel": "admin"
    },
    {
      "id": 6,
      "codigo": "COL-8969",
      "nome": "Fábio Colaborador",
      "status": "pendente",
      "valor": 249.69,
      "descricao": "Registro sintético de colaborador #6 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-ffec2868d4",
      "email": "fábio.colaborador6@exemplo.local",
      "papel": "operador"
    },
    {
      "id": 7,
      "codigo": "COL-6157",
      "nome": "Gisele Colaborador",
      "status": "pendente",
      "valor": 321.57,
      "descricao": "Registro sintético de colaborador #7 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-ffec2868d4",
      "email": "gisele.colaborador7@exemplo.local",
      "papel": "operador"
    },
    {
      "id": 8,
      "codigo": "COL-4034",
      "nome": "Hugo Colaborador",
      "status": "concluido",
      "valor": 310.34,
      "descricao": "Registro sintético de colaborador #8 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-ffec2868d4",
      "email": "hugo.colaborador8@exemplo.local",
      "papel": "gestor"
    }
  ],
  "solicitacao": [
    {
      "id": 1,
      "codigo": "SOL-3247",
      "nome": "Ana Solicitacao",
      "status": "cancelado",
      "valor": 412.47,
      "descricao": "Registro sintético de solicitacao #1 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-ffec2868d4",
      "referencia": "REF-40247",
      "prioridade": "baixa"
    },
    {
      "id": 2,
      "codigo": "SOL-5747",
      "nome": "Bruno Solicitacao",
      "status": "cancelado",
      "valor": 417.47,
      "descricao": "Registro sintético de solicitacao #2 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-ffec2868d4",
      "referencia": "REF-90747",
      "prioridade": "media"
    },
    {
      "id": 3,
      "codigo": "SOL-1600",
      "nome": "Carla Solicitacao",
      "status": "ativo",
      "valor": 276.0,
      "descricao": "Registro sintético de solicitacao #3 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-ffec2868d4",
      "referencia": "REF-26600",
      "prioridade": "baixa"
    },
    {
      "id": 4,
      "codigo": "SOL-3778",
      "nome": "Diego Solicitacao",
      "status": "concluido",
      "valor": 257.78,
      "descricao": "Registro sintético de solicitacao #4 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-ffec2868d4",
      "referencia": "REF-24778",
      "prioridade": "baixa"
    },
    {
      "id": 5,
      "codigo": "SOL-3026",
      "nome": "Elena Solicitacao",
      "status": "concluido",
      "valor": 310.26,
      "descricao": "Registro sintético de solicitacao #5 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-ffec2868d4",
      "referencia": "REF-80026",
      "prioridade": "media"
    },
    {
      "id": 6,
      "codigo": "SOL-6050",
      "nome": "Fábio Solicitacao",
      "status": "concluido",
      "valor": 180.5,
      "descricao": "Registro sintético de solicitacao #6 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-ffec2868d4",
      "referencia": "REF-17050",
      "prioridade": "media"
    },
    {
      "id": 7,
      "codigo": "SOL-2555",
      "nome": "Gisele Solicitacao",
      "status": "cancelado",
      "valor": 275.55,
      "descricao": "Registro sintético de solicitacao #7 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-ffec2868d4",
      "referencia": "REF-76555",
      "prioridade": "media"
    },
    {
      "id": 8,
      "codigo": "SOL-2618",
      "nome": "Hugo Solicitacao",
      "status": "concluido",
      "valor": 506.18,
      "descricao": "Registro sintético de solicitacao #8 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-ffec2868d4",
      "referencia": "REF-99618",
      "prioridade": "media"
    }
  ],
  "aprovacao": [
    {
      "id": 1,
      "codigo": "APR-7043",
      "nome": "Ana Aprovacao",
      "status": "cancelado",
      "valor": 140.43,
      "descricao": "Registro sintético de aprovacao #1 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-ffec2868d4"
    },
    {
      "id": 2,
      "codigo": "APR-9095",
      "nome": "Bruno Aprovacao",
      "status": "cancelado",
      "valor": 470.95,
      "descricao": "Registro sintético de aprovacao #2 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-ffec2868d4"
    },
    {
      "id": 3,
      "codigo": "APR-2218",
      "nome": "Carla Aprovacao",
      "status": "concluido",
      "valor": 82.18,
      "descricao": "Registro sintético de aprovacao #3 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-ffec2868d4"
    },
    {
      "id": 4,
      "codigo": "APR-9048",
      "nome": "Diego Aprovacao",
      "status": "ativo",
      "valor": 240.48,
      "descricao": "Registro sintético de aprovacao #4 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-ffec2868d4"
    },
    {
      "id": 5,
      "codigo": "APR-8398",
      "nome": "Elena Aprovacao",
      "status": "concluido",
      "valor": 423.98,
      "descricao": "Registro sintético de aprovacao #5 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-ffec2868d4"
    },
    {
      "id": 6,
      "codigo": "APR-5285",
      "nome": "Fábio Aprovacao",
      "status": "pendente",
      "valor": 222.85,
      "descricao": "Registro sintético de aprovacao #6 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-ffec2868d4"
    },
    {
      "id": 7,
      "codigo": "APR-9729",
      "nome": "Gisele Aprovacao",
      "status": "pendente",
      "valor": 27.29,
      "descricao": "Registro sintético de aprovacao #7 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-ffec2868d4"
    },
    {
      "id": 8,
      "codigo": "APR-1693",
      "nome": "Hugo Aprovacao",
      "status": "pendente",
      "valor": 96.93,
      "descricao": "Registro sintético de aprovacao #8 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-ffec2868d4"
    }
  ],
  "anexo": [
    {
      "id": 1,
      "codigo": "ANE-5714",
      "nome": "Ana Anexo",
      "status": "concluido",
      "valor": 297.14,
      "descricao": "Registro sintético de anexo #1 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-ffec2868d4"
    },
    {
      "id": 2,
      "codigo": "ANE-6342",
      "nome": "Bruno Anexo",
      "status": "concluido",
      "valor": 263.42,
      "descricao": "Registro sintético de anexo #2 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-ffec2868d4"
    },
    {
      "id": 3,
      "codigo": "ANE-9438",
      "nome": "Carla Anexo",
      "status": "concluido",
      "valor": 404.38,
      "descricao": "Registro sintético de anexo #3 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-ffec2868d4"
    },
    {
      "id": 4,
      "codigo": "ANE-3189",
      "nome": "Diego Anexo",
      "status": "pendente",
      "valor": 461.89,
      "descricao": "Registro sintético de anexo #4 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-ffec2868d4"
    },
    {
      "id": 5,
      "codigo": "ANE-2140",
      "nome": "Elena Anexo",
      "status": "ativo",
      "valor": 141.4,
      "descricao": "Registro sintético de anexo #5 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-ffec2868d4"
    },
    {
      "id": 6,
      "codigo": "ANE-6761",
      "nome": "Fábio Anexo",
      "status": "pendente",
      "valor": 257.61,
      "descricao": "Registro sintético de anexo #6 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-ffec2868d4"
    },
    {
      "id": 7,
      "codigo": "ANE-6178",
      "nome": "Gisele Anexo",
      "status": "concluido",
      "valor": 241.78,
      "descricao": "Registro sintético de anexo #7 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-ffec2868d4"
    },
    {
      "id": 8,
      "codigo": "ANE-9588",
      "nome": "Hugo Anexo",
      "status": "ativo",
      "valor": 375.88,
      "descricao": "Registro sintético de anexo #8 (fábrica)",
      "origem": "synthetic",
      "projeto_id": "prj-ffec2868d4"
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

