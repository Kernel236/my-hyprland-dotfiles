-- hyprland/conf/appearance.lua

-- Load active theme (symlink managed by theme-switch.sh)
-- dofile() re-reads on every reload — required for the symlink to work correctly
dofile(os.getenv("HOME") .. "/.config/hypr/theme.lua")

-- ── Layer rules ───────────────────────────────────────────────────────────────
-- Syntax: hl.layer_rule({ match = { namespace = "name" }, option = value })
--
-- match can use:
--   namespace = "stringa"   surface namespace (see: hyprctl layers)
--   output    = "DP-1"      specific monitor
--
-- Available options:
--   blur      = true/false   apply blur to the surface background
--   animation = "fade"       animation: "fade" | "slide" | "slidevert" | "popin"
--   noanim    = true         disable animation for this surface
--   ignorealpha = 0.5        no blur under pixels with alpha < value
--   xray      = true         blur sees through transparent layers above
--
-- NOTE: swaync-notification-window (OSD popup) intentionally excluded —
-- in Hyprland 0.55+ blur applies to the whole area including transparent pixels,
-- causing a vertical blur strip as wide as the notification across the whole screen
hl.layer_rule({ match = { namespace = "rofi"                  }, blur = true, animation = "fade" })
--hl.layer_rule({ match = { namespace = "swaync-control-center" }, blur = true, animation = "fade" })
hl.layer_rule({ match = { namespace = "wlogout"               }, blur = true, animation = "fade" })
