
#!/usr/bin/env bash
set -e

echo "[+] Please wait..."

# Termux छ कि छैन जाँच्ने
IS_TERMUX=0
if [ -n "$TERMUX_VERSION" ] || [ -d "/data/data/com.termux/files/usr" ]; then
  IS_TERMUX=1
fi

install_packages() {
  if [ "$IS_TERMUX" -eq 1 ]; then
    echo "[+] Termux detected. Updating packages..."
    pkg update -y && pkg upgrade -y
    pkg install -y git wget php python python-pip ca-certificates
  elif command -v apt-get >/dev/null 2>&1; then
    echo "[+] Debian/Ubuntu/Kali detected. Updating packages..."
    DEBIAN_FRONTEND=noninteractive apt-get update -y
    DEBIAN_FRONTEND=noninteractive apt-get upgrade -y
    DEBIAN_FRONTEND=noninteractive apt-get install -y git wget php python3 python3-pip ca-certificates
  elif command -v pacman >/dev/null 2>&1; then
    echo "[+] Arch-based Linux detected. Updating packages..."
    pacman -Syu --noconfirm --needed git wget php python python-pip ca-certificates
  elif command -v dnf >/dev/null 2>&1; then
    echo "[+] Fedora/RHEL-based Linux detected. Updating packages..."
    dnf install -y git wget php python3 python3-pip ca-certificates
  elif command -v apk >/dev/null 2>&1; then
    echo "[+] Alpine Linux detected. Updating packages..."
    apk update
    apk add --no-cache git wget php py3-pip python3 ca-certificates
  else
    echo "[-] Unsupported package manager. Install git, wget, php, python3, and pip manually."
    exit 1
  fi
}

install_cloudflared() {
  echo "[+] Installing cloudflared..."
  ARCH="$(uname -m)"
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

  BIN_DIR="/usr/local/bin"
  if [ "$IS_TERMUX" -eq 1 ]; then
    BIN_DIR="$PREFIX/bin"
  elif [ ! -w "/usr/local/bin" ] && command -v sudo >/dev/null 2>&1; then
    BIN_DIR="/usr/local/bin"
  fi

  TMP_BIN="$(mktemp)"
  wget -q --show-progress "https://github.com/cloudflare/cloudflared/releases/latest/download/cloudflared-linux-${CF_ARCH}" -O "$TMP_BIN"
  chmod +x "$TMP_BIN"

  if [ "$IS_TERMUX" -eq 1 ]; then
    mv "$TMP_BIN" "$BIN_DIR/cloudflared"
  elif [ -w "$BIN_DIR" ]; then
    mv "$TMP_BIN" "$BIN_DIR/cloudflared"
  elif command -v sudo >/dev/null 2>&1; then
    sudo mv "$TMP_BIN" "$BIN_DIR/cloudflared"
  else
    mkdir -p "$HOME/.local/bin"
    mv "$TMP_BIN" "$HOME/.local/bin/cloudflared"
    export PATH="$HOME/.local/bin:$PATH"
  fi
}

install_python_deps() {
  echo "[+] Installing Python requirements..."
  if [ "$IS_TERMUX" -eq 1 ]; then
    pip install --break-system-packages flask flask-socketio || pip install flask flask-socketio
  elif command -v pip3 >/dev/null 2>&1; then
    pip3 install --break-system-packages flask flask-socketio || pip3 install flask flask-socketio
  else
    python3 -m pip install --break-system-packages flask flask-socketio || python3 -m pip install flask flask-socketio
  fi
}

install_packages
install_cloudflared
install_python_deps

echo "[+] Running server..."
python3 server.py
