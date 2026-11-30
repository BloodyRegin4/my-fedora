#!/usr/bin/env bash
set -euo pipefail

SRC="$(cd "$(dirname "$0")" && pwd)/grub/theme"
DEST="/boot/grub2/themes/my-fedora"
FONT="$SRC/fonts/GrimeSlime-Regular.ttf"
BG="$SRC/background.jpg"

[ -f "$FONT" ] || { echo "Missing font: $FONT (see README)"; exit 1; }
[ -f "$BG" ] || { echo "Missing background: $BG (see README)"; exit 1; }

sudo mkdir -p "$DEST"
sudo find "$DEST" -maxdepth 1 -name "*.png" -delete
sudo cp "$SRC/theme.txt" "$SRC"/*.png "$BG" "$DEST/"
sudo find "$DEST" -maxdepth 1 -name "*.pf2" -delete
sudo grub2-mkfont -s 30 -o "$DEST/font.pf2" "$FONT"

echo "Theme installed in $DEST"
echo "Now check /etc/default/grub and run: sudo grub2-mkconfig -o /boot/grub2/grub.cfg"
