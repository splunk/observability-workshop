#!/usr/bin/env bash
# Stops the load driver, the services, OTIG and the machine agent.
set -uo pipefail
source "$(dirname "$0")/common.sh"

for name in load-driver "${SERVICES[@]}" otig machine-agent; do
  if is_running "$name"; then
    kill "$(cat "$RUN_DIR/$name.pid")"
    echo "Stopped $name"
  fi
  rm -f "$RUN_DIR/$name.pid"
done
