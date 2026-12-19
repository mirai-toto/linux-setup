#!/bin/bash
set -e

script_dir=$(dirname "$(realpath "$0")")
dotfiles_dir="$(dirname "$(dirname "$script_dir")")/dotfiles"
if [ ! -d "$dotfiles_dir" ]; then
  echo "Cloning dotfiles..."
  git clone https://github.com/mirai-toto/dotfiles.git "$dotfiles_dir"
fi

bash "$dotfiles_dir/install.sh" || {
  install_status=$?
  echo "Dotfiles setup failed in $dotfiles_dir." >&2
  exit "$install_status"
}
