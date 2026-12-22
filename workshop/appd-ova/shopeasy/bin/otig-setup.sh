#!/usr/bin/env bash
# One-time setup for the OpenTelemetry Ingestion Gateway (OTIG): downloads the release binary,
# checks it against the published checksums, and trusts the Controller's certificate.
# OTIG reports to the same Controller and account as the Java agents (config/shopeasy.env).
set -euo pipefail
source "$(dirname "$0")/common.sh"

VERSION="${OTIG_VERSION:-v0.166.0}"
PKG="appd-ingestion-gateway_${VERSION}_linux_amd64_binary-package.zip"
BASE="https://github.com/signalfx/appd-ingestion-gateway/releases/download/${VERSION}"

mkdir -p "$OTIG_DIR"
if [[ ! -x "$OTIG_DIR/otelcol-appd" || "$(cat "$OTIG_DIR/VERSION" 2>/dev/null | awk '/^Version:/{print $2}')" != "$VERSION" ]]; then
  echo "Downloading OTIG ${VERSION}"
  tmp="$(mktemp -d)"
  curl -fsSL -o "$tmp/$PKG" "$BASE/$PKG"
  curl -fsSL -o "$tmp/checksums.txt" "$BASE/checksums.txt"
  (cd "$tmp" && grep " ${PKG}\$" checksums.txt | sha256sum -c --quiet -)
  unzip -q -o "$tmp/$PKG" -d "$OTIG_DIR"
  chmod 755 "$OTIG_DIR/otelcol-appd"
  rm -rf "$tmp"
fi

# Merged over collector-config.yaml by bin/start.sh. Only ShopEasy on this server sends to OTIG, and
# the health check moves off 13133, which the Splunk OpenTelemetry Collector uses on Splunk Show servers.
cat > "$OTIG_DIR/shopeasy.yaml" <<EOF
receivers:
  otlp:
    protocols:
      grpc:
        endpoint: "localhost:4317"
      http:
        endpoint: "localhost:4318"
extensions:
  healthcheckv2:
    http:
      endpoint: "localhost:${OTIG_HEALTH_PORT}"
EOF

if [[ "${APPD_CONTROLLER_SSL}" == "true" ]]; then
  echo "Trusting the certificate served by ${APPD_CONTROLLER_HOST}:${APPD_CONTROLLER_PORT}"
  openssl s_client -connect "${APPD_CONTROLLER_HOST}:${APPD_CONTROLLER_PORT}" \
    -servername "${APPD_CONTROLLER_HOST}" -showcerts </dev/null 2>/dev/null \
    | awk '/BEGIN CERTIFICATE/,/END CERTIFICATE/' > "$OTIG_DIR/controller-chain.pem"
  cat >> "$OTIG_DIR/shopeasy.yaml" <<EOF
exporters:
  appd:
    tls:
      insecure: false
      ca_file: $OTIG_DIR/controller-chain.pem
EOF
fi

(otig_env && "$OTIG_DIR/otelcol-appd" validate --config "$OTIG_DIR/collector-config.yaml" --config "$OTIG_DIR/shopeasy.yaml")
echo "OTIG ${VERSION} is ready in $OTIG_DIR. Set APPD_DUAL_MODE=true in config/shopeasy.env, then bin/stop.sh and bin/start.sh."
