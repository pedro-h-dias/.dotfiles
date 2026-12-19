# .dotfiles

##### Trying to reduce the time it takes to get a new machine working.

---

The scripts target **Ubuntu 24.04 LTS** (GNOME). Run them from `~/.dotfiles` in this order.

## Installation Steps

1. `scripts/01-initial-configuration.sh`: updates, build tools, Rust
2. `scripts/02-configure-ssh.sh`: GitHub SSH key and `ssh/config` link
3. `scripts/03-configure-git.sh`: git and `.gitconfig` link
4. `scripts/04-configure-work-env.sh`: VS Code, Google Cloud CLI, pgAdmin, DBeaver, Java
5. `scripts/05-configure-terminal.sh`: Alacritty, tmux and their config links
6. `scripts/06-configure-shell.sh`: zsh, oh-my-zsh, plugins, eza/bat/procs, `.zshrc` link
7. `scripts/07-configure-dev.sh`: pipx, Poetry, pyenv, nvm + Node LTS, Claude Code, Docker, Terraform, OCI CLI
8. `scripts/08-configure-misc.sh`: desktop apps (snaps) and neovim

`scripts/00-update.sh` updates everything (apt, snaps, pipx tools, pyenv, Rust, cargo tools). Run it any time.
