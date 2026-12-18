#!/usr/bin/env bash
# Undo install.sh: remove the symlink and restore the most recent backup.
set -euo pipefail

REPO_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
SOURCE="$REPO_DIR/keybindings.json"

case "$(uname -s)" in
  Darwin) TARGET_DIR="$HOME/Library/Application Support/Code/User" ;;
  Linux)  TARGET_DIR="${XDG_CONFIG_HOME:-$HOME/.config}/Code/User" ;;
  *) echo "Unsupported OS: $(uname -s)" >&2; exit 1 ;;
esac

TARGET="$TARGET_DIR/keybindings.json"

# Only touch the file if it's our symlink.
if [ -L "$TARGET" ] && [ "$(readlink "$TARGET")" = "$SOURCE" ]; then
  rm "$TARGET"
  echo "Removed symlink: $TARGET"
elif [ -e "$TARGET" ] || [ -L "$TARGET" ]; then
  echo "$TARGET is not linked to this repo; leaving it alone." >&2
  exit 1
else
  echo "No keybindings.json installed; nothing to remove."
fi

# Restore the newest backup (timestamped names sort chronologically).
shopt -s nullglob
BACKUPS=("$TARGET".backup.*)
shopt -u nullglob

if [ ${#BACKUPS[@]} -eq 0 ]; then
  echo "No backup found; VS Code will use its default keybindings."
  exit 0
fi

LATEST="${BACKUPS[${#BACKUPS[@]}-1]}"
mv "$LATEST" "$TARGET"
echo "Restored backup: $LATEST -> $TARGET"

if [ ${#BACKUPS[@]} -gt 1 ]; then
  echo "Older backups left in place:"
  printf '  %s\n' "${BACKUPS[@]:0:${#BACKUPS[@]}-1}"
fi
