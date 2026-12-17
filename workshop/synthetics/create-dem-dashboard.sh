#!/usr/bin/env bash
# Creates or updates the "Digital Experience — Astronomy Shop" dashboard group,
# the "[NAME OF WORKSHOP] DEM" dashboard (9 charts), and its 2 local data links
# used on page 6 of the DEM module:
#   splunk4rookies/observability-cloud-2027/modules/5-dem/6-dashboard.md
#
# Idempotent: if the dashboard group and dashboard already exist (matched by
# exact name), existing charts, dashboard layout/filters, and local data links
# are updated in place instead of creating duplicates. Any stale charts removed
# from the dashboard definition are deleted after the update succeeds.
#
# Requires: curl, jq, and a local splunk.env file next to this script (kept
# outside any git repo).
#
# splunk.env supports two formats:
#   1) Multi-org (recommended):
#        WORKSHOP="[NAME OF WORKSHOP]"
#        ORGS=(AMER EMEA APAC)
#        ORG_AMER_REALM="us1"
#        ORG_AMER_TOKEN="<org API access token>"
#        # Optional per-org overrides: _WORKSHOP, _DASHBOARD_NAME, _GROUP_NAME,
#        # _RUM_ENVIRONMENT, _RUM_APP, _APP_URL
#   2) Single-org:
#        SPLUNK_REALM="us1"
#        SPLUNK_ACCESS_TOKEN="<org API access token>"
#        WORKSHOP="[NAME OF WORKSHOP]"
#
# Usage:
#   ./create-dem-dashboard.sh                 # deploy all orgs in splunk.env
#   ./create-dem-dashboard.sh AMER            # deploy only AMER from splunk.env
#   ./create-dem-dashboard.sh AMER EMEA       # deploy selected orgs
#   ENV_FILE=/path/to/custom.env ./create-dem-dashboard.sh

set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "$0")" && pwd)"
ENV_FILE="${ENV_FILE:-${SCRIPT_DIR}/splunk.env}"

if [[ "$ENV_FILE" != "/dev/null" ]]; then
  if [[ ! -f "$ENV_FILE" ]]; then
    echo "Env file not found: $ENV_FILE" >&2
    exit 1
  fi
  # shellcheck source=/dev/null
  source "$ENV_FILE"
fi

get_org_var() {
  local org="$1" field="$2" default_val="${3:-}"
  local var="ORG_${org}_${field}"
  if [[ -n "${!var+x}" ]]; then
    printf '%s' "${!var}"
  else
    printf '%s' "$default_val"
  fi
}

id_or_die() {
  local action="$1" label="$2" response id
  response="$(cat)"
  id="$(jq -r '.id // empty' <<<"$response" 2>/dev/null || true)"
  if [[ -z "$id" ]]; then
    echo "Request failed ($action $label):" >&2
    echo "$response" >&2
    exit 1
  fi
  echo "${action} ${label}: ${id}" >&2
  echo "$id"
}

find_groups_by_exact_name() {
  local api="$1" token="$2" group_name="$3"
  # GET /v2/dashboardgroup?name=... accepts ASCII only, so query with the
  # leading ASCII prefix and match exact name in jq.
  local ascii_query
  ascii_query="$(LC_ALL=C printf '%s' "$group_name" | sed 's/[^ -~].*$//' | sed 's/[[:space:]]*$//')"
  [[ -z "$ascii_query" ]] && ascii_query="$group_name"

  local offset=0 limit=50 total=0 all='[]' page count
  while :; do
    page="$(curl -sS -G "$api/dashboardgroup" \
      -H "X-SF-TOKEN: $token" \
      --data-urlencode "name=$ascii_query" \
      --data-urlencode "limit=$limit" \
      --data-urlencode "offset=$offset")"
    if ! jq -e '.results | type == "array"' >/dev/null 2>&1 <<<"$page"; then
      echo "Failed to query dashboard groups:" >&2
      echo "$page" >&2
      exit 1
    fi
    all="$(jq -c -s '.[0] + (.[1].results | map(select(.name == $n)))' --arg n "$group_name" <<<"$all"$'\n'"$page")"
    count="$(jq -r '.results | length' <<<"$page")"
    total="$(jq -r '.count // 0' <<<"$page")"
    offset=$((offset + count))
    if (( count == 0 || offset >= total )); then
      break
    fi
  done
  printf '%s' "$all"
}

upsert_chart() {
  local label="$1" payload chart_name existing_id
  payload="$(cat)"
  chart_name="$(jq -r '.name' <<<"$payload")"
  existing_id="$(jq -r --arg n "$chart_name" '.[$n] // empty' <<<"$EXISTING_CHARTS_JSON")"

  if [[ -n "$existing_id" ]]; then
    curl -sS -X PUT "$API/chart/$existing_id" \
      -H "Content-Type: application/json" -H "X-SF-TOKEN: $TOKEN" \
      -d "$payload" | id_or_die "Updated" "$label"
  else
    curl -sS -X POST "$API/chart" \
      -H "Content-Type: application/json" -H "X-SF-TOKEN: $TOKEN" \
      -d "$payload" | id_or_die "Created" "$label"
  fi
}

upsert_crosslink() {
  local label="$1" prop="$2" payload existing_id
  payload="$(cat)"
  existing_id="$(jq -r --arg ctx "$DASHBOARD_ID" --arg prop "$prop" \
    '[.results[]? | select(.contextId == $ctx and .propertyName == $prop and ((.propertyValue // "") == ""))][0].id // empty' \
    <<<"$EXISTING_LINKS_JSON")"

  if [[ -n "$existing_id" ]]; then
    curl -sS -X PUT "$API/crosslink/$existing_id" \
      -H "Content-Type: application/json" -H "X-SF-TOKEN: $TOKEN" \
      -d "$payload" | id_or_die "Updated" "Data link: $label" >/dev/null
  else
    curl -sS -X POST "$API/crosslink" \
      -H "Content-Type: application/json" -H "X-SF-TOKEN: $TOKEN" \
      -d "$payload" | id_or_die "Created" "Data link: $label" >/dev/null
  fi
}

deploy_org() {
  local org_label="$1"
  local default_workshop="${WORKSHOP:-[NAME OF WORKSHOP]}"
  local default_group="${GROUP_NAME:-Digital Experience — Astronomy Shop}"

  if [[ -n "$org_label" ]]; then
    REALM="$(get_org_var "$org_label" "REALM" "")"
    TOKEN="$(get_org_var "$org_label" "TOKEN" "")"
    ORG_WORKSHOP="$(get_org_var "$org_label" "WORKSHOP" "$default_workshop")"
    ORG_GROUP_NAME="$(get_org_var "$org_label" "GROUP_NAME" "$default_group")"
    ORG_DASHBOARD_NAME="$(get_org_var "$org_label" "DASHBOARD_NAME" "${DASHBOARD_NAME:-${ORG_WORKSHOP}}")"
    ORG_RUM_ENVIRONMENT="$(get_org_var "$org_label" "RUM_ENVIRONMENT" "${RUM_ENVIRONMENT:-${ORG_WORKSHOP}-workshop}")"
    ORG_RUM_APP="$(get_org_var "$org_label" "RUM_APP" "${RUM_APP:-${ORG_WORKSHOP}-store}")"
    ORG_APP_URL="$(get_org_var "$org_label" "APP_URL" "${SPLUNK_APP_URL:-}")"
  else
    org_label="default"
    REALM="${SPLUNK_REALM:-<REALM>}"
    TOKEN="${SPLUNK_ACCESS_TOKEN:-<PASTE TOKEN HERE>}"
    ORG_WORKSHOP="$default_workshop"
    ORG_GROUP_NAME="$default_group"
    ORG_DASHBOARD_NAME="${DASHBOARD_NAME:-${ORG_WORKSHOP}}"
    ORG_RUM_ENVIRONMENT="${RUM_ENVIRONMENT:-${ORG_WORKSHOP}-workshop}"
    ORG_RUM_APP="${RUM_APP:-${ORG_WORKSHOP}-store}"
    ORG_APP_URL="${SPLUNK_APP_URL:-}"
  fi

  case "$TOKEN$REALM" in
    *"<"*|"")
      echo "[${org_label}] Set realm and API token in ${ENV_FILE} first." >&2
      exit 1
      ;;
  esac
  if [[ -z "$TOKEN" || -z "$REALM" ]]; then
    echo "[${org_label}] Missing realm or API token in ${ENV_FILE}." >&2
    exit 1
  fi

  API="https://api.${REALM}.signalfx.com/v2"
  APP_URL="${ORG_APP_URL:-https://app.${REALM}.signalfx.com}"
  while [[ "$APP_URL" == */ ]]; do APP_URL="${APP_URL%/}"; done

  echo "=== [${org_label}] Deploying '${ORG_DASHBOARD_NAME}' in '${ORG_GROUP_NAME}' (realm: ${REALM}) ===" >&2

  # -------------------------------------------------------------------------
  # 1. Find existing dashboard group and dashboard (or prepare to create them)
  # -------------------------------------------------------------------------

  local matching_groups match_count
  matching_groups="$(find_groups_by_exact_name "$API" "$TOKEN" "$ORG_GROUP_NAME")"
  match_count="$(jq -r 'length' <<<"$matching_groups")"

  GROUP_ID=""
  EXISTING_DASHBOARD_ID=""
  EXISTING_DASHBOARD_JSON=""
  EXISTING_CHARTS_JSON='{}'
  OLD_CHART_IDS=()

  if (( match_count > 1 )); then
    echo "Warning: found ${match_count} dashboard groups named '${ORG_GROUP_NAME}': $(jq -r '[.[].id] | join(", ")' <<<"$matching_groups")" >&2
  fi

  if (( match_count > 0 )); then
    # Look for an existing dashboard with the exact target name inside any matching group.
    local gid did dash_json dash_name
    while IFS= read -r gid; do
      [[ -z "$gid" ]] && continue
      while IFS= read -r did; do
        [[ -z "$did" ]] && continue
        dash_json="$(curl -sS "$API/dashboard/$did" -H "X-SF-TOKEN: $TOKEN")"
        dash_name="$(jq -r '.name // empty' <<<"$dash_json" 2>/dev/null || true)"
        if [[ "$dash_name" == "$ORG_DASHBOARD_NAME" ]]; then
          GROUP_ID="$gid"
          EXISTING_DASHBOARD_ID="$did"
          EXISTING_DASHBOARD_JSON="$dash_json"
          break 2
        fi
      done < <(jq -r --arg gid "$gid" '.[] | select(.id == $gid) | .dashboards[]?' <<<"$matching_groups")
    done < <(jq -r '.[].id' <<<"$matching_groups")

    # If the dashboard wasn't found yet, reuse the first non-empty matching group (or first match).
    if [[ -z "$GROUP_ID" ]]; then
      GROUP_ID="$(jq -r '([.[] | select((.dashboards | length) > 0)][0] // .[0]).id' <<<"$matching_groups")"
    fi
    echo "Reusing Dashboard group: ${GROUP_ID}" >&2
  else
    # empty=true skips the blank dashboard the API otherwise adds to a new group.
    GROUP_ID=$(curl -sS -X POST "$API/dashboardgroup?empty=true" \
      -H "Content-Type: application/json" -H "X-SF-TOKEN: $TOKEN" \
      -d @- <<JSON | id_or_die "Created" "Dashboard group"
{
  "name": "${ORG_GROUP_NAME}",
  "description": "Synthetics and RUM side by side for the Splunk4Rookies DEM module."
}
JSON
    )
  fi

  # If updating an existing dashboard, map its current charts by name so we update them in place.
  if [[ -n "$EXISTING_DASHBOARD_ID" ]]; then
    echo "Found existing Dashboard: ${EXISTING_DASHBOARD_ID} (will update in place)" >&2
    local cid chart_json cname
    while IFS= read -r cid; do
      [[ -z "$cid" ]] && continue
      OLD_CHART_IDS+=("$cid")
      chart_json="$(curl -sS "$API/chart/$cid" -H "X-SF-TOKEN: $TOKEN")"
      cname="$(jq -r '.name // empty' <<<"$chart_json" 2>/dev/null || true)"
      if [[ -n "$cname" ]]; then
        EXISTING_CHARTS_JSON="$(jq -c --arg n "$cname" --arg id "$cid" 'if has($n) then . else . + {($n): $id} end' <<<"$EXISTING_CHARTS_JSON")"
      fi
    done < <(jq -r '.charts[]?.chartId // empty' <<<"$EXISTING_DASHBOARD_JSON")
  fi

  # -------------------------------------------------------------------------
  # 2. Create or update the 9 charts
  # -------------------------------------------------------------------------

  # Row 1: alert on it
  TXN_DURATION_ID=$(upsert_chart "Transaction duration" <<JSON
{
  "name": "Transaction duration",
  "description": "Mean Checkout synthetic transaction duration by location. Checkout is the transaction-level detector scope from page 4.",
  "programText": "A = data('synthetics.duration.time.ms', filter=filter('test_type', 'browser') and filter('workshop', '*') and filter('transaction', 'Checkout')).mean(by=['location']).publish(label='A')",
  "options": {
    "type": "TimeSeriesChart",
    "defaultPlotType": "LineChart",
    "lineChartOptions": { "showDataMarkers": true },
    "onChartLegendOptions": { "showLegend": true, "dimensionInLegend": "location" },
    "axes": [ { "label": "Duration", "min": 0 } ],
    "publishLabelOptions": [
      { "label": "A", "displayName": "Checkout", "valueUnit": "Millisecond" }
    ]
  }
}
JSON
  )

  UPTIME_BY_LOCATION_ID=$(upsert_chart "Success by location" <<JSON
{
  "name": "Test Success by location",
  "description": "Is an issue app-wide or regional?",
  "programText": "A = data('synthetics.run.count', filter=filter('success', 'true') and filter('test', '*') and filter('workshop', '*')).sum(by=['test', 'test_id', 'test_type', 'location']).sum(over=Args.get('ui.dashboard_window', '15m')).publish(label='A', enable=False)\nB = data('synthetics.run.count', filter=filter('test', '*') and filter('workshop', '*')).sum(by=['test', 'test_id', 'test_type', 'location']).sum(over=Args.get('ui.dashboard_window', '15m')).publish(label='B', enable=False)\nC = (A/B*100).publish(label='C')",
  "options": {
    "type": "Heatmap",
    "groupBy": [ "location" ],
    "colorBy": "Scale",
    "colorScale2": [
      { "gte": 100, "paletteIndex": 20 },
      { "gt": 90, "lt": 100, "paletteIndex": 19 },
      { "gt": 75, "lte": 90, "paletteIndex": 18 },
      { "gt": 50, "lte": 75, "paletteIndex": 17 },
      { "lte": 50, "paletteIndex": 16 }
    ],
    "sortProperty": "value",
    "sortDirection": "Ascending",
    "unitPrefix": "Metric",
    "publishLabelOptions": [
      { "label": "C", "displayName": "Success rate", "valueSuffix": "%" }
    ]
  }
}
JSON
  )

  UPTIME_BY_TEST_ID=$(upsert_chart "Uptime by attendee test" <<JSON
{
  "name": "Uptime by attendee test",
  "description": "Find your own [NAME OF WORKSHOP]-[YOUR INITIALS]-checkout test. Also the instructor's cleanup list.",
  "programText": "A = data('synthetics.run.uptime.percent', filter=filter('test_type', 'browser') and filter('workshop', '*')).mean(by=['test', 'test_id', 'test_type']).mean(over=Args.get('ui.dashboard_window', '1h')).publish(label='A')",
  "options": {
    "type": "List",
    "sortBy": "+value",
    "colorBy": "Scale",
    "colorScale2": [
      { "gte": 100, "paletteIndex": 20 },
      { "gte": 90, "lt": 100, "paletteIndex": 18 },
      { "lt": 90, "paletteIndex": 16 }
    ],
    "maximumPrecision": 3,
    "unitPrefix": "Metric",
    "legendOptions": {
      "fields": [
        { "property": "test", "enabled": true },
        { "property": "test_id", "enabled": false },
        { "property": "test_type", "enabled": false },
        { "property": "sf_originatingMetric", "enabled": false },
        { "property": "sf_metric", "enabled": false }
      ]
    },
    "publishLabelOptions": [
      { "label": "A", "displayName": "Uptime", "valueSuffix": "%" }
    ]
  }
}
JSON
  )

  # Row 2: customer impact
  PLACEORDER_ID=$(upsert_chart "PlaceOrder P75" <<JSON
{
  "name": "PlaceOrder P75 duration",
  "description": "Real user checkout duration. The field version of the Checkout transaction above.",
  "programText": "A = data('rum.workflow.time.ns.p75', filter=filter('sf_product', 'web') and filter('sf_environment', '*') and filter('app', '*') and filter('workflow.name', 'PlaceOrder')).mean(by=['app']).publish(label='A')",
  "options": {
    "type": "TimeSeriesChart",
    "defaultPlotType": "LineChart",
    "onChartLegendOptions": { "showLegend": true, "dimensionInLegend": "sf_metric" },
    "axes": [ { "label": "Duration", "min": 0 } ],
    "publishLabelOptions": [
      { "label": "A", "displayName": "PlaceOrder P75", "valueUnit": "Nanosecond" }
    ]
  }
}
JSON
  )

  CHECKOUT_COMPARE_ID=$(upsert_chart "Checkout lab vs field" <<JSON
{
  "name": "Checkout: lab vs field",
  "description": "Comparing Lab and Field helps us understand where the underlying cause might be",
  "programText": "A = data('synthetics.duration.time.ms', filter=filter('test_type', 'browser') and filter('workshop', '*') and filter('transaction', 'Checkout')).mean().publish(label='A')\nB = data('rum.workflow.time.ns.p75', filter=filter('sf_product', 'web') and filter('sf_environment', '*') and filter('app', '*') and filter('workflow.name', 'PlaceOrder')).mean(by=['app']).publish(label='B')",
  "options": {
    "type": "TimeSeriesChart",
    "defaultPlotType": "LineChart",
    "lineChartOptions": { "showDataMarkers": true },
    "onChartLegendOptions": { "showLegend": true, "dimensionInLegend": "sf_metric" },
    "axes": [
      { "label": "Lab (Synthetics)", "min": 0 },
      { "label": "Field (RUM P75)", "min": 0 }
    ],
    "publishLabelOptions": [
      { "label": "A", "displayName": "Lab (Checkout transaction)", "valueUnit": "Millisecond", "yAxis": 0 },
      { "label": "B", "displayName": "Field (PlaceOrder P75)", "valueUnit": "Nanosecond", "yAxis": 1 }
    ]
  }
}
JSON
  )

  PAGE_VIEWS_ID=$(upsert_chart "Page views" <<JSON
{
  "name": "Real user page views",
  "description": "Traffic context for attendee test uptime above: is anyone shopping right now?",
  "programText": "A = data('rum.page_view.count', filter=filter('sf_product', 'web') and filter('sf_environment', '*') and filter('app', '*'), rollup='sum').sum(by=['app']).publish(label='A')",
  "options": {
    "type": "TimeSeriesChart",
    "defaultPlotType": "LineChart",
    "onChartLegendOptions": { "showLegend": true, "dimensionInLegend": "app" },
    "axes": [ { "label": "Page views", "min": 0 } ],
    "publishLabelOptions": [
      { "label": "A", "displayName": "Page views" }
    ]
  }
}
JSON
  )

  # Row 3: experience quality & reference
  LCP_COMPARE_ID=$(upsert_chart "LCP lab vs field" <<JSON
{
  "name": "LCP: lab vs field",
  "description": "Lab fast and field slow: look at user networks, devices, or scenarios outside the test.",
  "programText": "A = data('synthetics.webvitals_lcp.time.ms', filter=filter('test_type', 'browser') and filter('workshop', '*')).mean().publish(label='A')\nB = data('rum.webvitals_lcp.time.ns.p75', filter=filter('sf_product', 'web') and filter('sf_environment', '*') and filter('app', '*')).mean(by=['app']).publish(label='B')",
  "options": {
    "type": "TimeSeriesChart",
    "defaultPlotType": "LineChart",
    "lineChartOptions": { "showDataMarkers": true },
    "onChartLegendOptions": { "showLegend": true, "dimensionInLegend": "sf_metric" },
    "axes": [
      { "label": "Lab LCP", "min": 0, "lowWatermark": 2500, "lowWatermarkLabel": "Lab Good (2.5 s)", "highWatermark": 4000, "highWatermarkLabel": "Lab Poor (4 s)" },
      { "label": "Field LCP", "min": 0, "lowWatermark": 2500000000, "lowWatermarkLabel": "Field Good (2.5 s)", "highWatermark": 4000000000, "highWatermarkLabel": "Field Poor (4 s)" }
    ],
    "publishLabelOptions": [
      { "label": "A", "displayName": "Lab (synthetic)", "valueUnit": "Millisecond", "yAxis": 0 },
      { "label": "B", "displayName": "Field (RUM P75)", "valueUnit": "Nanosecond", "yAxis": 1 }
    ]
  }
}
JSON
  )

  LIGHTHOUSE_ID=$(upsert_chart "Lighthouse score" <<JSON
{
  "name": "Lighthouse performance score",
  "description": "Lab-only grade rolling up load metrics. 90 or more is good, under 50 is poor.",
  "programText": "A = data('synthetics.lighthouse.score', filter=filter('test_type', 'browser') and filter('workshop', '*')).mean().publish(label='A')",
  "options": {
    "type": "TimeSeriesChart",
    "defaultPlotType": "LineChart",
    "lineChartOptions": { "showDataMarkers": true },
    "onChartLegendOptions": { "showLegend": true, "dimensionInLegend": "sf_metric" },
    "axes": [
      { "label": "Score", "min": 0, "max": 100, "lowWatermark": 50, "lowWatermarkLabel": "Needs improvement (50)", "highWatermark": 90, "highWatermarkLabel": "Good (90)" }
    ],
    "publishLabelOptions": [
      { "label": "A", "displayName": "Lighthouse score" }
    ]
  }
}
JSON
  )

  NOTE_ID=$(upsert_chart "Text note" <<'JSON'
{
  "name": "About this dashboard",
  "options": {
    "type": "Text",
    "markdown": "**Lab** is Synthetics: a scripted user running the checkout journey every 5 minutes, whether or not anyone is shopping. **Field** is RUM: what real customers experienced.\n\nRows are ranked by how actionable they are:\n\n1. **Alert on it:** Checkout transaction duration, uptime by location, uptime per attendee test.\n2. **Customer impact:** real user checkout and traffic, each under its synthetic pair.\n3. **Experience quality:** LCP lab vs field, Lighthouse, this note.\n\nEvery chart filters with `*` by default (`workshop` on synthetic charts, `sf_environment` and `app` on RUM charts). Use the optional filters at the top to narrow the dashboard to one workshop.\n\n**Owner:** workshop instructor."
  }
}
JSON
  )

  # -------------------------------------------------------------------------
  # 3. Create or update the dashboard, and clean up any removed charts
  # -------------------------------------------------------------------------

  local dashboard_payload
  dashboard_payload=$(cat <<JSON
{
  "name": "${ORG_DASHBOARD_NAME}",
  "description": "One view, two perspectives: synthetic (lab) and real user (field) experience of the Astronomy Shop checkout.",
  "groupId": "${GROUP_ID}",
  "chartDensity": "DEFAULT",
  "eventOverlays": [
    {
      "eventColorIndex": 15,
      "eventLine": true,
      "eventSignal": {
        "eventSearchText": "condition_changed",
        "eventType": "eventTimeSeries"
      },
      "label": "condition_changed",
      "overlayId": "E1",
      "sources": []
    }
  ],
  "selectedEventOverlays": [
    {
      "eventSignal": null,
      "overlayId": "E1",
      "sources": []
    }
  ],
  "filters": {
    "time": { "start": "-1h", "end": "Now" },
    "variables": [
      { "property": "workshop", "alias": "Workshop", "value": [], "applyIfExists": false, "replaceOnly": true, "required": false, "restricted": false, "preferredSuggestions": [] },
      { "property": "sf_environment", "alias": "Environment", "value": [], "applyIfExists": false, "replaceOnly": true, "required": false, "restricted": false, "preferredSuggestions": [] },
      { "property": "app", "alias": "App", "value": [], "applyIfExists": false, "replaceOnly": true, "required": false, "restricted": false, "preferredSuggestions": [] }
    ]
  },
  "charts": [
    { "chartId": "${TXN_DURATION_ID}",       "row": 0, "column": 0, "width": 4, "height": 2 },
    { "chartId": "${UPTIME_BY_LOCATION_ID}", "row": 0, "column": 4, "width": 4, "height": 2 },
    { "chartId": "${UPTIME_BY_TEST_ID}",     "row": 0, "column": 8, "width": 4, "height": 2 },

    { "chartId": "${PLACEORDER_ID}",         "row": 2, "column": 0, "width": 4, "height": 2 },
    { "chartId": "${CHECKOUT_COMPARE_ID}",   "row": 2, "column": 4, "width": 4, "height": 2 },
    { "chartId": "${PAGE_VIEWS_ID}",         "row": 2, "column": 8, "width": 4, "height": 2 },

    { "chartId": "${LCP_COMPARE_ID}",        "row": 4, "column": 0, "width": 4, "height": 2 },
    { "chartId": "${LIGHTHOUSE_ID}",         "row": 4, "column": 4, "width": 4, "height": 2 },
    { "chartId": "${NOTE_ID}",               "row": 4, "column": 8, "width": 4, "height": 2 }
  ]
}
JSON
  )

  if [[ -n "$EXISTING_DASHBOARD_ID" ]]; then
    DASHBOARD_ID=$(curl -sS -X PUT "$API/dashboard/$EXISTING_DASHBOARD_ID" \
      -H "Content-Type: application/json" -H "X-SF-TOKEN: $TOKEN" \
      -d "$dashboard_payload" | id_or_die "Updated" "Dashboard")

    # Delete any chart that belonged to the previous dashboard version and is no longer referenced.
    local current_ids=" ${TXN_DURATION_ID} ${UPTIME_BY_LOCATION_ID} ${UPTIME_BY_TEST_ID} ${PLACEORDER_ID} ${CHECKOUT_COMPARE_ID} ${PAGE_VIEWS_ID} ${LCP_COMPARE_ID} ${LIGHTHOUSE_ID} ${NOTE_ID} "
    local old_id code
    for old_id in "${OLD_CHART_IDS[@]+"${OLD_CHART_IDS[@]}"}"; do
      if [[ "$current_ids" != *" ${old_id} "* ]]; then
        code="$(curl -sS -o /dev/null -w '%{http_code}' -X DELETE "$API/chart/$old_id" -H "X-SF-TOKEN: $TOKEN")"
        echo "Deleted stale chart ${old_id} (HTTP ${code})" >&2
      fi
    done
  else
    DASHBOARD_ID=$(curl -sS -X POST "$API/dashboard" \
      -H "Content-Type: application/json" -H "X-SF-TOKEN: $TOKEN" \
      -d "$dashboard_payload" | id_or_die "Created" "Dashboard")
  fi

  # -------------------------------------------------------------------------
  # 4. Create or update local data links (contextId = this dashboard only)
  # -------------------------------------------------------------------------

  EXISTING_LINKS_JSON="$(curl -sS -G "$API/crosslink" \
    -H "X-SF-TOKEN: $TOKEN" \
    --data-urlencode "context=$DASHBOARD_ID" \
    --data-urlencode "limit=100")"

  upsert_crosslink "SYN test" "test" <<JSON
{
  "propertyName": "test",
  "contextId": "${DASHBOARD_ID}",
  "targets": [
    {
      "type": "EXTERNAL_LINK",
      "name": "SYN test",
      "url": "${APP_URL}/#/synthetics/tests/view/{{properties.[test_type]}}/{{properties.[test_id]}}",
      "timeFormat": "ISO8601",
      "minimumTimeWindow": 60000,
      "isDefault": true
    }
  ]
}
JSON

  upsert_crosslink "visit RUM" "app" <<JSON
{
  "propertyName": "app",
  "contextId": "${DASHBOARD_ID}",
  "targets": [
    {
      "type": "EXTERNAL_LINK",
      "name": "visit RUM",
      "url": "${APP_URL}/#/rum/overview?endTime={{end_time}}&filters=%5B%7B\"tag\":\"app\",\"operation\":\"IN\",\"values\":%5B\"{{properties.[app]}}\"%5D%7D%5D&startTime={{start_time}}",
      "timeFormat": "ISO8601",
      "minimumTimeWindow": 60000,
      "isDefault": true
    }
  ]
}
JSON

  echo "[${org_label}] Dashboard: ${APP_URL}/#/dashboard/${DASHBOARD_ID}?groupId=${GROUP_ID}"
  echo >&2
}

if (( $# > 0 )); then
  for target in "$@"; do
    ( deploy_org "$target" )
  done
elif [[ "${ORGS+x}" == "x" ]] && (( ${#ORGS[@]} > 0 )); then
  for target in "${ORGS[@]}"; do
    ( deploy_org "$target" )
  done
else
  ( deploy_org "" )
fi
