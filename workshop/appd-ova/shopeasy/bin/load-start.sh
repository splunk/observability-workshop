#!/usr/bin/env bash
# Starts the Selenium load driver in the background. Extra arguments go to journeys.py.
set -euo pipefail
source "$(dirname "$0")/common.sh"

if is_running load-driver; then
  echo "Load driver already running (pid $(cat "$RUN_DIR/load-driver.pid"))"
  exit 0
fi
nohup "$APP_HOME/load-driver/.venv/bin/python" "$APP_HOME/load-driver/journeys.py" \
  --users "${LOAD_USERS:-3}" "$@" > "$LOG_DIR/load-driver.log" 2>&1 &
echo $! > "$RUN_DIR/load-driver.pid"
echo "Load driver started (pid $!, ${LOAD_USERS:-3} shoppers); log: $LOG_DIR/load-driver.log"
