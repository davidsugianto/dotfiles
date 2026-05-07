# CLAUDE.md

This file provides guidance to Claude Code (claude.ai/code) when working with code in this repository.

## Repository Purpose

Personal macOS dotfiles for development environment setup. The repository provides automated installation and configuration of shell, editor, terminal, and window management tools.

## Installation

```bash
chmod +x *.sh
./install.sh
```

The install script orchestrates multiple setup scripts in order:
1. `brew.sh` - Homebrew packages (CLI tools, GUI apps, fonts)
2. `dev.sh` - Development tools (GVM, Opencode)
3. `symlink.sh` - Symlinks dotfiles to home directory
4. `macos.sh` - macOS system preferences (optional, may not exist)

## Key Configuration Files

| Tool | Config Location |
|------|-----------------|
| Neovim | `.config/nvim/` - lazy.nvim plugin manager, config under `lua/idiots/` |
| AeroSpace | `.config/aerospace/aerospace.toml` - tiling window manager |
| tmux | `.tmux.conf` - prefix is `Ctrl-a`, uses tpm for plugins |
| WezTerm | `.wezterm.lua` - terminal emulator |
| zsh | `.zshrc` - oh-my-zsh with powerlevel10k theme |
| yazi | `.config/yazi/` - terminal file manager |

## Neovim Structure

- `init.lua` - entry point, loads core and lazy
- `lua/idiots/core/` - core settings (options, keymaps)
- `lua/idiots/plugins/` - plugin specifications (lazy.nvim format)
- `lua/idiots/plugins/lsp/` - LSP configuration (mason, lspconfig)

Plugins are auto-installed on first launch via lazy.nvim bootstrap.

## AeroSpace Workspace Assignments

Apps are auto-assigned to workspaces:
- T: WezTerm
- B: Arc Browser
- S: Spotify
- V: VS Code
- G: Chrome
- Q: Brave

## tmux Plugin Management

Plugins are managed by tpm. Install plugins with `prefix + I` (capital I) inside tmux. The plugin directory is `~/.tmux/plugins/`.
