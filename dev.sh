#!/bin/bash

# Colors for output
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
NC='\033[0m'

print_status() { echo -e "${GREEN}[INFO]${NC} $1"; }
print_warning() { echo -e "${YELLOW}[WARNING]${NC} $1"; }
print_error() { echo -e "${RED}[ERROR]${NC} $1"; }

# =============================================================================
# GVM - Go Version Manager
# https://github.com/moovweb/gvm
# =============================================================================

if [[ ! -d "$HOME/.gvm" ]]; then
    print_status "Installing GVM (Go Version Manager)..."
    bash < <(curl -s -S -L https://raw.githubusercontent.com/moovweb/gvm/master/binscripts/gvm-installer)

    # Install default Go version
    source "$HOME/.gvm/scripts/gvm" 2>/dev/null
    if command -v gvm &> /dev/null; then
        print_status "Installing Go 1.22.x via GVM..."
        gvm install go1.22 -B
        gvm use go1.22 --default
    fi
else
    print_status "GVM already installed, skipping..."
fi

# =============================================================================
# NVM - Node Version Manager
# https://github.com/nvm-sh/nvm
# =============================================================================

if [[ ! -d "$HOME/.nvm" ]]; then
    print_status "Installing NVM (Node Version Manager)..."
    curl -o- https://raw.githubusercontent.com/nvm-sh/nvm/v0.40.1/install.sh | bash

    # Install default Node.js LTS version
    export NVM_DIR="$HOME/.nvm"
    [ -s "$NVM_DIR/nvm.sh" ] && source "$NVM_DIR/nvm.sh"
    if command -v nvm &> /dev/null; then
        print_status "Installing Node.js LTS via NVM..."
        nvm install --lts
        nvm use --lts
    fi
else
    print_status "NVM already installed, skipping..."
fi

# =============================================================================
# kubectl-ai - AI-powered kubectl assistant
# https://github.com/sozercan/kubectl-ai
# =============================================================================

print_status "Installing kubectl-ai..."

# Check if Go is available
if command -v go &> /dev/null; then
    go install github.com/sozercan/kubectl-ai@latest
else
    print_warning "Go not found, skipping kubectl-ai. Install Go via GVM first."
fi

# =============================================================================
# Opencode
# https://opencode.ai
# =============================================================================

if ! command -v opencode &> /dev/null; then
    print_status "Installing Opencode..."
    curl -fsSL https://opencode.ai/install | bash
else
    print_status "Opencode already installed, skipping..."
fi

echo ""
print_status "Development tools installation complete!"
