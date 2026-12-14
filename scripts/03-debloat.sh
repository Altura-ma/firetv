#!/usr/bin/env bash
# Disable (never uninstall) the packages in one or more lists. Usage: scripts/03-debloat.sh lists/privacy.txt [...]
source "$(dirname "$0")/common.sh"
[ $# -ge 1 ] || { echo "Usage: $0 lists/<file>.txt [...]" >&2; exit 2; }
LOG="$STATE_DIR/disabled-by-firetv.txt"
for list in "$@"; do
  echo "== $list"
  for p in $(pkgs "$list"); do
    r=$(A pm disable-user --user 0 "$p" 2>&1 | head -1 || true)
    case "$r" in
      *"new state: disabled"*) grep -qx "$p" "$LOG" 2>/dev/null || echo "$p" >> "$LOG"; echo "  off  $p" ;;
      *protected*)             echo "  skip $p (protected by Amazon)" ;;
      *"Unknown package"*)     echo "  skip $p (not on this device)" ;;
      *)                       echo "  skip $p (${r:-no answer})" ;;
    esac
  done
done
echo "Reboot recommended: adb -s $DEV reboot"
