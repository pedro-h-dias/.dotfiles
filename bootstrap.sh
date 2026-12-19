#!/usr/bin/env bash
#
# bootstrap.sh - set up a fresh Ubuntu 24.04 (GNOME) machine by running the
# numbered scripts in scripts/ in order (01..08). Run this from ~/.dotfiles:
#
#   bash bootstrap.sh
#
# 00-update.sh is intentionally NOT run here -- it is the recurring updater, run
# it any time after the initial setup.
#
# Some steps pause for input (they are labelled "interactive" in their scripts):
#   02 - ssh-keygen passphrase, then add the printed key to GitHub
#   04 - gcloud init (login / project selection)
#   05 - chsh password (via 06), default terminal selection
#   06 - chsh password
set -euo pipefail

DOTFILES_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
cd "$DOTFILES_DIR"

steps=(
  "scripts/01-initial-configuration.sh"
  "scripts/02-configure-ssh.sh"
  "scripts/03-configure-git.sh"
  "scripts/04-configure-work-env.sh"
  "scripts/05-configure-terminal.sh"
  "scripts/06-configure-shell.sh"
  "scripts/07-configure-dev.sh"
  "scripts/08-configure-misc.sh"
)

for step in "${steps[@]}"; do
  echo
  echo "=============================================================="
  echo ">>> Running $step"
  echo "=============================================================="
  bash "$step"
done

echo
echo "All setup scripts completed."
echo "Reminders:"
echo "  - Add ~/.ssh/github.pub to https://github.com/settings/keys (see step 02 output)."
echo "  - Log out and back in for the zsh shell and docker group to take effect."
