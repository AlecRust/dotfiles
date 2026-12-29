# dotfiles [![CI](https://github.com/AlecRust/dotfiles/actions/workflows/ci.yml/badge.svg)](https://github.com/AlecRust/dotfiles/actions/workflows/ci.yml)

My macOS setup.

## Install

1. In Finder press <kbd>cmd</kbd> + <kbd>shift</kbd> + <kbd>.</kbd> to show hidden files then restore [backup files](#backup-files) (optional)

2. Install [Homebrew](https://brew.sh/)

3. Clone to a suitable location (if not restored from backup):

    ```sh
    git clone https://github.com/AlecRust/dotfiles ~/projects/personal/dotfiles
    ```

4. Install the Homebrew bundle and bootstrap the Mac

    ```sh
    cd ~/projects/personal/dotfiles
    brew bundle install --no-upgrade
    mise trust
    mise bootstrap
    ```

5. Restart the Mac and complete the [manual steps](#manual-steps)

Use `~/.extra` for machine-specific shell settings and `~/.gitconfig.local` for Git overrides such as your email address or signing key. Both files are optional.

Run `mise dot apply` from this checkout to refresh just the dotfile links.
`mise bootstrap` also runs the Synology and macOS scripts each time.

### Manual Steps

1. Modify macOS settings

    - In Finder sidebar enable home directory and device name item, disable Tags and add `~/projects` to Favorites
    - Map <kbd>⇪</kbd> key to <kbd>Ctrl</kbd> at `Keyboard > Keyboard Shortcuts > Modifier Keys`
    - Enable "Remote Login" in `Sharing` for SSH access
    - Search for and add printer in "Printers & Scanners"

2. Set up remote connections

    - Set up GitHub connection with `gh auth login`
    - In 1Password Developer settings, enable CLI integration, SSH Agent and MCP integration
    - Check that 1Password’s `Git signing` key is listed under [GitHub signing keys](https://github.com/settings/keys)
    - Copy SSH keys from each machine on local network with `ssh-copy-id`

3. Set up other apps

    - If Synology Drive was still syncing during setup, run `~/projects/personal/dotfiles/scripts/synology.sh` once it finishes
    - Import Raycast settings from `~/SynologyDrive/Apps/Raycast`
    - Disable "Hardware Media Key Handling" at `helium://flags`
    - Enable "Show features for web developers" at `Safari > Settings > Advanced`
    - Sourcetree
        - General: Disable modifying of global `.gitconfig`
        - General: Set terminal app to Warp
        - General: Enable "Open links on GitHub.com with Sourcetree"
        - Diff: Set font to FiraCode Nerd Font 12pt
        - Diff: Set diff tool to Kaleidoscope
        - Diff: Remove `Gemfile.lock` from "Ignore File Patterns"
        - Git: Click "Use System Git" and select `/opt/homebrew/bin/git`
        - Git: Enable "Use rebase instead of merge by default for tracked branches"
        - Advanced: Enable "Allow force push"
    - Kaleidoscope
        - Set font to FiraCode Nerd Font 12pt
        - Set terminal app to Warp

### Backup Files

Backup these files/folders from old machine and restore on new machine:

- `~/.config`
- `~/.extra`
- `~/.gitconfig.local`
- `~/.ssh`
- `~/.zsh_history`
- `~/docker`
- `~/Downloads`
- `~/Desktop`
- `~/SynologyDrive`
- `~/projects`
- [Exported](https://localwp.com/help-docs/getting-started/how-to-export-a-wordpress-site-on-local/) Local sites
