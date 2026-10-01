#!/bin/bash

# omarchy:summary=Stow user packages; leave standalone Neovim and system fixes alone.

DOTFILES_DIR="$(cd "$(dirname "$0")/.." && pwd)"

if gum confirm "Stow dotfiles packages into the home directory?"; then
  cd "$DOTFILES_DIR" || exit 1

  for package in */; do
    package="${package%/}"
    case "$package" in
      scripts | wallpapers | system | nvim) continue ;;
    esac
    echo -e "Stowing $package...\n"
    if ! stow --target="$HOME" "$package"; then
      echo -e "\nFailed to stow $package."
      exit 1
    fi
  done
fi
