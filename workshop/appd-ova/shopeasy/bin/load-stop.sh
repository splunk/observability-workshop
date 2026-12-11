#!/usr/bin/env bash
# Stops the Selenium load driver; running journeys finish their current step first.
set -uo pipefail
source "$(dirname "$0")/common.sh"

if is_running load-driver; then
  kill "$(cat "$RUN_DIR/load-driver.pid")"
  echo "Stopping load driver"
else
  echo "Load driver not running"
fi
rm -f "$RUN_DIR/load-driver.pid"
