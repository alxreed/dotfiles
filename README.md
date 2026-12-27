## Toolset

### Version Control
- [git](https://git-scm.com/)

### Shell
- [oh-my-zsh](http://ohmyz.sh/)
- [starship](https://github.com/starship/starship)
- [zsh](https://www.zsh.org/)
- [antigen](https://github.com/zsh-users/antigen)

### Terminal
- [alacritty](https://github.com/jwilm/alacritty)

### Dotfiles Manager
- [bombadil](https://github.com/oknozor/toml-bombadil)

### Window Manger
- [sway](https://github.com/swaywm/sway)
- [kanshi](https://sr.ht/~emersion/kanshi/)
- [wlogout](https://github.com/ArtsyMacaw/wlogout)
- [wob](https://github.com/francma/wob)
- [swaylock](https://github.com/swaywm/swaylock)

### Theme
- [catppuccin](https://github.com/catppuccin/catppuccin)
- [zafiro icons](https://github.com/zayronxio/Zafiro-icons)

### Launcher
- [onagre](https://github.com/oknozor/onagre)
- [wofi](https://hg.sr.ht/~scoopta/wofi)

### Bar
- [waybar](https://github.com/Alexays/Waybar)

### GNOME (profil arch)
`./gnome/apply.sh` installe et active les extensions, puis charge les réglages (dconf, non géré par bombadil). Il peut être relancé sans risque.

| Fichier | Contenu |
|---|---|
| `gnome/packages.txt` | paquets de l'apparence : Tweaks, thème GTK, icônes, curseur, polices |
| `gnome/extensions.txt` | extensions activées et leur source (paquet, AUR compris, ou extensions.gnome.org) |
| `gnome/settings/extensions.dconf` | réglages des extensions : dock, barre masquée, répartition des apps |
| `gnome/settings/appearance.dconf` | ce qui se règle dans GNOME Tweaks : thème, icônes, curseur, polices, boutons de fenêtre |
| `gnome/settings/workspaces.dconf` | workspaces dynamiques, `Super+1…5` pour y aller, `Super+Shift+1…5` pour y envoyer la fenêtre |
| `gnome/settings/system.dconf` | clavier, `Ctrl+Alt+T`, favoris du dock, alimentation |
| `gnome/shell.css` | barre du haut en trois îlots et fond des menus (appliqué par `theme/apply.sh`) |
| `gnome/autostart/` | Firefox, Ghostty, Claude et Discord au démarrage (lié par bombadil) |

Un réglage changé dans l'interface de GNOME n'est pas repris tout seul : `dconf watch /` affiche la clé à reporter dans `gnome/settings/`.

### Thème Moebius (profil arch)
Palette unique : `theme/moebius.toml`, tirée de `pictures/wallpapers/moebius-nuit.png`. Après un changement : `./theme/apply.sh`.

| Appli | Fichier |
|---|---|
| Ghostty | `terminals/ghostty/themes/moebius` |
| Alacritty | `terminals/alacritty/themes/moebius.toml` |
| Prompt | `zsh/starship.toml` (palette `moebius`) |
| Applis GTK 3 et 4 | `gtk/gtk.css` (couleurs, angles droits, ni ombre ni contour) |
| Firefox | `firefox/user.js`, suit les couleurs GTK (nom du profil à adapter dans `bombadil.toml`) |
| Claude Desktop | `claude/themes/moebius.jsonc`, activé par `theme/apply.sh` |
| GNOME (barre, menus, notifications) | `gnome/shell.css` et `theme/gnome-shell.py`, qui reteinte le style de la version installée |

Après une mise à jour majeure de GNOME, relancer `./theme/apply.sh`.

À reporter à la main si la palette change : les fonds de `claude/themes/moebius.jsonc` (triplets HSL) et l'accent GNOME (`accent-color`, liste fermée).

### Nouvelle machine
1. `bombadil install ~/code/alxreed/dotfiles`
2. `./theme/apply.sh`
3. `./gnome/apply.sh`
