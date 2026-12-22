#!/bin/bash
# Installs or updates Winkli for macOS:
#   curl -fsSL https://raw.githubusercontent.com/gmn9t7pf7b-bit/winkli/main/install.sh | bash
# Downloads the latest release, checks its SHA-256 and puts Winkli.app into ~/Applications. No sudo.
set -euo pipefail

main() {
  local base="${WINKLI_BASE:-https://github.com/gmn9t7pf7b-bit/winkli/releases/latest/download}"
  local dest="${WINKLI_APPS:-$HOME/Applications}" name=Winkli-macOS.zip
  [ "$(uname)" = Darwin ] || { echo "Winkli needs macOS." >&2; exit 1; }
  [ "$(sw_vers -productVersion | cut -d. -f1)" -ge 13 ] || { echo "Winkli needs macOS 13 or later." >&2; exit 1; }
  tmp=$(mktemp -d); trap 'rm -rf "$tmp"' EXIT
  echo "Downloading Winkli ..."
  curl -fsSL --proto-redir '=https' "$base/$name" -o "$tmp/$name"
  curl -fsSL --proto-redir '=https' "$base/SHA256SUMS.txt" -o "$tmp/SHA256SUMS.txt"
  (cd "$tmp" && grep " $name\$" SHA256SUMS.txt | shasum -a 256 -c - >/dev/null) || { echo "Checksum does not match - stopped." >&2; exit 1; }
  ditto -x -k "$tmp/$name" "$tmp/new"
  codesign --verify --strict "$tmp/new/Winkli.app"
  mkdir -p "$dest"
  pkill -f "$dest/Winkli.app/Contents/MacOS/Winkli" 2>/dev/null || true
  rm -rf "$dest/Winkli.app"
  mv "$tmp/new/Winkli.app" "$dest/Winkli.app"
  echo "Installed: $dest/Winkli.app"
  [ -n "${WINKLI_NO_START:-}" ] || open "$dest/Winkli.app"
}

main
