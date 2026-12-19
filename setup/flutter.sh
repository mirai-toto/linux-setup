#!/bin/bash
set -e

flutter_dir="$HOME/.local/share/flutter"
if [ ! -d "$flutter_dir" ]; then
  mkdir -p "$(dirname "$flutter_dir")"
  git clone --branch stable --depth 1 https://github.com/flutter/flutter.git "$flutter_dir"
fi
