#!/bin/sh
# Entrypoint do backend: sobe a API já e popula o RAG (bases de conhecimento) em segundo plano.
set -e

# Seed idempotente das bases de conhecimento (RAG): só semeia coleções vazias, então apenas o
# 1º boot paga o custo (online: baixa o corpus real). Roda em BACKGROUND para o portal
# (frontend + backend) ficar disponível imediatamente enquanto o RAG converge atrás. Falha
# aqui nunca derruba a API. Controle por FACTORY_SEED_ON_START / FACTORY_SEED_OFFLINE.
echo "[entrypoint] seed das bases de conhecimento (RAG) em segundo plano..."
( python scripts/bootstrap_knowledge.py \
    && echo "[entrypoint] seed do RAG concluído" \
    || echo "[entrypoint] seed do RAG terminou com avisos — API segue no ar" ) &

echo "[entrypoint] iniciando API (uvicorn) em 0.0.0.0:8000..."
exec uvicorn factory.api.main:app --app-dir src --host 0.0.0.0 --port 8000
