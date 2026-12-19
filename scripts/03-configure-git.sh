#!/usr/bin/env bash
set -euo pipefail

# install git
if ! which git >/dev/null; then
	sudo apt install git -y
fi

# create link to git config
ln -sf ~/.dotfiles/.gitconfig ~/.gitconfig
