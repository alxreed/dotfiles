#!/usr/bin/env bash
# Applique la config GNOME (workspaces, auto-move, raccourcis, apparence).
# Nécessite le paquet gnome-shell-extensions pour Auto Move Windows.
set -euo pipefail
dir="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

for f in workspaces theme; do
  grep -v '^#' "$dir/$f.dconf" | dconf load /
done

wallpaper="file://$HOME/Images/pictures/wallpapers/moebius-nuit.png"
gsettings set org.gnome.desktop.background picture-uri "$wallpaper"
gsettings set org.gnome.desktop.background picture-uri-dark "$wallpaper"

# Rendu à plat : pas de flou, le shell garde l'anthracite natif de GNOME
gnome-extensions disable blur-my-shell@aunetx
# Hide Top Bar vient de https://extensions.gnome.org/extension/545/hide-top-bar/
gnome-extensions enable hidetopbar@mathieu.bidon.ca || echo "Hide Top Bar n'est pas installée"
# Top Bar All Monitors vient de https://extensions.gnome.org/extension/10094/top-bar-all-monitors/
gnome-extensions enable topbar-all-monitors@fa8i.github.io || echo "Top Bar All Monitors n'est pas installée"
gnome-extensions enable user-theme@gnome-shell-extensions.gcampax.github.com
gnome-extensions enable auto-move-windows@gnome-shell-extensions.gcampax.github.com
echo "Config GNOME appliquée."
