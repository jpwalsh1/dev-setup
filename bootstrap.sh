#!/usr/bin/env zsh
# Updated 2026: converted from bash to zsh.
# Syncs the dev-setup repo dotfiles to your home directory.

# ${(%):-%x} is the zsh equivalent of bash's ${BASH_SOURCE}
cd "$(dirname "${(%):-%x}")"

git pull origin master

function doIt() {
    rsync --exclude ".git/" --exclude ".DS_Store" --exclude "bootstrap.sh" \
        --exclude "README.md" --exclude "LICENSE" \
        --exclude ".bash_profile" --exclude ".bashrc" --exclude ".bash_prompt" \
        -avh --no-perms . ~
    source ~/.zshrc
}

if [[ "$1" == "--force" || "$1" == "-f" ]]; then
    doIt
else
    if read -q "REPLY?This may overwrite existing files in your home directory. Are you sure? (y/n) "; then
        echo ""
        doIt
    else
        echo ""
    fi
fi
unset -f doIt
