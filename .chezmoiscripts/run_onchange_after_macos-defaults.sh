#!/bin/bash

echo "Applying macOS defaults..."

# --- Keyboard & Typing ---
# Fast key repeat (great for navigation/coding)
defaults write NSGlobalDomain KeyRepeat -int 2
defaults write NSGlobalDomain InitialKeyRepeat -int 15
# Disable press-and-hold accent menu in favor of key repeat
defaults write NSGlobalDomain ApplePressAndHoldEnabled -bool false

# --- Dock ---
# Auto-hide Dock with no delay and fast animation
defaults write com.apple.dock autohide -bool true
defaults write com.apple.dock autohide-delay -float 0
defaults write com.apple.dock autohide-time-modifier -float 0.25
# Don't rearrange Spaces automatically based on most recent use
defaults write com.apple.dock mru-spaces -bool false
# Show only open/active apps indicator dots
defaults write com.apple.dock show-process-indicators -bool true

# --- Finder ---
# Show all filename extensions
defaults write NSGlobalDomain AppleShowAllExtensions -bool true
# Show hidden files (dotfiles)
defaults write com.apple.finder AppleShowAllFiles -bool true
# Show path bar and status bar at bottom of Finder
defaults write com.apple.finder ShowPathbar -bool true
defaults write com.apple.finder ShowStatusBar -bool true
# Default to List view (Nlsv) and keep folders on top when sorting
defaults write com.apple.finder FXPreferredViewStyle -string "Nlsv"
defaults write com.apple.finder _FXSortFoldersFirst -bool true
# Avoid creating .DS_Store files on network or USB volumes
defaults write com.apple.desktopservices DSDontWriteNetworkStores -bool true
defaults write com.apple.desktopservices DSDontWriteUSBStores -bool true

# --- Trackpad / Mouse ---
# Enable tap-to-click
defaults write com.apple.driver.AppleBluetoothMultitouch.trackpad Clicking -bool true
defaults -currentHost write NSGlobalDomain com.apple.mouse.tapBehavior -int 1

# --- Screenshots ---
# Save screenshots to ~/Desktop/Screenshots as PNG without drop shadow
mkdir -p "$HOME/Desktop/Screenshots"
defaults write com.apple.screencapture location -string "$HOME/Desktop/Screenshots"
defaults write com.apple.screencapture type -string "png"
defaults write com.apple.screencapture disable-shadow -bool true

# --- Window Layouts / Mission Control ---
# Group windows by application in Mission Control
defaults write com.apple.dock expose-group-apps -bool true

# Restart affected services so changes take effect immediately
killall Dock Finder SystemUIServer >/dev/null 2>&1 || true

echo "macOS defaults applied."
