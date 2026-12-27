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
- 5 workspaces fixes : Firefox → 1, Ghostty → 2, Claude → 3, Discord → 4, IntelliJ → 5 (extension Auto Move Windows)
- `Super+1…5` change de workspace, `Super+Shift+1…5` y envoie la fenêtre
- Firefox, Ghostty, Claude et Discord au démarrage (`gnome/autostart`, liés fichier par fichier par `bombadil link -p arch`)
- Workspaces, raccourcis et apparence : `./gnome/apply.sh` (dconf, non géré par bombadil)
- Barre du haut cachée automatiquement : extension [Hide Top Bar](https://extensions.gnome.org/extension/545/hide-top-bar/), à installer à la main (écran principal seulement)
- Barre du haut sur tous les écrans : extension [Top Bar All Monitors](https://extensions.gnome.org/extension/10094/top-bar-all-monitors/), à installer à la main

### Thème Moebius (profil arch)
- Palette unique : `theme/moebius.toml`, tirée de `pictures/wallpapers/moebius-nuit.png`
- Changer une couleur : éditer la palette puis `bombadil link -p arch` (Ghostty, Alacritty, starship, GTK 3/4, barre GNOME, et Firefox via GTK)
- Copies à reporter à la main : `gnome/theme.dconf` (accent) et `claude/themes/moebius.jsonc` (triplets HSL)
- Claude Desktop : `"activeTheme": "moebius"` dans `~/.config/Claude/claude-desktop-extra.jsonc`, ou `Ctrl+Shift+T`
