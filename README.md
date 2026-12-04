# VOID

My Arch Linux and Hyprland desktop, themed after *Neon Genesis Evangelion*.

It borrows NERV's terminal screens but strips out the colour: black backgrounds, grey and white text, monospaced type. The agency is called VOID instead of NERV. The wallpaper is a line drawing of Shinji, falling.

## Where the theme shows up

| Part | What it does | Config |
| --- | --- | --- |
| Lock screen | "VOID SYSTEM" header, clock, live uptime, CPU and memory. The sync ratio and AT-Field readouts are random numbers. A wrong password says "ACCESS DENIED". | `.config/hypr/hyprlock.conf` |
| Login screen | The VOID circle with the clock and password box inside it. Copy to `/usr/share/sddm/themes/`. | `sddm/void/` |
| Power menu | Black and grey buttons | `.config/wlogout/` |
| Top bar | Workspaces numbered `[01]` to `[10]`, uppercase clock, system stats in a drawer | `.config/waybar/` |
| Notifications | "VOID NOTIFICATIONS" panel | `.config/swaync/` |
| Terminal | Greyscale version of all 16 terminal colours | `.config/kitty/` |
| Prompt | Grey, with an `@` as the cursor | `.config/starship.toml` |
| App launcher | Uppercase, greyscale icons | `.config/wofi/` |
| Window manager | Rounded, slightly see-through windows with blur. White-to-grey border. | `.config/hypr/hyprland.lua` |

## Colours and fonts

| Use | Value |
| --- | --- |
| Background | `#000000` |
| Text | `#e0e0e0`, bright `#ffffff` |
| Muted text | `#808080` |
| Lines and borders | `#404040`, `#606060`, `#b0b0b0` |
| Active window border | `#ffffff` to `#606060` |

Hack Nerd Font for the bar, terminal and launcher. JetBrains Mono for the lock screen and notifications.

## Keys

| Keys | Action |
| --- | --- |
| `SUPER` + `Enter` | Terminal |
| `SUPER` + `Space` | App launcher |
| `SUPER` + `B` / `E` | Firefox / files |
| `SUPER` + `C` / `Y` | Claude / YouTube as an app window |
| `SUPER` + `W` | Close window |
| `SUPER` + `V` | Float or tile the window |
| `SUPER` + `X` | Screenshot an area (add `SHIFT` for the whole screen) |
| `SUPER` + `L` | Lock |
| `SUPER` + `M` | Log out |
| `SUPER` + `1`-`0` | Go to workspace (add `SHIFT` to move the window there) |
| `SUPER` + `S` | Scratchpad (add `SHIFT` to send the window there) |

## How this folder works

The real files live here, and the places programs look for them (such as `~/.config/waybar/config`) are links back to this folder. Edit either one, then commit.

`packages.txt` lists what the desktop needs. The Graphite-Dark GTK theme is installed separately in `~/.themes` from <https://github.com/vinceliuice/Graphite-gtk-theme>.
