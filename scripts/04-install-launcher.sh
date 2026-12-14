#!/usr/bin/env bash
# Build the Clean Your TV launcher (MIT, github.com/Gathin23/cleanyourtv) at a pinned commit, apply this repo's
# Fire OS 7 patch, and install it on top of Amazon's home (no root).
# Needs: git, python3, JDK 17, Android SDK platform 34 + build-tools 34 (see README "Requirements").
# Optional: WEATHER_CITY="Paris" WEATHER_LAT=48.85 WEATHER_LON=2.35 for the screensaver temperature line.
source "$(dirname "$0")/common.sh"
UPSTREAM=https://github.com/Gathin23/cleanyourtv.git
PIN=84aef1ae5929e5bdb22a02df274de7d318c65656
SRC="${CYT_DIR:-$HOME/.cache/firetv/cleanyourtv}"
CITY="${WEATHER_CITY:-Paris}"; LAT="${WEATHER_LAT:-48.85}"; LON="${WEATHER_LON:-2.35}"
[ -d "$SRC/.git" ] || { mkdir -p "$(dirname "$SRC")"; git clone "$UPSTREAM" "$SRC"; }
cd "$SRC" || exit 1
git fetch -q origin "$PIN" 2>/dev/null || git fetch -q origin
git checkout -q -f -B firetv-fireos7 "$PIN"   # -f: a re-run starts from a clean pinned tree
git apply "$ROOT/patches/cleanyourtv-fireos7.patch"
F=launcher/app/src/main/java/com/gathin/tvhome/ClockScene.java
esc() { printf '%s' "$1" | sed -e 's/[\\/&"]/\\&/g'; }
sed -i.bak -e "s/__LAT__/$(esc "$LAT")/" -e "s/__LON__/$(esc "$LON")/" -e "s/__CITY__/$(esc "$CITY")/" "$F" && rm -f "$F.bak"
[ -x tools/venv/bin/python ] || { python3 -m venv tools/venv && tools/venv/bin/pip install -q -r tools/requirements.txt; }
cd launcher || exit 1
pm_before=$(A pm list packages com.gathin.tvhome)
STOCK_LAUNCHER=none HOME_KEY_SERVICE=1 TV_HOST="$TV_HOST" ./build-and-install.sh
[ -n "$pm_before" ] || mark_installed com.gathin.tvhome
echo "Launcher installed. Next: scripts/05-theme.sh"
