-- Hyprland (Lua) config for airgeddon1337.
-- Inlined by home-manager into ~/.config/hypr/hyprland.lua via
-- wayland.windowManager.hyprland.extraConfig (configType = "lua").
-- HM prepends the stylix colour module and the systemd session start hook.
-- API reference: share/hypr/stubs/hl.meta.lua in the hyprland package.

local mod = "SUPER"

--------------------------------------------------------------------------
-- Monitors (was monitors.conf from nwg-displays)
--------------------------------------------------------------------------
hl.monitor({ output = "desc:AU Optronics 0xA3A6", mode = "2560x1600@240.0", position = "auto", scale = 1.25 })
hl.monitor({ output = "", mode = "preferred", position = "auto", scale = "auto" })

--------------------------------------------------------------------------
-- Environment
--------------------------------------------------------------------------
hl.env("GDK_BACKEND", "wayland,x11,remmina")
hl.env("SDL_VIDEODRIVER", "wayland")
hl.env("CLUTTER_BACKEND", "wayland")
hl.env("XDG_SESSION_TYPE", "wayland")
hl.env("NIXOS_OZONE_WL", "1")
hl.env("MOZ_ENABLE_WAYLAND", "1")
hl.env("MOZ_DBUS_REMOTE", "1")

--------------------------------------------------------------------------
-- Autostart
--------------------------------------------------------------------------
-- hyprland-session.target (hypridle, mako, ...) is started by HM's own hook.
hl.on("hyprland.start", function()
    hl.exec_cmd("waybar")
    hl.exec_cmd("wl-paste --watch cliphist store")
    hl.exec_cmd("fcitx5")
end)

--------------------------------------------------------------------------
-- Options
--------------------------------------------------------------------------
hl.config({
    debug = { disable_logs = false },
    xwayland = {
        force_zero_scaling   = true,
        use_nearest_neighbor = true,
    },
    general = {
        gaps_in          = 14,
        gaps_out         = 34,
        border_size      = 3,
        layout           = "dwindle",
        resize_on_border = true,
    },
    input = {
        accel_profile  = "flat",
        force_no_accel = true,
        touchpad = {
            disable_while_typing = true,
        },
    },
    dwindle = {
        preserve_split = true,
    },
    decoration = {
        rounding = 8,
        blur = {
            enabled           = true,
            size              = 2,
            passes            = 4,
            new_optimizations = true,
        },
    },
    misc = {
        disable_hyprland_logo = true,
    },
})

--------------------------------------------------------------------------
-- Animations
--------------------------------------------------------------------------
hl.curve("smooth",   { type = "bezier", points = { {0.14, 0.03}, {0.09, 1}    } })
hl.curve("ease",     { type = "bezier", points = { {0.25, 0.1},  {0.25, 1}    } })
hl.curve("ease-win", { type = "bezier", points = { {0.27, 0.27}, {0, 1.01}    } })

hl.animation({ leaf = "windows",     enabled = true, speed = 3.5, bezier = "ease-win" })
hl.animation({ leaf = "windowsOut",  enabled = true, speed = 6,   bezier = "default", style = "popin 85%" })
hl.animation({ leaf = "border",      enabled = true, speed = 7,   bezier = "smooth" })
hl.animation({ leaf = "borderangle", enabled = true, speed = 8,   bezier = "default" })
hl.animation({ leaf = "workspaces",  enabled = true, speed = 2.5, bezier = "ease" })

--------------------------------------------------------------------------
-- Gestures
--------------------------------------------------------------------------
hl.gesture({ fingers = 3, direction = "horizontal", action = "workspace" })

--------------------------------------------------------------------------
-- Helpers
--------------------------------------------------------------------------
local exec = hl.dsp.exec_cmd

-- run several dispatchers from one bind (old config bound the same key twice)
local function chain(...)
    local dsps = { ... }
    return function()
        for _, d in ipairs(dsps) do hl.dispatch(d) end
    end
end

local function focus_top(dir)
    return chain(hl.dsp.focus({ direction = dir }), hl.dsp.window.bring_to_top())
end

local function normal_mode()
    return chain(exec('notify-send -e -u low -a Hyprland "Normal mode"'), hl.dsp.submap("reset"))
end

--------------------------------------------------------------------------
-- Binds
--------------------------------------------------------------------------
-- Apps / system
hl.bind("CTRL + ALT + T", exec("kitty"))
hl.bind(mod .. " + escape", exec("pidof wleave || wleave -p layer-shell"))
hl.bind("CTRL + ALT + L", exec("hyprlock"))
hl.bind(mod .. " + E", exec("xdg-open ~"))
hl.bind(mod .. " + V", exec("cliphist list | rofi -dmenu | cliphist decode | wl-copy"))
hl.bind(mod .. " + return", exec("rofi -show drun"))
hl.bind("CTRL + ALT + B", exec("pkill -USR1 waybar"))

-- Screenshots
hl.bind(mod .. " + Print",          exec("pidof hyprshot || hyprshot -z -m region"))
hl.bind("CTRL + Print",             exec("pidof hyprshot || hyprshot -z -m window"))
hl.bind(mod .. " + SHIFT + Print",  exec("pidof hyprshot || hyprshot -z -m output"))

-- Window
hl.bind(mod .. " + C",          hl.dsp.window.close())
hl.bind(mod .. " + M",          hl.dsp.window.fullscreen({ mode = "maximized" }))
hl.bind(mod .. " + SHIFT + M",  hl.dsp.window.fullscreen({ mode = "fullscreen" }))
hl.bind(mod .. " + R",          hl.dsp.layout("togglesplit"))
hl.bind(mod .. " + P",          hl.dsp.window.pseudo())
hl.bind(mod .. " + SHIFT + P",  hl.dsp.window.pin())
hl.bind(mod .. " + F",          hl.dsp.window.float({ action = "toggle" }))
hl.bind("ALT + Tab",            chain(hl.dsp.window.cycle_next(), hl.dsp.window.bring_to_top()))

-- Groups
hl.bind(mod .. " + G",          hl.dsp.group.toggle())
hl.bind("CTRL + ALT + G",       hl.dsp.group.lock({ all = true, action = "toggle" }))
hl.bind("CTRL + ALT + right",   hl.dsp.group.next())
hl.bind("CTRL + ALT + left",    hl.dsp.group.prev())

-- Workspaces
hl.bind(mod .. " + CTRL + left",  hl.dsp.focus({ workspace = "r-1" }))
hl.bind(mod .. " + CTRL + right", hl.dsp.focus({ workspace = "r+1" }))
for i = 1, 10 do
    local key = i % 10
    hl.bind(mod .. " + " .. key,           hl.dsp.focus({ workspace = i }))
    hl.bind(mod .. " + SHIFT + " .. key,   hl.dsp.window.move({ workspace = i }))
end

-- Focus (arrows + vim keys)
hl.bind(mod .. " + left",  focus_top("left"))
hl.bind(mod .. " + right", focus_top("right"))
hl.bind(mod .. " + up",    focus_top("up"))
hl.bind(mod .. " + down",  hl.dsp.focus({ direction = "down" }))
hl.bind(mod .. " + H", focus_top("left"))
hl.bind(mod .. " + L", focus_top("right"))
hl.bind(mod .. " + K", focus_top("up"))
hl.bind(mod .. " + J", focus_top("down"))

-- Global shortcuts for OBS
hl.bind("ALT + SHIFT + F5", hl.dsp.pass({ window = "class:com.obsproject.Studio" }))
hl.bind("ALT + SHIFT + F6", hl.dsp.pass({ window = "class:com.obsproject.Studio" }))

-- Media / brightness
hl.bind("XF86AudioRaiseVolume",  exec("~/.config/hypr/scripts/volume.sh raise"),               { locked = true, repeating = true })
hl.bind("XF86AudioLowerVolume",  exec("~/.config/hypr/scripts/volume.sh lower"),               { locked = true, repeating = true })
hl.bind("XF86MonBrightnessUp",   exec("brightnessctl -d intel_backlight set +2%"),             { locked = true, repeating = true })
hl.bind("XF86MonBrightnessDown", exec("brightnessctl -d intel_backlight set 2%-"),             { locked = true, repeating = true })
hl.bind("XF86AudioMute",         exec("~/.config/hypr/scripts/volume.sh mute"),                { locked = true })

-- Mouse
hl.bind(mod .. " + mouse:272", hl.dsp.window.drag(),   { mouse = true })
hl.bind(mod .. " + mouse:273", hl.dsp.window.resize(), { mouse = true })

--------------------------------------------------------------------------
-- Submaps
--------------------------------------------------------------------------
hl.bind("ALT + CTRL + escape", hl.dsp.submap("passthrough"))
hl.bind("ALT + M",             hl.dsp.submap("movewindow"))
hl.bind("ALT + R",             hl.dsp.submap("resizewindow"))

hl.define_submap("passthrough", function()
    hl.bind("ALT + CTRL + escape", normal_mode())
end)

hl.define_submap("movewindow", function()
    for key, dir in pairs({ right = "right", left = "left", up = "up", down = "down",
                            l = "right", h = "left", k = "up", j = "down" }) do
        hl.bind(key, hl.dsp.window.move({ direction = dir }), { repeating = true })
    end
    hl.bind("escape", normal_mode())
    hl.bind("catchall", hl.dsp.submap("reset"))
end)

hl.define_submap("resizewindow", function()
    for key, d in pairs({ right = { 20, 0 }, left = { -20, 0 }, up = { 0, -20 }, down = { 0, 20 },
                          l = { 20, 0 }, h = { -20, 0 }, k = { 0, -20 }, j = { 0, 20 } }) do
        hl.bind(key, hl.dsp.window.resize({ x = d[1], y = d[2], relative = true }), { repeating = true })
    end
    hl.bind("escape", normal_mode())
    hl.bind("catchall", hl.dsp.submap("reset"))
end)

--------------------------------------------------------------------------
-- Window rules
--------------------------------------------------------------------------
hl.window_rule({ match = { class = "hyprland-share-picker" }, stay_focused = true, dim_around = true })
hl.window_rule({ match = { class = "codium" }, opacity = "0.85 0.8" })
hl.window_rule({ match = { title = "(.*Private Browsing)" }, no_screen_share = true })
hl.window_rule({ match = { class = "^(vesktop)" }, no_screen_share = true })
