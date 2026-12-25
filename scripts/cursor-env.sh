#!/bin/bash

# omarchy:summary=Apply Bibata Ice cursor env to systemd/D-Bus launched apps

# Apps spawned by systemd --user or D-Bus activation (spotify, ...) don't
# inherit XCURSOR_THEME from Hyprland's hl.env. environment.d/10-cursor.conf
# (stowed) covers fresh logins; this imports the vars into the running
# systemd user manager and D-Bus activation environment so new launches get
# them without a re-login. Idempotent, safe to rerun.

[[ -f "$HOME/.config/environment.d/10-cursor.conf" ]] || exit 0
gum confirm "Import the cursor settings into the current session?" || exit 0

# Load vars from environment.d into current shell so import works even after reboot-edit
set -a; source "$HOME/.config/environment.d/10-cursor.conf"; set +a

systemctl --user import-environment XCURSOR_THEME XCURSOR_SIZE HYPRCURSOR_THEME HYPRCURSOR_SIZE
dbus-update-activation-environment --systemd XCURSOR_THEME XCURSOR_SIZE HYPRCURSOR_THEME HYPRCURSOR_SIZE 2>/dev/null

echo "Cursor env applied: Bibata-Modern-Ice (24px). Restart affected apps to see it."
