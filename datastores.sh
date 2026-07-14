#!/usr/bin/env zsh

# Install common data stores using Homebrew.
# Updated 2026 for Apple Silicon: mongodb left homebrew-core in 2019
# (license change) and now lives in the mongodb/brew tap.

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

# Install data stores
brew install mysql
brew install postgresql@17          # versioned formula; plain "postgresql" was deprecated
#brew install mongo                 # DEPRECATED: removed from homebrew-core (SSPL license)
brew tap mongodb/brew
brew install mongodb-community
brew install redis                  # NOTE: license changed 2024; `valkey` is the OSS fork
#brew install elasticsearch         # DEPRECATED: removed from homebrew-core (license);
brew tap elastic/tap
brew install elastic/tap/elasticsearch-full
#brew install opensearch            # Apache-licensed alternative

# To run as services:  brew services start mysql (etc.)

# Install GUI tools
brew install --cask mysqlworkbench
brew install --cask pgadmin4
#brew install --cask dbeaver-community   # nice universal DB GUI alternative

# Remove outdated versions from the cellar.
brew cleanup
