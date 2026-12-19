#!/usr/bin/env bash
set -euo pipefail

# install zsh
sudo apt install zsh -y
# run chsh as root to avoid the interactive password prompt
sudo chsh -s "$(which zsh)" "$USER"

# install oh-my-zsh
# RUNZSH=no stops the installer from exec'ing a new zsh at the end (which would
# abort the rest of this script); CHSH=no because we already ran chsh above.
# --keep-zshrc / --unattended leave our symlinked .zshrc alone.
RUNZSH=no CHSH=no sh -c "$(curl -fsSL https://raw.githubusercontent.com/ohmyzsh/ohmyzsh/master/tools/install.sh)" "" --unattended --keep-zshrc

# install zsh plugins (idempotent: skip clone if already present)
ZSH_CUSTOM="${ZSH_CUSTOM:-$HOME/.oh-my-zsh/custom}"
for repo in zsh-users/zsh-autosuggestions zsh-users/zsh-completions zsh-users/zsh-syntax-highlighting; do
  dest="$ZSH_CUSTOM/plugins/${repo##*/}"
  [ -d "$dest" ] || git clone "https://github.com/$repo" "$dest"
done

# install rust tools
cargo install eza bat procs

# TODO: configure nerd-fonts
# # install nerd-fonts
# mkdir -p ~/.local/share/fonts/

# cd /tmp
# wget https://github.com/ryanoasis/nerd-fonts/releases/latest/download/Ubuntu.zip
# wget https://github.com/ryanoasis/nerd-fonts/releases/latest/download/UbuntuMono.zip

# unzip Ubuntu.zip -d ./Ubuntu
# cp ./Ubuntu/*.ttf ~/.local/share/fonts/

# unzip UbuntuMono.zip -d ./UbuntuMono
# cp UbuntuMono/*.ttf ~/.local/share/fonts/

# fc-cache -fv

# link .zshrc
ln -sf ~/.dotfiles/.zshrc ~/.zshrc