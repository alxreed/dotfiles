#!/usr/bin/env bash
# Applique le thème aux applis : à lancer après un changement de theme/moebius.toml.
set -euo pipefail
name=moebius

dir="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

# Ghostty, Alacritty, starship, GTK 3/4, Firefox, Claude Desktop
bombadil link -p arch

# Barre, menus et notifications de GNOME
python3 "$dir/gnome-shell.py"

# Claude Desktop réécrit ce fichier lui-même : on ne change que activeTheme, sans le lier
config="$HOME/.config/Claude/claude-desktop-extra.jsonc"
if [[ ! -e "$config" ]]; then
  mkdir -p "$(dirname "$config")"
  printf '{\n  "activeTheme": "%s"\n}\n' "$name" >"$config"
elif grep -qE '^\s*"activeTheme"' "$config"; then
  sed -i -E "s/^(\s*\"activeTheme\": *)\"[^\"]*\"/\1\"$name\"/" "$config"
else
  echo "Claude Desktop : choisir le thème $name avec Ctrl+Shift+T"
fi
claude-desktop --reload-theme &>/dev/null || true

# GNOME ne relit son thème que si le nom du thème change
key=/org/gnome/shell/extensions/user-theme/name
dconf write "$key" "''"
sleep 1
dconf write "$key" "'Moebius'"

echo "Thème appliqué. Rouvrir Ghostty et les applis GTK, redémarrer Firefox."
