# vscode-keybindings

My VS Code keyboard shortcuts.

## Install

```sh
git clone <this-repo> ~/Code/vscode-keybindings
cd ~/Code/vscode-keybindings
./install.sh
```

`install.sh` symlinks `keybindings.json` into VS Code's user config folder (macOS or Linux). If a `keybindings.json` already exists there, it is first renamed to `keybindings.json.backup.<timestamp>`. Running it again is safe.

Because the file is a symlink, edits made in VS Code (Keyboard Shortcuts UI or JSON) land directly in this repo — just commit them.

## Uninstall

```sh
./uninstall.sh
```

Removes the symlink (only if it points at this repo) and restores the most recent `keybindings.json.backup.*`. With no backup, VS Code falls back to its default keybindings.

## Shortcuts

| Key | Where | Action |
|---|---|---|
| Cmd+H / Cmd+L | Editor | Previous / next tab |
| Cmd+E | Anywhere | Focus file explorer |
| j / k | Explorer | Move down / up |
| i / o | Explorer | step Into directory / step Out of directory |
| Enter | Explorer | Open file and focus editor (toggles folders) |
| r | Explorer | Rename file/folder |
| Cmd+F | Outside editor | Focus the editor (in-editor Cmd+F is still Find) |
| Cmd+T | Editor or explorer | Focus terminal (creates one if needed) |
| Cmd+N | Terminal | New terminal |
| Cmd+J / Cmd+K | Terminal | Next / previous terminal |
| Cmd+X | Terminal | Close current terminal |
| Cmd+X | Editor | Close current file (use Vim `dd` to cut) |
| Shift+Enter | Terminal | Insert newline |
