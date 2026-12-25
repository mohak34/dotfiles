#!/bin/bash

# omarchy:summary=Set Geist as the GTK interface font

# Non-GTK apps get Geist from fontconfig/conf.d/50-geist.conf (restored).
# GTK apps read gsettings, which is machine-local state. Idempotent, safe to rerun.

command -v gsettings >/dev/null 2>&1 || { echo "gsettings not found, skipping GTK font."; exit 0; }
gum confirm "Set the GTK interface to Geist 11 and documents to Geist 12?" || exit 0

gsettings set org.gnome.desktop.interface font-name "Geist 11"
gsettings set org.gnome.desktop.interface document-font-name "Geist 12"

echo "GTK font set: Geist 11"
