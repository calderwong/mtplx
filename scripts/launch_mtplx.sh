#!/usr/bin/env bash
set -euo pipefail

ROOT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
VENV_DIR="${MTPLX_VENV_DIR:-$ROOT_DIR/.venv311}"
MTPLX_BIN="$VENV_DIR/bin/mtplx"
HOST="${MTPLX_HOST:-127.0.0.1}"
PORT="${MTPLX_PORT:-8000}"
PROFILE="${MTPLX_PROFILE:-sustained}"
UI_URL="http://${HOST}:${PORT}/"

usage() {
  cat <<'EOF'
Usage: scripts/launch_mtplx.sh [--doctor|--start|--open|--cli]

  --doctor   Validate the local MTPLX launcher environment
  --start    Start the local MTPLX web chat + API server
  --open     Open the MTPLX browser UI if already running
  --cli      Start MTPLX in terminal chat mode
EOF
}

is_port_in_use() {
  local host="$1"
  local port="$2"
  lsof -nP -iTCP@"${host}:${port}" -sTCP:LISTEN >/dev/null 2>&1
}

healthcheck() {
  curl -fsS --max-time 2 "http://${HOST}:${PORT}/health" >/dev/null 2>&1
}

open_ui() {
  open "$UI_URL"
}

doctor() {
  echo "[doctor] root: $ROOT_DIR"
  if [ ! -x "$MTPLX_BIN" ]; then
    echo "Missing MTPLX executable at $MTPLX_BIN"
    exit 1
  fi
  command -v curl >/dev/null || { echo "Missing curl"; exit 1; }
  echo "[doctor] mtplx: $MTPLX_BIN"
  echo "[doctor] ui: $UI_URL"
  "$MTPLX_BIN" doctor --summary
}

start_web() {
  if [ ! -x "$MTPLX_BIN" ]; then
    echo "Missing MTPLX executable at $MTPLX_BIN"
    exit 1
  fi

  if healthcheck; then
    echo "[launch] MTPLX already running at $UI_URL"
    open_ui
    return 0
  fi

  if is_port_in_use "$HOST" "$PORT"; then
    echo "[launch] Port ${PORT} is already in use on ${HOST}, but /health did not respond as MTPLX."
    echo "[launch] Stop the conflicting service or set MTPLX_PORT to a different free port."
    exit 1
  fi

  echo "[launch] Starting MTPLX at $UI_URL"
  (
    for _ in $(seq 1 60); do
      if healthcheck; then
        open "$UI_URL" >/dev/null 2>&1 || true
        exit 0
      fi
      sleep 1
    done
  ) &

  exec "$MTPLX_BIN" quickstart --profile "$PROFILE" --port "$PORT"
}

start_cli() {
  if [ ! -x "$MTPLX_BIN" ]; then
    echo "Missing MTPLX executable at $MTPLX_BIN"
    exit 1
  fi

  exec "$MTPLX_BIN" start cli --profile "$PROFILE"
}

case "${1:---start}" in
  --doctor)
    doctor
    ;;
  --start|--run|--web)
    start_web
    ;;
  --open)
    if healthcheck; then
      open_ui
    else
      echo "[launch] MTPLX is not responding at $UI_URL"
      exit 1
    fi
    ;;
  --cli)
    start_cli
    ;;
  *)
    usage
    exit 1
    ;;
esac
