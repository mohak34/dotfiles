#!/bin/bash

# omarchy:summary=Back up existing files and copy personal configs, skills, and workspace layouts.

set -euo pipefail

DOTFILES_DIR="$(cd "$(dirname "$0")/.." && pwd)"
PACKAGES=(hypr ghostty herdr tmux environment uwsm opencode agents codex wireplumber workspace-layouts mise)

if [[ ${1:-} == --dry-run ]]; then
  for package in "${PACKAGES[@]}"; do
    find "$DOTFILES_DIR/$package" -type f -o -type l
  done
  exit 0
fi

if ! gum confirm "Back up existing files and restore personal configs and skills? Neovim stays separate."; then
  exit 0
fi

backup_dir="$HOME/.config-backups/dotfiles-$(date +%Y%m%d-%H%M%S)-$$"
mkdir -p "$backup_dir"

for package in "${PACKAGES[@]}"; do
  while IFS= read -r -d '' source_file; do
    relative_path=${source_file#"$DOTFILES_DIR/$package/"}
    target="$HOME/$relative_path"
    if [[ -e "$target" || -L "$target" ]]; then
      mkdir -p "$(dirname "$backup_dir/$relative_path")"
      cp -a "$target" "$backup_dir/$relative_path"
    fi
    mkdir -p "$(dirname "$target")"
    cp -a "$source_file" "$target"
  done < <(find "$DOTFILES_DIR/$package" \( -type f -o -type l \) -print0)
done

printf 'Restored configs. Previous files: %s\n' "$backup_dir"
hyprctl reload
hyprctl configerrors
printf 'Log out and back in to load session environment and audio settings.\n'
