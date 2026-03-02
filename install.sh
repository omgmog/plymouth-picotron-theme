#!/usr/bin/env bash
set -e

THEME_NAME="picotron"
THEME_DIR="/usr/share/plymouth/themes/$THEME_NAME"
SCRIPT_DIR="$(cd "$(dirname "$0")" && pwd)"

echo "Installing dependencies..."
sudo apt install -y plymouth

echo "Installing theme..."
sudo mkdir -p "$THEME_DIR"
sudo cp "$SCRIPT_DIR/picotron.plymouth" \
        "$SCRIPT_DIR/picotron.script" \
        "$SCRIPT_DIR/frames"/frame*.png \
        "$THEME_DIR/"

echo "Setting as default..."
sudo plymouth-set-default-theme "$THEME_NAME"
sudo update-initramfs -u

echo ""
echo "Done. Add the following to /etc/default/grub then run: sudo update-grub"
echo ""
echo "  GRUB_TIMEOUT=0"
echo "  GRUB_TIMEOUT_STYLE=hidden"
echo "  GRUB_CMDLINE_LINUX_DEFAULT=\"quiet splash\""
