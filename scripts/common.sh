#!/usr/bin/env bash
# Shared helpers. Every script needs TV_HOST=<fire tv ip>.
set -euo pipefail
: "${TV_HOST:?Set TV_HOST to your Fire TV IP, e.g. TV_HOST=192.168.1.50 $0}"
ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
DEV="$TV_HOST:5555"
STATE_DIR="${STATE_DIR:-$HOME/firetv-backup}"
mkdir -p "$STATE_DIR"
command -v adb >/dev/null || { echo "adb not found. macOS: brew install android-platform-tools" >&2; exit 1; }
adb connect "$DEV" >/dev/null 2>&1 || true
adb -s "$DEV" get-state >/dev/null 2>&1 || { echo "Cannot reach $DEV. Enable ADB debugging on the Fire TV and accept the prompt on screen." >&2; exit 1; }
A() { adb -s "$DEV" shell "$@" | tr -d '\r'; }
# Package names from a list file: first word of each non-comment line.
pkgs() { grep -vE '^\s*(#|$)' "$1" | awk '{print $1}'; }
