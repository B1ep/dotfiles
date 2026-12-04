# VOID

My Arch Linux and Hyprland desktop, built off *Neon Genesis Evangelion* because I love the show.

![Demo: opening terminals, the app launcher, notifications, the power menu and the lock screen](assets/demo.gif)

It takes the look of NERV's terminal screens and strips out the colour: black backgrounds, grey and white text, monospaced type. NERV becomes VOID, the lock screen reports your sync ratio and AT-Field, and Shinji falls across the wallpaper.

## Screenshots

| Lock screen | Login screen |
| --- | --- |
| ![Lock screen](assets/lock.png) | ![Login screen](assets/login.png) |
| **Terminals** | **Wallpaper and bar** |
| ![Terminals](assets/terminals.png) | ![Desktop](assets/desktop.png) |
| **App launcher** | **Notifications** |
| ![App launcher](assets/launcher.png) | ![Notifications](assets/panel.png) |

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

## Install

Needs Arch Linux and Hyprland 0.55 or newer, because the config is written in Lua. I run it on a 1920x1080 AMD laptop.

Back up your own configs first. Stow stops if a file it needs to link already exists, so move those out of the way.

```sh
git clone https://github.com/B1ep/dotfiles ~/dotfiles
cd ~/dotfiles
grep -v '^#' packages.txt | sudo pacman -S --needed -
yay -S wlogout
stow --no-folding .
```

For the login screen:

```sh
sudo cp -r sddm/void /usr/share/sddm/themes/
printf '[Theme]\nCurrent=void\n' | sudo tee /etc/sddm.conf.d/zz-void.conf
```

The Graphite-Dark GTK theme is separate: <https://github.com/vinceliuice/Graphite-gtk-theme>.

## How it works

The real files live in this folder, and [GNU Stow](https://www.gnu.org/software/stow/) links them to where programs look for them, such as `~/.config/waybar/config`.

## Credits

This is an unofficial fan project. *Neon Genesis Evangelion* and its characters belong to their owners.
