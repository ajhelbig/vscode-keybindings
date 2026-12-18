#!/usr/bin/env bash
# Symlink this repo's keybindings.json into VS Code's user config.
# Any existing keybindings.json is backed up first.
set -euo pipefail

REPO_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
SOURCE="$REPO_DIR/keybindings.json"

case "$(uname -s)" in
  Darwin) TARGET_DIR="$HOME/Library/Application Support/Code/User" ;;
  Linux)  TARGET_DIR="${XDG_CONFIG_HOME:-$HOME/.config}/Code/User" ;;
  *) echo "Unsupported OS: $(uname -s)" >&2; exit 1 ;;
esac

TARGET="$TARGET_DIR/keybindings.json"

mkdir -p "$TARGET_DIR"

if [ -L "$TARGET" ] && [ "$(readlink "$TARGET")" = "$SOURCE" ]; then
  echo "Already linked: $TARGET -> $SOURCE"
  exit 0
fi

if [ -e "$TARGET" ] || [ -L "$TARGET" ]; then
  BACKUP="$TARGET.backup.$(date +%Y%m%d%H%M%S)"
  mv "$TARGET" "$BACKUP"
  echo "Backed up existing file to: $BACKUP"
fi

ln -s "$SOURCE" "$TARGET"
echo "Linked: $TARGET -> $SOURCE"
