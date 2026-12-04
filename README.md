# VOID

VOID is the name I gave my custom Arch Linux and Hyprland setup: a monochrome desktop on an old laptop.

![Demo: opening terminals, the app launcher, notifications, the power menu and the lock screen](assets/demo.gif)

## Why I built it

I started this in 2025 as a hobby, to pick up Linux and, as a technical PM, better understand how to work with code. I built the original setup before Claude could do all of it for me. I'm getting around to sharing it now, and used Claude to help tidy it up.

The laptop didn't perform well to begin with. I revived it by swapping out a bad RAM stick, which meant opening up the whole bottom and putting it back together (much more of a pain than popping off a desktop's side panel). I'm really happy with how it runs now.

Along the way I learned to set up an operating system by following documentation and to get around it from the terminal. That also gave me some context for how LLMs think and move around a computer. It led me to dig further into other personal projects, like a coffee tracker and my personal website.

This is mainly for me, but I hope it shows that you can fix up an old laptop and have it running like new.

I've also dabbled in spin-offs like Omarchy, which I enjoy using on my main PC.

Some people may recognize the styling and references from *Neon Genesis Evangelion*. I really enjoy its style and took inspiration from it.

## Screenshots

| Lock screen | Login screen |
| --- | --- |
| ![Lock screen](assets/lock.png) | ![Login screen](assets/login.png) |
| **Terminals** | **Wallpaper and bar** |
| ![Terminals](assets/terminals.png) | ![Desktop](assets/desktop.png) |
| **App launcher** | **Notifications** |
| ![App launcher](assets/launcher.png) | ![Notifications](assets/panel.png) |

## What's in it

| Part | What it does | Config |
| --- | --- | --- |
| Lock screen | "VOID SYSTEM" header, clock, live uptime, CPU and memory, plus some decorative readouts. A wrong password says "ACCESS DENIED". | `.config/hypr/hyprlock.conf` |
| Login screen | The VOID circle with the clock and password box inside it. Copy to `/usr/share/sddm/themes/`. | `sddm/void/` |
| Power menu | Black and grey buttons | `.config/wlogout/` |
| Top bar | Workspaces numbered `[01]` to `[10]`, uppercase clock, system stats in a drawer | `.config/waybar/` |
| Notifications | "VOID NOTIFICATIONS" panel | `.config/swaync/` |
| Terminal | Greyscale version of all 16 terminal colours | `.config/kitty/` |
| Prompt | Grey, with an `@` as the cursor | `.config/starship.toml` |
| App launcher | Black panel with a search box and app icons | `.config/wofi/` |
| Window manager | Rounded, slightly see-through windows with blur. White-to-grey border. | `.config/hypr/hyprland.lua` |

## Colours and fonts

Black background (`#000000`) with white and grey text and borders. Hack Nerd Font for the bar, terminal and launcher; JetBrains Mono for the lock screen and notifications.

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

The real files live in this repo, and [GNU Stow](https://www.gnu.org/software/stow/) links them to where programs look for them, such as `~/.config/waybar/config`.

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

## Credits

This is an unofficial fan project. *Neon Genesis Evangelion* and its characters belong to their owners.
