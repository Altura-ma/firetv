#!/usr/bin/env bash
# Snapshot packages and settings before changing anything. Stays on YOUR computer (it contains your advertising ID).
source "$(dirname "$0")/common.sh"
B="$STATE_DIR/$(date +%Y%m%d-%H%M)"; mkdir -p "$B"
A getprop ro.product.model > "$B/model.txt"; A getprop ro.build.version.name >> "$B/model.txt"
A pm list packages -e | sort > "$B/enabled.txt"
A pm list packages -d | sort > "$B/disabled.txt"
for ns in global secure system; do A settings list $ns > "$B/settings-$ns.txt"; done
A settings get secure screensaver_components > "$B/screensaver.txt"
ln -sfn "$B" "$STATE_DIR/latest"
echo "Backup: $B"; cat "$B/model.txt"
