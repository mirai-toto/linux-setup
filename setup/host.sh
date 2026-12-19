#!/bin/bash
set -eo pipefail

configure_login_shell() {
  local brew_prefix zsh_path user account
  brew_prefix=$(brew --prefix)
  zsh_path="$brew_prefix/bin/zsh"
  if [ ! -x "$zsh_path" ]; then
    echo "Homebrew's Zsh is missing or not executable: $zsh_path" >&2
    return 1
  fi
  user=$(id -un)
  account=$(getent passwd "$user")
  if [ "${account##*:}" = "$zsh_path" ]; then
    return 0
  fi
  if ! grep -Fxq -- "$zsh_path" /etc/shells; then
    printf '%s\n' "$zsh_path" | sudo tee -a /etc/shells
  fi
  echo "Changing default shell to Homebrew's Zsh..."
  sudo chsh -s "$zsh_path" "$user"
}

configure_login_shell

if grep -qi microsoft /proc/version && grep -qs '^PATH=' /etc/environment; then
  echo "Removing static PATH from /etc/environment (restores WSL Windows path injection)..."
  sudo sed -i '/^PATH=/d' /etc/environment
fi
