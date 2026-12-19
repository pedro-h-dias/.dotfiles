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

# update apps installed with cargo
cargo install alacritty eza procs bat
