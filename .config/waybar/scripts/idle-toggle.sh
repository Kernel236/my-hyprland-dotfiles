#!/usr/bin/env bash
# Toggle hypridle on/off and notify the user.

set -euo pipefail

if pgrep -x hypridle &>/dev/null; then
  pkill hypridle
  notify-send -i system-suspend "Idle inhibitor" "ACTIVE — screen will not lock"
else
  hypridle &
  disown
  notify-send -i system-shutdown "Idle inhibitor" "INACTIVE — normal lock/sleep"
fi

# Refresh waybar icon
pkill -SIGRTMIN+8 waybar 2>/dev/null || true
