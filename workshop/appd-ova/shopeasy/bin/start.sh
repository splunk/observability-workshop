#!/usr/bin/env bash
# Starts the four services (with the AppDynamics Java agent when it is installed).
set -euo pipefail
source "$(dirname "$0")/common.sh"

for svc in "${SERVICES[@]}"; do
  if is_running "$svc"; then
    echo "$svc already running (pid $(cat "$RUN_DIR/$svc.pid"))"
    continue
  fi
  jar="$APP_HOME/$svc/target/$svc.jar"
  [[ -f "$jar" ]] || { echo "Missing $jar; run bin/setup.sh" >&2; exit 1; }

  agent_opts=()
  if [[ -f "$AGENT_DIR/javaagent.jar" ]]; then
    agent_opts=(-javaagent:"$AGENT_DIR/javaagent.jar")
  fi

  (
    export APPDYNAMICS_CONTROLLER_HOST_NAME="$APPD_CONTROLLER_HOST"
    export APPDYNAMICS_CONTROLLER_PORT="$APPD_CONTROLLER_PORT"
    export APPDYNAMICS_CONTROLLER_SSL_ENABLED="$APPD_CONTROLLER_SSL"
    export APPDYNAMICS_AGENT_ACCOUNT_NAME="$APPD_ACCOUNT_NAME"
    export APPDYNAMICS_AGENT_ACCOUNT_ACCESS_KEY="$APPD_ACCESS_KEY"
    export APPDYNAMICS_AGENT_APPLICATION_NAME="$APPD_APP_NAME"
    export APPDYNAMICS_AGENT_TIER_NAME="$svc"
    export APPDYNAMICS_AGENT_NODE_NAME="$svc-$(hostname -s)"
    nohup java -Xms128m -Xmx384m "${agent_opts[@]}" -jar "$jar" > "$LOG_DIR/$svc.log" 2>&1 &
    echo $! > "$RUN_DIR/$svc.pid"
  )
  echo "Started $svc (pid $(cat "$RUN_DIR/$svc.pid"))"
  sleep 3
done

echo -n "Waiting for the web store on :8080"
for _ in $(seq 1 90); do
  if curl -fs -o /dev/null http://localhost:8080/; then
    echo " - up"
    exit 0
  fi
  echo -n "."
  sleep 2
done
echo " - not up yet; check $LOG_DIR" >&2
exit 1
