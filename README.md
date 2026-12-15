# my-hyprland-dotfiles

[![CI](https://github.com/Kernel236/my-hyprland-dotfiles/actions/workflows/ci.yml/badge.svg)](https://github.com/Kernel236/my-hyprland-dotfiles/actions/workflows/ci.yml)
[![Stars](https://img.shields.io/github/stars/Kernel236/my-hyprland-dotfiles?label=thanks%20for%20the%20%E2%AD%90&color=grey)](https://github.com/Kernel236/my-hyprland-dotfiles/stargazers)
[![Made with love](https://img.shields.io/badge/made%20with-%E2%9D%A4-red)](https://github.com/Kernel236/my-hyprland-dotfiles)

Hyprland rice for Arch Linux with a dual-theme system: **Catppuccin Macchiato** for daily use and **red-on-black** for when the mood calls for it. Theme switching is live with one click in the bar or a keyboard shortcut, and every component updates without restarting anything.

The goal is a Hyprland setup that is ready for daily use out of a fresh Arch install. The architecture is modular without becoming overly complex: no config overrides, no duplicate files, and no need to rebuild everything just to customize it. 
It sits between a minimal base dotfile and a fully-featured rice like the most popular ones. Almost every config file includes inline comments pulled from the official documentation, so experimenting with options is quick and low-friction.
The aim is not just to look polished, but to stay practical, readable, and easy to extend.

---

## Preview

![preview](screenshots/preview.gif)

## Workflow demo

Full workflow demo on r/unixporn: [My first Hyprland full dual setup, no preconfig](https://www.reddit.com/r/unixporn/comments/1t1uams/my_first_hyprland_full_dual_setup_no_preconfig_no/) 
- New features have been added since that video.

---

## Screenshots

<table>
  <tr>
    <th>Catppuccin Macchiato</th>
    <th>Red on Black</th>
  </tr>
  <tr>
    <td><img src="screenshots/btop_catppuccin.png"/></td>
    <td><img src="screenshots/btop_matrix.png"/></td>
  </tr>
  <tr>
    <td><img src="screenshots/rofi_wallpaper_catppuccin.png"/></td>
    <td><img src="screenshots/rofi_wallpaper_matrix.png"/></td>
  </tr>
  <tr>
    <td><img src="screenshots/rofi_on_yazi_catppuccin.png"/></td>
    <td><img src="screenshots/rofi_on_yazi_matrix.png"/></td>
  </tr>
</table>

---

## Components

| Role | Tool |
|---|---|
| Compositor | Hyprland 0.55+ (Lua config) |
| Bar | Waybar |
| Terminal | Kitty |
| Notification center | sway-notification-center |
| App launcher | Rofi (Wayland) |
| Fetch | Fastfetch |
| Logout screen | wlogout |
| System monitor | btop |
| Wallpaper daemon | awww |
| Lock / idle | hyprlock + hypridle |
| Clipboard | cliphist + wl-paste |
| Editor | Neovim (lazy.nvim, LSP, Treesitter) |
| Shell | Zsh + Oh My Zsh + Powerlevel10k |
| File manager | yazi |

**Font:** JetBrainsMono Nerd Font  
**Icons:** Tela-circle-dracula — `yay -S tela-circle-icon-theme-dracula-git`  
**GTK theme:** Catppuccin Mocha (closest GTK build to Macchiato) — `yay -S catppuccin-gtk-theme-mocha`

---

## Installation

> Arch Linux only. This setup assumes a mostly clean Arch base install with internet access and yay available or installable.

1. Clone the repo:
   ```bash
   git clone https://github.com/Kernel236/my-hyprland-dotfiles ~/my-hyprland-dotfiles
   ```

2. Run the installer:
   ```bash
   cd ~/my-hyprland-dotfiles
   bash install.sh
   ```

   The installer will:
   - Check and install missing packages via `yay`
   - Ask whether to install optional components: **Kitty** (with yazi), **Zsh + Oh My Zsh**, **Neovim**, **extras**. Answering `n` skips the packages and the symlink for that component
   - Create symlinks from `~/.config/` into the repo
   - Copy wallpapers and assets to `~/.config/assets`
   - Initialize the macchiato theme

3. Log out and back in, then start Hyprland from a TTY:
   ```bash
   uwsm start hyprland
   ```
   Or use SDDM: the installer installs it but does not enable it. Run `sudo systemctl enable sddm`, reboot, and pick the uwsm-managed Hyprland session.

Any future edit to the repo is reflected immediately. Symlinks keep `~/.config/` in sync with the repo.

To add the BlackArch repository (optional), follow the official instructions at https://blackarch.org/downloads.html#install-repo

If something does not work after install, see [TROUBLESHOOTING.md](TROUBLESHOOTING.md).

---

## Uninstallation

`uninstall.sh` reverses everything the installer did while leaving the system bootable.

```bash
bash ~/my-hyprland-dotfiles/uninstall.sh
```

What it removes:
- Config symlinks in `~/.config/` (only if they point into this repo)
- Scripts in `~/.local/bin/` (same guard)
- `~/.config/assets`
- `~/.zshrc` symlink, `~/.oh-my-zsh`, restores default shell to bash

What it keeps:
- `sddm`, `hyprland`, `uwsm`, `kitty`, `yay`, `git`, `pacman-contrib`, so the system stays bootable (git is required by yay)

Packages from packages-core.txt and packages-optional.txt are listed before removal and require a second confirmation. Once you install another DE you can cleanly remove Hyprland with:

```bash
yay -Rns hyprland uwsm xdg-desktop-portal-hyprland
```

---

## Theme switching

Switch theme from the bar (click the theme indicator), with `Super + Shift + I` (matrix) / `Super + Ctrl + I` (macchiato), or from a terminal:

```bash
~/.config/waybar/scripts/theme-switch.sh macchiato
~/.config/waybar/scripts/theme-switch.sh matrix
```

The script swaps symlinks for Hyprland, Waybar, Kitty, swaync, Rofi, Fastfetch, and hyprlock simultaneously, then sets a random wallpaper from the theme's folder. No restart needed.

The files it writes (`hypr/theme.lua`, `waybar/theme.css`, `rofi/colors.rasi`, ...) are runtime state and are listed in `.gitignore`, so switching themes never shows up as a git change.

---

## Neovim

Config lives in `.config/nvim/` and is symlinked to `~/.config/nvim` by the installer.

**Plugin manager:** lazy.nvim (auto-bootstrapped on first launch)

**Language support** (servers and formatters auto-installed via Mason on first launch, parsers by nvim-treesitter):

| Language | LSP server | Formatter (`<leader>cf`) |
|---|---|---|
| Python | pyright | ruff |
| Bash | bash-language-server | shfmt |
| C / C++ | clangd | clang-format |
| Rust | rust-analyzer | rustfmt (from rustup) |
| HTML / CSS | html-lsp, css-lsp | prettier |
| Dockerfile / Compose | dockerfile-language-server, docker-compose-language-service | prettier (compose) |
| YAML | yaml-language-server | prettier |
| Lua (this config) | lua-language-server | - |

To add or remove a language, edit the `servers` and `tools` lists in `lua/plugins/lsp.lua` and the parser list in `lua/plugins/treesitter.lua`.

**Plugins:** Telescope, nvim-tree, nvim-treesitter (main branch), Mason, nvim-cmp + LuaSnip, conform.nvim, gitsigns, lazygit.nvim, which-key, lualine, indent-blankline, nvim-autopairs, nvim-surround, catppuccin

**Key mappings** (leader = `Space`; press it and wait for the which-key popup to see everything):

| Keys | Action |
|---|---|
| `<leader>ff` / `fg` / `fb` | find files / grep text / open buffers (Telescope) |
| `<leader>t` | toggle the file tree; `<C-h/j/k/l>` move between windows |
| `<S-h>` / `<S-l>` | previous / next buffer |
| `gd`, `grr`, `grn`, `gra`, `K` | definition, references, rename, code action, docs |
| `<leader>cf` | format buffer or selection (never on save) |
| `<leader>gg` | lazygit |
| `]h` / `[h`, `<leader>hp`, `<leader>hb` | next / previous git hunk, preview, blame |

**Theme:** Catppuccin Macchiato with transparent background. Opacity and blur are managed by Hyprland on the Kitty window.

**First launch:** lazy.nvim installs the plugins, Mason the servers and formatters, nvim-treesitter compiles the parsers (needs `tree-sitter-cli`). Takes ~1-2 min; check with `:checkhealth`.

---

## Wallpapers

Wallpapers are split by theme in `assets/backgrounds/`:

- `whitehat/` — used with macchiato (anime, landscapes, Studio Ghibli)
- `blackhat/` — used with matrix (dark Arch, Uchiha, BlackArch)

The wallpaper picker (`Super + Shift + W`) opens a Rofi gallery. A random wallpaper from the active theme folder is also set automatically on login.

---

## Waybar

- **Volume**: scroll to change, right click to mute, left click opens the swaync control center (volume, mic and brightness sliders, media).
- **Weather**: set your city in `~/.config/uwsm/env` (outside the repo, so it never ends up in git), then log out and back in:
  ```bash
  export WAYBAR_WEATHER_CITY=Rome
  ```
  Without it, wttr.in guesses the location from your IP.
- **IP**: shows the VPN address when a `tun`/`wg` interface is up (handy for HTB/CTF), otherwise the LAN address.

---

## Keybinds

A cheatsheet overlay is available at any time with `Super + I`. All bindings are defined in `.config/hypr/conf/keybinds.lua`.

---

## Structure

```
my-hyprland-dotfiles/
├── .config/                mirrors ~/.config/ - each subdirectory is symlinked by install.sh
│   ├── hypr/               Hyprland config (Lua): conf/ modules, scripts/ (OSD, toggles, keybind help), themes/ (incl. hyprlock)
│   ├── waybar/             bar config, per-module CSS, scripts, themes
│   ├── kitty/              terminal config and themes
│   ├── swaync/             notification center config and themes
│   ├── rofi/               launcher, wallpaper picker, themes
│   ├── fastfetch/          per-theme fetch configs
│   ├── wlogout/            logout screen layout and icons
│   ├── btop/               system monitor config
│   ├── yazi/               terminal file manager config
│   └── nvim/               Neovim config (lazy.nvim, LSP, Treesitter, catppuccin)
├── .zshrc                  Zsh config (Oh My Zsh, powerlevel10k, autosuggestions)
├── .local/
│   └── bin/                rofi-launcher, rofi-wallpaper, rofi-clipboard
├── assets/                 wallpapers (whitehat/, blackhat/) and wlogout icons, copied to ~/.config/assets
├── screenshots/            preview GIF and screenshots for the README
├── packages-core.txt       required packages (always installed)
├── packages-optional.txt   optional packages (Kitty, Zsh, Neovim, extras - installer asks)
├── install.sh              installer - symlinks, packages, optional components
├── uninstall.sh            uninstaller - removes symlinks, assets, packages
├── README.md
└── TROUBLESHOOTING.md      common issues and fixes
```
