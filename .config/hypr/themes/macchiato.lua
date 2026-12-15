-- hyprland/themes/macchiato.lua

hl.config({
    general = {
        gaps_in  = 2,   -- gap between adjacent windows (px)
        gaps_out = 5,   -- gap between windows and monitor edge (px)

        border_size = 2,  -- window border thickness (px)

        -- col.active_border: active window border color
        --   single string:    "rgba(rrggbbaa)"
        --   gradient:         { colors = { "rgba(...)", "rgba(...)" }, angle = 45 }
        col = {
            active_border   = { colors = { "rgba(b7bdf8ff)", "rgba(8aadf4ff)" }, angle = 45 },
            inactive_border = "rgba(363a4faa)",
        },

        resize_on_border = true,   -- drag the border to resize
        allow_tearing    = false,  -- enable tearing (lowers latency, breaks vsync)
        -- layout: "dwindle" (spiral) | "master" (master-stack) |
        --         "scrolling" (horizontal strip) | "monocle" (one window at a time)
        layout           = "dwindle",
    },

    decoration = {
        rounding = 5,  -- window corner rounding (px, 0 = none)

        active_opacity   = 1.0,   -- active window opacity   (0.0-1.0)
        inactive_opacity = 0.75,  -- inactive window opacity

        blur = {
            enabled        = true,
            size           = 6,      -- blur radius (higher = blurrier, heavier)
            passes         = 2,      -- blur passes (higher = smoother, heavier)
            vibrancy       = 0.1696, -- color saturation under the blur (0.0-1.0)
            ignore_opacity = false,  -- true = full blur behind translucent windows, false = blur scales with their opacity
            xray           = true,   -- true = floating windows blur only the wallpaper, not tiled windows below (cheaper)
        },
    },

    animations = { enabled = true },  -- false = disable all animations

    dwindle = {
        preserve_split = true,  -- keep split direction when moving windows
    },

    misc = {
        force_default_wallpaper  = 0,     -- 0 = use your own wallpaper
        disable_hyprland_logo    = true,  -- remove the Hyprland logo in the center
        disable_splash_rendering = true,  -- remove splash screen
        vrr                      = 0,     -- Variable Refresh Rate: 0=off 1=on 2=fullscreen only
        size_limits_tiled        = true,  -- respect min/max size in tiled layout too
    },
})

-- ── Bezier curves ─────────────────────────────────────────────────────────────
-- Syntax: hl.curve("name", { type = "bezier", points = { {x1,y1}, {x2,y2} } })
-- Visual tool for drawing curves: https://cubic-bezier.com
--
-- Useful presets to copy:
--   easeOut  (deceleration):     { { 0.05, 0.9  }, { 0.1,  1.0  } }
--   easeIn   (acceleration):     { { 0.9,  0.0  }, { 1.0,  0.0  } }
--   overShoot (bounce):          { { 0.05, 0.9  }, { 0.1,  1.1  } }
--   linear   (constant):         { { 1.0,  1.0  }, { 1.0,  1.0  } }
--   snap     (instant+ease):     { { 0.1,  1.0  }, { 0.1,  1.0  } }
hl.curve("wind",   { type = "bezier", points = { { 0.05, 0.9  }, { 0.1,  1.05 } } })
hl.curve("winIn",  { type = "bezier", points = { { 0.1,  1.1  }, { 0.1,  1.1  } } })
hl.curve("winOut", { type = "bezier", points = { { 0.3, -0.3  }, { 0.0,  1.0  } } })
hl.curve("liner",  { type = "bezier", points = { { 1.0,  1.0  }, { 1.0,  1.0  } } })

-- ── Animations ────────────────────────────────────────────────────────────────
-- Syntax: hl.animation({ leaf = "event", enabled = bool, speed = n, bezier = "name", style = "style" })
-- speed: in tenths of a second (5 = 500ms, 10 = 1s)
--
-- Leaf (events), a child inherits from its parent when unset:
--   windows / windowsIn / windowsOut / windowsMove
--   layers / layersIn / layersOut
--   fade / fadeIn / fadeOut / fadeSwitch / fadeShadow / fadeGlow / fadeDim /
--     fadeLayers(In/Out) / fadePopups(In/Out) / fadeDpms
--   border / borderangle / shadowangle / glowangle
--   workspaces / workspacesIn / workspacesOut / specialWorkspace
--
-- Style for windows:
--   "slide"     slides in from the screen edge
--   "popin"     zoom from the center (takes optional %: style="popin 80%")
--   "gnomed"    GNOME-like scale and fade
--
-- Style for layers (rofi, swaync, wlogout, ...):
--   "slide" | "popin" | "fade"
--
-- Style for workspaces:
--   "slide"         scrolls horizontally
--   "slidevert"     scrolls vertically
--   "fade"          fade
--   "slidefade"     slide + fade together
--   "slidefadevert" vertical slide + fade
--
-- Style for borderangle / shadowangle / glowangle:
--   "once" (default) | "loop"  continuous rotation of the gradient
hl.animation({ leaf = "windows",      enabled = true, speed = 6,  bezier = "wind",   style = "slide" })
hl.animation({ leaf = "windowsIn",    enabled = true, speed = 6,  bezier = "winIn",  style = "slide" })
hl.animation({ leaf = "windowsOut",   enabled = true, speed = 5,  bezier = "winOut", style = "slide" })
hl.animation({ leaf = "windowsMove",  enabled = true, speed = 5,  bezier = "wind",   style = "slide" })
hl.animation({ leaf = "border",       enabled = true, speed = 1,  bezier = "liner" })
hl.animation({ leaf = "borderangle",  enabled = true, speed = 30, bezier = "liner",  style = "loop" })
hl.animation({ leaf = "fade",         enabled = true, speed = 10, bezier = "default" })
hl.animation({ leaf = "workspaces",   enabled = true, speed = 5,  bezier = "wind" })
