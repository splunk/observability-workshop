#!/usr/bin/env bash
# Starts the machine agent and the four services (with the AppDynamics Java agent when it is installed).
# With APPD_DUAL_MODE=true it starts OTIG first, and the agents also send OpenTelemetry to it.
set -euo pipefail
source "$(dirname "$0")/common.sh"

if [[ -x "$MA_DIR/bin/machine-agent" ]]; then
  if is_running machine-agent; then
    echo "machine-agent already running (pid $(cat "$RUN_DIR/machine-agent.pid"))"
  else
    "$MA_DIR/bin/machine-agent" -d -p "$RUN_DIR/machine-agent.pid" > "$LOG_DIR/machine-agent.log" 2>&1
    sleep 2
    echo "Started machine-agent (pid $(cat "$RUN_DIR/machine-agent.pid" 2>/dev/null))"
  fi
fi

if dual_mode; then
  [[ -x "$OTIG_DIR/otelcol-appd" ]] || { echo "APPD_DUAL_MODE=true but OTIG isn't set up; run bin/otig-setup.sh" >&2; exit 1; }
  if is_running otig; then
    echo "otig already running (pid $(cat "$RUN_DIR/otig.pid"))"
  else
    (
      otig_env
      nohup "$OTIG_DIR/otelcol-appd" --config "$OTIG_DIR/collector-config.yaml" \
        --config "$OTIG_DIR/shopeasy.yaml" > "$LOG_DIR/otig.log" 2>&1 &
      echo $! > "$RUN_DIR/otig.pid"
    )
    echo "Started otig (pid $(cat "$RUN_DIR/otig.pid"))"
    sleep 3
  fi
fi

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
    if dual_mode; then
      agent_opts+=(-Dagent.deployment.mode=dual)
    fi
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
    if dual_mode; then
      # appd.app.name keeps the OpenTelemetry data out of the agent's own application.
      export OTEL_EXPORTER_OTLP_ENDPOINT="http://localhost:$OTIG_HTTP_PORT"
      export OTEL_EXPORTER_OTLP_PROTOCOL=http/protobuf
      export OTEL_SERVICE_NAME="$svc"
      export OTEL_RESOURCE_ATTRIBUTES="appd.app.name=${OTEL_APP_NAME:-ShopEasy-OTel},service.namespace=${OTEL_APP_NAME:-ShopEasy-OTel},deployment.environment.name=shopeasy,host.name=$(hostname -s)"
      export OTEL_LOGS_EXPORTER=none
    fi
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
