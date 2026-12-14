#!/usr/bin/env bash
# Undo everything this repo did: re-enable packages, restore settings, screensaver, remove added apps.
source "$(dirname "$0")/common.sh"
[ -f "$STATE_DIR/disabled-by-firetv.txt" ] && while read -r p; do A pm enable "$p" >/dev/null && echo "on  $p"; done < "$STATE_DIR/disabled-by-firetv.txt"
[ -f "$STATE_DIR/settings-changed.txt" ] && while IFS='=' read -r k v; do [ "$v" = null ] && A settings delete secure "$k" >/dev/null || A settings put secure "$k" "$v"; echo "set $k=$v"; done < "$STATE_DIR/settings-changed.txt"
[ -f "$STATE_DIR/latest/screensaver.txt" ] && A settings put secure screensaver_components "$(cat "$STATE_DIR/latest/screensaver.txt")"
A cmd appops set io.github.jqssun.airplay PICTURE_IN_PICTURE default 2>/dev/null || true
for p in com.gathin.tvhome io.github.jqssun.airplay; do adb -s "$DEV" uninstall "$p" >/dev/null 2>&1 && echo "removed $p"; done
rm -f "$STATE_DIR/disabled-by-firetv.txt" "$STATE_DIR/settings-changed.txt"
echo "Done. Reboot: adb -s $DEV reboot"
