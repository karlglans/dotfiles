#!/usr/bin/env bash
# install.sh — Set up VS Code settings sync by symlinking config files
# and installing extensions listed in vscode/extensions.txt

set -euo pipefail

DOTFILES_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
VSCODE_SOURCE="$DOTFILES_DIR/vscode"

# Determine VS Code user settings directory per OS
if [[ "$OSTYPE" == "darwin"* ]]; then
  VSCODE_USER_DIR="$HOME/Library/Application Support/Code/User"
elif [[ "$OSTYPE" == "linux-gnu"* ]]; then
  VSCODE_USER_DIR="$HOME/.config/Code/User"
else
  echo "Unsupported OS: $OSTYPE" >&2
  exit 1
fi

echo "VS Code user directory: $VSCODE_USER_DIR"
mkdir -p "$VSCODE_USER_DIR"

# Symlink settings.json and keybindings.json
for file in settings.json keybindings.json; do
  target="$VSCODE_USER_DIR/$file"
  source="$VSCODE_SOURCE/$file"

  if [[ -L "$target" ]]; then
    echo "Removing existing symlink: $target"
    rm "$target"
  elif [[ -f "$target" ]]; then
    echo "Backing up existing file: $target -> $target.bak"
    mv "$target" "$target.bak"
  fi

  ln -s "$source" "$target"
  echo "Linked: $source -> $target"
done

# Install extensions
if command -v code &>/dev/null; then
  echo "Installing VS Code extensions..."
  while read -r ext; do
    echo "  Installing: $ext"
    code --install-extension "$ext" --force
  done < <(grep -v '^#' "$VSCODE_SOURCE/extensions.txt" | grep -v '^$')
  echo "Extensions installed."
else
  echo "Warning: 'code' command not found. Skipping extension installation."
  echo "Install extensions manually using:"
  echo "  cat $VSCODE_SOURCE/extensions.txt | grep -v '^#' | xargs -L 1 code --install-extension"
fi

echo "Done."
