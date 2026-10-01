#!/bin/bash

# omarchy:summary=Remove web apps and unused packages from the system.
# omarchy:requires-sudo=true

set -euo pipefail

REMOVE=(
  obsidian
  kdenlive
  obs-studio
  moonlight-qt
  pinta
)

printf 'Packages proposed for removal: %s\n' "${REMOVE[*]}"
printf 'Web shortcuts proposed for removal:\n'
while IFS= read -r -d '' desktop_file; do
  if rg -q 'Exec=omarchy-launch-webapp|Exec=omarchy-webapp-handler' "$desktop_file"; then
    printf '  %s\n' "$(basename "$desktop_file" .desktop)"
  fi
done < <(find "$HOME/.local/share/applications" -maxdepth 1 -name '*.desktop' -print0)
printf 'The Tailscale package and service are not removed.\n'

if gum confirm "Remove the listed web shortcuts and packages?"; then
  # Remove all web application launchers (Discord, WhatsApp, YouTube, ...)
  echo -e "Removing web apps...\n"
  if ! omarchy-webapp-remove-all; then
    echo -e "\nFailed to remove web apps."
    exit 1
  fi
  hyprctl reload

  # Remove packages we don't use
  echo -e "Removing unwanted packages...\n"
  if ! omarchy pkg drop "${REMOVE[@]}"; then
    echo -e "\nFailed to remove some packages."
    exit 1
  fi
fi
