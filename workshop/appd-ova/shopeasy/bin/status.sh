#!/usr/bin/env bash
# Shows which processes are running and whether each service answers.
set -uo pipefail
source "$(dirname "$0")/common.sh"

printf '%-16s %s\n' mysql "$(systemctl is-active mysql 2>/dev/null || true)"
declare -A PORTS=([web-store]=8080 [catalog-service]=8081 [order-service]=8082 [payment-service]=8083)
for name in "${SERVICES[@]}" load-driver machine-agent; do
  if is_running "$name"; then
    state="running (pid $(cat "$RUN_DIR/$name.pid"))"
  else
    state="stopped"
  fi
  port="${PORTS[$name]:-}"
  if [[ -n "$port" ]]; then
    code=$(curl -s -o /dev/null -w '%{http_code}' --max-time 5 "http://localhost:$port/" || true)
    printf '%-16s %-24s :%s HTTP %s\n' "$name" "$state" "$port" "$code"
  else
    printf '%-16s %s\n' "$name" "$state"
  fi
done

if dual_mode || is_running otig; then
  if is_running otig; then state="running (pid $(cat "$RUN_DIR/otig.pid"))"; else state="stopped"; fi
  code=$(curl -s -o /dev/null -w '%{http_code}' --max-time 5 "http://localhost:$OTIG_HEALTH_PORT/status" || true)
  printf '%-16s %-24s :%s HTTP %s\n' otig "$state" "$OTIG_HEALTH_PORT" "$code"
fi
