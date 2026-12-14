#!/usr/bin/env bash
# Shared helpers. Every script needs TV_HOST=<fire tv ip>.
set -euo pipefail
: "${TV_HOST:?Set TV_HOST to your Fire TV IP, e.g. TV_HOST=192.168.1.50 $0}"
ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
export ROOT
DEV="$TV_HOST:5555"
STATE_DIR="${STATE_DIR:-$HOME/firetv-backup}"
mkdir -p "$STATE_DIR"
command -v adb >/dev/null || { echo "adb not found. macOS: brew install android-platform-tools" >&2; exit 1; }
adb connect "$DEV" >/dev/null 2>&1 || true
adb -s "$DEV" get-state >/dev/null 2>&1 || { echo "Cannot reach $DEV. Enable ADB debugging on the Fire TV and accept the prompt on screen." >&2; exit 1; }
A() { adb -s "$DEV" shell "$@" | tr -d '\r'; }
# Remember a secure setting's original value once (restore.sh puts it back), then set the new value.
set_secure() { local old; old=$(A settings get secure "$1" || true); grep -q "^$1=" "$STATE_DIR/settings-changed.txt" 2>/dev/null || echo "$1=$old" >> "$STATE_DIR/settings-changed.txt"; A settings put secure "$1" "$2"; echo "$1: $old -> $2"; }
# Note an app this repo installed (restore.sh only uninstalls apps listed here).
mark_installed() { grep -qx "$1" "$STATE_DIR/installed-by-firetv.txt" 2>/dev/null || echo "$1" >> "$STATE_DIR/installed-by-firetv.txt"; }
# Package names from a list file: first word of each non-comment line.
pkgs() { grep -vE '^\s*(#|$)' "$1" | awk '{print $1}'; }
