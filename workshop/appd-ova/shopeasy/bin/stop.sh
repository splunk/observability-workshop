#!/usr/bin/env bash
# Stops the load driver and the services.
set -uo pipefail
source "$(dirname "$0")/common.sh"

for name in load-driver "${SERVICES[@]}"; do
  if is_running "$name"; then
    kill "$(cat "$RUN_DIR/$name.pid")"
    echo "Stopped $name"
  fi
  rm -f "$RUN_DIR/$name.pid"
done
