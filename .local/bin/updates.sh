#!/bin/bash

threshold_zero=-1
threshold_green=0
threshold_yellow=20
threshold_red=100

# Calculate available updates safely
if raw_out=$(xbps-install --memory-sync --dry-run --update 2>/dev/null); then
	updates=$(printf '%s\n' "$raw_out" | awk '$2 == "update" || $2 == "install" {c++} END {print c+0}')
else
	updates=0
fi

css_class="zero"
if [ "$updates" -gt $threshold_green ]; then
	css_class="green"
fi
if [ "$updates" -gt $threshold_yellow ]; then
	css_class="yellow"
fi
if [ "$updates" -gt $threshold_red ]; then
	css_class="red"
fi

if [ "$updates" -gt $threshold_zero ]; then
	printf '{"text": "%s", "alt": "%s", "tooltip": "%s Updates", "class": "%s"}' "$updates" "$updates" "$updates" "$css_class"
else
	printf '{"text": "0", "alt": "0", "tooltip": "0 Updates", "class": "zero"}'
fi
