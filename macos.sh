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

print_status "Applying macOS defaults..."

# Close any open System Preferences panes
osascript -e 'tell application "System Preferences" to quit' 2>/dev/null

# =============================================================================
# Dock
# =============================================================================

print_status "Configuring Dock..."

# Auto-hide Dock
defaults write com.apple.dock autohide -bool true

# Remove autohide delay
defaults write com.apple.dock autohide-delay -float 0

# Animation speed
defaults write com.apple.dock autohide-time-modifier -float 0.5

# Dock size
defaults write com.apple.dock tilesize -int 48

# Position: bottom
defaults write com.apple.dock orientation -string "bottom"

# Show indicator for open apps
defaults write com.apple.dock show-process-indicators -bool true

# Don't show recent apps in Dock
defaults write com.apple.dock show-recents -bool false

# Minimize effect (scale is faster than genie)
defaults write com.apple.dock mineffect -string "scale"

# Minimize windows into application icon
defaults write com.apple.dock minimize-to-application -bool true

# =============================================================================
# Finder
# =============================================================================

print_status "Configuring Finder..."

# Show all file extensions
defaults write NSGlobalDomain AppleShowAllExtensions -bool true

# Show hidden files
defaults write com.apple.finder AppleShowAllFiles -bool true

# Show path bar
defaults write com.apple.finder ShowPathbar -bool true

# Show status bar
defaults write com.apple.finder ShowStatusBar -bool true

# Full path in window title
defaults write com.apple.finder _FXShowPosixPathInTitle -bool true

# Keep folders on top when sorting
defaults write com.apple.finder _FXSortFoldersFirst -bool true

# Default view style: list view (Nlsv), column view (clmv), icon view (icnv)
defaults write com.apple.finder FXPreferredViewStyle -string "Nlsv"

# Disable warning when changing file extension
defaults write com.apple.finder FXEnableExtensionChangeWarning -bool false

# Save to disk by default (not iCloud)
defaults write NSGlobalDomain NSDocumentSaveNewDocumentsToCloud -bool false

# Expand save panel by default
defaults write NSGlobalDomain NSNavPanelExpandedStateForSaveMode -bool true
defaults write NSGlobalDomain NSNavPanelExpandedStateForSaveMode2 -bool true

# Expand print panel by default
defaults write NSGlobalDomain PMPrintingExpandedStateForPrint -bool true
defaults write NSGlobalDomain PMPrintingExpandedStateForPrint2 -bool true

# =============================================================================
# Keyboard
# =============================================================================

print_status "Configuring Keyboard..."

# Fast key repeat
defaults write NSGlobalDomain KeyRepeat -int 2

# Short initial delay before repeat
defaults write NSGlobalDomain InitialKeyRepeat -int 15

# Use F1, F2 as standard function keys
defaults write NSGlobalDomain com.apple.keyboard.fnState -bool true

# =============================================================================
# Trackpad
# =============================================================================

print_status "Configuring Trackpad..."

# Tap to click
defaults write com.apple.driver.AppleBluetoothMultitouch.trackpad Clicking -bool true
defaults -currentHost write NSGlobalDomain com.apple.mouse.tapBehavior -int 1

# Natural scrolling (content moves with fingers)
defaults write NSGlobalDomain com.apple.swipescrolldirection -bool true

# Trackpad speed
defaults write NSGlobalDomain com.apple.trackpad.scaling -float 1.5

# =============================================================================
# Security & Privacy
# =============================================================================

print_status "Configuring Security..."

# Require password immediately after sleep or screen saver begins
defaults write com.apple.screensaver askForPassword -int 1
defaults write com.apple.screensaver askForPasswordDelay -int 0

# =============================================================================
# Mission Control & Spaces
# =============================================================================

print_status "Configuring Mission Control..."

# Don't auto-rearrange spaces based on recent use
defaults write com.apple.dock mru-spaces -bool false

# Reduce Mission Control animation
defaults write com.apple.dock expose-animation-duration -float 0.1

# Group windows by application in Mission Control
defaults write com.apple.dock expose-group-apps -bool true

# =============================================================================
# General UI
# =============================================================================

print_status "Configuring General UI..."

# Show scroll bars when scrolling
defaults write NSGlobalDomain AppleShowScrollBars -string "WhenScrolling"

# Click in scroll bar to jump to spot clicked
defaults write NSGlobalDomain AppleScrollerPagingBehavior -bool true

# Disable automatic capitalization
defaults write NSGlobalDomain NSAutomaticCapitalizationEnabled -bool false

# Disable automatic period substitution (double-space to period)
defaults write NSGlobalDomain NSAutomaticPeriodSubstitutionEnabled -bool false

# Disable smart quotes
defaults write NSGlobalDomain NSAutomaticQuoteSubstitutionEnabled -bool false

# Disable smart dashes
defaults write NSGlobalDomain NSAutomaticDashSubstitutionEnabled -bool false

# =============================================================================
# Safari
# =============================================================================

print_status "Configuring Safari..."

# Show full URL in address bar
defaults write com.apple.Safari ShowFullURLInSmartSearchField -bool true

# Enable Develop menu
defaults write com.apple.Safari IncludeDevelopMenu -bool true

# Don't send search queries to Apple
defaults write com.apple.Safari UniversalSearchEnabled -bool false

# =============================================================================
# Restart Services
# =============================================================================

print_status "Restarting affected services..."

# Restart Dock
killall Dock 2>/dev/null

# Restart Finder
killall Finder 2>/dev/null

# Restart SystemUIServer
killall SystemUIServer 2>/dev/null

echo ""
print_status "macOS defaults applied successfully!"
print_warning "Some changes may require a restart to take effect."
