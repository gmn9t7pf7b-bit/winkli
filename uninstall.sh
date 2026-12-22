#!/bin/bash
# Removes Winkli, its hooks in ~/.claude/settings.json and its data.
#   curl -fsSL https://raw.githubusercontent.com/gmn9t7pf7b-bit/winkli/main/uninstall.sh | bash
set -euo pipefail

main() {
  local app
  for app in "$HOME/Applications/Winkli.app" /Applications/Winkli.app; do
    [ -d "$app" ] || continue
    "$app/Contents/MacOS/Winkli" disconnect      # stops here if the settings file cannot be read
    pkill -f "$app/Contents/MacOS/Winkli" 2>/dev/null || true
    rm -rf "$app"
    echo "Removed: $app"
  done
  rm -rf "$HOME/Library/Application Support/Winkli"
  defaults delete io.github.gmn9t7pf7b-bit.winkli 2>/dev/null || true
  echo "Done. Backups of your Claude settings (settings.json.winkli-backup-*) stay in ~/.claude."
}

main
