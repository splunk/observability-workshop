#!/usr/bin/env bash
# One-time OS packages for Ubuntu 24.04: Java 17, Maven, Python venv and Google Chrome for the load driver.
# Usage: bin/install-prereqs.sh   (uses sudo)
set -euo pipefail

sudo apt-get update -q
sudo DEBIAN_FRONTEND=noninteractive apt-get install -y -q \
  openjdk-17-jdk-headless maven python3-venv python3-pip fonts-liberation curl unzip

if ! command -v google-chrome >/dev/null 2>&1; then
  echo "Installing Google Chrome"
  curl -fsSL -o /tmp/google-chrome.deb https://dl.google.com/linux/direct/google-chrome-stable_current_amd64.deb
  sudo DEBIAN_FRONTEND=noninteractive apt-get install -y -q /tmp/google-chrome.deb
  rm -f /tmp/google-chrome.deb
fi

java -version 2>&1 | head -n 1
mvn -v 2>/dev/null | head -n 1
google-chrome --version
echo "Prerequisites installed. Next: configure config/shopeasy.env, then bin/setup.sh"
