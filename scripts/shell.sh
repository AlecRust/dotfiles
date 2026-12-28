#!/bin/sh
set -e

REPO_PATH="$(cd "$(dirname "$0")/.." && pwd)"

symlink() {
  source="$1"
  target="$2"
  if [ -L "$target" ] && [ "$(readlink "$target")" = "$source" ]; then
    return
  fi
  if [ -e "$target" ] && [ ! -L "$target" ]; then
    echo "❌ Cannot symlink $source -> $target because $target already exists and is not a symlink" >&2
    return 1
  fi
  mkdir -p "$(dirname "$target")"
  ln -sfn "$source" "$target"
  echo "✅ Created symlink $source -> $target"
}

echo "==> 🔗 Setting up dotfiles and the Sublime Text theme"
mise --cd "$REPO_PATH" bootstrap --only repos,dotfiles

# Symlink synced app settings and scripts if present
if [ -d "$HOME/SynologyDrive/Apps/macbook-scripts" ]; then
  find "$HOME/SynologyDrive/Apps/macbook-scripts" -type f -name '*.sh' -exec chmod u+x {} +
  symlink "$HOME/SynologyDrive/Apps/macbook-scripts" "$HOME/scripts"
fi
if [ -d "$HOME/SynologyDrive/Apps/Warp/launch_configurations" ]; then
  symlink "$HOME/SynologyDrive/Apps/Warp/launch_configurations" "$HOME/.warp/launch_configurations"
fi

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
