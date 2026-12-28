#!/bin/bash
DEST_DIR="$HOME/Documents/SystemBackup"
mkdir -p "$DEST_DIR"

pacman -Qqe > "$DEST_DIR/pkglist.txt"
pacman -Qqem > "$DEST_DIR/aur-pkglist.txt"
