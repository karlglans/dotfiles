#!/usr/bin/env bash
set -e

# Claude Code installeras som fristaende binar - inget Node behovs.
if [ ! -x "$HOME/.local/bin/claude" ] && ! command -v claude >/dev/null 2>&1; then
  echo "dotfiles: installerar Claude Code..."
  curl -fsSL https://claude.ai/install.sh | bash
fi

# ~/.local/bin ligger INTE i containerns PATH (uppmatt 2026-08-11). Utan den
# har raden hittas inte binaren, och det ser ut som en misslyckad installation.
if ! grep -q '.local/bin' "$HOME/.bashrc" 2>/dev/null; then
  echo 'export PATH="$HOME/.local/bin:$PATH"' >> "$HOME/.bashrc"
fi

echo "dotfiles: klart"
