#!/usr/bin/env bash
set -euo pipefail

# install alacritty build dependencies
# (cmake and pkg-config are installed in 01-initial-configuration.sh)
sudo apt install -y libfreetype6-dev libfontconfig1-dev libxcb-xfixes0-dev libxkbcommon-dev python3
if ! which alacritty >/dev/null; then
  cargo install alacritty
fi

# create link to alacritty configs
if [ ! -d ~/.config/alacritty ]; then
  mkdir -p ~/.config/alacritty
fi
ln -sf ~/.dotfiles/alacritty.toml ~/.config/alacritty/

# set alacritty as default terminal
sudo update-alternatives --install /usr/bin/x-terminal-emulator x-terminal-emulator "$HOME/.cargo/bin/alacritty" 50
# --- interactive: prompts you to pick the default terminal emulator ---
sudo update-alternatives --config x-terminal-emulator

# create desktop entry for alacritty
rm -rf alacritty
git clone https://github.com/alacritty/alacritty.git
pushd alacritty
sudo cp extra/logo/alacritty-term.svg /usr/share/pixmaps/Alacritty.svg
sudo desktop-file-install extra/linux/Alacritty.desktop
sudo update-desktop-database
popd
rm -rf alacritty

# install tmux
if ! which tmux >/dev/null; then
  sudo apt install -y tmux
fi

# create link to tmux configs
ln -sf ~/.dotfiles/.tmux.conf ~/.tmux.conf
