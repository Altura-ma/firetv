#!/usr/bin/env bash
# Turn off ad tracking and usage data uploads. Old values are saved for restore.sh.
source "$(dirname "$0")/common.sh"
set_secure USAGE_METRICS_UPLOAD_ENABLED 0
set_secure amz_limit_ad_tracking 1
set_secure limit_ad_tracking 1
set_secure pact_usage_collection_enabled 0
set_secure usage_metrics_marketing_enabled 0
