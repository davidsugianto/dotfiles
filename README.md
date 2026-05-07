# macOS Dotfiles

Personal development environment setup for macOS.

## Quick Start

```bash
git clone https://github.com/davidsugianto/dotfiles.git ~/dotfiles
cd ~/dotfiles
chmod +x *.sh
./install.sh
```

## What Gets Installed

### CLI Tools
- **Shell**: zsh, oh-my-zsh, powerlevel10k, starship
- **Editor**: neovim, vim
- **Terminal**: tmux, wezterm, warp
- **Search**: fzf, ripgrep, fd
- **File Management**: yazi, eza, zoxide
- **Development**: git, git-delta, jq, tree, wget, curl
- **System**: htop, btop, fastfetch, bat
- **Kubernetes**: kubectl, kind

### GUI Applications
- Visual Studio Code
- WezTerm
- Warp
- Docker Desktop
- AeroSpace (tiling window manager)
- Sketchybar (status bar)
- Google Chrome
- Brave Browser
- DuckDuckGo Browser
- Spotify
- Notion
- Claude Code
- SF Symbols

### Fonts
- JetBrains Mono Nerd Font
- Fira Code Nerd Font
- Hack Nerd Font
- Meslo LG Nerd Font
- SF Pro
- Symbols Only Nerd Font

### Version Managers
- **GVM** - Go Version Manager
- **NVM** - Node Version Manager

## Scripts

| Script | Description |
|--------|-------------|
| `install.sh` | Main installer - orchestrates all setup |
| `brew.sh` | Homebrew packages, casks, and fonts |
| `dev.sh` | Development tools (GVM, NVM, kubectl-ai) |
| `symlink.sh` | Creates symlinks for config files |
| `macos.sh` | macOS system defaults |

## Configuration Files

| Tool | Location |
|------|----------|
| Neovim | `.config/nvim/` |
| AeroSpace | `.config/aerospace/` |
| Sketchybar | `.config/sketchybar/` |
| Yazi | `.config/yazi/` |
| Bat | `.config/bat/` |
| Zsh | `.zshrc`, `.zsh/` |
| Tmux | `.tmux.conf` |
| WezTerm | `.wezterm.lua` |
| Powerlevel10k | `.p10k.zsh` |

## Post-Installation

After running `install.sh`:

1. Restart your terminal or run:
   ```bash
   source ~/.zshrc
   ```

2. Install tmux plugins:
   - Open tmux
   - Press `Ctrl-a + I` (capital I)

3. Configure prompt (optional):
   ```bash
   p10k configure
   ```

4. Start sketchybar:
   ```bash
   sketchybar --reload
   ```

## Version Manager Usage

### GVM (Go)
```bash
gvm install go1.22
gvm use go1.22 --default
```

### NVM (Node)
```bash
nvm install 20
nvm use 20
nvm install-latest-npm
```

## Manual Symlink Setup

If you skipped symlinks during install:
```bash
./symlink.sh
```

This will:
- Backup existing configs to `~/.dotfiles_backup/`
- Create symlinks to dotfiles directory

## macOS Defaults

To apply macOS system preferences:
```bash
./macos.sh
```

This configures:
- Dock (auto-hide, position, size)
- Finder (show hidden files, extensions, path bar)
- Keyboard (fast key repeat, F1-F12 as function keys)
- Trackpad (tap to click, natural scrolling)
- Security (require password after sleep)
- Mission Control (don't auto-rearrange spaces)

## Structure

```
dotfiles/
├── install.sh          # Main installer
├── brew.sh             # Homebrew packages
├── dev.sh              # Dev tools (GVM, NVM)
├── symlink.sh          # Symlink creator
├── macos.sh            # macOS defaults
├── .zshrc              # Zsh config
├── .tmux.conf          # Tmux config
├── .wezterm.lua        # WezTerm config
├── .p10.zsh            # Powerlevel10k config
├── .zsh/               # Zsh configs
│   ├── completion.zsh
│   ├── history.zsh
│   └── key-bindings.zsh
└── .config/
    ├── nvim/           # Neovim config
    ├── aerospace/      # AeroSpace config
    ├── sketchybar/     # Sketchybar config
    ├── yazi/           # Yazi config
    └── bat/            # Bat config
```

## Key Bindings

### Tmux (prefix: `Ctrl-a`)
| Key | Action |
|-----|--------|
| `|` | Split horizontal |
| `-` | Split vertical |
| `h/j/k/l` | Navigate panes |
| `r` | Reload config |
| `I` | Install plugins |

### AeroSpace
| Key | Action |
|-----|--------|
| `Alt-h/j/k/l` | Focus window |
| `Alt-Shift-h/j/k/l` | Move window |
| `Alt-1-9` | Switch workspace |
| `Alt-Shift-1-9` | Move to workspace |
| `Alt-Shift-f` | Fullscreen |

## License

MIT
