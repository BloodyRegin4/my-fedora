#!/usr/bin/env bash
set -euo pipefail

SRC="$(cd "$(dirname "$0")" && pwd)/grub/theme"
DEST="/boot/grub2/themes/my-fedora"
FONT="$SRC/fonts/Y2K_analog_legacy.ttf"
BG="$SRC/background.jpg"

[ -f "$FONT" ] || { echo "Missing font: $FONT (see README)"; exit 1; }
[ -f "$BG" ] || { echo "Missing background: $BG (see README)"; exit 1; }

sudo mkdir -p "$DEST"
sudo cp "$SRC/theme.txt" "$BG" "$DEST/"
sudo grub2-mkfont -s 24 -o "$DEST/y2k24.pf2" "$FONT"

echo "Theme installed in $DEST"
echo "Now check /etc/default/grub and run: sudo grub2-mkconfig -o /boot/grub2/grub.cfg"
