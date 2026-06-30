#!/bin/bash
# Applies the Velox XFCE config to the current user for local testing.
# Run this, then log out and choose "Xfce Session" (X11) or
# "Xfce Session (Wayland)" at SDDM.
#
# Re-applying: this script uses -n (no-overwrite). To force a fresh apply,
# remove the relevant ~/.config dirs first, then re-run.

set -euo pipefail

SCRIPT_DIR="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)"
SKEL="${SCRIPT_DIR}/skel"

# Required packages (install if missing)
PKGS=()
for pkg in labwc waybar swaybg crystal-dock-git nwg-drawer mousepad; do
    if ! pacman -Q "$pkg" &>/dev/null; then
        PKGS+=("$pkg")
    fi
done
if [[ ${#PKGS[@]} -gt 0 ]]; then
    echo "Installing missing packages: ${PKGS[*]}"
    sudo pacman -S --noconfirm "${PKGS[@]}"
fi

echo "Copying Velox XFCE config to ${HOME}..."

# Merge skel into home (no-overwrite — preserves existing user files)
cp -rn "${SKEL}/." "${HOME}/"

# Remove KDE-specific autostart entries that don't belong in XFCE
rm -f "${HOME}/.config/autostart/ksmoothdock.desktop"
rm -f "${HOME}/.config/autostart/fix-desktop-permissions.desktop"

echo ""
echo "Done!"
echo ""
echo "Log out and select a session at SDDM:"
echo "  'Xfce Session'           — X11 (with xfwm4 + crystal-dock)"
echo "  'Xfce Session (Wayland)' — Wayland via labwc + waybar + crystal-dock"
