#!/bin/bash
set -euo pipefail

GREEN='\033[0;32m'

DIR="$(gum file --directory "$HOME")" || exit 0
INPUT="$(find "$DIR" -maxdepth 1 -type f | gum choose --limit 1)" || exit 0
[ -n "$INPUT" ] || exit 0

if ! gum confirm "Extract selected file?"; then
  notify-send "Canceled by user"
  exit 130
fi

cd "$DIR"

gum spin --title "Extracting..." -- bash -lc '
input="$1"
case "$input" in
  *.tar.bz2|*.tbz2) tar xjf "$input" ;;
  *.tar.gz|*.tgz)   tar xzf "$input" ;;
  *.tar.xz|*.txz)   tar xJf "$input" ;;
  *.tar.zst|*.tzst) tar --zstd -xf "$input" ;;
  *.tar)            tar xf "$input" ;;
  *.bz2)            bunzip2 "$input" ;;
  *.gz)             gunzip "$input" ;;
  *.zst)            unzstd "$input" ;;
  *.Z)              uncompress "$input" ;;
  *.zip)            unzip -n "$input" ;;
  *.rar)            unrar x -o- "$input" ;;
  *.7z)             7z x -aos "$input" ;;
  *)
    notify-send "$(basename "$input") isn'\''t a valid archive file"
    exit 1
    ;;
esac
' -- "$INPUT"

notify-send "Extracting finished"
echo -e "${GREEN}"
read -rp "Press Enter to continue" </dev/tty
