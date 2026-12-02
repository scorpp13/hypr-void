#!/bin/bash

if text=$(curl -fsS --max-time 8 -G --data-urlencode "format=1" "https://wttr.in"); then
	text=$(echo "$text" | sed -E 's/[[:space:]]+/ /g; s/^ //; s/ $//')
	if [[ -n "$text" && "$text" != *"Unknown location"* ]]; then
		if tooltip=$(curl -fsS --max-time 8 -G --data-urlencode "format=%l:+%C+%c+%t+%w+%m" "https://wttr.in"); then
			tooltip=$(echo "$tooltip" | sed -E 's/[[:space:]]+/ /g; s/^ //; s/ $//')
			printf '{"text":"%s", "tooltip":"%s"}\n' "${text//\"/\\\"}" "${tooltip//\"/\\\"}"
			exit 0
		fi
	fi
fi

echo '{"text":"Service Unavailable", "tooltip":"Service Unavailable"}'
