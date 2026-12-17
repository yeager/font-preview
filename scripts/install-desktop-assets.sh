#!/bin/sh
# Install desktop launchers and matching icons into a prefix or package root.
set -eu
root=$(CDPATH= cd -- "$(dirname -- "$0")/.." && pwd)
destination="${DESTDIR:-}${PREFIX:-/usr/local}"
install -Dm644 "$root/data/icons/font-preview.svg" "$destination/share/icons/hicolor/scalable/apps/font-preview.svg"
install -Dm644 "$root/data/icons/se.danielnylander.FontPreview.svg" "$destination/share/icons/hicolor/scalable/apps/se.danielnylander.FontPreview.svg"
install -Dm644 "$root/data/se.danielnylander.FontPreview.desktop" "$destination/share/applications/se.danielnylander.FontPreview.desktop"
