# 🌍 Location-Phisher

## 🔐 Ethical Cybersecurity & Location Awareness Project

Welcome to **Location-Phisher**!

Location-Phisher is an educational cybersecurity project designed to help learners understand browser-based location and camera permissions, device telemetry headers, web technologies, and online privacy.

This project is intended strictly for ethical learning, authorized testing, and cybersecurity awareness.

---

## 📌 About the Project

Location-Phisher provides an educational environment for exploring location-sharing concepts, browser permission behavior, and cross-platform web server deployment across **Termux (Android)**, **Kali Linux**, **Ubuntu**, and other Linux distributions.

It includes a web-based demonstration interface and a real-time dashboard for managing and viewing authorized demonstrations.

---

## ✨ Features

- 🌐 **Cross-Platform Server:** Works smoothly on Termux (Android), Kali Linux, Ubuntu, and other Linux systems.
- 📊 **Live Interactive Dashboard:** Real-time map visualization and status tracking via Flask-SocketIO.
- 📍 **Consent-Based Location & Camera Demo:** Demonstrates how modern browsers handle explicit permission prompts.
- 💻 **Browser & Device Telemetry:** Displays client IP headers, browser User-Agent, platform, and estimated browser memory/storage quotas.
- 🔗 **Tunneling Support:** Automatic public URL generation via `cloudflared` for authorized testing.
- 📂 **Flexible File Structure:** Automatically detects frontend files inside `App/file/` or the root directory.
- ⚙️ **Automated Setup:** Includes `Installed.sh` for quick environment configuration.

---

## 📁 Project Structure

```text
Location-phisher/
├── App/
│   └── file/
│       ├── index.html
│       └── Dashboard.html
├── Installed.sh
├── server.py
└── README.md
```

---

## 🛠️ Requirements
 * Python 3 (flask, flask-socketio)
 * Cloudflared (for public tunnel URLs)
 * Git & Bash
 * Modern Web Browser

---
 
## 📥 Installation
1. Clone the Repository
```bash
git clone https://github.com/sambahadur15555-prog/Location-phisher.git
cd Location-phisher
```
2. Install Dependencies
**On Termux (Android):**
```bash
pkg update && pkg install -y python cloudflared git
pip install flask flask-socketio
termux-setup-storage
```
**On Kali Linux:**
```bash
sudo apt update && sudo apt install -y python3 python3-pip git
pip3 install flask flask-socketio
```
**on Ubuntu/debin:**
```bash
apt update && apt install -ve pythons python3-pip git
pip3 install flask flask-socketio
```
(Ensure cloudflared is installed and available in your system PATH.)

---

## ▶️ Usage
Run the automated setup script (optional):
```bash
bash Installed.sh
```

Start the Python server:
```bash
python3 server.py
```

Once started, the terminal will display:
 * Demonstration Link: https://<random-subdomain>.trycloudflare.com
 * Dashboard Link: https://<random-subdomain>.trycloudflare.com/dashboard

 ---
   
## ⚖️ Ethical Use Policy
This project is created strictly for:
 * Cybersecurity education and awareness.
 * Authorized security testing and demonstrations.
 * Understanding browser permission models and privacy controls.
Important:
 * Always obtain explicit, informed consent before testing.
 * Never collect anyone's location, camera feed, or device information secretly.
 * Never use this project for stalking, phishing, or unauthorized tracking.
 * Always respect user privacy and applicable local and international laws.

 ---
   
## 👨‍💻 Developer
Sam Bahadur Thapa
 * GitHub: @sambahadur15555-prog
 * Repository: Location-phisher

---

## 📜 License
This project is intended for educational purposes. All rights and usage terms are managed by the repository owner.

---

## 🌍 Location-Phisher
Learn Cybersecurity. Understand Privacy. Stay Ethical.

---
