#!/usr/bin/env zsh

# Set up an Android development environment.
# Updated 2026: the caskroom/* taps and the `java`/`android-sdk` casks are
# dead. Android Studio bundles its own JetBrains JDK and manages the SDK.

# Ask for the administrator password upfront.
sudo -v

# Keep-alive: update existing `sudo` time stamp until the script has finished.
while true; do sudo -n true; sleep 60; kill -0 "$$" || exit; done 2>/dev/null &

# Check for Homebrew, install if we don't have it
if ! command -v brew &> /dev/null; then
  echo "Installing homebrew..."
  /bin/bash -c "$(curl -fsSL https://raw.githubusercontent.com/Homebrew/install/HEAD/install.sh)"
  eval "$(/opt/homebrew/bin/brew shellenv)"
fi

# Make sure we're using the latest Homebrew.
brew update

# DEPRECATED: brew install caskroom/cask/brew-cask (cask is built in now)
# DEPRECATED: brew tap caskroom/versions (tap removed)

#brew install --cask java                  # DEPRECATED: cask removed
brew install --cask temurin                # Eclipse Temurin OpenJDK (ARM64 native)

brew install --cask android-studio        # bundles JDK + SDK manager
#brew install --cask intellij-idea-ce     # if you prefer IntelliJ (or use jetbrains-toolbox)

#brew install android-sdk                  # DEPRECATED: discontinued cask
#brew install --cask android-commandlinetools  # CLI-only SDK tools if needed
#brew install --cask android-platform-tools    # adb / fastboot only

# Remove outdated versions from the cellar.
brew cleanup
