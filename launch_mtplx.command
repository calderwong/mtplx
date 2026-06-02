#!/usr/bin/env bash
set -uo pipefail

ROOT_DIR="$(cd "$(dirname "$0")" && pwd)"
LAUNCH_SCRIPT="$ROOT_DIR/scripts/launch_mtplx.sh"

if [ ! -f "$LAUNCH_SCRIPT" ]; then
  echo "Missing launcher: $LAUNCH_SCRIPT"
  echo "Make sure this .command file is in the repo root."
  read -r -p "Press Enter to close..." _
  exit 1
fi

echo "Starting MTPLX..."
bash "$LAUNCH_SCRIPT" --start
EXIT_CODE=$?

if [ "$EXIT_CODE" -ne 0 ]; then
  echo
  echo "Launcher exited with status $EXIT_CODE"
  read -r -p "Press Enter to close..." _
fi
