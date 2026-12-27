#!/usr/bin/env python3
"""Génère le thème GNOME Shell à partir du style de la version installée.

Le fichier produit est le style d'origine complet, dans le même ordre (sinon des
règles en écrasent d'autres), où les gris neutres et l'accent prennent les
couleurs de moebius.toml, suivi de gnome/shell.css. Lancé par theme/apply.sh.
"""
import re
import tomllib
from pathlib import Path

from gi.repository import Gio

ROOT = Path(__file__).resolve().parent.parent
TARGET = Path.home() / ".local/share/themes/Moebius/gnome-shell/gnome-shell.css"
RESOURCE = "/usr/share/gnome-shell/gnome-shell-theme.gresource"
SOURCE = "/org/gnome/shell/theme/gnome-shell-dark.css"

palette = tomllib.loads((ROOT / "theme/moebius.toml").read_text())


def rgb(color):
    return [int(color[i : i + 2], 16) for i in (1, 3, 5)]


# Gris de GNOME (luminosité 0-255) -> couleur de la palette, interpolé entre les deux
RAMP = [
    (0x22, rgb(palette["base"])),
    (0x36, rgb(palette["surface"])),
    (0x48, rgb(palette["overlay"])),
    (0x90, rgb(palette["muted"])),
]


def tint(match):
    color = rgb(match[0])
    level = sum(color) / 3
    if max(color) - min(color) > 8 or not 0x20 <= level <= 0x90:
        return match[0]
    for (low, a), (high, b) in zip(RAMP, RAMP[1:]):
        if level <= high:
            t = max(0, (level - low) / (high - low))
            return "#%02x%02x%02x" % tuple(round(x + (y - x) * t) for x, y in zip(a, b))
    return match[0]


def recolor(value):
    value = re.sub(r"#[0-9a-fA-F]{6}\b", tint, value)
    return re.sub(r"-st-accent-color\b", palette["accent"], value)


css = Gio.Resource.load(RESOURCE).lookup_data(SOURCE, 0).get_data().decode()
css = re.sub(r"/\*.*?\*/", "", css, flags=re.S)
# Les images du style sont relatives à son dossier dans les ressources de GNOME
css = re.sub(r"""url\(\s*["']?(?![a-z]+:|/)([^"')]+)["']?\s*\)""", rf'url("resource://{SOURCE.rsplit("/", 1)[0]}/\1")', css)
css = recolor(css)

own = re.sub(r"\{\{ (\w+) \}\}", lambda m: palette[m[1]], (ROOT / "gnome/shell.css").read_text())

TARGET.parent.mkdir(parents=True, exist_ok=True)
TARGET.unlink(missing_ok=True)
TARGET.write_text(
    "/* Généré par theme/gnome-shell.py, ne pas modifier */\n"
    + css + "\n" + own
)
print("Thème GNOME Shell généré")
