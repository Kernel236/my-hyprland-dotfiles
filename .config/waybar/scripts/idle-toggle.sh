#!/usr/bin/env bash
# Toggle hypridle on/off and notify the user.
# hypridle runs as a systemd user unit (see hypr/conf/autostart.lua), so it is
# stopped/started through systemctl instead of pkill + background launch.

set -euo pipefail

if systemctl --user is-active -q hypridle.service; then
  systemctl --user stop hypridle.service
  notify-send -i system-suspend "Idle inhibitor" "ACTIVE — screen will not lock"
else
  systemctl --user start hypridle.service
  notify-send -i system-shutdown "Idle inhibitor" "INACTIVE — normal lock/sleep"
fi

# Refresh waybar icon
pkill -SIGRTMIN+8 waybar 2>/dev/null || true
