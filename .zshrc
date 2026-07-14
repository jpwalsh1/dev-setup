# ~/.zshrc — zsh replacement for the old .bash_profile (2026 update).
# zsh has been the default macOS shell since Catalina (10.15).

# Homebrew (Apple Silicon lives at /opt/homebrew)
if [[ -x /opt/homebrew/bin/brew ]]; then
    eval "$(/opt/homebrew/bin/brew shellenv)"
fi

# Add `~/bin` to the `$PATH`
export PATH="$HOME/bin:$PATH"

# Load the shell dotfiles, and then some:
# * ~/.path can be used to extend `$PATH`.
# * ~/.extra can be used for other settings you don't want to commit.
for file in ~/.{path,zsh_prompt,exports,aliases,functions,extra}; do
    [[ -r "$file" && -f "$file" ]] && source "$file"
done
unset file

# --- History (bash shopt histappend equivalents) ---
HISTFILE=~/.zsh_history
HISTSIZE=32768
SAVEHIST=32768
setopt INC_APPEND_HISTORY     # append as you go, don't overwrite
setopt HIST_IGNORE_DUPS       # skip duplicate entries
setopt HIST_IGNORE_SPACE      # skip commands starting with a space
setopt SHARE_HISTORY          # share history across sessions

# --- Options (bash shopt equivalents) ---
setopt NO_CASE_GLOB           # case-insensitive globbing (was: nocaseglob)
setopt AUTO_CD                # `dir` instead of `cd dir` (was: autocd)
setopt CORRECT                # autocorrect commands (was: cdspell, roughly)
# Recursive globbing (**/*.txt) is built into zsh — no globstar needed.

# --- Completion ---
# Use brew-provided completions if available
if command -v brew &> /dev/null; then
    FPATH="$(brew --prefix)/share/zsh-completions:$(brew --prefix)/share/zsh/site-functions:$FPATH"
fi
autoload -Uz compinit && compinit
# Case-insensitive completion
zstyle ':completion:*' matcher-list 'm:{a-z}={A-Za-z}'
# Menu-style completion selection
zstyle ':completion:*' menu select

# `g` completes like `git` (alias defined in ~/.aliases)
compdef g=git 2>/dev/null

# zsh niceties from brew (installed by brew.sh)
if command -v brew &> /dev/null; then
    [[ -f "$(brew --prefix)/share/zsh-autosuggestions/zsh-autosuggestions.zsh" ]] && \
        source "$(brew --prefix)/share/zsh-autosuggestions/zsh-autosuggestions.zsh"
    # syntax highlighting must be sourced last
    [[ -f "$(brew --prefix)/share/zsh-syntax-highlighting/zsh-syntax-highlighting.zsh" ]] && \
        source "$(brew --prefix)/share/zsh-syntax-highlighting/zsh-syntax-highlighting.zsh"
fi
