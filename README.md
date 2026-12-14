<h1 align=center>caelestia-shell</h1>

> a personal fork that removes things I didn't want and added things I did :)

This is a personal fork of [Caelestia](https://github.com/caelestia-dots/shell/).
It is not the upstream project, so some upstream documentation and packaging may
not match what is in this repository.

## What's new

A quick overview of the fork-specific changes. See the commit history for the
full set.

### Added

- **Night light** — schedule-based screen warming with a 15-minute fade,
  configurable temperature, a Nexus page, and a quick toggle.
- **Notification status icon** — notifications in history appear as a
  conditional bar icon with a hover popout. The old notifications sidebar was
  replaced by the quick-settings hover panel.
- **Panel positioning** — the bar can sit on the top, bottom, or left edge via
  `bar.position`.
- **Style** — choose Material or Fluent in Nexus → Style. Density, radii
  and motion switch live without restarting the shell.
- **Thunar** — the shell writes `thunar.css` for GTK 3 and GTK 4 when the
  style changes. Make sure `~/.config/gtk-3.0/gtk.css` and
  `~/.config/gtk-4.0/gtk.css` import it with `@import "thunar.css";`.
  Restart Thunar after switching styles to reload the stylesheet.
- **Desktop icons** — show files and folders on the desktop, reorder them by
  dragging, drop files and folders onto the desktop, and choose single-click or
  double-click opening. Configure it under `background.desktopIcons`.
- **Desktop context menu** — new folder/file, sort by name, size, type, or
  modified, toggle desktop icons, and open Nexus settings pages directly.
  Files and folders also get open, rename, reveal, and confirmed-delete actions.
- **Caelestia Material icon theme** — generate a scheme-coloured folder icon
  theme from Nordic folder art, inheriting Papirus-Dark for app icons. It can
  regenerate automatically after scheme changes.
- **Scheme editor** — create, manage, and apply custom colour schemes from Nexus.
  Added Kanagawa schemes are bundled as well.
- **Extra Nexus pages** — Input (pointer and touchpad settings), Displays
  (monitor arrangement and modes), Storage (disk usage and cleanup), Colours,
  and a launcher logo picker.
- **System monitor** — performance popout, compact sysmon and tray for
  horizontal panels, high CPU/memory alerts, app-volume status and popout, plus
  calendar and notification popouts.
- **Launcher** — centred spotlight mode, optional screen dimming while open, and
  opening from the panel button.
- **Session menu** — horizontal layout, action labels, number badges, and
  keyboard shortcuts.
- **Sliders** — wavy fill animation and click-to-seek.
- **Lock screen** — rearranged clock, centred layout, and taskbar shortcuts that
  open the matching settings pages.

### Removed

- Weather, media playback, the cava visualiser, and the
  screen recorder.
- Dashboard and profile/face functionality.
- Per-device Bluetooth icons in the bar.

## Components

- Widgets: [Quickshell](https://quickshell.outfoxxed.me)
- Window manager: [Hyprland](https://hypr.land)
- CLI: [caelestia-cli](https://github.com/caelestia-dots/cli) (scheme, wallpaper,
  and IPC commands)

## Installation

This fork is not packaged. Build it manually from source. A setup script may be
added later.

### Dependencies

Runtime dependencies:

- [`caelestia-cli`](https://github.com/caelestia-dots/cli)
- [`quickshell`](https://git.outfoxxed.me/quickshell/quickshell) — the git
  version, not the latest tagged release
- `glibc`
- `gcc-libs`
- [`ddcutil`](https://github.com/rockowitz/ddcutil)
- [`brightnessctl`](https://github.com/Hummer12007/brightnessctl)
- [`networkmanager`](https://gitlab.freedesktop.org/NetworkManager/NetworkManager)
- [`lm_sensors`](https://github.com/lm-sensors/lm-sensors)
- [`libpipewire`](https://github.com/PipeWire/pipewire)
- [`power-profiles-daemon`](https://gitlab.freedesktop.org/upower/power-profiles-daemon)
- [`ttf-material-symbols-variable`](https://github.com/google/material-design-icons)
- [`ttf-rubik-vf`](https://github.com/googlefonts/rubik)
- [`ttf-cascadia-code-nerd`](https://github.com/ryanoasis/nerd-fonts)
- `qt6-base`
- `qt6-declarative`
- `qt6-imageformats`
- `qt6-multimedia`
- [`qt6-m3shapes-git`](https://github.com/soramanew/m3shapes)
- [`bash`](https://www.gnu.org/software/bash)
- `python` (used by the CLI and the icon theme generator)

Icon theme dependencies (optional):

- `papirus-icon-theme` (provides the Papirus-Dark fallback)
- `gtk-update-icon-cache` (usually provided by GTK)
- a [Nordic](https://github.com/EliverLara/Nordic) folder theme installed under `~/.icons` (for example,
  `Nordic-bluish`, `Nordic-darker`, or `Nordic-green`)

Build dependencies:

- [`cmake`](https://gitlab.kitware.com/cmake/cmake)
- [`ninja`](https://github.com/ninja-build/ninja)
- `qt6-shadertools`
- `wayland` (provides `wayland-scanner` for the night-light helper)
- `git`

The shell targets Hyprland. It is not included in the dependency commands below, so install/configure it separately if you do not already have it.

#### Arch Linux

Official repository packages:

```sh
sudo pacman -S --needed base-devel cmake ninja git pkgconf wayland \
    qt6-base qt6-declarative qt6-imageformats qt6-multimedia qt6-shadertools \
    ddcutil brightnessctl networkmanager lm_sensors libpipewire \
    power-profiles-daemon python bash \
    ttf-material-symbols-variable ttf-cascadia-code-nerd \
    papirus-icon-theme gtk-update-icon-cache
```

`hyprland` is available in `extra` if you need it.

These packages are not in the official repositories; install them from the AUR with an AUR helper (for example `paru -S --needed ...` or `yay -S --needed ...`), or clone their PKGBUILDs and run `makepkg -si`:

- `quickshell-git` — the fork targets Quickshell git; the official `quickshell` package is the tagged release and conflicts with `quickshell-git`.
- `qt6-m3shapes-git` — [m3shapes](https://github.com/soramanew/m3shapes).
- `caelestia-cli` — or `caelestia-cli-git` for the latest commits.
- `ttf-rubik-vf` — variable Rubik font.

The optional [Nordic](https://github.com/EliverLara/Nordic) folder theme is not packaged; install it into `~/.icons` manually.

#### Void Linux

```sh
sudo xbps-install -S base-devel cmake ninja git wayland-devel \
    qt6-base qt6-declarative qt6-imageformats qt6-multimedia qt6-shadertools \
    qt6-base-devel qt6-declarative-devel qt6-multimedia-devel qt6-shadertools-devel \
    ddcutil brightnessctl NetworkManager lm_sensors libsensors-devel \
    libpipewire pipewire-devel power-profiles-daemon python3 bash \
    papirus-icon-theme gtk-update-icon-cache
```

Notes (the packages below are not in Void's main repositories; build them from source, package them with xbps-src, or use a third-party xbps repository):

- `quickshell` — Void packages 0.3.2 (`quickshell`). The fork expects the git version; if 0.3.2 is not new enough, build Quickshell from source (or add an xbps-src template). There is no standard separate Void repository for it.
- `qt6-m3shapes-git` — not packaged; build [m3shapes](https://github.com/soramanew/m3shapes) from source with CMake and install it system-wide.
- `caelestia-cli` — not packaged; build it from source using the [CLI README](https://github.com/caelestia-dots/cli):
  ```sh
  sudo xbps-install -S python3-build python3-installer hatchling hatch-vcs
  git clone https://github.com/caelestia-dots/cli.git
  cd cli
  python3 -m build --wheel
  sudo python3 -m installer dist/*.whl
  ```
- `ttf-material-symbols-variable` — not packaged. Download the Material Symbols variable fonts (`MaterialSymbolsOutlined*.ttf`, `MaterialSymbolsRounded*.ttf`) from Google's [material-design-icons](https://github.com/google/material-design-icons) `variablefont` directory into `~/.local/share/fonts` and run `fc-cache -f`. Void's `ttf-material-icons` / `font-material-design-icons-ttf` are Material Icons, not Material Symbols.
- `ttf-rubik-vf` — not packaged. Install the Rubik variable font from [googlefonts/rubik](https://github.com/googlefonts/rubik) or Google Fonts into `~/.local/share/fonts` and run `fc-cache -f`.
- `ttf-cascadia-code-nerd` — there is no standalone package. `nerd-fonts-ttf` is the full Nerd Fonts TTF bundle and includes it, or download just Cascadia Code Nerd Font from the [Nerd Fonts releases](https://github.com/ryanoasis/nerd-fonts/releases).
- `hyprland` — not in Void's main repository; build it from source or use your own compositor/third-party repository.
- The optional Nordic folder theme is not packaged; install it into `~/.icons` manually.

#### Fedora

```sh
sudo dnf install --best \
    gcc-c++ make pkgconf-pkg-config cmake ninja-build git wayland-devel \
    qt6-qtbase qt6-qtdeclarative qt6-qtimageformats qt6-qtmultimedia qt6-qtshadertools \
    qt6-qtbase-devel qt6-qtdeclarative-devel qt6-qtmultimedia-devel qt6-qtshadertools-devel \
    ddcutil brightnessctl NetworkManager lm_sensors lm_sensors-devel \
    pipewire pipewire-devel power-profiles-daemon python3 bash \
    papirus-icon-theme gtk-update-icon-cache google-rubik-fonts cascadia-code-nf-fonts
```

Notes:

- `quickshell` — Fedora's `quickshell` package is an older 0.2.1 snapshot. The fork expects the git version; build Quickshell from source or use a COPR that tracks newer commits.
- `qt6-m3shapes-git` — not packaged; build [m3shapes](https://github.com/soramanew/m3shapes) from source with CMake, or package it in a COPR.
- `caelestia-cli` — not packaged; build it from source using the [CLI README](https://github.com/caelestia-dots/cli):
  ```sh
  sudo dnf install python3-build python3-installer python3-hatchling python3-hatch-vcs
  git clone https://github.com/caelestia-dots/cli.git
  cd cli
  python3 -m build --wheel
  sudo python3 -m installer dist/*.whl
  ```
- `material-symbols-variable` — not in Fedora. `material-icons-fonts` provides Material Icons, not Material Symbols. Download the Material Symbols variable fonts (`MaterialSymbolsOutlined*.ttf`, `MaterialSymbolsRounded*.ttf`) from Google's [material-design-icons](https://github.com/google/material-design-icons) `variablefont` directory into `~/.local/share/fonts` and run `fc-cache -f` (or package them in a COPR).
- `hyprland` — not in Fedora's main repositories. The [solopasha/hyprland](https://copr.fedorainfracloud.org/coprs/solopasha/hyprland/) COPR provides it:
  ```sh
  sudo dnf copr enable solopasha/hyprland
  sudo dnf install hyprland
  ```
- The optional Nordic folder theme is not packaged; install it into `~/.icons` manually.

`caelestia-cli` has its own runtime dependencies (Python Pillow/materialyoucolor, libnotify, grim, slurp, swappy, wl-clipboard, cliphist, fuzzel, ffmpeg, etc.); see its [README](https://github.com/caelestia-dots/cli) for the full list. On Void and Fedora, some of these (for example `materialyoucolor`, `dart-sass`, and `gpu-screen-recorder`) are not in the main repositories and may need pip, a COPR, or manual installation. On Fedora, full `ffmpeg` is available from RPM Fusion.

> [!IMPORTANT]
> The commands below assume `$XDG_CONFIG_HOME` is set. If it is unset,
> substitute the path to your config folder (typically `~/.config`).

### Manual installation

Clone this fork and build it with CMake:

```sh
git clone https://github.com/faustisle/caelestia.git
cd caelestia

cmake -B build -G Ninja -DCMAKE_BUILD_TYPE=Release -DCMAKE_INSTALL_PREFIX=/
cmake --build build
sudo cmake --install build
```

If you prefer to install into your config directory for easy local changes:

```sh
mkdir -p "$HOME/.config/quickshell/caelestia"
cmake -B build -G Ninja -DCMAKE_BUILD_TYPE=Release -DCMAKE_INSTALL_PREFIX=/ \
    -DINSTALL_QSCONFDIR="$HOME/.config/quickshell/caelestia"
cmake --build build
sudo cmake --install build
sudo chown -R "$USER" "$HOME/.config/quickshell/caelestia"
```

`INSTALL_LIBDIR`, `INSTALL_QMLDIR`, and `INSTALL_QSCONFDIR` control where the
libraries, QML plugin, and Quickshell config are installed. If you override
`INSTALL_LIBDIR`, set `CAELESTIA_LIB_DIR` to the same directory in your
environment.

### Running from the checkout

For development, point Quickshell at the checkout and the build output:

```sh
QML2_IMPORT_PATH="$PWD/build/qml" \
CAELESTIA_LIB_DIR="$PWD/build/lib" \
qs -p "$PWD" -n
```

If the shell is installed, start it with:

```sh
caelestia shell -d
```

## Usage

### Shortcuts and IPC

All actions are exposed as Hyprland global shortcuts. Bind them in your
Hyprland config, or call them through IPC:

```sh
caelestia shell -s          # list available IPC commands
caelestia shell wallpaper list
```

### Night light

Night light is configured under **Nexus → Night light**. It fades in over the
15 minutes before the start time and fades out over the 15 minutes after the
end time; both the schedule and transition length are configurable. There is
also a quick toggle in the utilities sidebar.

The colour transform is handled by the bundled `caelestia-nightlight` helper, so no
external `hyprsunset`/`gammastep` daemon is needed. IPC controls are available
under the `nightLight` target:

```sh
caelestia shell ipc call nightLight toggle
caelestia shell ipc call nightLight setTemperature 4000
```

### Wallpapers

Wallpapers are read from `~/Pictures/Wallpapers` by default. Change this with
`paths.wallpaperDir` in `~/.config/caelestia/shell.json`.

Set a wallpaper from the launcher with `>wallpaper`, or directly:

```sh
caelestia wallpaper -f <path_to_wallpaper>
```

### Image viewer

Images open in a floating viewer with the other images from the same directory.
Scroll to zoom, drag to pan, use the arrow keys to move through the directory,
`0` to fit, `1` for 100% zoom, double-click or `F11`/`F` to toggle fullscreen
and `Escape` to close. In fullscreen, images that reach the top of the screen
extend underneath a slightly tinted toolbar. Animated GIF and APNG files play,
and image files on the desktop also open in this viewer.

Open an image from a keybind, file manager or terminal:

```sh
caelestia shell imageViewer open <path_to_image>
```

To make it the default handler for images, point an XDG desktop entry at that
command:

```ini
[Desktop Entry]
Type=Application
Name=Caelestia Image Viewer
Exec=caelestia shell imageViewer open %f
MimeType=image/jpeg;image/png;image/webp;image/tiff;image/svg+xml;
NoDisplay=true
```

### Icon theme

The fork includes a generator for a `caelestia-material` icon theme. It recolours
the Nordic folder overlay to the current scheme and inherits Papirus-Dark for
everything else, so app logos keep their brand colours.

Generate or refresh the theme with:

```sh
python3 assets/generate-icon-theme.py
```

This writes `~/.local/share/icons/caelestia-material`. The generator picks the
first available Nordic folder theme from `~/.icons/Nordic-bluish`,
`Nordic-darker`, or `Nordic-green`.

To regenerate automatically whenever the scheme changes, add this to
`~/.config/caelestia/cli.json`:

```json
{
    "theme": {
        "iconTheme": "caelestia-material",
        "iconThemeLight": "caelestia-material",
        "iconThemeDark": "caelestia-material",
        "postHook": "python3 /path/to/caelestia/assets/generate-icon-theme.py"
    }
}
```

Then apply the icon theme through the CLI, for example:

```sh
caelestia scheme set -n dynamic
```

If your GTK apps read `~/.config/gtk-3.0/settings.ini` or
`~/.config/gtk-4.0/settings.ini` directly, set
`gtk-icon-theme-name=caelestia-material` there too. For Qt6CT, set
`icon_theme=caelestia-material` in `~/.config/qt6ct/qt6ct.conf`.

## Configuring

All configuration belongs in `~/.config/caelestia/shell.json`. The file is not
created by default; create it manually. Options you omit use their default
values.

### Global and per-monitor configuration

Per-monitor overrides live in `~/.config/caelestia/monitors/<monitor_name>/shell.json`.
List monitor names with:

```sh
hyprctl monitors -j | jq -r '.[].name'
```

Options in per-monitor files override the global config. Any option not present
inherits the global value.

For example, to hide the bar on `DP-1`:

**`~/.config/caelestia/monitors/DP-1/shell.json`**

```json
{
    "bar": {
        "persistent": false
    }
}
```

> [!NOTE]
> Not all options respect per-monitor overrides. Most notably, the following
> options are read only from the global config:
>
> <details><summary>Ignored options</summary>
>
> - `appearance`: `anim.*`, `transparency.*`
> - `bar.tray`: `hiddenIcons`, `iconSubs`
> - `bar.workspaces`: `ignoredTags`, `specialWorkspaceIcons`, `windowIcons`,
>   `workspaceIcons`
> - `general`: `apps.*`, `battery.*`, `idle.*`, `logo`
> - `launcher`: `actionPrefix`, `actions`, `enableDangerousActions`,
>   `favouriteApps`, `hiddenApps`, `specialPrefix`, `useFuzzy.*`, `vimKeybinds`
> - `lock`: `enableFprint`, `enableHowdy`, `maxFprintTries`, `maxHowdyTries`,
>   `triggerHowdyOnWake`
> - `nexus`: `networkRescanInterval`
> - `notifs`: `actionOnClick`, `defaultExpireTimeout`, `expire`, `fullscreen`,
>   `fullscreenExpireTimeout`
> - `paths`: `wallpaperDir`
> - `services`: `audioIncrement`, `brightnessIncrement`, `clockFormat`,
>   `dataUnits`, `gpuType`, `maxVolume`, `resourceUpdateInterval`,
>   `sensorUnits`, `smartScheme`
> - `utilities`: `gameMode.*`, `toasts.*`, `vpn.*`
>
> </details>

### Fork-specific options

- `bar.position` — `top`, `bottom`, or `left`.
- `background.desktopIcons` — `enabled`, `showLabels`, `showFiles`,
  `doubleClick`, `iconSize`, `position`, `sortBy`, and `order`.
- `launcher.spotlight` and `launcher.dim` — centred launcher mode and screen
  dimming.
- `bar.sysMonitor.performance` — choose the metrics shown in the performance
  popout.
- `bar.statusIcons` — includes the `appVolumes` status icon.

### Example configuration

> [!WARNING]
> The example configuration includes **ALL** configuration options in `shell.json`. It is
> **not** recommended to copy and paste this entire configuration into `shell.json`,
> as options or their default values may change across updates, resulting in a stale config.
>
> This is meant to serve as a reference of all the available options, and you should
> <ins>only add the ones you want to change</ins> to `shell.json`.

<details><summary>Example config</summary>

```json
{
    "enabled": true,
    "appearance": {
        "deformScale": 1,
        "rounding": {
            "scale": 1
        },
        "spacing": {
            "scale": 1
        },
        "padding": {
            "scale": 1
        },
        "font": {
            "scale": 1,
            "clock": "Rubik",
            "workspaces": "Rubik",
            "headline": {
                "family": "GoogleSansFlex",
                "large": {
                    "size": 32,
                    "weight": 500,
                    "italic": false,
                    "vaxes": { "ROND": 25 }
                },
                "medium": {
                    "size": 28,
                    "weight": 500,
                    "italic": false,
                    "vaxes": { "ROND": 25 }
                },
                "small": {
                    "size": 24,
                    "weight": 500,
                    "italic": false,
                    "vaxes": { "ROND": 25 }
                }
            },
            "title": {
                "family": "GoogleSansFlex",
                "large": {
                    "size": 22,
                    "weight": 500,
                    "italic": false,
                    "vaxes": { "ROND": 25 }
                },
                "medium": {
                    "size": 16,
                    "weight": 500,
                    "italic": false,
                    "vaxes": { "ROND": 25 }
                },
                "small": {
                    "size": 14,
                    "weight": 500,
                    "italic": false,
                    "vaxes": { "ROND": 25 }
                }
            },
            "body": {
                "family": "GoogleSansFlex",
                "large": {
                    "size": 16,
                    "weight": 400,
                    "italic": false,
                    "vaxes": { "ROND": 25 }
                },
                "medium": {
                    "size": 14,
                    "weight": 400,
                    "italic": false,
                    "vaxes": { "ROND": 25 }
                },
                "small": {
                    "size": 12,
                    "weight": 400,
                    "italic": false,
                    "vaxes": { "ROND": 25 }
                }
            },
            "label": {
                "family": "GoogleSansFlex",
                "large": {
                    "size": 14,
                    "weight": 500,
                    "italic": false,
                    "vaxes": { "ROND": 25 }
                },
                "medium": {
                    "size": 12,
                    "weight": 500,
                    "italic": false,
                    "vaxes": { "ROND": 25 }
                },
                "small": {
                    "size": 11,
                    "weight": 400,
                    "italic": false,
                    "vaxes": { "ROND": 25 }
                }
            },
            "mono": {
                "family": "CaskaydiaCove NF",
                "large": {
                    "size": 16,
                    "weight": 400,
                    "italic": false,
                    "vaxes": {}
                },
                "medium": {
                    "size": 14,
                    "weight": 400,
                    "italic": false,
                    "vaxes": {}
                },
                "small": {
                    "size": 12,
                    "weight": 400,
                    "italic": false,
                    "vaxes": {}
                }
            },
            "icon": {
                "family": "Material Symbols Rounded",
                "extraLarge": {
                    "size": 36,
                    "weight": 400,
                    "italic": false,
                    "vaxes": {}
                },
                "large": {
                    "size": 24,
                    "weight": 400,
                    "italic": false,
                    "vaxes": {}
                },
                "medium": {
                    "size": 18,
                    "weight": 400,
                    "italic": false,
                    "vaxes": {}
                },
                "small": {
                    "size": 15,
                    "weight": 400,
                    "italic": false,
                    "vaxes": {}
                }
            }
        },
        "anim": {
            "durations": {
                "scale": 1
            }
        },
        "transparency": {
            "enabled": false,
            "base": 0.85,
            "layers": 0.4
        }
    },
    "general": {
        "logo": "",
        "showOverFullscreen": false,
        "apps": {
            "terminal": ["foot"],
            "audio": ["pwvucontrol"],
            "playback": ["mpv"],
            "explorer": ["thunar"]
        },
        "idle": {
            "lockBeforeSleep": true,
            "inhibitWhenCharging": false,
            "timeouts": [
                {
                    "timeout": 180,
                    "idleAction": "lock",
                    "inhibitWhenCharging": false,
                    "respectInhibitors": true
                },
                {
                    "timeout": 300,
                    "idleAction": "dpms off",
                    "returnAction": "dpms on"
                },
                {
                    "timeout": 600,
                    "idleAction": ["suspendThenHibernate"]
                }
            ]
        },
        "battery": {
            "warnLevels": [
                {
                    "level": 20,
                    "title": "Low battery",
                    "message": "You might want to plug in a charger",
                    "icon": "battery_android_frame_2"
                },
                {
                    "level": 10,
                    "title": "Did you see the previous message?",
                    "message": "You should probably plug in a charger <b>now</b>",
                    "icon": "battery_android_frame_1"
                },
                {
                    "level": 5,
                    "title": "Critical battery level",
                    "message": "PLUG THE CHARGER RIGHT NOW!!",
                    "icon": "battery_android_alert",
                    "critical": true
                }
            ],
            "criticalLevel": 3
        }
    },
    "background": {
        "enabled": true,
        "wallpaperEnabled": true,
        "desktopClock": {
            "enabled": false,
            "scale": 1.0,
            "position": "bottom-right",
            "invertColors": false,
            "background": {
                "enabled": false,
                "opacity": 0.7,
                "blur": true
            },
            "shadow": {
                "enabled": true,
                "opacity": 0.7,
                "blur": 0.4
            }
        },
        "desktopIcons": {
            "enabled": true,
            "showLabels": true,
            "showFiles": true,
            "doubleClick": true,
            "iconSize": 48,
            "position": "top-right",
            "sortBy": "custom",
            "order": []
        }
    },
    "bar": {
        "position": "left",
        "persistent": true,
        "showOnHover": true,
        "dragThreshold": 20,
        "scrollActions": {
            "workspaces": true,
            "volume": true,
            "brightness": true
        },
        "popouts": {
            "tray": true,
            "statusIcons": true,
            "clock": true,
            "sysMonitor": true
        },
        "workspaces": {
            "shown": 5,
            "activeIndicator": true,
            "occupiedBg": false,
            "showUnoccupied": true,
            "perMonitor": true,
            "showWindows": true,
            "showWindowsOnSpecialWorkspaces": true,
            "maxWindowIcons": 5,
            "activeTrail": false,
            "displayType": "shapes",
            "specialDisplayType": "icons",
            "label": "  ",
            "occupiedLabel": "󰮯",
            "activeLabel": "󰮯",
            "capitalisation": "preserve",
            "workspaceIcons": [],
            "specialWorkspaceIcons": [
                {
                    "name": "special",
                    "icon": "star"
                },
                {
                    "name": "communication",
                    "icon": "forum"
                },
                {
                    "name": "music",
                    "icon": "music_cast"
                },
                {
                    "name": "todo",
                    "icon": "checklist"
                },
                {
                    "name": "sysmon",
                    "icon": "monitor_heart"
                }
            ],
            "ignoredTags": ["hide_in_bar", "xwl_popup"],
            "windowIcons": [
                {
                    "regex": "steam(_app_(default|[0-9]+))?",
                    "icon": "sports_esports"
                }
            ]
        },
        "tray": {
            "background": false,
            "recolour": false,
            "compact": false,
            "iconSubs": [],
            "hiddenIcons": []
        },
        "clock": {
            "background": false,
            "showDate": false,
            "showIcon": true
        },
        "sysMonitor": {
            "background": false,
            "showIcons": true,
            "showCpu": true,
            "showCpuTemp": true,
            "showMemory": true,
            "performance": {
                "showBattery": true,
                "showGpu": true,
                "showCpu": true,
                "showMemory": true,
                "showStorage": true,
                "showNetwork": true
            }
        },
        "statusIcons": [
            {
                "id": "lockStatus",
                "enabled": true
            },
            {
                "id": "audio",
                "enabled": false
            },
            {
                "id": "microphone",
                "enabled": false
            },
            {
                "id": "kbLayout",
                "enabled": false
            },
            {
                "id": "network",
                "enabled": true
            },
            {
                "id": "bluetooth",
                "enabled": true
            },
            {
                "id": "appVolumes",
                "enabled": true
            },
            {
                "id": "battery",
                "enabled": true
            }
        ],
        "entries": [
            {
                "id": "logo",
                "enabled": true
            },
            {
                "id": "workspaces",
                "enabled": true
            },
            {
                "id": "spacer",
                "enabled": true
            },
            {
                "id": "tray",
                "enabled": true
            },
            {
                "id": "sysmon",
                "enabled": true
            },
            {
                "id": "clock",
                "enabled": true
            },
            {
                "id": "statusIcons",
                "enabled": true
            },
            {
                "id": "power",
                "enabled": true
            }
        ],
        "excludedScreens": []
    },
    "border": {
        "thickness": 10,
        "rounding": 25,
        "smoothing": 20
    },
    "launcher": {
        "enabled": true,
        "spotlight": true,
        "dim": true,
        "showOnHover": false,
        "maxShown": 7,
        "maxWallpapers": 9,
        "specialPrefix": "@",
        "actionPrefix": ">",
        "enableDangerousActions": false,
        "dragThreshold": 50,
        "vimKeybinds": false,
        "favouriteApps": [],
        "hiddenApps": [],
        "useFuzzy": {
            "apps": false,
            "actions": false,
            "schemes": false,
            "variants": false,
            "wallpapers": false
        },
        "actions": [
            {
                "name": "Scheme",
                "icon": "palette",
                "description": "Change the current colour scheme",
                "command": ["autocomplete", "scheme"],
                "enabled": true,
                "dangerous": false
            },
            {
                "name": "Wallpaper",
                "icon": "image",
                "description": "Change the current wallpaper",
                "command": ["autocomplete", "wallpaper"],
                "enabled": true,
                "dangerous": false
            },
            {
                "name": "Variant",
                "icon": "colors",
                "description": "Change the current scheme variant",
                "command": ["autocomplete", "variant"],
                "enabled": true,
                "dangerous": false
            },
            {
                "name": "Random",
                "icon": "casino",
                "description": "Switch to a random wallpaper",
                "command": ["caelestia", "wallpaper", "-r"],
                "enabled": true,
                "dangerous": false
            },
            {
                "name": "Light",
                "icon": "light_mode",
                "description": "Change the scheme to light mode",
                "command": ["setMode", "light"],
                "enabled": true,
                "dangerous": false
            },
            {
                "name": "Dark",
                "icon": "dark_mode",
                "description": "Change the scheme to dark mode",
                "command": ["setMode", "dark"],
                "enabled": true,
                "dangerous": false
            },
            {
                "name": "Shutdown",
                "icon": "power_settings_new",
                "description": "Shutdown the system",
                "command": ["poweroff"],
                "enabled": true,
                "dangerous": true
            },
            {
                "name": "Reboot",
                "icon": "cached",
                "description": "Reboot the system",
                "command": ["reboot"],
                "enabled": true,
                "dangerous": true
            },
            {
                "name": "Logout",
                "icon": "exit_to_app",
                "description": "Log out of the current session",
                "command": ["logout"],
                "enabled": true,
                "dangerous": true
            },
            {
                "name": "Lock",
                "icon": "lock",
                "description": "Lock the current session",
                "command": ["loginctl", "lock-session"],
                "enabled": true,
                "dangerous": false
            },
            {
                "name": "Sleep",
                "icon": "bedtime",
                "description": "Suspend then hibernate",
                "command": ["suspendThenHibernate"],
                "enabled": true,
                "dangerous": false
            },
            {
                "name": "Settings",
                "icon": "settings",
                "description": "Configure the shell",
                "command": ["caelestia", "shell", "nexus", "open"],
                "enabled": true,
                "dangerous": false
            }
        ]
    },
    "lock": {
        "enabled": true,
        "useWallpaper": false,
        "enableFprint": true,
        "maxFprintTries": 3,
        "enableHowdy": true,
        "maxHowdyTries": 3,
        "triggerHowdyOnWake": true,
        "hideNotifs": false,
        "enableSessionControls": true
    },
    "nexus": {
        "wallpapersPerRow": 4,
        "networkRescanInterval": 15000
    },
    "notifs": {
        "expire": true,
        "fullscreen": "On",
        "defaultExpireTimeout": 5000,
        "fullscreenExpireTimeout": 2000,
        "clearThreshold": 0.3,
        "expandThreshold": 20,
        "actionOnClick": false,
        "groupPreviewNum": 3,
        "openExpanded": false
    },
    "osd": {
        "enabled": true,
        "hideDelay": 2000,
        "enableBrightness": true,
        "enableMicrophone": false
    },
    "services": {
        "sensorUnits": "Celsius",
        "dataUnits": "Binary",
        "clockFormat": "Auto",
        "gpuType": "Auto",
        "audioIncrement": 0.1,
        "brightnessIncrement": 0.1,
        "maxVolume": 1.0,
        "smartScheme": true,
        "resourceUpdateInterval": 1000
    },
    "session": {
        "enabled": true,
        "vimKeybinds": false,
        "icons": {
            "logout": "logout",
            "shutdown": "power_settings_new",
            "hibernate": "downloading",
            "reboot": "cached"
        },
        "commands": {
            "logout": ["logout"],
            "shutdown": ["poweroff"],
            "hibernate": ["hibernate"],
            "reboot": ["reboot"]
        }
    },
    "sidebar": {
        "enabled": true,
        "minHoverThreshold": 200
    },
    "utilities": {
        "enabled": true,
        "maxToasts": 4,
        "toasts": {
            "fullscreen": "off",
            "configLoaded": true,
            "chargingChanged": true,
            "gameModeChanged": true,
            "dndChanged": true,
            "audioOutputChanged": true,
            "audioInputChanged": true,
            "capsLockChanged": true,
            "numLockChanged": true,
            "kbLayoutChanged": true,
            "kbLimit": true,
            "vpnChanged": true
        },
        "vpn": {
            "enabled": false,
            "provider": [
                {
                    "name": "wireguard",
                    "interface": "your-connection-name",
                    "displayName": "Wireguard (Your VPN)",
                    "enabled": false
                }
            ]
        },
        "quickToggles": [
            {
                "id": "wifi",
                "enabled": true
            },
            {
                "id": "bluetooth",
                "enabled": true
            },
            {
                "id": "mic",
                "enabled": true
            },
            {
                "id": "settings",
                "enabled": true
            },
            {
                "id": "gameMode",
                "enabled": true
            },
            {
                "id": "dnd",
                "enabled": true
            },
            {
                "id": "vpn",
                "enabled": false
            }
        ],
        "gameMode": {
            "options": {
                "animations:enabled": 0,
                "decoration:blur:enabled": 0,
                "decoration:shadow:enabled": 0,
                "decoration:rounding": 0,
                "general:gaps_in": 0,
                "general:gaps_out": 0,
                "general:border_size": 1,
                "general:allow_tearing": 1
            }
        }
    },
    "paths": {
        "wallpaperDir": "~/Pictures/Wallpapers",
        "desktopDir": "~/Desktop",
        "noNotifsPic": "root:/assets/dino.png",
        "lockNoNotifsPic": "root:/assets/dino.png"
    }
}
```

</details>

### Advanced configuration

> [!CAUTION]
> Do not change these options unless you know what you are doing. They control
> the tokens used internally by the shell and can cause visual issues if
> modified incorrectly. The available options may change or be removed without
> notice across versions.

A separate `~/.config/caelestia/shell-tokens.json` file allows editing internal
tokens without touching the shell source. These tokens affect dimensions and
appearance, including rounding, spacing, padding, font sizes, animation
durations and curves, and component sizes. The appearance scale values in
`shell.json` are multiplied against these base tokens to produce the final
values.

Per-monitor token overrides are available at
`~/.config/caelestia/monitors/<monitor_name>/shell-tokens.json`.

## Credits

This fork is based on [Caelestia](https://github.com/caelestia-dots/shell/) —
the original shell.

Functionality inspiration:

- [cykler-caelestia](https://github.com/cykler01/cykler-caelestia)
- [lucid](https://github.com/Sn3akyy1/lucid)

The Caelestia Material icon theme uses folder art from
[Nordic](https://github.com/EliverLara/Nordic) by EliverLara.

Thanks also to [Quickshell](https://quickshell.outfoxxed.me) and
[Hyprland](https://hypr.land) for making this possible.
