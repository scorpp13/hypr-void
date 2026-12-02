#!/bin/bash

DIR="$HOME/Pictures/screenshots/"
NAME="screenshot_$(date +%d%m%Y_%H%M%S).png"
mkdir -p "$DIR"

option1="Selected area"
option2="Fullscreen (delay 3 sec)"
option3="Current display (delay 3 sec)"

options="$option1\n$option2\n$option3"

choice=$(echo -e "$options" | fuzzel -d --anchor center -p "Take Screenshot")

case $choice in
	"$option1")
		if region=$(slurp); then
			grim -g "$region" "$DIR$NAME"
			wl-copy < "$DIR$NAME"
			notify-send "Screenshot created" "Mode: Selected area"
			swappy -f "$DIR$NAME"
		fi
		;;
	"$option2")
		sleep 3
		grim "$DIR$NAME"
		wl-copy < "$DIR$NAME"
		notify-send "Screenshot created" "Mode: Fullscreen"
		swappy -f "$DIR$NAME"
		;;
	"$option3")
		sleep 3
		monitor="$(hyprctl monitors -j | jq -r '.[] | select(.focused) | .name')"
		grim -o "$monitor" "$DIR$NAME"
		wl-copy < "$DIR$NAME"
		notify-send "Screenshot created" "Mode: Current display"
		swappy -f "$DIR$NAME"
		;;
esac
