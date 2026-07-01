#!/bin/bash
# Apply Velox Cinnamon desktop config to the current user

SKEL="$(dirname "$0")/skel"

# Copy skel files
cp -r "$SKEL/.local" ~/
cp -r "$SKEL/.config" ~/ 2>/dev/null || true

# Update icon cache
gtk-update-icon-cache -f ~/.local/share/icons/Newaita-Velox/ 2>/dev/null || true

# GTK theme
gsettings set org.cinnamon.desktop.interface gtk-theme 'Fluent-grey-Dark'

# Cinnamon shell theme (panel, menus, etc.)
gsettings set org.cinnamon.theme name 'Fluent-Velox-Dark'

# Window decorations
gsettings set org.cinnamon.desktop.wm.preferences theme 'Fluent-Velox-Dark'

# Icons and cursor
gsettings set org.cinnamon.desktop.interface icon-theme 'Newaita-Velox'
gsettings set org.cinnamon.desktop.interface cursor-theme 'breeze_cursors'

# Fonts
gsettings set org.cinnamon.desktop.interface font-name 'Noto Sans 11'

# Pin Velox Control Center to app launcher favorites
gsettings set org.cinnamon favorite-apps "['velox-control-center.desktop', 'nemo.desktop', 'xfce4-terminal.desktop', 'firefox.desktop']"

# Wallpaper
gsettings set org.cinnamon.desktop.background picture-uri \
    'file:///usr/share/wallpapers/Velox-7/contents/images/3840x2160.png'
gsettings set org.cinnamon.desktop.background picture-options 'zoom'

echo "Cinnamon config applied. Log out and select the Cinnamon session to use it."
