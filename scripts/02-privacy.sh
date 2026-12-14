#!/usr/bin/env bash
# Turn off ad tracking and usage data uploads. Old values are saved for restore.sh.
source "$(dirname "$0")/common.sh"
OUT="$STATE_DIR/settings-changed.txt"
set_key() { old=$(A settings get secure "$1"); grep -q "^$1=" "$OUT" 2>/dev/null || echo "$1=$old" >> "$OUT"; A settings put secure "$1" "$2"; echo "$1: $old -> $2"; }
set_key USAGE_METRICS_UPLOAD_ENABLED 0
set_key amz_limit_ad_tracking 1
set_key limit_ad_tracking 1
set_key pact_usage_collection_enabled 0
set_key usage_metrics_marketing_enabled 0
