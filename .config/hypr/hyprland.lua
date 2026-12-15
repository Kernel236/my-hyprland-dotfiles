-- hyprland/hyprland.lua
-- Refer to the wiki: https://wiki.hypr.land/Configuring/Start/

--------------------
---- MONITORS ----
--------------------

hl.monitor({ output = "eDP-1", mode = "preferred", position = "auto",       scale = 1.25 })
hl.monitor({ output = "DP-1",  mode = "preferred", position = "auto-right", scale = 1    })
hl.monitor({ output = "",      mode = "preferred", position = "auto",       scale = "auto" })


----------------------
---- MY PROGRAMS ----
----------------------

-- Default apps (terminal, browser, editor, launcher...) are defined at the top
-- of conf/keybinds.lua, where they are used. Lua `local` variables are not
-- shared between files, so defining them here would have no effect.


--------------------------------
---- ENVIRONMENT VARIABLES ----
--------------------------------

hl.env("XCURSOR_SIZE",      "24")
hl.env("HYPRCURSOR_SIZE",   "24")

-- Firefox
hl.env("MOZ_ENABLE_WAYLAND", "1")

-- Electron apps: run natively on Wayland when possible
hl.env("ELECTRON_OZONE_PLATFORM_HINT", "auto")

-- NVIDIA only: uncomment on machines with an NVIDIA GPU (proprietary driver).
-- Leave commented on Intel/AMD: forcing these breaks VA-API video decoding.
-- See https://wiki.hypr.land/Nvidia/
-- hl.env("LIBVA_DRIVER_NAME",         "nvidia")
-- hl.env("GBM_BACKEND",               "nvidia-drm")
-- hl.env("__GLX_VENDOR_LIBRARY_NAME", "nvidia")
-- hl.env("NVD_BACKEND",               "direct")

-- Qt
-- "wayland;xcb": native Wayland, falling back to X11 (XWayland) for Qt apps
-- that ship without the Wayland plugin (some AppImages and proprietary tools),
-- which with plain "wayland" would refuse to start.
hl.env("QT_QPA_PLATFORM",                    "wayland;xcb")
hl.env("QT_QPA_PLATFORMTHEME",               "qt5ct")
hl.env("QT_WAYLAND_DISABLE_WINDOWDECORATION","1")
hl.env("QT_AUTO_SCREEN_SCALE_FACTOR",        "1")
hl.env("QT_STYLE_OVERRIDE",                  "kvantum")

-- Java (Swing/AWT apps like Burp Suite): Java assumes the window manager draws
-- a frame around windows. Hyprland doesn't, so without this clicks near the
-- edges are ignored or offset and drop-down menus are misplaced.
hl.env("_JAVA_AWT_WM_NONREPARENTING", "1")

-- Toolkit backends
hl.env("GDK_BACKEND",    "wayland,x11,*")
hl.env("SDL_VIDEODRIVER", "wayland")
hl.env("CLUTTER_BACKEND", "wayland")

-- XDG
hl.env("XDG_CURRENT_DESKTOP", "Hyprland")
hl.env("XDG_SESSION_DESKTOP",  "Hyprland")


----------------
---- XWAYLAND ----
----------------

-- X11 apps (Burp, Spotify...) cannot do fractional scaling. With a monitor at
-- scale 1.25 Hyprland would render them at 1x and upscale them, so they look
-- blurry. force_zero_scaling shows them at native resolution instead: sharp,
-- but ~20% smaller. Raise the font size inside the app to compensate.
hl.config({
    xwayland = {
        force_zero_scaling = true,
    },
})


-----------------

-- ── PERMISSIONS (reference, disabled) ────────────────────────────────────────
-- With enforce_permissions, apps must be allowed to capture the screen
-- (screencopy), load plugins, or use virtual keyboards; others get a popup.
-- Needs a Hyprland restart, not just a reload.
-- hl.config({ ecosystem = { enforce_permissions = true } })
-- hl.permission({ binary = "/usr/bin/grim", type = "screencopy", mode = "allow" })
-- hl.permission({ binary = "/usr/(lib|libexec|lib64)/xdg-desktop-portal-hyprland", type = "screencopy", mode = "allow" })
-- Types: screencopy | plugin | keyboard | cursorpos   Modes: allow | ask | deny
--
-- Ecosystem: silence the update news / donation popups after upgrades
-- hl.config({ ecosystem = { no_update_news = true, no_donation_nag = true } })

---- MODULES ----
-----------------

require("conf.autostart")
require("conf.appearance")
require("conf.input")
require("conf.keybinds")
require("conf.windowrules")
