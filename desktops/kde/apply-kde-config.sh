#!/bin/bash
# Apply Velox KDE Plasma desktop config to the current user

set -euo pipefail

SCRIPT_DIR="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)"
SKEL="${SCRIPT_DIR}/skel"

# Copy skel files
cp -r "${SKEL}/.config" ~/
cp -r "${SKEL}/.ksmoothdock" ~/

# Look and feel (theme, icons, color scheme, window decoration)
lookandfeeltool --apply leaf-dark 2>/dev/null || true

# Icon theme
kwriteconfig5 --file kdeglobals --group Icons --key Theme Papirus-Dark

# Color scheme
kwriteconfig5 --file kdeglobals --group General --key ColorScheme LeafDark

# Window decoration (aurorae leaf-dark)
kwriteconfig5 --file kwinrc --group "org.kde.kdecoration2" --key library org.kde.kwin.aurorae
kwriteconfig5 --file kwinrc --group "org.kde.kdecoration2" --key theme "__aurorae__svg__leaf-dark"

# Kvantum style
kwriteconfig5 --file ~/.config/Kvantum/kvantum.kvconfig --group General --key theme Velox

# Wallpaper
plasma-apply-wallpaperimage /usr/share/wallpapers/Velox-7/contents/images/3840x2160.png 2>/dev/null || true

echo "KDE config applied. Log out and select the Plasma session to use it."
