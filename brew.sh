#!/usr/bin/env zsh
# Install command-line tools and apps using Homebrew.
#
# Updated 2026 for Apple Silicon Macs:
# - Homebrew prefix is /opt/homebrew (was /usr/local on Intel)
# - `brew cask install` is now `brew install --cask`
# - The caskroom/* and homebrew/dupes/versions taps are long gone
# - Build options like --with-iri / --with-default-names were removed from
#   homebrew-core in 2018; formulae are installed with default options only
# - Deprecated/dead apps are commented out below and marked DEPRECATED

# Ask for the administrator password upfront.
sudo -v

# Keep-alive: update existing `sudo` time stamp until the script has finished.
while true; do sudo -n true; sleep 60; kill -0 "$$" || exit; done 2>/dev/null &

# Check for Homebrew, install if we don't have it.
# Note: the old ruby installer is dead; Homebrew now installs via bash script.
if ! command -v brew &> /dev/null; then
  echo "Installing homebrew..."
  /bin/bash -c "$(curl -fsSL https://raw.githubusercontent.com/Homebrew/install/HEAD/install.sh)"
  # Add brew to the current shell session (Apple Silicon location)
  eval "$(/opt/homebrew/bin/brew shellenv)"
fi

# Make sure we're using the latest Homebrew.
brew update

# Upgrade any already-installed formulae.
# DEPRECATED: `brew upgrade --all` — the flag was removed; plain upgrade does all.
brew upgrade

BREW_PREFIX="$(brew --prefix)"   # /opt/homebrew on Apple Silicon

# Install GNU core utilities (those that come with macOS are outdated).
# Don't forget to add `$(brew --prefix coreutils)/libexec/gnubin` to `$PATH`.
brew install coreutils
ln -sf "${BREW_PREFIX}/bin/gsha256sum" "${BREW_PREFIX}/bin/sha256sum"

# Install some other useful utilities like `sponge`.
brew install moreutils
# Install GNU `find`, `locate`, `updatedb`, and `xargs`, `g`-prefixed.
brew install findutils
# Install GNU `sed`. (DEPRECATED: --with-default-names option removed;
# add "${BREW_PREFIX}/opt/gnu-sed/libexec/gnubin" to PATH instead.)
brew install gnu-sed

# DEPRECATED: installing Bash 4 + bash-completion2 and chsh-ing to it.
# macOS has shipped zsh as the default shell since Catalina (10.15).
# This repo is now zsh-first; zsh completions ship with most brew formulae.
#brew install bash
#brew tap homebrew/versions            # DEPRECATED: tap removed
#brew install bash-completion2
#sudo bash -c 'echo /usr/local/bin/bash >> /etc/shells'
#chsh -s /usr/local/bin/bash
# zsh niceties instead:
brew install zsh-completions
brew install zsh-autosuggestions
brew install zsh-syntax-highlighting

# Install `wget`. (DEPRECATED: --with-iri option removed; IRI support is default.)
brew install wget

# DEPRECATED: RingoJS and Narwhal — dead projects.
#brew install ringojs
#brew install narwhal

# Install Python (Python 2 is EOL since 2020; brew "python" is Python 3)
brew install python
#brew install python3   # DEPRECATED: redundant, python IS python3 now

# REMOVED (2026): Ruby toolchain (ruby-build/rbenv) — no longer used.
# REMOVED (2026): Go (golang) — replaced by Rust below.

# Install Rust via rustup (the official toolchain manager; preferred over
# `brew install rust` so you get rustup/cargo component and version management)
brew install rustup
# Install the stable toolchain non-interactively; puts binaries in ~/.cargo/bin
# (added to PATH in ~/.path)
rustup-init -y --no-modify-path
# Useful components
"$HOME/.cargo/bin/rustup" component add clippy rustfmt rust-analyzer

# Install more recent versions of some macOS tools.
brew install vim   # DEPRECATED: --override-system-vi option removed
# DEPRECATED: homebrew/dupes tap merged into homebrew-core years ago
brew install grep
brew install openssh
brew install screen
# brew install php   # DEPRECATED: homebrew/php tap dead; use plain `php`

# Install font tools.
brew tap bramstein/webfonttools
brew install sfnt2woff
brew install sfnt2woff-zopfli
brew install woff2

# Install some CTF tools; see https://github.com/ctfs/write-ups.
#brew install aircrack-ng
#brew install bfg
#brew install binutils
#brew install binwalk
#brew install cifer
#brew install dex2jar
#brew install dns2tcp
#brew install fcrackzip
#brew install foremost
#brew install hashpump    # DEPRECATED: removed from homebrew-core
#brew install hydra
#brew install john
#brew install knock
#brew install netpbm
#brew install nmap
#brew install pngcheck
#brew install socat
#brew install sqlmap
#brew install tcpflow
#brew install tcpreplay
#brew install tcptrace
#brew install ucspi-tcp # `tcpserver` etc.
#brew install homebrew/x11/xpdf   # DEPRECATED: x11 tap dead; use `xpdf`
#brew install xz

# Install other useful binaries.
brew install ack
#brew install dark-mode        # DEPRECATED: dead project; macOS has native dark mode
#brew install exiv2
brew install git
brew install git-lfs
brew install git-flow
brew install git-extras
#brew install hub              # DEPRECATED: unmaintained; replaced by GitHub CLI
brew install gh                # official GitHub CLI (replaces hub)
brew install imagemagick       # DEPRECATED: --with-webp option removed; webp is default
brew install lua
brew install lynx
brew install p7zip
brew install pigz
brew install pv
brew install rename
#brew install rhino            # DEPRECATED: old JS engine; use node instead
#brew install speedtest_cli    # DEPRECATED: formula renamed
brew install speedtest-cli
brew install ssh-copy-id
brew install streamlink
brew install tree
#brew install webkit2png       # DEPRECATED: Python 2 project, removed from brew
brew install zopfli
brew install pkg-config libffi
brew install pandoc

# Modern CLI quality-of-life tools (added 2026)
brew install ripgrep           # much faster grep/ack replacement
brew install fzf               # fuzzy finder
brew install jq                # JSON processor
brew install htop
brew install eza               # modern ls replacement (successor of exa)
brew install bat               # cat with syntax highlighting (replaces pygmentize alias)

# Lxml and Libxslt
brew install libxml2
brew install libxslt
# DEPRECATED: force-linking keg-only formulae is discouraged now
#brew link libxml2 --force
#brew link libxslt --force

# DEPRECATED: Heroku toolbelt is dead (and Heroku free tier removed 2022)
#brew install heroku-toolbelt
#heroku update

# DEPRECATED: Cask is built into Homebrew now; taps below are dead
#brew install caskroom/cask/brew-cask
#brew tap caskroom/versions

# Core casks
brew install --cask alfred
brew install --cask iterm2
#brew install --cask java       # DEPRECATED: cask removed; use temurin (below)
brew install --cask temurin     # Eclipse Temurin OpenJDK
# brew install --cask xquartz

# Development tool casks
#brew install --cask atom          # DEPRECATED: Atom sunset by GitHub Dec 2022
brew install --cask visual-studio-code
brew install --cask sublime-text
brew install --cask macdown
#brew install --cask virtualbox    # NOTE: ARM builds exist (7.1+) but are limited
                                   # on Apple Silicon; consider UTM instead
#brew install --cask utm           # virtualization for Apple Silicon

# Spring
# brew tap pivotal/tap
# brew install springboot

# Groovy/Gradle
# brew install groovy
# brew install gradle

# Hashicorp Installs
# brew install packer
# brew install terraform          # NOTE: license changed to BUSL 2023; opentofu is the OSS fork
# brew install --cask vagrant

# Misc casks

# Browsers
brew install --cask chromium
brew install --cask firefox
#brew install --cask firefox-nightly       # DEPRECATED: renamed
#brew install --cask firefox@nightly
brew install --cask google-chrome
#brew install --cask google-chrome-canary  # DEPRECATED: renamed
#brew install --cask google-chrome@canary
brew install --cask opera

# Messaging
#brew install --cask skype               # DEPRECATED: Skype shut down May 2025
#brew install --cask skype-for-business  # DEPRECATED: retired; replaced by Teams
#brew install --cask microsoft-teams
brew install --cask slack

# Nice to have apps
brew install --cask dropbox
brew install --cask 1password
#brew install --cask evernote
# Photoshop Replacement
brew install --cask gimp
# Illustrator Replacement
#brew install --cask inkscape

# Jim's Required Software
brew install asciinema
#brew install asciinema2gif    # DEPRECATED: removed from homebrew-core; use `agg`
brew install agg               # asciinema gif generator
brew install --cask appcleaner
#brew install --cask caffeine          # DEPRECATED: long unmaintained
brew install --cask keepingyouawake    # maintained caffeine replacement
#brew install --cask day-o             # DEPRECATED: 32-bit app, dead since Catalina
#brew install --cask itsycal           # modern menu-bar calendar replacement
brew install --cask disk-inventory-x   # still works; grandperspective is an alternative
brew install --cask jetbrains-toolbox
#brew install --cask microsoft-remote-desktop-beta  # DEPRECATED: replaced by Windows App
brew install --cask windows-app        # Microsoft's replacement for Remote Desktop
brew install --cask postman
#brew install --cask smcfancontrol     # DEPRECATED: Intel-only; no Apple Silicon support
brew install --cask wireshark-app      # cask renamed from wireshark
brew install --cask vlc

# Google Cloud SDK
brew install --cask google-cloud-sdk

# Google Cloud FUSE
#brew install --cask osxfuse   # DEPRECATED: renamed macfuse
brew install --cask macfuse
brew install gcsfuse

#Remove comment to install LaTeX distribution MacTeX
#brew install --cask mactex

# Install Docker Desktop
brew install --cask docker
# Lighter-weight alternatives on Apple Silicon:
#brew install colima docker docker-compose
#brew install --cask orbstack

# Install developer friendly quick look plugins; see https://github.com/sindresorhus/quick-look-plugins
# NOTE (2026): several old plugins (qlprettypatch, betterzipql, webpquicklook,
# qlcolorcode) are dead or broken on modern macOS due to QuickLook sandboxing.
brew install --cask qlstephen qlmarkdown quicklook-json quicklook-csv qlimagesize suspicious-package
#brew install --cask qlcolorcode qlprettypatch betterzipql webpquicklook  # DEPRECATED

# Remove outdated versions from the cellar.
brew cleanup

# Allow all admins on computer to manage Brew packages
# DEPRECATED: pointed at /usr/local (Intel prefix); brew on Apple Silicon
# lives in /opt/homebrew and is per-user by design.
#chgrp -R admin /usr/local
#chmod -R g+w /usr/local
