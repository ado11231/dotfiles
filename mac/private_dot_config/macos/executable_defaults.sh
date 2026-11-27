#!/usr/bin/env bash
# macOS settings. Safe to re-run: bash ~/.config/macos/defaults.sh

# Dock: no recent apps
defaults write com.apple.dock show-recents -bool false

# Finder: path bar, status bar, all file extensions
defaults write com.apple.finder ShowPathbar -bool true
defaults write com.apple.finder ShowStatusBar -bool true
defaults write NSGlobalDomain AppleShowAllExtensions -bool true

killall Dock Finder 2>/dev/null
echo "macOS settings applied."
