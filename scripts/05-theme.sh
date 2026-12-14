#!/usr/bin/env bash
# Push the theme (Home wallpaper, dock, clock screensaver) and make the clock the system screensaver.
# Usage: scripts/05-theme.sh [theme_dir]   (default: theme/example)
# Put your own pictures in the theme folder: wallpaper.jpg (Home) and clock.jpg (screensaver), 1920x1080.
source "$(dirname "$0")/common.sh"
T="${1:-$ROOT/theme/example}"; SRC="${CYT_DIR:-$HOME/.cache/firetv/cleanyourtv}"
[ -d "$SRC/tools" ] || { echo "Run scripts/04-install-launcher.sh first." >&2; exit 1; }
TMP="$(mktemp -d)/theme"; mkdir -p "$TMP"; cp "$T/config.json" "$TMP/"
[ -f "$T/wallpaper.jpg" ] && cp "$T/wallpaper.jpg" "$TMP/"
(cd "$SRC" && TV_HOST="$TV_HOST" tools/theme.sh "$TMP")
if [ -f "$T/clock.jpg" ]; then
  adb -s "$DEV" push "$T/clock.jpg" /sdcard/Android/data/com.gathin.tvhome/files/clock.jpg >/dev/null && echo "Screensaver picture pushed"
fi
set_secure screensaver_components com.gathin.tvhome/.ClockDream
echo "Screensaver set. Undo theme: (cd $SRC && TV_HOST=$TV_HOST tools/theme.sh --reset)"
