#!/bin/bash

echo "[+] Please wait..."
echo "[+] Updating packages..."
apt update -y && apt upgrade -y

echo "[+] Installing git, wget, php, python..."
apt install git wget php python -y

echo "[+] Installing cloudflared..."
apt install cloudflared -y

echo "[+] Installing Python requirements..."
pip install flask flask-socketio

echo "[+] Setup..."
termux-setup-storage -y

echo "[+] Running server..."
python server.py
