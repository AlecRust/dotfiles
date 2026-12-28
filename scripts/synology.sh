#!/bin/sh
set -e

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

# Symlink synced app settings and scripts if present
if [ -d "$HOME/SynologyDrive/Apps/Raycast/scripts" ]; then
  find "$HOME/SynologyDrive/Apps/Raycast/scripts" -type f \( -name '*.sh' -o -name '*.applescript' \) -exec chmod u+x {} +
  symlink "$HOME/SynologyDrive/Apps/Raycast/scripts" "$HOME/raycast-scripts"
fi
if [ -d "$HOME/SynologyDrive/Apps/macbook-scripts" ]; then
  find "$HOME/SynologyDrive/Apps/macbook-scripts" -type f -name '*.sh' -exec chmod u+x {} +
  symlink "$HOME/SynologyDrive/Apps/macbook-scripts" "$HOME/scripts"
fi
if [ -d "$HOME/SynologyDrive/Apps/Warp/launch_configurations" ]; then
  symlink "$HOME/SynologyDrive/Apps/Warp/launch_configurations" "$HOME/.warp/launch_configurations"
fi
