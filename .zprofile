# ~/.zprofile — runs for login shells (Terminal/iTerm open login shells on macOS).
# Keep it minimal; interactive config lives in ~/.zshrc.

# Homebrew (Apple Silicon)
if [[ -x /opt/homebrew/bin/brew ]]; then
    eval "$(/opt/homebrew/bin/brew shellenv)"
fi
