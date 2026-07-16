#!/usr/bin/env bash
# Validação estática (redesign §22 `make validate`): templates + lint.
# Exit != 0 se houver erro bloqueante de template ou lint.
set -uo pipefail
cd "$(dirname "$0")/.."
PY="${PY:-.venv/bin/python}"
RUFF="${RUFF:-.venv/bin/ruff}"
rc=0

echo "== [1/3] validando templates (scripts/validate_templates.py) =="
"$PY" scripts/validate_templates.py || rc=$?

echo "== [2/3] lint (ruff) =="
"$RUFF" check src tests scripts || rc=$?

echo "== [3/3] segurança: segredos (§28) + placeholders (§30) =="
"$PY" scripts/security_scan.py --evidence artifacts/redesign/evidence/security-scan.txt || rc=$?

if [ "$rc" -ne 0 ]; then
  echo "validate: FALHOU (rc=$rc)"; exit "$rc"
fi
echo "validate: OK"
