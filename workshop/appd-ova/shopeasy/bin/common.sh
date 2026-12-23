# Sourced by the other scripts.
APP_HOME="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
SERVICES=(catalog-service payment-service order-service web-store)
LOG_DIR="$APP_HOME/logs"
RUN_DIR="$APP_HOME/run"
AGENT_DIR="$APP_HOME/agent"
MA_DIR="$APP_HOME/machine-agent"
DOWNLOAD_DIR="$APP_HOME/downloads"
OTIG_DIR="$APP_HOME/otig"
# Off the OpenTelemetry defaults (4317, 4318, 13133): Splunk Show servers run a Splunk OpenTelemetry Collector on them.
OTIG_GRPC_PORT=14317
OTIG_HTTP_PORT=14318
OTIG_HEALTH_PORT=13134
mkdir -p "$LOG_DIR" "$RUN_DIR"

if [[ -f "$APP_HOME/config/shopeasy.env" ]]; then
  set -a
  # shellcheck disable=SC1091
  . "$APP_HOME/config/shopeasy.env"
  set +a
else
  echo "Missing $APP_HOME/config/shopeasy.env (copy config/shopeasy.env.example)" >&2
  exit 1
fi

is_running() {
  local pidfile="$RUN_DIR/$1.pid"
  [[ -f "$pidfile" ]] && kill -0 "$(cat "$pidfile")" 2>/dev/null
}

dual_mode() {
  [[ "${APPD_DUAL_MODE:-false}" == "true" ]]
}

otig_env() {
  local scheme=http
  [[ "${APPD_CONTROLLER_SSL}" == "true" ]] && scheme=https
  export APPDYNAMICS_CONTROLLER_URL="$scheme://${APPD_CONTROLLER_HOST}:${APPD_CONTROLLER_PORT}"
  export APPDYNAMICS_AGENT_ACCOUNT_NAME="$APPD_ACCOUNT_NAME"
  export APPDYNAMICS_AGENT_ACCOUNT_ACCESS_KEY="$APPD_ACCESS_KEY"
}
