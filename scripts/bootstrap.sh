#!/usr/bin/env bash
# Bootstrap do ambiente local (redesign §22). Cria o venv e instala as dependências.
set -euo pipefail
cd "$(dirname "$0")/.."
echo "[bootstrap] instalando dependências (make install)…"
make install
if [ ! -f .env ]; then
  cp .env.example .env
  echo "[bootstrap] .env criado a partir de .env.example (ajuste se necessário)."
fi
echo "[bootstrap] OK."
