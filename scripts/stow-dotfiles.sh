#!/bin/bash

# omarchy:summary=Stow desktop and shell files in a clean home.

DOTFILES_DIR="$(cd "$(dirname "$0")/.." && pwd)"

if gum confirm "Stow dotfiles packages into the home directory?"; then
  cd "$DOTFILES_DIR" || exit 1

  for package in hypr ghostty fontconfig herdr tmux shell environment uwsm workspace-layouts; do
    echo -e "Stowing $package...\n"
    if ! stow --target="$HOME" "$package"; then
      echo -e "\nFailed to stow $package."
      exit 1
    fi
  done
fi
