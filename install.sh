#!/bin/bash

# Enable strict mode for better error handling
set -euo pipefail

# Colors for output
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
BLUE='\033[0;34m'
NC='\033[0m'

# Logging functions
print_status() { echo -e "${GREEN}[INFO]${NC} $1"; }
print_warning() { echo -e "${YELLOW}[WARNING]${NC} $1"; }
print_error() { echo -e "${RED}[ERROR]${NC} $1"; }
print_step() { echo -e "${BLUE}[STEP]${NC} $1"; }

# Error handler
error_handler() {
    print_error "Script failed at line $1"
    exit 1
}
trap 'error_handler $LINENO' ERR

# Ask function for optional steps
ask() {
    local prompt="$1"
    local default="${2:-n}"
    local response

    if [[ "$default" == "y" ]]; then
        prompt="$prompt [Y/n]: "
    else
        prompt="$prompt [y/N]: "
    fi

    read -r -p "$prompt" response
    response=${response:-$default}
    [[ "$response" =~ ^[Yy]$ ]]
}

# Script directory
DOTFILES_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

# Check if running on macOS
if [[ "$OSTYPE" != "darwin"* ]]; then
    print_error "This script is intended for macOS only"
    exit 1
fi

print_status "Starting dotfiles installation..."
echo ""

# =============================================================================
# Step 1: Xcode Command Line Tools
# =============================================================================

if ! command -v git &> /dev/null; then
    print_step "Installing Xcode Command Line Tools..."
    xcode-select --install 2>/dev/null || true
    read -p "Press Enter after Xcode Command Line Tools installation is complete..."
fi

# =============================================================================
# Step 2: Homebrew
# =============================================================================

if ! command -v brew &> /dev/null; then
    print_step "Installing Homebrew..."
    /bin/bash -c "$(curl -fsSL https://raw.githubusercontent.com/Homebrew/install/HEAD/install.sh)"

    # Add Homebrew to PATH for Apple Silicon Macs
    if [[ $(uname -m) == "arm64" ]]; then
        echo 'eval "$(/opt/homebrew/bin/brew shellenv)"' >> ~/.zprofile
        eval "$(/opt/homebrew/bin/brew shellenv)"
    fi
fi

# =============================================================================
# Step 3: Homebrew packages
# =============================================================================

print_step "Installing Homebrew packages..."
"$DOTFILES_DIR/brew.sh"

# =============================================================================
# Step 4: Development tools
# =============================================================================

print_step "Installing Development tools..."
"$DOTFILES_DIR/dev.sh"

# =============================================================================
# Step 5: oh-my-zsh
# =============================================================================

ZSH_CUSTOM="${ZSH_CUSTOM:-$HOME/.oh-my-zsh/custom}"
if [[ ! -d "$HOME/.oh-my-zsh" ]]; then
    print_step "Installing oh-my-zsh..."
    sh -c "$(curl -fsSL https://raw.githubusercontent.com/ohmyzsh/ohmyzsh/master/tools/install.sh)" "" --unattended
fi

# =============================================================================
# Step 6: Zsh plugins
# =============================================================================

print_step "Installing zsh plugins..."
mkdir -p "$HOME/.zsh"

# Fast syntax highlighting
if [[ ! -d "$HOME/.zsh/fast-syntax-highlighting" ]]; then
    git clone https://github.com/zdharma-continuum/fast-syntax-highlighting "$HOME/.zsh/fast-syntax-highlighting"
fi

# Zsh autosuggestions
if [[ ! -d "$HOME/.zsh/zsh-autosuggestions" ]]; then
    git clone https://github.com/zsh-users/zsh-autosuggestions "$HOME/.zsh/zsh-autosuggestions"
fi

# =============================================================================
# Step 7: fzf-git.sh
# =============================================================================

if [[ ! -f "$HOME/.config/fzf-git.sh/fzf-git.sh" ]]; then
    print_step "Installing fzf-git.sh..."
    mkdir -p "$HOME/.config/fzf-git.sh"
    curl -fsSL https://raw.githubusercontent.com/junegunn/fzf-git.sh/main/fzf-git.sh \
        -o "$HOME/.config/fzf-git.sh/fzf-git.sh"
fi

# =============================================================================
# Step 8: tmux plugin manager (tpm)
# =============================================================================

if [[ ! -d "$HOME/.tmux/plugins/tpm" ]]; then
    print_step "Installing tmux plugin manager (tpm)..."
    mkdir -p "$HOME/.tmux/plugins"
    git clone https://github.com/tmux-plugins/tpm "$HOME/.tmux/plugins/tpm"
fi

# =============================================================================
# Step 9: Yazi dracula theme
# =============================================================================

YAZI_FLAVORS_DIR="$HOME/.config/yazi/flavors"
if [[ ! -d "$YAZI_FLAVORS_DIR/dracula.yazi" ]]; then
    print_step "Installing Yazi dracula theme..."
    mkdir -p "$YAZI_FLAVORS_DIR"
    git clone https://github.com/uluke/yazi-dracula-theme.git "$YAZI_FLAVORS_DIR/dracula.yazi"
fi

# =============================================================================
# Step 10: Symlinks
# =============================================================================

print_step "Setting up symlinks..."
"$DOTFILES_DIR/symlink.sh"

# =============================================================================
# Step 11: macOS defaults (optional)
# =============================================================================

if [[ -f "$DOTFILES_DIR/macos.sh" ]]; then
    echo ""
    if ask "Apply macOS system defaults? This will modify system preferences." "n"; then
        print_step "Applying macOS defaults..."
        "$DOTFILES_DIR/macos.sh"
    else
        print_warning "Skipped macOS defaults. Run ./macos.sh manually later if desired."
    fi
fi

# =============================================================================
# Step 12: iTerm2 color scheme (optional)
# =============================================================================

if [[ -f "$DOTFILES_DIR/coolnight.itermcolors" ]]; then
    echo ""
    if ask "Install iTerm2 color scheme? (requires iTerm2)" "n"; then
        print_step "Opening iTerm2 color scheme..."
        open "$DOTFILES_DIR/coolnight.itermcolors"
    fi
fi

# =============================================================================
# Done!
# =============================================================================

echo ""
echo "=============================================="
print_status "Installation complete!"
echo "=============================================="
echo ""
echo -e "${YELLOW}Post-installation steps:${NC}"
echo "  1. Restart your terminal or run: source ~/.zshrc"
echo "  2. Open tmux and press Ctrl-a + I to install plugins"
echo "  3. Run 'p10k configure' to customize your prompt"
echo "  4. Run 'sketchybar --reload' to start the status bar"
echo ""
