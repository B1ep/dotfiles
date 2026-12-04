-- VOID // Hyprland config
-- Docs: https://wiki.hypr.land/configuring/
-- Check for errors: Hyprland --verify-config -c ~/.config/hypr/hyprland.lua

local terminal    = "kitty"
local fileManager = "dolphin"
local menu        = "wofi --show drun"
local browser     = "firefox"
local mainMod     = "SUPER"

---- MONITORS ----

hl.monitor({ output = "", mode = "preferred", position = "auto", scale = 1 })

---- AUTOSTART ----

hl.on("hyprland.start", function()
    hl.exec_cmd("hypridle")
    hl.exec_cmd("hyprpaper")
    hl.exec_cmd("waybar")
    hl.exec_cmd("/usr/lib/polkit-gnome/polkit-gnome-authentication-agent-1") -- admin password prompts
end)

---- ENVIRONMENT ----

hl.env("XCURSOR_SIZE", "24")
hl.env("HYPRCURSOR_SIZE", "24")
hl.env("XDG_MENU_PREFIX", "arch-") -- lets Dolphin find apps for "Open with"

---- LOOK AND FEEL ----

hl.config({
    general = {
        gaps_in     = 5,
        gaps_out    = 10,
        border_size = 2,
        col = {
            active_border   = { colors = { "rgba(ffffffee)", "rgba(606060ee)" }, angle = 45 }, -- white to grey
            inactive_border = "rgba(404040aa)",
        },
        layout = "dwindle",
    },
    decoration = {
        rounding           = 10,
        active_opacity     = 0.95,
        inactive_opacity   = 0.85,
        fullscreen_opacity = 1.0,
        blur = {
            enabled           = true,
            size              = 6,
            passes            = 3,
            new_optimizations = true,
            ignore_opacity    = true,
        },
    },
    animations = { enabled = true },
    dwindle    = { preserve_split = true },
    master     = { new_status = "master" },
    misc = {
        force_default_wallpaper = -1,
        disable_hyprland_logo   = true,
    },
    input = {
        kb_layout    = "us",
        follow_mouse = 1,
        sensitivity  = 0,
        touchpad     = { natural_scroll = true },
    },
})

hl.gesture({ fingers = 3, direction = "horizontal", action = "workspace" })

---- ANIMATIONS ----

hl.curve("easeOutQuint", { type = "bezier", points = { { 0.23, 1 }, { 0.32, 1 } } })
hl.curve("linear",       { type = "bezier", points = { { 0, 0 }, { 1, 1 } } })
hl.curve("almostLinear", { type = "bezier", points = { { 0.5, 0.5 }, { 0.75, 1 } } })
hl.curve("quick",        { type = "bezier", points = { { 0.15, 0 }, { 0.1, 1 } } })

local animations = {
    -- leaf,          speed, curve,          style
    { "global",        10,   "default" },
    { "border",        5.39, "easeOutQuint" },
    { "windows",       4.79, "easeOutQuint" },
    { "windowsIn",     4.1,  "easeOutQuint", "popin 87%" },
    { "windowsOut",    1.49, "linear",       "popin 87%" },
    { "fadeIn",        1.73, "almostLinear" },
    { "fadeOut",       1.46, "almostLinear" },
    { "fade",          3.03, "quick" },
    { "layers",        3.81, "easeOutQuint" },
    { "layersIn",      4,    "easeOutQuint", "fade" },
    { "layersOut",     1.5,  "linear",       "fade" },
    { "fadeLayersIn",  1.79, "almostLinear" },
    { "fadeLayersOut", 1.39, "almostLinear" },
    { "workspaces",    1.94, "almostLinear", "fade" },
    { "workspacesIn",  1.21, "almostLinear", "fade" },
    { "workspacesOut", 1.94, "almostLinear", "fade" },
    { "zoomFactor",    7,    "quick" },
}
for _, a in ipairs(animations) do
    hl.animation({ leaf = a[1], enabled = true, speed = a[2], bezier = a[3], style = a[4] })
end

---- KEYBINDINGS ----

local function run(keys, cmd, opts) hl.bind(keys, hl.dsp.exec_cmd(cmd), opts) end

-- Apps
run(mainMod .. " + return", terminal)
run(mainMod .. " + E",      fileManager)
run(mainMod .. " + space",  menu)
run(mainMod .. " + B",      browser)
run(mainMod .. " + C",      '~/bin/launch-webapp "https://claude.ai"')
run(mainMod .. " + Y",      '~/bin/launch-webapp "https://youtube.com"')
run(mainMod .. " + L",      "hyprlock")

-- Screenshots: drag to select an area, or add SHIFT for the whole screen
run(mainMod .. " + X",         "~/bin/screenshot area")
run(mainMod .. " + SHIFT + X", "~/bin/screenshot full")
run("Print",                   "~/bin/screenshot area")

-- Windows
hl.bind(mainMod .. " + W", hl.dsp.window.close())
hl.bind(mainMod .. " + M", hl.dsp.exit())
hl.bind(mainMod .. " + V", hl.dsp.window.float({ action = "toggle" }))
hl.bind(mainMod .. " + P", hl.dsp.window.pseudo())
hl.bind(mainMod .. " + J", hl.dsp.layout("togglesplit"))
for _, dir in ipairs({ "left", "right", "up", "down" }) do
    hl.bind(mainMod .. " + " .. dir, hl.dsp.focus({ direction = dir }))
end
hl.bind(mainMod .. " + mouse:272", hl.dsp.window.drag(),   { mouse = true })
hl.bind(mainMod .. " + mouse:273", hl.dsp.window.resize(), { mouse = true })

-- Workspaces: SUPER + number to switch, add SHIFT to move the window there
for i = 1, 10 do
    local key = i % 10 -- workspace 10 is on the 0 key
    hl.bind(mainMod .. " + " .. key,         hl.dsp.focus({ workspace = i }))
    hl.bind(mainMod .. " + SHIFT + " .. key, hl.dsp.window.move({ workspace = i }))
end
hl.bind(mainMod .. " + S",          hl.dsp.workspace.toggle_special("magic"))
hl.bind(mainMod .. " + SHIFT + S",  hl.dsp.window.move({ workspace = "special:magic" }))
hl.bind(mainMod .. " + mouse_down", hl.dsp.focus({ workspace = "e+1" }))
hl.bind(mainMod .. " + mouse_up",   hl.dsp.focus({ workspace = "e-1" }))

-- Volume, brightness and media keys
local held = { locked = true, repeating = true }
run("XF86AudioRaiseVolume",  "wpctl set-volume -l 1 @DEFAULT_AUDIO_SINK@ 5%+", held)
run("XF86AudioLowerVolume",  "wpctl set-volume @DEFAULT_AUDIO_SINK@ 5%-", held)
run("XF86AudioMute",         "wpctl set-mute @DEFAULT_AUDIO_SINK@ toggle", held)
run("XF86AudioMicMute",      "wpctl set-mute @DEFAULT_AUDIO_SOURCE@ toggle", held)
run("XF86MonBrightnessUp",   "brightnessctl -e4 -n2 set 5%+", held)
run("XF86MonBrightnessDown", "brightnessctl -e4 -n2 set 5%-", held)
run("XF86AudioNext",  "playerctl next",       { locked = true })
run("XF86AudioPause", "playerctl play-pause", { locked = true })
run("XF86AudioPlay",  "playerctl play-pause", { locked = true })
run("XF86AudioPrev",  "playerctl previous",   { locked = true })

---- WINDOW RULES ----

hl.window_rule({ match = { class = "^(kitty)$" },   opacity = "0.90 0.85" })
hl.window_rule({ match = { class = "^(code)$" },    opacity = "0.95 0.90" })
hl.window_rule({ match = { class = "^(firefox)$" }, opacity = "1.0 override 1.0 override" })

hl.window_rule({ name = "suppress-maximize-events", match = { class = ".*" }, suppress_event = "maximize" })
hl.window_rule({
    name  = "fix-xwayland-drags",
    match = { class = "^$", title = "^$", xwayland = true, float = true, fullscreen = false, pin = false },
    no_focus = true,
})
