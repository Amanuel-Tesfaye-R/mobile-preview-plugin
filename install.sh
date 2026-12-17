#!/usr/bin/env bash
set -euo pipefail

REPO="https://github.com/Amanuel-Tesfaye-R/mobile-preview-plugin.git"
PLUGINS_ROOT="$HOME/.gemini/config/plugins"
DEST="$PLUGINS_ROOT/mobile-preview"

mkdir -p "$PLUGINS_ROOT"

if [ -d "$DEST/.git" ]; then
  echo "Updating existing Mobile Preview plugin at $DEST..."
  git -C "$DEST" pull --ff-only
elif [ -d "$DEST" ]; then
  echo "Backing up existing folder and installing fresh copy..."
  mv "$DEST" "${DEST}.bak.$(date +%Y%m%d%H%M%S)"
  git clone "$REPO" "$DEST"
else
  echo "Installing Mobile Preview plugin to $DEST..."
  git clone "$REPO" "$DEST"
fi

echo ""
echo "Mobile Preview plugin installed successfully!"
echo "Next steps:"
echo "  1. Open Customizations -> Plugins"
echo "  2. Toggle 'mobile-preview' ON"
echo "  3. Open Mobile Preview from the side pane"
