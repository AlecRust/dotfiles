# shellcheck disable=SC2148,SC1091

# https://consoledonottrack.com/
export DO_NOT_TRACK=1

# Add timestamp display to `history` command
export HIST_STAMPS="dd.mm.yyyy"

# Set VS Code as the default editor
export EDITOR="code --wait"

# Change lsd "overly permissive permissions" indicator to be more readable
export LS_COLORS="$LS_COLORS:ow=30;101:"

# Stop mas from triggering Spotlight re-indexing
export MAS_NO_AUTO_INDEX=1

# Deduplicate PATH entries and extend PATH
typeset -U PATH
export PATH="$HOMEBREW_PREFIX/opt/libpq/bin:$PATH"

# Load Antidote and plugins
source "$HOMEBREW_PREFIX/opt/antidote/share/antidote/antidote.zsh"
antidote load

# Source additional files last to override any plugins
[[ -f $HOME/.aliases ]] && source "$HOME/.aliases"
[[ -f $HOME/.extra ]] && source "$HOME/.extra"
