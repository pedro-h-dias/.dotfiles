#!/usr/bin/env bash
set -euo pipefail

# cd into ~
cd

# update all packages
sudo apt update && sudo apt upgrade -y
sudo snap refresh

# install essential tools
sudo apt install build-essential cmake pkg-config libfontconfig-dev -y

# install programming tools
sudo apt install curl -y
curl --proto '=https' --tlsv1.2 -sSf https://sh.rustup.rs | sh -s -- -y
source "$HOME/.cargo/env"
# node.js is installed with nvm in 07-configure-dev.sh

# cargo-update powers 'cargo install-update -a' in 00-update.sh
cargo install cargo-update

# clean packages
sudo apt autoremove -y
