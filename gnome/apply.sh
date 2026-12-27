#!/usr/bin/env bash
# Applique la config GNOME : paquets (packages.txt), extensions (extensions.txt), réglages (settings/*.dconf).
# Peut être relancé sans risque. À lancer après « bombadil link -p arch ».
set -euo pipefail
dir="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

installed="$(gnome-extensions list)"
packages=()
while read -r package; do
  pacman -Q "$package" &>/dev/null || packages+=("$package")
done < <(grep -v '^#' "$dir/packages.txt")

while read -r uuid source; do
  if ! grep -qxF "$uuid" <<<"$installed"; then
    if [[ "$source" != ego ]]; then
      packages+=("$source")
      continue
    fi
    # GNOME demande une confirmation à l'écran ; l'appel peut renvoyer une erreur même si ça marche
    echo "Installation de $uuid : confirmer à l'écran"
    gdbus call --session --timeout 60 --dest org.gnome.Shell.Extensions \
      --object-path /org/gnome/Shell/Extensions \
      --method org.gnome.Shell.Extensions.InstallRemoteExtension "$uuid" &>/dev/null || true
  fi
  gnome-extensions enable "$uuid" || echo "Pas encore active : $uuid"
done < <(grep -v '^#' "$dir/extensions.txt")

# Le flou va à l'encontre du thème à plat (erreur ignorée si l'extension n'est pas installée)
gnome-extensions disable blur-my-shell@aunetx 2>/dev/null || true

for f in "$dir"/settings/*.dconf; do
  grep -v '^#' "$f" | dconf load /
done

wallpaper="file://$HOME/Images/pictures/wallpapers/moebius-nuit.png"
gsettings set org.gnome.desktop.background picture-uri "$wallpaper"
gsettings set org.gnome.desktop.background picture-uri-dark "$wallpaper"

if ((${#packages[@]})); then
  echo "Paquets manquants. Lancer la commande ci-dessous, rouvrir la session, puis relancer ce script :"
  echo "  yay -S --needed $(printf '%s\n' "${packages[@]}" | sort -u | tr '\n' ' ')"
  exit 1
fi
echo "Config GNOME appliquée."
