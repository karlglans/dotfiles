# dotfiles

Personal dotfiles for syncing development environment configuration across machines.

## VS Code Settings Sync

This repository includes VS Code configuration files under the `vscode/` directory:

| File | Description |
|------|-------------|
| `vscode/settings.json` | Editor preferences and workspace settings |
| `vscode/keybindings.json` | Custom keyboard shortcuts |
| `vscode/extensions.txt` | List of recommended extensions |

### Setup

Run the install script to symlink the VS Code config files into the correct location for your OS and install extensions:

```bash
./install.sh
```

The script will:
1. Symlink `settings.json` and `keybindings.json` into the VS Code user config directory
   - **macOS**: `~/Library/Application Support/Code/User/`
   - **Linux**: `~/.config/Code/User/`
2. Install all extensions listed in `vscode/extensions.txt` (requires the `code` CLI)

### Manually installing extensions

```bash
cat vscode/extensions.txt | grep -v '^#' | xargs -L 1 code --install-extension
```