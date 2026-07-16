#!/usr/bin/env bash
# Encerra o ambiente local (redesign §22 `make stop`): infra + API + porta.
set -uo pipefail
cd "$(dirname "$0")/.."
make down-all
