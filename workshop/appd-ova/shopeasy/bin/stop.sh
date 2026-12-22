#!/usr/bin/env bash
# Stops the load driver, the services and OTIG.
set -uo pipefail
source "$(dirname "$0")/common.sh"

for name in load-driver "${SERVICES[@]}" otig; do
  if is_running "$name"; then
    kill "$(cat "$RUN_DIR/$name.pid")"
    echo "Stopped $name"
  fi
  rm -f "$RUN_DIR/$name.pid"
done
