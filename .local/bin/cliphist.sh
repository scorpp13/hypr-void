#!/bin/bash

case "${1:-}" in
  d)
	sel=$(cliphist list | fuzzel -d --with-nth 2)
	[ -n "$sel" ] && printf '%s\n' "$sel" | cliphist delete
	;;
  w)
	if [ "$(printf 'Wipe clipboard\nCancel' | fuzzel -d)" = "Wipe clipboard" ]; then
	  cliphist wipe
    fi
    ;;
  *)
    sel=$(cliphist list | fuzzel -d --with-nth 2)
    [ -n "$sel" ] && printf '%s\n' "$sel" | cliphist decode | wl-copy
    ;;
esac
