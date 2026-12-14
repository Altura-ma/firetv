#!/usr/bin/env bash
# AirPlay receiver (iPhone screen mirroring, nothing to install on the iPhone):
# AirPlay Server, GPL-3.0, github.com/jqssun/android-airplay-server (UxPlay inside).
source "$(dirname "$0")/common.sh"
TMP="$(mktemp -d)"
URL=$(curl -fsSL https://api.github.com/repos/jqssun/android-airplay-server/releases/latest \
  | python3 -c 'import json,sys;print([a["browser_download_url"] for a in json.load(sys.stdin)["assets"] if a["name"].endswith(".apk")][0])')
echo "Downloading $URL"; curl -fsSL -o "$TMP/airplay.apk" "$URL"
pm_before=$(A pm list packages io.github.jqssun.airplay)
adb -s "$DEV" install -r "$TMP/airplay.apk"
[ -n "$pm_before" ] || mark_installed io.github.jqssun.airplay
# Stop it from shrinking into a corner window (picture-in-picture) when you leave it during a session.
A cmd appops set io.github.jqssun.airplay PICTURE_IN_PICTURE ignore
A monkey -p io.github.jqssun.airplay -c android.intent.category.LEANBACK_LAUNCHER 1 >/dev/null 2>&1 || true
echo "Open AirPlay Server > Settings on the TV: turn on 'Start server at boot' and 'Run in background', set 'Server name'."
