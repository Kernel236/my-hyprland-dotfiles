-- hyprland/conf/autostart.lua

-- Under uwsm, daemons should run as systemd user units instead of plain
-- children of Hyprland: they get their own logs (journalctl --user -u waybar),
-- restart cleanly, and stop on logout (they are PartOf graphical-session.target).
--
-- These packages ship their own unit in /usr/lib/systemd/user/, so just start them:
--   plasma-polkit-agent  polkit authentication agent (polkit-kde-agent)
--   swaync               notification center (also D-Bus activated)
--   waybar               status bar
--   hypridle             idle daemon
--   cliphist             clipboard history (text + images)
--
-- Programs without a unit are wrapped with `uwsm app --`, which puts them in
-- their own systemd scope.
--
-- No dbus-update-activation-environment here: under uwsm, Hyprland already
-- exports WAYLAND_DISPLAY and friends to systemd/dbus on startup.

hl.on("hyprland.start", function()
    -- reset-failed first: at logout swaync can be D-Bus activated while the
    -- display is already gone, fail a few times and hit systemd's start limit,
    -- which would otherwise block the start below for a few seconds.
    hl.exec_cmd("systemctl --user reset-failed; systemctl --user start plasma-polkit-agent.service swaync.service waybar.service hypridle.service cliphist.service")
    hl.exec_cmd("uwsm app -- awww-daemon")

    -- one-shot: pick a random wallpaper for the active theme
    hl.exec_cmd(os.getenv("HOME") .. "/.local/bin/rofi-wallpaper --random")
end)
