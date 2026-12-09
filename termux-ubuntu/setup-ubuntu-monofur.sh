#!/usr/bin/env bash
set -e

echo "==> Updating Termux packages..."
pkg update -y && pkg upgrade -y

echo "==> Installing required Termux tools..."
pkg install -y proot-distro wget unzip

echo "==> Installing Monofur Nerd Font for Termux..."
mkdir -p ~/.termux ~/monofur-tmp
wget -q --show-progress -O ~/monofur-tmp/Monofur.zip \
  https://github.com/ryanoasis/nerd-fonts/releases/latest/download/Monofur.zip
unzip -qo ~/monofur-tmp/Monofur.zip -d ~/monofur-tmp/extracted
cp ~/monofur-tmp/extracted/MonofurNerdFontMono-Regular.ttf ~/.termux/font.ttf
rm -rf ~/monofur-tmp
termux-reload-settings

echo "==> Installing Ubuntu via proot-distro..."
if ! proot-distro list | grep -q "ubuntu.*installed"; then
  proot-distro install ubuntu
fi

echo "==> Updating Ubuntu and installing basic CLI tools..."
proot-distro login ubuntu -- bash -c "
  set -e
  apt update -y && apt upgrade -y
  apt install -y sudo curl wget git nano
"

echo "==> Setup complete. Entering Ubuntu..."
exec proot-distro login ubuntu
