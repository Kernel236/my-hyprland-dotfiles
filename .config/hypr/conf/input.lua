-- hyprland/conf/input.lua

hl.config({
    input = {
        -- Keyboard layout — esempi: "us", "it", "de", "fr"
        -- kb_variant for variants: "intl" (US international), "nodeadkeys" (IT without dead keys)
        -- kb_options for combos: "grp:alt_shift_toggle" (alt+shift switches layout)
        kb_layout  = "us",
        kb_variant = "",
        kb_model   = "",
        kb_options = "",
        kb_rules   = "",

        -- follow_mouse: 0=focus on click only | 1=focus follows mouse | 2=focus+warp | 3=focus no warp
        follow_mouse = 1,
        -- sensitivity: -1.0 (slow) to 1.0 (fast), 0 = default
        sensitivity  = 0,

        touchpad = {
            natural_scroll = true,   -- false = classic scroll (not inverted)
            -- tap_to_click   = true  -- tap on touchpad = left click
            -- disable_while_typing = true
        },
    },
})

-- ── Touchpad gestures ──────────────────────────────────────────────────────────
-- fingers:    number of fingers (3 or 4)
-- direction:  "horizontal" | "vertical"
-- action:     "workspace" (switch workspace) | "fullscreen" | "changegroup"
hl.gesture({
    fingers   = 3,
    direction = "horizontal",
    action    = "workspace",
})

-- ── Specific device ──────────────────────────────────────────────────────────
-- Overrides sensitivity for a particular device.
-- To find the name: hyprctl devices
hl.device({
    name        = "epic-mouse-v1",
    sensitivity = -0.5,
})
