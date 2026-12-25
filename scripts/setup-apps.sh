#!/bin/bash

# omarchy:summary=Personal app setup with separate confirmation for each step.

set -euo pipefail

if gum confirm "Run personal app setup (review removals, install apps, restore dotfiles)?"; then
  "$(dirname "$0")/apps-remove.sh"
  "$(dirname "$0")/apps-repo.sh"
  "$(dirname "$0")/apps-aur.sh"
  "$(dirname "$0")/restore-configs.sh"
  "$(dirname "$0")/cursor-gtk.sh"
  "$(dirname "$0")/fonts-gtk.sh"
  "$(dirname "$0")/cursor-env.sh"
fi
