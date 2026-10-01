#!/bin/bash

# omarchy:summary=Restore ATK receiver permissions using a device-specific udev rule.
# omarchy:requires-sudo=true

set -euo pipefail

DOTFILES_DIR="$(cd "$(dirname "$0")/.." && pwd)"
rule=/etc/udev/rules.d/70-atk-mouse.rules

if gum confirm "Restore ATK receiver permissions for USB device 373b:10c9?"; then
  if [[ -e "$rule" ]]; then
    sudo cp -a "$rule" "$rule.bak.$(date +%Y%m%d-%H%M%S)"
  fi
  sudo install -m 644 "$DOTFILES_DIR/system/udev/rules.d/70-atk-mouse.rules" "$rule"
  sudo udevadm control --reload-rules
  sudo udevadm trigger --action=change --subsystem-match=hidraw
  sudo udevadm settle
  printf 'ATK receiver rule restored. Reconnect the receiver if necessary.\n'
fi
