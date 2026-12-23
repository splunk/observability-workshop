#!/usr/bin/env bash
# OS packages for Ubuntu 24.04: Java 17, Maven, MySQL, Python venv and Google Chrome for the load driver.
# Safe to run again; it also creates the ShopEasy databases if they are missing.
# Usage: bin/install-prereqs.sh   (uses sudo)
set -euo pipefail

sudo apt-get update -q
sudo DEBIAN_FRONTEND=noninteractive apt-get install -y -q \
  openjdk-17-jdk-headless maven mysql-server python3-venv python3-pip fonts-liberation curl unzip jq

# MySQL listens on localhost only (the Ubuntu default), so the lab password never leaves the server.
sudo systemctl enable --now mysql
sudo mysql <<'SQL'
CREATE DATABASE IF NOT EXISTS shopeasy_catalog;
CREATE DATABASE IF NOT EXISTS shopeasy_orders;
CREATE USER IF NOT EXISTS 'shopeasy'@'localhost' IDENTIFIED BY 'shopeasy';
GRANT ALL PRIVILEGES ON shopeasy_catalog.* TO 'shopeasy'@'localhost';
GRANT ALL PRIVILEGES ON shopeasy_orders.* TO 'shopeasy'@'localhost';
SQL

if ! command -v google-chrome >/dev/null 2>&1; then
  echo "Installing Google Chrome"
  curl -fsSL -o /tmp/google-chrome.deb https://dl.google.com/linux/direct/google-chrome-stable_current_amd64.deb
  sudo DEBIAN_FRONTEND=noninteractive apt-get install -y -q /tmp/google-chrome.deb
  rm -f /tmp/google-chrome.deb
fi

# Some Ubuntu 24.04 apparmor updates ship the chrome profile in enforce mode, which stops Chrome
# loading its own libraries (libdl.so.2: Permission denied). Upstream marks it unconfined.
profile=/etc/apparmor.d/chrome
if [ -f "$profile" ] && grep -qE '^profile chrome /opt/google/chrome/chrome \{' "$profile"; then
  echo "Marking the AppArmor chrome profile unconfined"
  sudo sed -i -E 's#^(profile chrome /opt/google/chrome/chrome) \{#\1 flags=(unconfined) {#' "$profile"
  sudo apparmor_parser -r "$profile"
fi

java -version 2>&1 | head -n 1
mvn -v 2>/dev/null | head -n 1
google-chrome --version
mysql --version
echo "Prerequisites installed. Next: configure config/shopeasy.env, then bin/setup.sh"
