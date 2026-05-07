#!/bin/bash

# Update Homebrew
brew update

# Install CLI tools
brew install \
    git \
    zsh \
    zsh-autosuggestions \
    zsh-syntax-highlighting \
    zsh-history-substring-search \
    zsh-completions \
    vim \
    neovim \
    tmux \
    tree \
    wget \
    curl \
    htop \
    jq \
    ripgrep \
    fd \
    bat \
    eza \
    fzf \
    powerlevel10k \
    yazi \
    ffmpegthumbnailer \
    ffmpeg \
    sevenzip \
    poppler \
    imagemagick \
    font-symbols-only-nerd-font \
    zoxide \
    starship \
    thefuck \
    kubectl \
    kind \
    btop \
    fastfetch \
    git-delta

# Install GUI applications
brew install --cask \
    visual-studio-code \
    wezterm \
    spotify \
    docker \
    docker-desktop \
    nikitabobko/tap/aerospace \
    sketchybar \
    google-chrome \
    brave-browser \
    notion \
    warp \
    claude-code \
    duckduckgo \
    sf-symbols

# Install fonts
brew tap homebrew/cask-fonts
brew install --cask \
    font-jetbrains-mono-nerd-font \
    font-fira-code-nerd-font \
    font-hack-nerd-font \
    font-meslo-lg-nerd-font \
    font-sf-pro

echo "Homebrew installation complete!"