#!/bin/sh
set -e

REPO_PATH="$(cd "$(dirname "$0")/.." && pwd)"

echo "==> 📜 Changing macOS settings"

# Set computer name so alecs-macbook.local is a hostname
sudo scutil --set ComputerName "Alec's MacBook"
sudo scutil --set HostName "alecs-macbook"
sudo scutil --set LocalHostName "alecs-macbook"
sudo defaults write /Library/Preferences/SystemConfiguration/com.apple.smb.server NetBIOSName -string "alecs-macbook"

mise --cd "$REPO_PATH" bootstrap --only files,macos-defaults

echo "==> 📜 Removing apps from Dock"

for app in "App Store" Apps Calendar Contacts FaceTime Freeform Keynote Mail Maps \
  Music News Notes Numbers Pages Photos Podcasts Safari TV; do
  dockutil --remove "$app" --no-restart || true
done

echo "==> 📜 Setting default file extension associations"

infat --config "$HOME/.config/infat/config.toml"

echo "==> 📜 Setting dark system appearance"

dark-mode on

# Restart affected apps so settings take effect immediately
killall Dock Finder SystemUIServer || true
