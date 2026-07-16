#!/usr/bin/env bash
# Sobe o ambiente local (redesign §22 `make run`): infra + migration + API.
set -euo pipefail
cd "$(dirname "$0")/.."
PY="${PY:-.venv/bin/python}"
FACTORY_PORT="${FACTORY_PORT:-8000}"
echo "[run-local] subindo infra (postgres/redis/chroma)…"
make up-infra
echo "[run-local] aguardando Postgres e aplicando migration…"
for i in $(seq 1 20); do "$PY" scripts/migrate.py && break || sleep 2; done
echo "[run-local] API em http://localhost:${FACTORY_PORT} (Ctrl+C encerra)"
exec "$PY" -m uvicorn factory.api.main:app --app-dir src --host 0.0.0.0 --port "${FACTORY_PORT}"
