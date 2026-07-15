#!/usr/bin/env bash
# Libera FACTORY_PORT de listeners locais (uvicorn/make api) e resíduos pós-compose.
# Uso:
#   FACTORY_PORT=8000 scripts/free_factory_port.sh           # libera o que restar na porta
#   FACTORY_PORT=8000 scripts/free_factory_port.sh --local   # só Python/uvicorn (não mexe em docker-proxy)
set -euo pipefail

PORT="${FACTORY_PORT:-8000}"
MODE="${1:-all}"  # all | --local | local

is_dockerish() {
  local pid="$1" cmd args
  cmd="$(ps -p "$pid" -o comm= 2>/dev/null | tr -d ' ' || true)"
  args="$(ps -p "$pid" -o args= 2>/dev/null || true)"
  case "$cmd" in
    com.docker*|docker*|vpnkit*|Docker*) return 0 ;;
  esac
  echo "$args" | grep -Eqi 'docker-proxy|com\.docker' && return 0
  return 1
}

is_factory_local() {
  local pid="$1" args
  args="$(ps -p "$pid" -o args= 2>/dev/null || true)"
  echo "$args" | grep -Eqi 'uvicorn.*factory\.api|factory\.api\.main' && return 0
  echo "$args" | grep -Eqi 'multiprocessing' && return 0
  echo "$args" | grep -Eqi 'python|uvicorn' && return 0
  return 1
}

pids_on_port() {
  lsof -nP -iTCP:"$PORT" -sTCP:LISTEN -t 2>/dev/null | sort -u || true
}

# Filhos diretos (uvicorn --reload spawna worker).
child_pids() {
  local pid="$1"
  ps -ax -o pid=,ppid= 2>/dev/null | awk -v p="$pid" '$2 == p { print $1 }' || true
}

stop_pid() {
  local pid="$1" child sig
  for child in $(child_pids "$pid"); do
    kill -TERM "$child" 2>/dev/null || true
  done
  kill -TERM "$pid" 2>/dev/null || true
}

force_stop_pid() {
  local pid="$1" child
  for child in $(child_pids "$pid"); do
    kill -KILL "$child" 2>/dev/null || true
  done
  kill -KILL "$pid" 2>/dev/null || true
}

should_touch() {
  local pid="$1"
  if [ "$MODE" = "--local" ] || [ "$MODE" = "local" ]; then
    is_dockerish "$pid" && return 1
    is_factory_local "$pid" || return 1
  fi
  return 0
}

free_once() {
  local pids pid cmd
  pids="$(pids_on_port)"
  if [ -z "$pids" ]; then
    return 0
  fi

  for pid in $pids; do
    [ -n "$pid" ] || continue
    if ! should_touch "$pid"; then
      if [ "$MODE" = "--local" ] || [ "$MODE" = "local" ]; then
        if ! is_dockerish "$pid"; then
          cmd="$(ps -p "$pid" -o args= 2>/dev/null || echo '?')"
          echo "⚠  Porta $PORT: PID $pid não parece API da fábrica — mantido ($cmd)"
        fi
      fi
      continue
    fi
    cmd="$(ps -p "$pid" -o args= 2>/dev/null | cut -c1-100 || echo '?')"
    echo "⏹  Liberando porta $PORT — PID $pid ($cmd)"
    stop_pid "$pid"
  done

  sleep 0.6

  pids="$(pids_on_port)"
  for pid in $pids; do
    [ -n "$pid" ] || continue
    should_touch "$pid" || continue
    echo "⏹  Force kill PID $pid na porta $PORT"
    force_stop_pid "$pid"
  done
}

free_once
sleep 0.3
free_once

left="$(pids_on_port)"
if [ -n "$left" ]; then
  if [ "$MODE" = "--local" ] || [ "$MODE" = "local" ]; then
    echo "✔  Listeners locais na porta $PORT tratados (resto pode ser docker)"
    exit 0
  fi
  echo "✗  Porta $PORT ainda em uso (PIDs: $left)"
  lsof -nP -iTCP:"$PORT" -sTCP:LISTEN 2>/dev/null || true
  exit 1
fi

echo "✔  Porta $PORT livre"
exit 0
