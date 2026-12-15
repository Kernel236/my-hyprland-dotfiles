#!/usr/bin/env bash
# Reads CPU temperature from sensors with fallback on thermal_zone0.
# Outputs JSON for waybar custom module.
#
# Prefers the CPU package sensor: coretemp (Intel, "Package id 0") or
# k10temp/zenpower (AMD, "Tctl"). The first feature of those chips is the
# package temperature. Any other chip (acpitz, nvme, wifi...) is only a fallback,
# since it can be 10+ degrees off from the real CPU temperature.

set -euo pipefail

TEMP=""
if command -v sensors &>/dev/null; then
  TEMP=$(sensors -j 2>/dev/null | jq -r '
    def first_temp: [ to_entries[] | .value | objects | to_entries[]
                      | select(.key | test("^temp[0-9]+_input$")) | .value ] | first;
    ( [ to_entries[] | select(.key | test("^(coretemp|k10temp|zenpower)")) | .value | first_temp ]
      + [ .[] | first_temp ] )
    | map(select(. != null)) | first // empty
  ')
fi

if [ -z "$TEMP" ] && [ -r /sys/class/thermal/thermal_zone0/temp ]; then
  RAW=$(cat /sys/class/thermal/thermal_zone0/temp)
  TEMP=$(awk "BEGIN { printf \"%.0f\", $RAW/1000 }")
fi

if [ -z "$TEMP" ]; then
  jq -nc '{text:"--°", tooltip:"no sensor", class:"unknown"}'
  exit 0
fi

TEMP_INT=$(printf "%.0f" "$TEMP")
CLASS="cool"
if   [ "$TEMP_INT" -ge 80 ]; then CLASS="critical"
elif [ "$TEMP_INT" -ge 70 ]; then CLASS="hot"
elif [ "$TEMP_INT" -ge 50 ]; then CLASS="warm"
fi

jq -nc --arg t "${TEMP_INT}°" --arg tip "CPU: ${TEMP_INT}°C" --arg cls "$CLASS" \
  '{text:$t, tooltip:$tip, class:$cls}'
