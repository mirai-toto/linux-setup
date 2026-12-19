#!/bin/bash

install_base_deps() {
  echo "Installing base dependencies (Fedora/RHEL)..."
  sudo dnf upgrade -y
  sudo dnf install -y git curl file procps-ng gnome-keyring
}

install_build_deps() {
  echo "Installing build tools (Fedora/RHEL)..."
  sudo dnf group install -y development-tools
  sudo dnf install -y pkgconfig openssl-devel
}

configure_locale() {
  echo "Configuring locale (Fedora/RHEL)..."
  if ! locale -a 2>/dev/null | grep -q "en_US.utf8"; then
    sudo dnf install -y glibc-langpack-en
    if [ -d /run/systemd/system ]; then
      sudo localectl set-locale LANG=en_US.UTF-8
      echo "Locale en_US.UTF-8 configured successfully."
    else
      echo "Locale en_US.UTF-8 installed; systemd is not running."
    fi
  else
    echo "Locale en_US.UTF-8 is already configured."
  fi
}
