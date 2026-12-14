#!/usr/bin/env bash
# Undo everything this repo did: re-enable packages, restore settings (incl. screensaver), remove added apps.
source "$(dirname "$0")/common.sh"
if [ -f "$STATE_DIR/disabled-by-firetv.txt" ]; then
  while read -r p; do A pm enable "$p" >/dev/null 2>&1 && echo "on  $p" || echo "??  $p"; done < "$STATE_DIR/disabled-by-firetv.txt"
fi
if [ -f "$STATE_DIR/settings-changed.txt" ]; then
  while IFS='=' read -r k v; do
    if [ "$v" = null ]; then A settings delete secure "$k" >/dev/null || true; else A settings put secure "$k" "$v"; fi
    echo "set $k=$v"
  done < "$STATE_DIR/settings-changed.txt"
fi
if [ -f "$STATE_DIR/installed-by-firetv.txt" ]; then
  while read -r p; do [ "$p" = io.github.jqssun.airplay ] && A cmd appops set "$p" PICTURE_IN_PICTURE default >/dev/null 2>&1; adb -s "$DEV" uninstall "$p" >/dev/null 2>&1 && echo "removed $p" || true; done < "$STATE_DIR/installed-by-firetv.txt"
fi
rm -f "$STATE_DIR/disabled-by-firetv.txt" "$STATE_DIR/settings-changed.txt" "$STATE_DIR/installed-by-firetv.txt"
echo "Done. Reboot: adb -s $DEV reboot"
