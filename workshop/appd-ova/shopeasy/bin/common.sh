# Sourced by the other scripts.
APP_HOME="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
SERVICES=(catalog-service payment-service order-service web-store)
LOG_DIR="$APP_HOME/logs"
RUN_DIR="$APP_HOME/run"
AGENT_DIR="$APP_HOME/agent"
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
