#!/bin/bash
set -e

SCRIPT_DIR=$(dirname "$(realpath "$0")")
browser_tools_dir="$(dirname "$(dirname "$SCRIPT_DIR")")/browser-tools"
echo "Installing browser-tools..."
if [ ! -d "$browser_tools_dir" ]; then
  git clone https://github.com/mirai-toto/browser-tools.git "$browser_tools_dir"
else
  echo "browser-tools already cloned."
fi

browsers=playwright
if [ -n "${WSL_DISTRO_NAME:-}" ]; then
  browsers=both
fi
bash "$browser_tools_dir/install.sh" --non-interactive --client both --browser "$browsers"
