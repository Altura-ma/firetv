#!/usr/bin/env bash
# One command: backup + ads/tracking off + debloat (no launcher, nothing to build). Undo: scripts/restore.sh
D="$(dirname "$0")"
"$D/01-backup.sh" && "$D/02-privacy.sh" && "$D/03-debloat.sh" "$D/../lists/privacy.txt" "$D/../lists/ads-content.txt"
echo "Reboot the Fire TV to finish: adb -s $TV_HOST:5555 reboot"
