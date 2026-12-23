# fiji-ecko's NixOS configuration

[![NixOS](https://img.shields.io/badge/NixOS-25.11-5277C3?logo=nixos&logoColor=white)](https://nixos.org)
[![Wayland](https://img.shields.io/badge/Wayland-Niri-6A5ACD)](https://github.com/YaLTeR/niri)
[![Theme](https://img.shields.io/badge/theme-Gruvbox-d65d0e)](https://github.com/morhetz/gruvbox)
[![License](https://img.shields.io/badge/license-GPL--3.0-blue.svg)](LICENSE)

A personal NixOS 25.11 flake for a single Intel laptop: Niri on Wayland, Home Manager + Stylix, a matching dark/light Gruvbox palette, and a Persona 5 Royal boot experience.

## Table of Contents

- [Overview](#overview)
- [Screenshots](#screenshots)
- [Repository layout](#repository-layout)
- [Configuration](#configuration)
- [Installation](#installation)
- [Keybindings](#keybindings)
- [Scripts](#scripts)
- [Credits](#credits)
- [License](#license)

## Overview

- **Desktop:** [Niri](https://github.com/YaLTeR/niri) with a custom KDL config, Waybar, dunst, rofi, swaylock, swayidle and `awww` wallpapers.
- **Theme:** Gruvbox medium, driven by one palette with **dark** and **light** variants. Every module (Niri, Waybar, rofi, dunst, kitty, tmux, Yazi, Zed, fish, fastfetch, …) reads colors from the same palette, and a single command switches the whole desktop between modes.
- **Login & boot:** SDDM with a Persona 5 theme on the login screen; GRUB with the Persona 5 Royal *Joker* theme, plus explicit UEFI chainload entries for Windows and Fedora.
- **Apps:** kitty, fish + Starship, tmux, Yazi, Zed, NixVim, Helium, OpenCode, fastfetch, cava, bat and tty-clock.
- **System:** Linux Zen kernel, PipeWire, Bluetooth, Steam, PostgreSQL, Syncthing, happ VPN, zram swap (50%, lz4) and weekly Nix garbage collection.

The configuration is hardware-specific to this laptop. Before using it on another machine, update `settings.nix`, `hosts/nixos/hardware-configuration.nix` and the GRUB entries — see [Installation](#installation).

## Screenshots

| Desktop (dark) | Desktop (light) |
| :---: | :---: |
| ![Desktop, dark theme](assets/screenshots/desktop-dark.png) | ![Desktop, light theme](assets/screenshots/desktop-light.png) |

| Niri overview | Wallpaper (dark) | Wallpaper (light) |
| :---: | :---: | :---: |
| ![Niri overview](assets/screenshots/overview.png) | ![Dark wallpaper](assets/screenshots/wallpaper-dark.png) | ![Light wallpaper](assets/screenshots/wallpaper-light.png) |

## Repository layout

```text
.
├── flake.nix                 # Inputs and nixosConfigurations: nixos, nixos-light
├── settings.nix              # Single customization file
├── hosts/
│   └── nixos/                # Host module + hardware-configuration.nix
├── modules/                  # NixOS modules (boot, kernel, audio, zram, apps, …)
├── home-manager/
│   ├── home.nix              # Home Manager entry point
│   ├── home-packages.nix     # Packages shared by both theme modes
│   └── modules/
│       ├── apps/             # fish, kitty, nixvim, fastfetch, cava, bat, …
│       ├── core/             # theme, fonts, wallpaper, XDG dirs, scripts
│       ├── desktop/          # niri, waybar, dunst, rofi, swaylock, swayidle
│       └── files/            # Raw config files and helper scripts
├── themes/
│   ├── default.nix           # Palette/mode selector
│   └── gruvbox.nix           # Gruvbox dark/light color tokens
└── LICENSE
```

## Configuration

Everything meant to be edited lives in [`settings.nix`](settings.nix):

| Option | Purpose |
| --- | --- |
| `user`, `hostname`, `timezone` | Linux user, hostname (must match a folder in `hosts/`) and time zone. |
| `bootTheme` | Persona 5 Royal GRUB theme: `joker`, `mona`, `navi`, `skull`, `panther`, `fox`, `queen`, `noar`, `crow`, `violet`. |
| `homeDirs` | XDG user directories (Desktop, Documents, Downloads, …). |
| `keyboard` | XKB layouts and options (default: `us,ru`, Caps Lock toggles layout). |
| `theme.palette`, `theme.mode` | Palette name (currently `gruvbox`) and default mode (`dark` or `light`). |
| `fonts` | Mono, symbol and emoji font families, packages and sizes. |
| `wallpaper.dark`, `wallpaper.light` | Wallpaper source per mode: a downloaded `{ url, hash; }` or a local path such as `./wallpapers/my.png`. |
| `display` | Niri output name, mode, scale and the dimensions used by the SDDM theme. |

Home Manager is embedded in the NixOS configurations, so there is no separate `home-manager switch` step.

## Installation

> This repository is tailored to one laptop and is not a generic NixOS installer. Read `settings.nix`, `hosts/nixos/hardware-configuration.nix` and `modules/boot.nix` before applying it to your machine.

### Requirements

- NixOS 25.11 (`x86_64-linux`) with systemd and UEFI, or the NixOS 25.11 installer.
- `git` and flakes enabled.
- The current host uses an ext4 root and a 200 MB vfat ESP mounted at `/boot`, with no disk swap (zram is configured instead).

### 1. Clone the repository

```bash
git clone https://github.com/fiji-ecko/nixos-config.git ~/nix
cd ~/nix
```

### 2. Adapt settings and hardware

1. Edit `settings.nix`: set at least `user`, `timezone`, `keyboard`, `display`, fonts and wallpapers.

2. Keep `settings.hostname` matching the host directory, or rename the directory accordingly. The flake imports `./hosts/<hostname>`; by default it is `nixos`.

3. Replace `hosts/nixos/hardware-configuration.nix` with the file generated for your machine. On an installed NixOS system:

   ```bash
   cp /etc/nixos/hardware-configuration.nix ~/nix/hosts/nixos/hardware-configuration.nix
   ```

   For a fresh install from the ISO, generate it with `nixos-generate-config --root /mnt` and copy `/mnt/etc/nixos/hardware-configuration.nix` into `hosts/nixos/`.

4. Review the explicit GRUB chainload entries in `modules/boot.nix`. The Windows and Fedora entries use the ESP UUIDs of this laptop and should be removed or adjusted for another system.

5. If you change a wallpaper URL, update its `hash` to the SRI hash reported by Nix on the next build (or set `wallpaper.dark` / `wallpaper.light` to a local path).

### 3. Build

From an existing NixOS system:

```bash
sudo nixos-rebuild switch --flake "path:$PWD#nixos"
```

For a fresh install from the ISO:

```bash
sudo nixos-install --flake "path:$PWD#nixos" --root /mnt
```

`path:$PWD` includes untracked and modified files in the flake evaluation. Once you are on the installed system, the helper scripts use `.#nixos` / `.#nixos-light`, so remember to `git add` any new files before running `rebuild`.

After the first switch, set a password for the user if the account is new:

```bash
sudo passwd fiji-ecko
```

### 4. Switch between dark and light

The flake exposes two outputs: `nixos` (dark) and `nixos-light` (light). Either rebuild directly:

```bash
sudo nixos-rebuild switch --flake "path:$PWD#nixos-light"
```

or use the helper scripts installed by Home Manager:

```bash
theme light
theme dark
theme toggle
```

Reboot once after the first deployment to boot through the configured GRUB theme and start the Niri session from SDDM.

## Keybindings

`Mod` is the **Super** (Windows) key. All bindings are defined in [`home-manager/modules/files/niri/binds.kdl`](home-manager/modules/files/niri/binds.kdl).

### Applications and system

| Shortcut | Action |
| --- | --- |
| `Mod+Shift+/` | Show Niri hotkey overlay |
| `Mod+Return` | Open terminal (kitty) |
| `Mod+E` | Application launcher (rofi drun) |
| `Mod+Escape` | Window switcher (rofi window) |
| `Mod+Shift+E` | Open file manager (Yazi in kitty) |
| `Mod+N` | Lock screen (swaylock) |
| `Print` | Screenshot |
| `Ctrl+Print` | Full-screen screenshot |
| `Alt+Print` | Screenshot of the focused window |

### Windows

| Shortcut | Action |
| --- | --- |
| `Mod+O` | Toggle overview |
| `Mod+Q` | Close focused window |
| `Mod+V` | Toggle floating |
| `Mod+R` | Cycle preset column width (1/3, 1/2, 2/3) |
| `Mod+F` | Maximize column |
| `Mod+Shift+F` | Fullscreen window |
| `Mod+C` | Center column |
| `Mod+W` | Toggle column tabbed display |
| `Mod+Minus` / `Mod+Equal` | Shrink / grow column width by 10% |
| `Mod+Shift+Minus` / `Mod+Shift+Equal` | Shrink / grow window height by 10% |
| `Mod+Comma` / `Mod+Period` | Consume window into / expel window from column |
| `Mod+[` / `Mod+]` | Consume or expel window to the left / right |

### Focus and movement

| Shortcut | Action |
| --- | --- |
| `Mod+H` / `Mod+J` / `Mod+K` / `Mod+L` | Focus column/window left / down / up / right |
| `Mod+Ctrl+H` / `Mod+Ctrl+J` / `Mod+Ctrl+K` / `Mod+Ctrl+L` | Move window down/up or column left/right |
| `Mod+Shift+H` / `Mod+Shift+J` / `Mod+Shift+K` / `Mod+Shift+L` | Focus monitor left / down / up / right |
| `Mod+WheelScrollUp` / `Mod+WheelScrollDown` | Focus workspace up / down |
| `Mod+Ctrl+WheelScrollUp` / `Mod+Ctrl+WheelScrollDown` | Move column to workspace up / down |
| `Mod+Shift+WheelScrollUp` / `Mod+Shift+WheelScrollDown` | Focus column left / right |
| `Mod+Ctrl+Shift+WheelScrollUp` / `Mod+Ctrl+Shift+WheelScrollDown` | Move column left / right |

### Workspaces

| Shortcut | Action |
| --- | --- |
| `Mod+1` … `Mod+9` | Focus workspace 1–9 |
| `Mod+Ctrl+1` … `Mod+Ctrl+9` | Move focused column to workspace 1–9 |

### Media and brightness keys

These work even when the screen is locked.

| Key | Action |
| --- | --- |
| `XF86AudioRaiseVolume` / `XF86AudioLowerVolume` | Volume ±5% (capped at 100%) via `wpctl` |
| `XF86AudioMute` | Mute/unmute output |
| `XF86AudioMicMute` | Mute/unmute microphone |
| `XF86AudioPlay` / `XF86AudioStop` | Play/pause / stop media |
| `XF86AudioPrev` / `XF86AudioNext` | Previous / next track |
| `XF86MonBrightnessUp` / `XF86MonBrightnessDown` | Brightness ±5% via `brightnessctl` |

### Other shortcuts

- **Notifications:** `Super+M` closes the current notification, `Super+Shift+M` closes all.
- **Fish + fzf:** `Ctrl+R` history search, `Ctrl+T` file picker, `Alt+C` fuzzy `cd`.
- **zoxide:** `z <query>` jumps to a directory, `zi <query>` chooses interactively.
- **tmux:** prefix `Ctrl+b`; `Ctrl+p` / `Ctrl+n` previous/next window; `Alt+1`…`Alt+9` select window; `Alt+s` / `Alt+v` split pane top/bottom or left/right; `Alt+arrows` select pane; `Alt+Shift+arrows` resize pane; `Alt+Enter` new window; `Alt+c` kill pane; `Alt+q` kill window; `Alt+Q` kill session.

## Scripts

### Shell helpers

Installed by [`home-manager/modules/core/scripts.nix`](home-manager/modules/core/scripts.nix):

| Command | Description |
| --- | --- |
| `rebuild [args]` | Rebuild the currently active theme profile from `~/nix` (`.#nixos` or `.#nixos-light`), reapply the wallpaper and restart Waybar. Extra arguments are passed to `nixos-rebuild`. |
| `theme dark` | Switch to `.#nixos` (dark Gruvbox), reapply wallpaper and restart Waybar. |
| `theme light` | Switch to `.#nixos-light` (light Gruvbox), reapply wallpaper and restart Waybar. |
| `theme toggle` | Switch to the opposite of the currently active profile. The active mode is read from `/etc/theme-mode`. |
| `update <input>...` | Update specific flake inputs with `nix flake update` (for example `update nixpkgs opencode`). Run `rebuild` afterwards. |

`rebuild` and `theme` evaluate `.#nixos` / `.#nixos-light` from Git, so new files must be added with `git add` before rebuilding. `path:$PWD#nixos` avoids this during initial setup.

### Fish function

| Function | Description |
| --- | --- |
| `clock [args]` | Launches centered `tty-clock` with seconds, bold borders and palette color 4. Any extra arguments are forwarded, e.g. `clock -C 2`. |

### Background helpers

| Script | Description |
| --- | --- |
| `battery-notify` | systemd user service (`home-manager/modules/desktop/battery-notify.nix`). Checks the battery every 60 seconds and sends notifications at 40% and 20%; resets once charging. State is kept in `$XDG_RUNTIME_DIR/battery-notify.state`. |
| `~/.config/waybar/scripts/keyboard-layout.sh` | Waybar custom module backend. Listens to `niri msg event-stream` and prints the active layout as a flag and language code. |

### Fish aliases

| Alias | Expansion |
| --- | --- |
| `ls` | `eza --icons always` |
| `v` | `nvim` |

## Credits

- [SiriusAhu/Persona_5_Royal_Grub_Themes](https://github.com/SiriusAhu/Persona_5_Royal_Grub_Themes) — GRUB theme.
- [ricsrdocasro/sddm-persona5-theme](https://github.com/ricsrdocasro/sddm-persona5-theme) — SDDM theme (ported to Qt 6 locally).
- [TheMaxMur/NixOS-Configuration](https://github.com/TheMaxMur/NixOS-Configuration) — fastfetch layout inspiration.
- [Andrey0189/arch-dotfiles](https://github.com/Andrey0189/arch-dotfiles) — Starship prompt.
- [lunik1/nixos-logo-gruvbox-wallpaper](https://github.com/lunik1/nixos-logo-gruvbox-wallpaper) — light wallpaper.
- [morhetz/gruvbox](https://github.com/morhetz/gruvbox) — color palette.

## License

[GPL-3.0](LICENSE)
