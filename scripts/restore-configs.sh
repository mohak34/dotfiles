#!/bin/bash

# omarchy:summary=Back up and copy desktop, terminal and shell preferences.

set -euo pipefail

DOTFILES_DIR="$(cd "$(dirname "$0")/.." && pwd)"
PACKAGES=(hypr ghostty fontconfig herdr tmux shell environment uwsm workspace-layouts)

if [[ ${1:-} == --dry-run ]]; then
  for package in "${PACKAGES[@]}"; do
    find "$DOTFILES_DIR/$package" -type f -o -type l
  done
  exit 0
fi

if ! gum confirm "Back up and replace desktop and shell files, including .bashrc and .zshrc?"; then
  exit 0
fi

backup_dir="$HOME/.config-backups/dotfiles-$(date +%Y%m%d-%H%M%S)-$$"
mkdir -m 700 -p "$backup_dir"

for package in "${PACKAGES[@]}"; do
  while IFS= read -r -d '' source_file; do
    relative_path=${source_file#"$DOTFILES_DIR/$package/"}
    target="$HOME/$relative_path"
    if [[ -L "$target" || -d "$target" || $(realpath -m "$target") != "$target" ]]; then
      printf 'Skipped linked path or directory: %s\n' "$target" >&2
      continue
    fi
    if [[ -e "$target" ]]; then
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
printf 'Log out and back in to load the session environment.\n'
