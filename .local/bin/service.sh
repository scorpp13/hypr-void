#!/bin/bash
set -euo pipefail

sudo vsv
echo ""

if gum confirm "Show Help?"; then
  vsv --help
  echo ""
  if ! gum confirm "Stayin' Shell?"; then
    exit 0
  fi
fi

if command -v fish >/dev/null 2>&1; then
  exec fish
else
  exec "${SHELL:-/bin/bash}"
fi
