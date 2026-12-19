#!/usr/bin/env bash
set -euo pipefail

# install pipx (isolated installs for python cli tools)
sudo apt install -y pipx
pipx ensurepath
export PATH="$HOME/.local/bin:$PATH"

# install python package manager
pipx install poetry

# add keyrings
pipx inject poetry keyrings.google-artifactregistry-auth

# install python version manager
curl https://pyenv.run | bash

# install dependencies for building python versions
# https://github.com/pyenv/pyenv/wiki#suggested-build-environment
# (build-essential and curl are installed in 01-initial-configuration.sh)
sudo apt install -y libssl-dev zlib1g-dev \
  libbz2-dev libreadline-dev libsqlite3-dev \
  libncurses-dev xz-utils tk-dev libxml2-dev \
  libxmlsec1-dev libffi-dev liblzma-dev

# install node version manager and the current LTS node.js
# (the nvm loader lines are already in .zshrc, so the installer must not edit it)
curl -o- https://raw.githubusercontent.com/nvm-sh/nvm/v0.42.0/install.sh | PROFILE=/dev/null bash
export NVM_DIR="$HOME/.nvm"
. "$NVM_DIR/nvm.sh"
nvm install --lts

# install claude code
curl -fsSL https://claude.ai/install.sh | bash

# install docker
sudo install -m 0755 -d /etc/apt/keyrings
curl -fsSL https://download.docker.com/linux/ubuntu/gpg | sudo gpg --yes --dearmor -o /etc/apt/keyrings/docker.gpg
echo \
  "deb [arch=$(dpkg --print-architecture) signed-by=/etc/apt/keyrings/docker.gpg] https://download.docker.com/linux/ubuntu \
  $(lsb_release -cs) stable" | sudo tee /etc/apt/sources.list.d/docker.list > /dev/null
sudo apt update
sudo apt install -y docker-ce docker-ce-cli containerd.io docker-buildx-plugin docker-compose-plugin

# TODO: Run the Docker daemon as a non-root user (Rootless mode)
# BODY: https://docs.docker.com/engine/security/rootless/
# post install steps for docker (idempotent: the docker package may already
# create the group). NOTE: do NOT run `newgrp docker` here -- it replaces the
# current shell and would abort the rest of this script (terraform, oci). Group
# membership takes effect on next login instead.
getent group docker >/dev/null || sudo groupadd docker
sudo usermod -aG docker "$USER"
echo ">>> Log out and back in (or run 'newgrp docker') to use docker without sudo."

# install terraform
curl -fsSl https://apt.releases.hashicorp.com/gpg | sudo gpg --dearmor -o /usr/share/keyrings/hashicorp-archive-keyring.gpg
echo \
  "deb [signed-by=/usr/share/keyrings/hashicorp-archive-keyring.gpg] https://apt.releases.hashicorp.com \
  $(lsb_release -cs) main" | sudo tee /etc/apt/sources.list.d/hashicorp.list
sudo apt update
sudo apt install -y terraform
terraform -install-autocomplete

# install Oracle Cloud Infrastructure CLI
pipx install oci-cli

# configure terraform and oci
# https://docs.oracle.com/en-us/iaas/developer-tutorials/tutorials/tf-provider/01-summary.htm
if [ ! -f $HOME/.oci/oci-key.pem ]; then
  mkdir -p $HOME/.oci
  openssl genrsa -out $HOME/.oci/oci-key.pem 2048
  chmod 600 $HOME/.oci/oci-key.pem
  openssl rsa -pubout -in $HOME/.oci/oci-key.pem -out $HOME/.oci/oci-key_public.pem
fi
