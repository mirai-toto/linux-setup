#!/bin/bash
set -e

if [ -z "${WSL_DISTRO_NAME:-}" ]; then
  echo "Not running inside WSL. Skipping Windows Terminal setup."
  exit 0
fi

SCRIPT_DIR=$(dirname "$(realpath "$0")")
wt_settings_dir="$HOME/.local/src/wt-settings"
echo "Installing wt-settings..."
if [ ! -d "$wt_settings_dir" ]; then
  mkdir -p "$(dirname "$wt_settings_dir")"
  git clone https://github.com/mirai-toto/wt-settings.git "$wt_settings_dir"
else
  echo "wt-settings already cloned."
fi
uv tool install -e "$wt_settings_dir"
export PATH="$HOME/.local/bin:$PATH"

echo "Importing Windows Terminal themes..."
for theme_file in "$SCRIPT_DIR/../themes/"*.json; do
  [ -f "$theme_file" ] || continue
  wts scheme add "$theme_file"
done

echo "Configuring Windows Terminal profile '$WSL_DISTRO_NAME'..."
wts --install-completion
wts profile font "$WSL_DISTRO_NAME" --face "DroidSansM Nerd Font Mono"
wts profile opacity "$WSL_DISTRO_NAME" 80 --acrylic
wts profile bell "$WSL_DISTRO_NAME" --disable
wts profile window "$WSL_DISTRO_NAME" --scrollbar hidden
wts scheme apply "$WSL_DISTRO_NAME" "Dark+"
