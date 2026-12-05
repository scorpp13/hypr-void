#!/bin/bash
exec 200>/tmp/waybar.lock
flock -n 200 || exit 0

pkill -x waybar || true
while pgrep -x waybar >/dev/null; do sleep 0.05; done

themestyle="/colour-bottom"
if [ -f ~/.cache/.themestyle.sh ]; then
  themestyle="$(cat ~/.cache/.themestyle.sh)"
else
  mkdir -p ~/.cache
  echo "$themestyle" > ~/.cache/.themestyle.sh
fi

# take first theme if multiple separated by ';'
IFS=';' read -ra arrThemes <<< "$themestyle"
theme="${arrThemes[0]}"

# normalize leading slash
theme="${theme#/}"

if [ ! -f "$HOME/.config/waybar/themes/$theme/style.css" ]; then
  theme="colour-bottom"
fi

cfg_file="config"
css_file="style.css"

waybar -c "$HOME/.config/waybar/themes/$theme/$cfg_file" \
       -s "$HOME/.config/waybar/themes/$theme/$css_file" 200>&- &
disown
