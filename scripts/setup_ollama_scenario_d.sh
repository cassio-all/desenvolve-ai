#!/usr/bin/env bash
# Cenário D — workstation 48–64 GB: viabiliza fallback OSS local para a fábrica.
#
# Puxa Qwen2.5-Coder-32B + Qwen2.5-7B no Ollama e cria aliases com os nomes que o
# catálogo atual espera (llama-3.1-70b-instruct, mistral-7b-instruct) — sem alterar
# policies.py, router.py nem .env.
#
# Uso:
#   scripts/setup_ollama_scenario_d.sh              # fluxo completo
#   scripts/setup_ollama_scenario_d.sh --dry-run    # só checagens, sem pull/create
#   scripts/setup_ollama_scenario_d.sh --skip-pull  # pula download (aliases só)
#   scripts/setup_ollama_scenario_d.sh --force       # recria aliases existentes
#
# Compatível com .env.example:
#   OSS_MODEL_BASE_URL=http://localhost:11434/v1
#   OSS_MODEL_API_KEY=ollama
#   FACTORY_OFFLINE=false
set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
REPO_ROOT="$(cd "$SCRIPT_DIR/.." && pwd)"
MODEL_DIR="$SCRIPT_DIR/ollama-scenario-d"

OLLAMA_BASE_URL="${OSS_MODEL_BASE_URL:-http://localhost:11434/v1}"
OLLAMA_HOST="${OLLAMA_BASE_URL%/v1}"

BASE_CODER="qwen2.5-coder:32b"
BASE_LIGHT="qwen2.5:7b-instruct"
ALIAS_LLAMA="llama-3.1-70b-instruct"
ALIAS_MISTRAL="mistral-7b-instruct"

DRY_RUN=0
SKIP_PULL=0
FORCE=0
SKIP_SMOKE=0

usage() {
  sed -n '2,14p' "$0" | sed 's/^# \{0,1\}//'
}

log() { printf '%s\n' "$*"; }
ok()  { printf '✔  %s\n' "$*"; }
warn(){ printf '⚠  %s\n' "$*"; }
err() { printf '✗  %s\n' "$*" >&2; }

while [ $# -gt 0 ]; do
  case "$1" in
    --dry-run)    DRY_RUN=1 ;;
    --skip-pull)  SKIP_PULL=1 ;;
    --force)      FORCE=1 ;;
    --skip-smoke) SKIP_SMOKE=1 ;;
    -h|--help)    usage; exit 0 ;;
    *) err "opção desconhecida: $1"; usage; exit 2 ;;
  esac
  shift
done

require_cmd() {
  if ! command -v "$1" >/dev/null 2>&1; then
    err "comando obrigatório ausente: $1"
    case "$1" in
      ollama)
        log "Instale Ollama: https://ollama.com  (macOS: brew install ollama)"
        ;;
      curl)
        log "curl é necessário para validar o endpoint OpenAI-compat do Ollama."
        ;;
    esac
    exit 1
  fi
}

ollama_has_model() {
  local name="$1"
  ollama list 2>/dev/null | awk 'NR>1 {print $1}' | grep -Fxq "$name"
}

ensure_ollama_running() {
  if curl -sf "${OLLAMA_HOST}/api/tags" >/dev/null 2>&1; then
    ok "Ollama respondendo em ${OLLAMA_HOST}"
    return 0
  fi

  warn "Ollama não responde em ${OLLAMA_HOST}"
  if [ "$DRY_RUN" -eq 1 ]; then
    warn "(dry-run) assumindo que o serviço estará disponível antes de rodar a fábrica"
    return 0
  fi

  if command -v ollama >/dev/null 2>&1; then
    log "Tentando iniciar: ollama serve (background)..."
    nohup ollama serve >"${TMPDIR:-/tmp}/ollama-serve.log" 2>&1 &
    local i
    for i in 1 2 3 4 5 6 7 8 9 10; do
      sleep 1
      if curl -sf "${OLLAMA_HOST}/api/tags" >/dev/null 2>&1; then
        ok "Ollama iniciado (${OLLAMA_HOST})"
        return 0
      fi
    done
  fi

  err "Não foi possível contactar o Ollama em ${OLLAMA_HOST}"
  log "Abra o app Ollama (macOS) ou rode: ollama serve"
  exit 1
}

pull_model() {
  local tag="$1"
  if [ "$SKIP_PULL" -eq 1 ]; then
    warn "pulando pull de ${tag} (--skip-pull)"
    return 0
  fi
  if [ "$DRY_RUN" -eq 1 ]; then
    log "[dry-run] ollama pull ${tag}"
    return 0
  fi
  if ollama_has_model "$tag"; then
    ok "já presente: ${tag}"
    return 0
  fi
  log "Baixando ${tag} (pode levar vários minutos; ~19 GB para o 32B)..."
  ollama pull "$tag"
  ok "pull concluído: ${tag}"
}

create_alias() {
  local alias="$1" modelfile="$2" base="$3"

  if [ ! -f "$modelfile" ]; then
    err "Modelfile ausente: $modelfile"
    exit 1
  fi

  if [ "$DRY_RUN" -eq 1 ]; then
    log "[dry-run] ollama create ${alias} -f ${modelfile}  (FROM ${base})"
    return 0
  fi

  if ollama_has_model "$alias"; then
    if [ "$FORCE" -eq 1 ]; then
      warn "removendo alias existente: ${alias}"
      ollama rm "$alias" >/dev/null || true
    else
      ok "alias já existe: ${alias} (use --force para recriar)"
      return 0
    fi
  fi

  if ! ollama_has_model "$base"; then
    err "modelo base ausente: ${base} — rode sem --skip-pull"
    exit 1
  fi

  log "Criando alias ${alias} ← ${base} ..."
  ollama create "$alias" -f "$modelfile"
  ok "alias criado: ${alias}"
}

smoke_test() {
  local model="$1"
  if [ "$SKIP_SMOKE" -eq 1 ] || [ "$DRY_RUN" -eq 1 ]; then
    warn "smoke test ignorado para ${model}"
    return 0
  fi

  log "Smoke test OpenAI-compat: ${model} ..."
  local payload
  payload=$(printf '{"model":"%s","messages":[{"role":"user","content":"Responda apenas: ok"}],"max_tokens":8}' "$model")

  if ! curl -sf "${OLLAMA_BASE_URL}/chat/completions" \
      -H "Content-Type: application/json" \
      -d "$payload" | grep -q '"content"'; then
    err "falha no smoke test do modelo ${model} em ${OLLAMA_BASE_URL}"
    exit 1
  fi
  ok "smoke test OK: ${model}"
}

print_env_hints() {
  cat <<EOF

── Próximo passo: .env (não alterado por este script) ──

Garanta no seu .env (copie de .env.example se necessário):

  FACTORY_OFFLINE=false
  OSS_MODEL_BASE_URL=http://localhost:11434/v1
  OSS_MODEL_API_KEY=ollama

Para forçar fallback OSS (sem APIs pagas), deixe vazios:

  ANTHROPIC_API_KEY=
  OPENAI_API_KEY=

Recomendado em workstation com GPU única e modelo 32B:

  FACTORY_MAX_MODEL_CALLS_CONCURRENT=2

── Subir a fábrica ──

  cd ${REPO_ROOT}
  make up-infra
  make api          # ou: make demo

── Modelos expostos ao router (catálogo atual) ──

  oss-llama   → ${ALIAS_LLAMA}   (Qwen2.5-Coder-32B)
  oss-mistral → ${ALIAS_MISTRAL} (Qwen2.5-7B)

Agentes 01–04 e 10 usam oss-llama quando Anthropic/OpenAI falham ou estão vazios.
Agentes 05–09 (HIGH/EXPERT) ainda exigem APIs pagas no catálogo atual.

EOF
}

main() {
  log ""
  log "=== Fábrica agente_cv — Ollama cenário D (workstation 48–64 GB) ==="
  log "Repo: ${REPO_ROOT}"
  log ""

  require_cmd ollama
  require_cmd curl

  for f in "$MODEL_DIR/Modelfile.llama-oss" "$MODEL_DIR/Modelfile.mistral-oss"; do
    if [ ! -f "$f" ]; then
      err "arquivo esperado ausente: $f"
      exit 1
    fi
  done

  ensure_ollama_running

  pull_model "$BASE_LIGHT"
  pull_model "$BASE_CODER"

  create_alias "$ALIAS_MISTRAL" "$MODEL_DIR/Modelfile.mistral-oss" "$BASE_LIGHT"
  create_alias "$ALIAS_LLAMA" "$MODEL_DIR/Modelfile.llama-oss" "$BASE_CODER"

  smoke_test "$ALIAS_MISTRAL"
  smoke_test "$ALIAS_LLAMA"

  log ""
  ok "Cenário D pronto."
  ollama list 2>/dev/null | head -20 || true
  print_env_hints
}

main "$@"
