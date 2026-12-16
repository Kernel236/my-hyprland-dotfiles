-- hyprland/conf/appearance.lua

-- Load active theme (symlink managed by theme-switch.sh)
-- dofile() re-reads on every reload — required for the symlink to work correctly
dofile(os.getenv("HOME") .. "/.config/hypr/theme.lua")

-- ── Layer rules ───────────────────────────────────────────────────────────────
-- Syntax: hl.layer_rule({ match = { namespace = "name" }, option = value })
--
-- match can use:
--   namespace = "name"     surface namespace (see: hyprctl layers)
--   output    = "DP-1"      specific monitor
--
-- Available options:
--   blur         = true/false   apply blur to the surface background
--   blur_popups  = true         also blur its popups
--   animation    = "fade"       layer styles: "fade" | "slide" | "popin"
--   no_anim      = true         disable animations for this surface
--   ignore_alpha = 0.5          blur ignores pixels with opacity <= value
--   xray         = true         blur xray mode for this layer (blur only
--                               what is below the layers, not the windows)
--   dim_around   = true         dim everything behind the layer
--   above_lock   = 1            draw it above the lock screen
--
-- NOTE: swaync-notification-window (OSD popup) intentionally excluded —
-- in Hyprland 0.55+ blur applies to the whole area including transparent pixels,
-- causing a vertical blur strip as wide as the notification across the whole screen
hl.layer_rule({ match = { namespace = "rofi"                  }, blur = true, animation = "fade" })
--hl.layer_rule({ match = { namespace = "swaync-control-center" }, blur = true, animation = "fade" })
hl.layer_rule({ match = { namespace = "wlogout"               }, blur = true, animation = "fade" })

-- ── Optional decoration (reference, disabled) ────────────────────────────────
-- Loaded after the theme, so anything enabled here overrides both themes.
--
-- Shadows under windows (costs some GPU, nice with gaps and rounding):
-- hl.config({ decoration = { shadow = {
--     enabled      = true,
--     range        = 12,           -- shadow size (px)
--     render_power = 3,            -- falloff 1-4 (higher = sharper edge)
--     color        = "rgba(1a1a1aee)",
--     -- color_inactive = "rgba(1a1a1a77)",
--     -- offset = { 0, 4 },        -- move the shadow (x, y)
-- } } })
--
-- Dim inactive windows (an alternative to inactive_opacity, keeps them opaque):
-- hl.config({ decoration = {
--     dim_inactive = true,
--     dim_strength = 0.15,         -- 0.0-1.0
--     -- dim_special = 0.3,        -- dim the workspace behind a special workspace
--     -- dim_modal   = true,       -- dim the parent of a modal dialog
-- } })
