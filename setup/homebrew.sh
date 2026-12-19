#!/bin/bash
# Sourced by install.sh so subsequent installers inherit Homebrew's PATH.

install_homebrew() {
  local brew_bin brew_env profile_line
  brew_bin=$(command -v brew || true)
  if [ -z "$brew_bin" ]; then
    brew_bin=/home/linuxbrew/.linuxbrew/bin/brew
    if [ ! -x "$brew_bin" ]; then
      echo "Installing Homebrew..."
      local installer
      installer=$(curl -fsSL https://raw.githubusercontent.com/Homebrew/install/HEAD/install.sh)
      bash -c "$installer"
    fi
  fi

  brew_env=$("$brew_bin" shellenv)
  eval "$brew_env"
  printf -v profile_line 'eval "$(%q shellenv)"' "$brew_bin"
  if ! grep -Fxqs -- "$profile_line" "$HOME/.profile"; then
    printf '\n%s\n' "$profile_line" >> "$HOME/.profile"
  fi
  if brew analytics state | grep -q "enabled"; then
    brew analytics off
  fi

  mkdir -p "$HOME/.local/bin"
  export PATH="$HOME/.local/bin:$PATH"
  brew bundle --file="$1"
}
