"""Sobe a aplicação inteira (backend + frontend) em uma única porta.

    cd app
    pip install -r backend/requirements.txt
    uvicorn serve:app --host 127.0.0.1 --port 8000
    # abra http://127.0.0.1:8000

Monta o backend em /api e serve o frontend estático em / (o front consome
`location.pathname + '/api'`, então tudo funciona sob a mesma origem).
"""
from __future__ import annotations

from pathlib import Path

from fastapi import FastAPI
from fastapi.staticfiles import StaticFiles

from backend.main import app as backend_app

app = FastAPI(title="Aplicação (backend + frontend)")
app.mount("/api", backend_app)
app.mount("/", StaticFiles(directory=str(Path(__file__).parent / "frontend"), html=True))
