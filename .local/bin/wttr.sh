#!/bin/bash

GREEN='\033[0;32m'

curl -fsS --max-time 10 -G -d "F" "https://wttr.in" || echo "Weather service unavailable"
echo -e "$GREEN"
read -rp "Press Enter to continue" </dev/tty
