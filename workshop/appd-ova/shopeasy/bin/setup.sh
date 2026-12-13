#!/usr/bin/env bash
# One-time setup: unpack the Java agent, trust the Controller certificate, build the services
# and create the load driver's Python environment.
# Usage: bin/setup.sh [path/to/AppServerAgent.zip]
set -euo pipefail
source "$(dirname "$0")/common.sh"

if ! systemctl is-active --quiet mysql; then
  echo "MySQL isn't running. Run bin/install-prereqs.sh first." >&2
  exit 1
fi

AGENT_ZIP="${1:-$APP_HOME/downloads/AppServerAgent.zip}"
# Keep the agent at or below the Controller version (VA 26.7).
AGENT_VERSION="${APPD_AGENT_VERSION:-25.6.0.37159}"
AGENT_URL="https://download-files.appdynamics.com/download-file/java-jdk8/${AGENT_VERSION}/AppServerAgent-1.8-${AGENT_VERSION}.zip"

if [[ ! -f "$AGENT_DIR/javaagent.jar" ]]; then
  if [[ ! -f "$AGENT_ZIP" ]]; then
    echo "Downloading Java agent ${AGENT_VERSION}"
    mkdir -p "$(dirname "$AGENT_ZIP")"
    curl -fsSL -o "$AGENT_ZIP" "$AGENT_URL" || { rm -f "$AGENT_ZIP"; echo "Agent download failed: $AGENT_URL" >&2; }
  fi
  if [[ -f "$AGENT_ZIP" ]]; then
    echo "Unpacking Java agent from $AGENT_ZIP"
    mkdir -p "$AGENT_DIR"
    unzip -q -o "$AGENT_ZIP" -d "$AGENT_DIR"
  else
    echo "No Java agent zip at $AGENT_ZIP; services will run without the agent." >&2
  fi
fi

if [[ -f "$AGENT_DIR/javaagent.jar" && "${APPD_CONTROLLER_SSL}" == "true" ]]; then
  # The Controller's certificate is self-signed, so the agent gets its own truststore:
  # the JDK's public CAs plus the Controller certificate.
  echo "Trusting the certificate served by ${APPD_CONTROLLER_HOST}:${APPD_CONTROLLER_PORT}"
  JDK_CACERTS="$(dirname "$(dirname "$(readlink -f "$(command -v java)")")")/lib/security/cacerts"
  openssl s_client -connect "${APPD_CONTROLLER_HOST}:${APPD_CONTROLLER_PORT}" \
    -servername "${APPD_CONTROLLER_HOST}" -showcerts </dev/null 2>/dev/null \
    | awk '/BEGIN CERTIFICATE/,/END CERTIFICATE/' > "$AGENT_DIR/conf/controller-chain.pem"
  rm -f "$AGENT_DIR/conf/cacerts.jks"
  keytool -importkeystore -noprompt -srckeystore "$JDK_CACERTS" -srcstorepass changeit \
    -destkeystore "$AGENT_DIR/conf/cacerts.jks" -deststorepass changeit -deststoretype JKS >/dev/null 2>&1
  csplit -s -z -f "$AGENT_DIR/conf/controller-cert-" "$AGENT_DIR/conf/controller-chain.pem" '/-----BEGIN CERTIFICATE-----/' '{*}'
  n=0
  for cert in "$AGENT_DIR"/conf/controller-cert-*; do
    keytool -importcert -noprompt -alias "appd-controller-$n" -file "$cert" \
      -keystore "$AGENT_DIR/conf/cacerts.jks" -storepass changeit >/dev/null
    n=$((n + 1))
  done
  rm -f "$AGENT_DIR"/conf/controller-cert-*
  for dir in "$AGENT_DIR"/conf "$AGENT_DIR"/ver*/conf; do
    cp -f "$AGENT_DIR/conf/cacerts.jks" "$dir/cacerts.jks" 2>/dev/null || true
    xml="$dir/controller-info.xml"
    if [[ -f "$xml" ]] && ! grep -q '<controller-keystore-filename>' "$xml"; then
      sed -i 's#</controller-info>#    <controller-keystore-filename>cacerts.jks</controller-keystore-filename>\n    <controller-keystore-password>changeit</controller-keystore-password>\n</controller-info>#' "$xml"
    fi
  done
  echo "Imported $n Controller certificate(s) into $AGENT_DIR/conf/cacerts.jks"
fi

echo "Building services"
(cd "$APP_HOME" && mvn -q -B -DskipTests package)

echo "Creating the load driver's Python environment"
python3 -m venv "$APP_HOME/load-driver/.venv"
"$APP_HOME/load-driver/.venv/bin/pip" install -q --upgrade pip
"$APP_HOME/load-driver/.venv/bin/pip" install -q -r "$APP_HOME/load-driver/requirements.txt"

echo "Setup complete. Next: bin/start.sh, then bin/load-start.sh"
