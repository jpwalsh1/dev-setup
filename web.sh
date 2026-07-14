#!/usr/bin/env zsh

# Set up JavaScript web development tooling.
# Updated 2026: most of the old global npm tools are deprecated.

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

# Node.js — consider a version manager instead of a single brew node:
#   brew install nvm    (or fnm / volta)
brew install node

# Remove outdated versions from the cellar.
brew cleanup

#npm install -g coffee-script      # DEPRECATED: CoffeeScript era is over (use TS)
npm install -g typescript
#npm install -g grunt-cli          # DEPRECATED: grunt is abandoned; use vite/esbuild
#npm install -g jshint             # DEPRECATED: replaced by eslint
npm install -g eslint
npm install -g less
#npm install -g create-react-app   # DEPRECATED: officially sunset 2023; use vite:
                                   #   npm create vite@latest
#npm install -g angular            # DEPRECATED: wrong package (AngularJS is dead);
                                   #   modern Angular CLI is @angular/cli
#npm install -g @angular/cli

# brew install gradle

#gem install jekyll
