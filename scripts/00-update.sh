#!/usr/bin/env bash
set -euo pipefail

# update google's keyring
curl -fsSL https://packages.cloud.google.com/apt/doc/apt-key.gpg | sudo gpg --yes --dearmor -o /usr/share/keyrings/cloud.google.gpg

# update system apps
sudo apt update && sudo apt upgrade -y
sudo snap refresh

# update python tools (poetry, oci-cli, ...)
pipx upgrade-all
pyenv update

# update rust
rustup update

# update apps installed with cargo, without recompiling unchanged ones
# (cargo-install-update is installed in 01-initial-configuration.sh)
if command -v cargo-install-update >/dev/null; then
  cargo install-update -a
else
  echo "cargo-install-update not found; run 'cargo install cargo-update' first" >&2
fi
