#!/usr/bin/env bash
# One-time setup: download and unpack the latest Java agent and machine agent, trust the Controller
# certificate, build the services and create the load driver's Python environment.
# To use a specific agent version, put its zip in downloads/ before running this.
# Usage: bin/setup.sh
set -euo pipefail
source "$(dirname "$0")/common.sh"

if ! systemctl is-active --quiet mysql; then
  echo "MySQL isn't running. Run bin/install-prereqs.sh first." >&2
  exit 1
fi

# Prints the newest zip in downloads/ matching $2, downloading the latest release of component $1 first if there is none.
latest_zip() {
  local component="$1" pattern="$2" zip
  zip=$(ls -t "$DOWNLOAD_DIR"/$pattern 2>/dev/null | head -n 1 || true)
  if [[ -z "$zip" ]]; then
    mkdir -p "$DOWNLOAD_DIR"
    (cd "$DOWNLOAD_DIR" && "$APP_HOME/bin/appd-download-binary.sh" "$component" > "$component-download.log" 2>&1) || true
    zip=$(ls -t "$DOWNLOAD_DIR"/$pattern 2>/dev/null | head -n 1 || true)
  fi
  echo "$zip"
}

# Sets <tag>value</tag> in an agent's controller-info.xml, adding the tag if it's missing.
set_xml() {
  local file="$1" tag="$2" value="$3"
  if grep -q "<$tag>" "$file"; then
    sed -i "s|<$tag>.*</$tag>|<$tag>$value</$tag>|" "$file"
  else
    sed -i "s|</controller-info>|    <$tag>$value</$tag>\n</controller-info>|" "$file"
  fi
}

if [[ ! -f "$AGENT_DIR/javaagent.jar" ]]; then
  echo "Downloading the latest Java agent"
  AGENT_ZIP=$(latest_zip javaagent 'AppServerAgent-*.zip')
  if [[ -n "$AGENT_ZIP" ]]; then
    echo "Unpacking $(basename "$AGENT_ZIP")"
    mkdir -p "$AGENT_DIR"
    unzip -q -o "$AGENT_ZIP" -d "$AGENT_DIR"
  else
    echo "Java agent download failed (see $DOWNLOAD_DIR/javaagent-download.log); services will run without the agent." >&2
  fi
fi

if [[ ! -x "$MA_DIR/bin/machine-agent" ]]; then
  echo "Downloading the latest machine agent"
  MA_ZIP=$(latest_zip ma 'machineagent-bundle-64bit-linux-*.zip')
  if [[ -n "$MA_ZIP" ]]; then
    echo "Unpacking $(basename "$MA_ZIP")"
    mkdir -p "$MA_DIR"
    unzip -q -o "$MA_ZIP" -d "$MA_DIR"
  else
    echo "Machine agent download failed (see $DOWNLOAD_DIR/ma-download.log); the server won't report to Server Visibility." >&2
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

if [[ -x "$MA_DIR/bin/machine-agent" ]]; then
  # Standalone machine agent with Server Visibility; it reports this server, not an application tier.
  xml="$MA_DIR/conf/controller-info.xml"
  set_xml "$xml" controller-host "$APPD_CONTROLLER_HOST"
  set_xml "$xml" controller-port "$APPD_CONTROLLER_PORT"
  set_xml "$xml" controller-ssl-enabled "$APPD_CONTROLLER_SSL"
  set_xml "$xml" account-name "$APPD_ACCOUNT_NAME"
  set_xml "$xml" account-access-key "$APPD_ACCESS_KEY"
  set_xml "$xml" sim-enabled true
  if [[ -f "$AGENT_DIR/conf/cacerts.jks" && "${APPD_CONTROLLER_SSL}" == "true" ]]; then
    cp -f "$AGENT_DIR/conf/cacerts.jks" "$MA_DIR/conf/cacerts.jks"
    set_xml "$xml" controller-keystore-filename cacerts.jks
    set_xml "$xml" controller-keystore-password changeit
  fi
  echo "Configured the machine agent in $MA_DIR"
fi

echo "Building services"
(cd "$APP_HOME" && mvn -q -B -DskipTests package)

echo "Creating the load driver's Python environment"
python3 -m venv "$APP_HOME/load-driver/.venv"
"$APP_HOME/load-driver/.venv/bin/pip" install -q --upgrade pip
"$APP_HOME/load-driver/.venv/bin/pip" install -q -r "$APP_HOME/load-driver/requirements.txt"

echo "Setup complete. Next: bin/start.sh, then bin/load-start.sh"
