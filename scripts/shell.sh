#!/bin/sh
set -e

REPO_PATH="$(cd "$(dirname "$0")/.." && pwd)"

echo "==> 🔗 Setting up dotfiles and the Sublime Text theme"
mise --cd "$REPO_PATH" bootstrap --only repos,dotfiles

sh "$REPO_PATH/scripts/synology.sh"

if [ -z "$CI" ]; then
  echo "==> 📜 Setting Homebrew Zsh as default shell"
  mise --cd "$HOME" bootstrap user apply

  echo "==> 📜 Installing runtimes and CLI tools"
  mise --cd "$HOME" install
  mise --cd "$HOME" current
fi

# Notify if .extra file is missing
if [ ! -f "$HOME/.extra" ]; then
  echo "==> ℹ️ Optionally create ~/.extra file to store e.g. non-repo environment variables"
fi
