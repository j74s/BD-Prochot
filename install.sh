#!/usr/bin/env bash
set -euo pipefail
REPO_URL="https://raw.githubusercontent.com/j74s/BD-Prochot/main/bdprochot.service"
SERVICE_PATH="/etc/systemd/system/bdprochot.service"
echo "Installing msr-tools..."
if command -v dnf &>/dev/null; then
sudo dnf install -y msr-tools
elif command -v apt-get &>/dev/null; then
sudo apt-get update && sudo apt-get install -y msr-tools
elif command -v pacman &>/dev/null; then
sudo pacman -S --noconfirm msr-tools
else
echo "Unsupported package manager. Please install 'msr-tools' manually."
exit 1
fi
echo "Downloading bdprochot.service..."
sudo curl -fsSL "\(REPO_URL" -o "\)SERVICE_PATH"
echo "Enabling and starting bdprochot.service..."
sudo systemctl daemon-reload
sudo systemctl enable --now bdprochot.service
echo "Done! Active MSR 0x1FC values:"
sudo rdmsr -a 0x1FC
