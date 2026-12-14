#!/bin/bash

set -e

echo "[+] Please wait..."
echo "[+] Updating packages..."
apt update -y && apt upgrade -y

echo "[+] Installing git, wget, php, python3..."
apt install -y git wget php python3 python3-pip ca-certificates

echo "[+] Installing cloudflared..."
ARCH=$(uname -m)
case "$ARCH" in
  aarch64|arm64)
    CF_ARCH="arm64"
    ;;
  armv7l|armhf)
    CF_ARCH="arm"
    ;;
  x86_64)
    CF_ARCH="amd64"
    ;;
  *)
    echo "[-] Unsupported architecture: $ARCH"
    exit 1
    ;;
esac

wget -q --show-progress "https://github.com/cloudflare/cloudflared/releases/latest/download/cloudflared-linux-${CF_ARCH}" -O /usr/local/bin/cloudflared
chmod +x /usr/local/bin/cloudflared

echo "[+] Installing Python requirements..."
pip3 install --break-system-packages flask flask-socketio

echo "[+] Running server..."
python3 server.py
