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

# manual step: register the public key with GitHub
echo ">>> Add this public key to https://github.com/settings/keys :"
cat ~/.ssh/github.pub
