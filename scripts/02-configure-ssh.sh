#!/usr/bin/env bash
set -euo pipefail

# install ssh
if ! dpkg -s openssh-client >/dev/null 2>&1; then
    sudo apt install openssh-client -y
fi

# generate new ssh keys
# --- interactive: ssh-keygen prompts for a passphrase ---
if [ ! -f ~/.ssh/github ]; then
        echo no github ssh-keys found, creating new ones
        mkdir -p ~/.ssh
        cd ~/.ssh
        ssh-keygen -t ed25519 -f "github" -C "pdcmpa@gmail.com"
        cd
fi

# create link to host config file
ln -sf ~/.dotfiles/ssh/config ~/.ssh/config

# add ssh-key to the ssh-agent
eval "$(ssh-agent -s)"
ssh-add ~/.ssh/github

# register the public key with GitHub via the gh CLI
# install gh from GitHub's official apt repo if it isn't already present
# https://github.com/cli/cli/blob/trunk/docs/install_linux.md
if ! command -v gh >/dev/null; then
  sudo install -m 0755 -d /etc/apt/keyrings
  curl -fsSL https://cli.github.com/packages/githubcli-archive-keyring.gpg \
    | sudo gpg --yes --dearmor -o /etc/apt/keyrings/githubcli-archive-keyring.gpg
  sudo chmod go+r /etc/apt/keyrings/githubcli-archive-keyring.gpg
  echo "deb [arch=$(dpkg --print-architecture) signed-by=/etc/apt/keyrings/githubcli-archive-keyring.gpg] https://cli.github.com/packages stable main" \
    | sudo tee /etc/apt/sources.list.d/github-cli.list > /dev/null
  sudo apt update
  sudo apt install -y gh
fi

# authenticate (interactive, one time) and upload the key
# --- interactive: 'gh auth login' opens a browser / device-code flow ---
gh auth status >/dev/null 2>&1 || gh auth login
if gh ssh-key list 2>/dev/null | grep -qFf <(awk '{print $2}' ~/.ssh/github.pub); then
  echo "github ssh key already registered on your account"
else
  gh ssh-key add ~/.ssh/github.pub --title "$(hostname)-github"
fi
