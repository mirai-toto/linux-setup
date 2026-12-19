#!/bin/bash

set -eo pipefail
SCRIPT_DIR=$(dirname "$(realpath "$0")")
SETUP_DIR="$SCRIPT_DIR/setup"

source "$SCRIPT_DIR/distro/detect.sh"

DISTRO_SCRIPT="$SCRIPT_DIR/distro/${DISTRO_ID}/setup.sh"
if [ -f "$DISTRO_SCRIPT" ]; then
  source "$DISTRO_SCRIPT"
  install_base_deps
  install_build_deps
  configure_locale
else
  echo "Unsupported distro: '${DISTRO_ID}'. Skipping distro-specific setup."
fi

source "$SETUP_DIR/homebrew.sh"
install_homebrew "$SCRIPT_DIR/Brewfile"
bash "$SETUP_DIR/cargo.sh"
npm install -g @commitlint/config-conventional
bash "$SETUP_DIR/flutter.sh"
bash "$SETUP_DIR/dotfiles.sh"
bash "$SETUP_DIR/opencode.sh"
bash "$SETUP_DIR/tmux.sh"
bash "$SETUP_DIR/host.sh"
bash "$SETUP_DIR/browser-tools.sh"
bash "$SETUP_DIR/windows-terminal.sh"

echo "Setup complete."
if [ -n "${WSL_DISTRO_NAME:-}" ]; then
  echo -e "\033[33mTo use Windows Chrome tabs, install the Playwright Chrome extension and approve access when connecting.\033[0m"
fi
echo -e "\033[31mTo apply the changes:\033[0m"
echo "- Close and reopen your terminal."
