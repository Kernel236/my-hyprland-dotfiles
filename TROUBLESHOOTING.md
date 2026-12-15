# Troubleshooting

Common issues and fixes after installing this rice. These are problems encountered during real configuration. If you run into something not covered here, open an issue.

---

## yay not found / AUR packages fail

yay must be installed before running `install.sh`. Bootstrap it manually:

```bash
sudo pacman -S --needed git base-devel
git clone https://aur.archlinux.org/yay.git
cd yay && makepkg -si
```

If AUR packages fail mid-install with a GPG error:

```bash
gpg --recv-keys <key-id>
```

The missing key ID is printed in the error. Then re-run `install.sh` — it skips already-installed packages.

---

## Hyprland does not start / black screen after login

Hyprland is launched via `uwsm`. Make sure uwsm is configured correctly for your setup — see the [Arch wiki page on uwsm](https://wiki.archlinux.org/title/Hyprland#With_uwsm).

Common causes:

- **Missing polkit agent** - `polkit-kde-agent` must be installed. It runs as the `plasma-polkit-agent` user unit, started from `.config/hypr/conf/autostart.lua`. Verify it is running: `systemctl --user status plasma-polkit-agent`.
- **XDG portal conflict** - only `xdg-desktop-portal-hyprland` should be active. Remove other portal packages if present: `yay -Rns xdg-desktop-portal-gtk xdg-desktop-portal-wlr`.
- **GPU driver missing** - install your driver before starting Hyprland (e.g. `mesa` for AMD/Intel, `nvidia-dkms` + `nvidia-utils` for Nvidia).

Check the Hyprland log for the exact error:

```bash
tail -50 "$XDG_RUNTIME_DIR"/hypr/*/hyprland.log
```

For the previous (crashed) session, use `journalctl --user -b -u 'wayland-wm@*'` since Hyprland runs as a uwsm-managed unit.

---

## Waybar does not appear

Waybar, swaync, hypridle, cliphist and the polkit agent run as systemd user units (see `.config/hypr/conf/autostart.lua`). Check their state and logs:

```bash
systemctl --user status waybar swaync hypridle cliphist plasma-polkit-agent
journalctl --user -u waybar -b | tail -30
```

To see a config error directly, stop the unit and run Waybar in the foreground:

```bash
systemctl --user stop waybar && waybar -l debug 2>&1 | head -30
```

Common causes:

- **Syntax error in config** - `config.jsonc` allows comments, so `jq` will reject it. Run `waybar -l debug` and read the first parse error instead.
- **Missing module binary** - e.g. `grimblast`, `cliphist`, `wl-paste` not installed. Check `packages-core.txt`.
- **Wrong Hyprland IPC socket** - make sure `HYPRLAND_INSTANCE_SIGNATURE` is set in the environment. It is set automatically by uwsm.

---

## Rofi does not open

Since rofi 2.0 the official `rofi` package has native Wayland support, and the old `rofi-wayland` fork is no longer needed. Check the version:

```bash
rofi -version
```

If it is older than 2.0, update the system (`yay -Syu`). If an old `rofi-wayland` AUR build is still installed, replace it with `yay -S rofi`.

---

## Theme not applied / wrong colors after theme-switch

If `theme-switch.sh` runs but colors do not update:

1. **Waybar** - the script sends `SIGUSR2` to reload. If Waybar is not running, start it first.
2. **Kitty** - receives `SIGUSR1`. If Kitty windows do not update, close and reopen them.
3. **swaync** - the script restarts it via `~/.config/swaync/restart`. Check that file is executable: `ls -la ~/.config/swaync/restart`.
4. **Hyprland** - `hyprctl reload` is called. Check `/tmp/hypr-theme-switch.log` for errors.
5. **Wallpaper** - `awww` must be running. Verify: `pgrep awww`. It is autostarted in `autostart.lua`.

Run the switch manually to see output:

```bash
bash ~/.config/waybar/scripts/theme-switch.sh macchiato
```

---

## Fonts look wrong / icons are missing boxes

Missing Nerd Font or emoji font. Verify the fonts are installed:

```bash
fc-list | grep -i "JetBrains"
fc-list | grep -i "Noto.*Emoji"
```

If missing, install them:

```bash
yay -S ttf-jetbrains-mono-nerd noto-fonts-emoji
```

Then rebuild the font cache:

```bash
fc-cache -fv
```

Log out and back in - some apps (Waybar, Kitty) cache the font list at startup.

---

## Zsh / Powerlevel10k prompt looks broken

- **First login after install** - `p10k configure` runs automatically on the first Zsh launch. Complete the wizard to generate `~/.p10k.zsh`.
- **Prompt characters are boxes** - the JetBrainsMono Nerd Font is not active in your terminal. Set it in Kitty: `font_family JetBrainsMono Nerd Font`.
- **Oh My Zsh plugins missing** - `zsh-autosuggestions` and `zsh-syntax-highlighting` must be installed as system packages (they are in `packages-optional.txt`) and referenced in `.zshrc`. Check that the symlink is correct: `ls -la ~/.zshrc`.

---

## Neovim: Mason fails to install LSP servers

Mason needs the runtime dependencies from `packages-optional.txt` (`nodejs`, `npm`, `python-pip`) plus `gcc` and `make` from core. If you skipped Neovim during install and later want it:

```bash
yay -S neovim lazygit ripgrep tree-sitter-cli nodejs npm python-pip
bash ~/my-hyprland-dotfiles/install.sh   # re-run - it skips already-done steps
```

Inside Neovim, run `:Mason` to check server status and `:MasonInstall <server>` to install individually.

---

## Uninstaller leaves something behind

`uninstall.sh` only removes symlinks that point into the repo. When the installer finds an existing real file or directory, it renames it to `<name>.bak` (for example `~/.config/hypr.bak` or `~/.local/bin/rofi-launcher.bak`). Restore or delete those backups manually:

```bash
find ~/.config ~/.local/bin ~ -maxdepth 1 -name '*.bak'
```

The uninstaller does not touch `~/.p10k.zsh` or any file not created by the installer.
