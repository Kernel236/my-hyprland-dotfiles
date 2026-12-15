-- hyprland/conf/input.lua

hl.config({
    input = {
        -- Keyboard layout — examples: "us", "it", "de", "fr"
        -- kb_variant for variants: "intl" (US international), "nodeadkeys" (IT without dead keys)
        -- kb_options for combos: "grp:alt_shift_toggle" (alt+shift switches layout)
        kb_layout  = "us",
        kb_variant = "",
        kb_model   = "",
        kb_options = "",
        kb_rules   = "",

        -- follow_mouse: 0 = moving the cursor never changes focus
--               1 = focus always follows the cursor
--               2 = cursor focus detached from keyboard focus, click moves keyboard focus
--               3 = cursor and keyboard focus fully separate, click does not change it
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

-- ── Cursor ────────────────────────────────────────────────────────────────────
hl.config({
    cursor = {
        hide_on_key_press = true,   -- hide the cursor while typing, it comes back when the mouse moves
        -- inactive_timeout = 5,    -- hide after N seconds of no movement (0 = never)
        -- no_warps = true,         -- never move the cursor on focus changes / keybinds
    },
})

-- ── Touchpad gestures ──────────────────────────────────────────────────────────
-- fingers:    number of fingers (2-5)
-- direction:  "horizontal" | "vertical" | "left" | "right" | "up" | "down" |
--             "pinch" | "pinchin" | "pinchout" (+ optional mods = "SUPER")
-- action:     "workspace" | "move" | "resize" | "close" | "float" | "fullscreen" |
--             "special" (workspace_name = ...) | "cursor_zoom" | "scroll_move" |
--             a Lua function, e.g. action = function() hl.exec_cmd("kitty") end
hl.gesture({
    fingers   = 3,
    direction = "horizontal",
    action    = "workspace",
})

-- Workspace swipe tuning (reference):
-- hl.config({ gestures = {
--     workspace_swipe_distance      = 300,   -- px of swipe for a full switch
--     workspace_swipe_cancel_ratio  = 0.5,   -- how far to swipe before it commits
--     workspace_swipe_create_new    = true,  -- swiping past the last one creates a new workspace
--     workspace_swipe_forever       = false, -- keep going past neighbours in one swipe
--     workspace_swipe_invert        = true,
-- } })

-- ── Specific device ──────────────────────────────────────────────────────────
-- Per-device overrides (any input option). Find the name with: hyprctl devices
-- Example, a fast gaming mouse:
-- hl.device({
--     name        = "logitech-g502-hero-gaming-mouse",
--     sensitivity = -0.5,
-- })
