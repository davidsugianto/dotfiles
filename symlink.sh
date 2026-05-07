#!/bin/bash

# Colors for output
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
NC='\033[0m'

# Logging functions
print_status() { echo -e "${GREEN}[INFO]${NC} $1"; }
print_warning() { echo -e "${YELLOW}[WARNING]${NC} $1"; }
print_error() { echo -e "${RED}[ERROR]${NC} $1"; }

# Script directory
DOTFILES_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
BACKUP_DIR="$HOME/.dotfiles_backup/$(date +%Y%m%d_%H%M%S)"

# Function to backup existing file/directory
backup_item() {
    local target="$1"
    if [[ -e "$target" ]] || [[ -L "$target" ]]; then
        mkdir -p "$BACKUP_DIR"
        mv "$target" "$BACKUP_DIR/"
        print_status "Backed up: $target"
    fi
}

# Function to create symlink
create_symlink() {
    local source="$1"
    local target="$2"

    # Check if source exists
    if [[ ! -e "$source" ]]; then
        print_warning "Source not found, skipping: $source"
        return 0
    fi

    # Check if already symlinked correctly
    if [[ -L "$target" ]] && [[ "$(readlink "$target")" == "$source" ]]; then
        print_status "Already linked: $target"
        return 0
    fi

    # Create parent directory if needed
    local parent_dir
    parent_dir=$(dirname "$target")
    if [[ ! -d "$parent_dir" ]]; then
        mkdir -p "$parent_dir"
    fi

    # Backup and create symlink
    backup_item "$target"
    ln -s "$source" "$target"
    print_status "Linked: $target -> $source"
}

print_status "Setting up symlinks..."

# Main symlink definitions (source -> target)
create_symlink "$DOTFILES_DIR/.zshrc" "$HOME/.zshrc"
create_symlink "$DOTFILES_DIR/.tmux.conf" "$HOME/.tmux.conf"
create_symlink "$DOTFILES_DIR/.wezterm.lua" "$HOME/.wezterm.lua"
create_symlink "$DOTFILES_DIR/.p10.zsh" "$HOME/.p10k.zsh"
create_symlink "$DOTFILES_DIR/.config/nvim" "$HOME/.config/nvim"
create_symlink "$DOTFILES_DIR/.config/aerospace" "$HOME/.config/aerospace"
create_symlink "$DOTFILES_DIR/.config/yazi" "$HOME/.config/yazi"
create_symlink "$DOTFILES_DIR/.config/sketchybar" "$HOME/.config/sketchybar"
create_symlink "$DOTFILES_DIR/.config/bat" "$HOME/.config/bat"
create_symlink "$DOTFILES_DIR/.zsh" "$HOME/.zsh"

if [[ -d "$BACKUP_DIR" ]]; then
    echo ""
    print_status "Backups stored in: $BACKUP_DIR"
fi

print_status "Symlinks setup complete!"
