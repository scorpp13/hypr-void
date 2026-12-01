#!/bin/bash

#config_file=~/.config/hypr/conf/keybindings.conf
#keybinds=$(grep -oP '(?<=bind = ).*' $config_file)
#keybinds=$(echo "$keybinds" | sed 's/$mainMod/SUPER/g'|  sed 's/,\([^,]*\)$/ = \1/' | sed 's/, exec//g' | sed 's/^,//g')
#fuzzel -d <<< "$keybinds"

hyprctl binds -j | jq -j '
  def pad28: . + (" " * ([0, 28 - length] | max));
  .[]
  | select(.description != "") as $b
  | [
      (if ($b.modmask / 64 | floor) % 2 == 1 then "SUPER" else empty end),
      (if ($b.modmask / 8  | floor) % 2 == 1 then "ALT"   else empty end),
      (if ($b.modmask / 4  | floor) % 2 == 1 then "CTRL"  else empty end),
      (if ($b.modmask / 1  | floor) % 2 == 1 then "SHIFT" else empty end),
      (($b.key // "") | ascii_upcase)
    ]
  | map(select(. != ""))
  | join(" + ")
  | "\(pad28)\n \($b.description)\u0000"
' | fuzzel --dmenu0 --counter --config="$HOME"/.config/fuzzel/dfuzzel.ini
