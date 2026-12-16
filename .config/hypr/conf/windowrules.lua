-- hyprland/conf/windowrules.lua
--
-- Syntax: hl.window_rule({ name = "id", match = { ... }, option = value })
--
-- match — criteria (all must be satisfied):
--   class      = "regex"    window class        (hyprctl clients → "class")
--   title      = "regex"    window title        (hyprctl clients → "title")
--   xwayland   = true/false XWayland window
--   float      = true/false floating window
--   fullscreen = true/false fullscreen window
--   modal      = true/false modal dialog
--   pin        = true/false pinned window
--
-- Available actions:
--   float      = true            force floating
--   tile       = true            force tiled
--   fullscreen = true            force fullscreen
--   center     = true            center the window
--   size       = { w, h }        size in px
--   move       = "x y"           position (px or %, "monitor_h-120" for edges)
--   pin        = true            pin the window (visible on all workspaces)
--   no_focus   = true            does not receive automatic focus
--   no_max_size = true           ignore the max size declared by the app
--   min_size   = { w, h }        minimum size
--   opacity    = "0.9"           opacity multiplier, a string: "0.9 0.7" = active/inactive,
--                                append " override" to a value to set it instead of multiplying
--   workspace  = "n"             opens on a specific workspace
--   monitor    = "DP-1"          opens on a specific monitor
--   suppress_event = "maximize"  block specific events from the app

-- Suppress maximize requests from all windows
hl.window_rule({
    name  = "suppress-maximize-events",
    match = { class = ".*" },
    suppress_event = "maximize",
})

-- Fix XWayland drag issues (blank floating xwayland windows)
hl.window_rule({
    name  = "fix-xwayland-drags",
    match = {
        class      = "^$",
        title      = "^$",
        xwayland   = true,
        float      = true,
        fullscreen = false,
        pin        = false,
    },
    no_focus = true,
})

-- hyprland-run: position at bottom-left
hl.window_rule({
    name  = "move-hyprland-run",
    match = { class = "hyprland-run" },
    move  = "20 monitor_h-120",
    float = true,
})

-- Burp Suite: main window (no max size, minimum usable size)
hl.window_rule({
    name        = "burpsuite-main",
    match       = { class = "^(burp-StartBurp)$" },
    no_max_size = true,
    min_size    = { 600, 400 },
})

-- Burp Suite: modal dialogs
hl.window_rule({
    name   = "burpsuite-dialogs-modal",
    match  = { class = "^(burp-StartBurp)$", modal = true },
    float  = true,
    center = true,
    size   = { 1100, 760 },
})

-- Burp Suite: named dialogs (Settings, Preferences, Options…)
hl.window_rule({
    name   = "burpsuite-dialogs-title",
    match  = {
        class = "^(burp-StartBurp)$",
        title = "^(.*Settings.*|.*Preferences.*|.*Options.*|.*Dialog.*)$",
    },
    float  = true,
    center = true,
    size   = { 1100, 760 },
})

-- Spotify: floating, comfortable size
-- Class is "Spotify" under XWayland and "spotify" as a native Wayland app
-- (see .config/spotify-launcher.conf).
hl.window_rule({
    name   = "spotify-float",
    match  = { class = "^([Ss]potify)$" },
    float  = true,
    size   = { 1100, 720 },
    center = true,
})

-- NetworkManager connection editor
hl.window_rule({
    name   = "nm-connection-editor-popup",
    match  = { class = "^(nm-connection-editor|Nm-connection-editor)$" },
    float  = true,
    center = true,
    size   = { 920, 640 },
})

-- Generic floating terminal tools
hl.window_rule({
    name   = "floating-terminal-tools",
    match  = { class = "^(floating-tool)$" },
    float  = true,
    center = true,
    size   = { 900, 620 },
})

-- Keybind cheat sheet: floating, pinned, centered
hl.window_rule({
    name   = "keybind-help",
    match  = { class = "^(keybind-help)$" },
    float  = true,
    center = true,
    size   = { 880, 840 },
    pin    = true,
})

-- ── Utility windows: always float, centered, remember their size ─────────────
-- Settings/mixer apps are small dialogs: tiling them reshuffles the whole
-- workspace. persistent_size restores the size you gave them last time.
hl.window_rule({
    name   = "utility-float",
    match  = { class = "^(org\\.pulseaudio\\.pavucontrol|pavucontrol|\\.?blueman-manager(-wrapped)?|nwg-look|qt5ct|qt6ct|kvantummanager)$" },
    float  = true,
    center = true,
    size   = { 900, 620 },
    persistent_size = true,
})

-- File chooser dialogs (portal and in-app GTK/Qt dialogs)
hl.window_rule({
    name   = "file-chooser-portal",
    match  = { class = "^(xdg-desktop-portal-gtk)$" },
    float  = true,
    center = true,
    size   = { 1000, 640 },
    persistent_size = true,
})
hl.window_rule({
    name   = "file-chooser-title",
    match  = { title = "^(Open File|Open Files|Open Folder|Save File|Save As|File Upload|Select a File|Choose Files?)(.*)$" },
    float  = true,
    center = true,
    size   = { 1000, 640 },
    persistent_size = true,
})

-- ── Media: Picture-in-Picture and full opacity ────────────────────────────────
-- Firefox PiP: floating, visible on every workspace, keeps the video aspect
-- ratio, bottom-right corner below the bar.
hl.window_rule({
    name   = "firefox-pip",
    match  = { class = "^(firefox)$", title = "^(Picture-in-Picture)$" },
    float  = true,
    pin    = true,
    keep_aspect_ratio = true,
    size   = { 640, 360 },
    move   = "monitor_w-660 monitor_h-380",
})

-- Video, images and recording previews: the theme dims inactive windows
-- (inactive_opacity), which washes out media. Keep these fully opaque.
hl.window_rule({
    name    = "media-opaque",
    match   = { class = "^(mpv|imv|obs|com\\.obsproject\\.Studio)$" },
    opacity = "1.0 override 1.0 override",
})
hl.window_rule({
    name    = "pip-opaque",
    match   = { title = "^(Picture-in-Picture)$" },
    opacity = "1.0 override 1.0 override",
})

-- ── Idle: don't lock the screen while something is fullscreen ────────────────
-- A fullscreen video, presentation or game inhibits hypridle (lock, screen off,
-- suspend) for as long as it stays fullscreen.
hl.window_rule({
    name         = "idle-inhibit-fullscreen",
    match        = { class = ".*" },
    idle_inhibit = "fullscreen",
})

-- ── Workspace rules (reference, disabled) ────────────────────────────────────
-- hl.workspace_rule({ workspace = "<selector>", option = value })
-- Selectors: "1", "name:web", "special:scratch", "w[tv1]" (1 tiled visible
-- window), "f[1]" (fullscreen), "m[DP-1]" (on a monitor), combinable.
-- Options: gaps_in, gaps_out, border_size, no_border, no_rounding, decorate,
--          layout ("dwindle" | "master" | "scrolling" | "monocle"), monitor,
--          default, default_name, persistent, on_created_empty, ...
--
-- "Smart gaps": no gaps and no border when a workspace has a single window
-- hl.workspace_rule({ workspace = "w[tv1]s[false]", gaps_out = 0, gaps_in = 0 })
-- hl.workspace_rule({ workspace = "f[1]s[false]",   gaps_out = 0, gaps_in = 0 })
-- hl.window_rule({ match = { float = false, workspace = "w[tv1]s[false]" }, border_size = 0 })
--
-- Pin workspaces to a monitor (for a future dual-monitor setup):
-- hl.workspace_rule({ workspace = "1", monitor = "DP-1", default = true })
