# .dotfiles

##### Trying to reduce the time it takes to get a new machine working.

---

The scripts target **Ubuntu 24.04 LTS** (GNOME).

## Prerequisites

```sh
git clone git@github.com:<you>/dotfiles.git ~/.dotfiles   # or https:// on a fresh box
cd ~/.dotfiles
```

## Installation

Run everything in order with the orchestrator:

```sh
bash bootstrap.sh
```

This runs steps 1-8 below. A few steps pause for input:

- **Step 2** – `ssh-keygen` asks for a passphrase, then prints your public key.
  Add it to <https://github.com/settings/keys> before pushing.
- **Step 4** – `gcloud init` prompts for login and project selection.
- **Steps 5/6** – `chsh` asks for your password; step 5 asks you to pick the
  default terminal emulator.

After it finishes, **log out and back in** so the zsh login shell and the
`docker` group membership take effect.

You can also run any script on its own.

### Installation Steps

1. `scripts/01-initial-configuration.sh`: updates, build tools, Rust (+ cargo-update)
2. `scripts/02-configure-ssh.sh`: GitHub SSH key and `ssh/config` link
3. `scripts/03-configure-git.sh`: git and `.gitconfig` link
4. `scripts/04-configure-work-env.sh`: VS Code, Google Cloud CLI, pgAdmin, DBeaver, Java
5. `scripts/05-configure-terminal.sh`: Alacritty, tmux and their config links
6. `scripts/06-configure-shell.sh`: zsh, oh-my-zsh, plugins, eza/bat/procs, `.zshrc` link
7. `scripts/07-configure-dev.sh`: pipx, Poetry, pyenv, nvm + Node LTS, Claude Code, Docker, Terraform, OCI CLI
8. `scripts/08-configure-misc.sh`: desktop apps (snaps) and neovim

## Updating

`scripts/00-update.sh` updates everything (apt, snaps, pipx tools, pyenv, Rust,
and cargo tools via `cargo install-update`). Run it any time. It is **not** part
of `bootstrap.sh`.

## Still TODO (optional)

- Nerd Fonts install (commented out in step 6). Not required — `alacritty.toml`
  does not pin a font family, so it uses the system default monospace.
- neovim configuration (step 8 installs the binary only).
