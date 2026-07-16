#!/usr/bin/env bash
# Smoke test da jornada principal (redesign §24). Offline, em processo, determinístico.
# Exit != 0 quando qualquer etapa obrigatória falha.
set -uo pipefail
cd "$(dirname "$0")/.."
PY="${PY:-.venv/bin/python}"
export FACTORY_OFFLINE="${FACTORY_OFFLINE:-true}"
mkdir -p artifacts/redesign/evidence
echo "== smoke: jornada principal (tests/smoke/test_primary_journey.py) =="
"$PY" -m pytest tests/smoke/test_primary_journey.py -p no:cacheprovider -q \
  2>&1 | tee artifacts/redesign/evidence/smoke-test.txt
rc="${PIPESTATUS[0]}"
echo "smoke exit=$rc (evidência: artifacts/redesign/evidence/smoke-test.txt)"
exit "$rc"
