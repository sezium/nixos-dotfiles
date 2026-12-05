-----------------------------
---- VARIABILI D'AMBIENTE ---
-----------------------------
hl.env("NIXOS_OZONE_WL", "1")
hl.env("XDG_CURRENT_DESKTOP", "Hyprland")
hl.env("XDG_SESSION_TYPE", "wayland")
hl.env("XDG_SESSION_DESKTOP", "Hyprland")

hl.env("QT_AUTO_SCREEN_SCALE_FACTOR", "1")
hl.env("QT_QPA_PLATFORM", "wayland;xcb")
hl.env("QT_WAYLAND_DISABLE_WINDOWDECORATION", "1")
hl.env("QT_QPA_PLATFORMTHEME", "qt5ct")

-- Variabili NVIDIA: presenti solo se questa macchina e' un desktop
-- con GPU NVIDIA (centralizzato in home-manager via myHyprland.nvidiaDesktop,
-- a sua volta pilotato dal modulo di sistema). Su laptop/non-NVIDIA
-- questo blocco resta vuoto.
@nvidiaEnvBlock@

-----------------
---- MONITOR ----
-----------------
hl.monitor({ output = "eDP-1",    mode = "preferred", position = "auto", scale = 1.0})
hl.monitor({ output = "HDMI-A-2", mode = "1920x1080@60", position = "auto", scale = 2.0, mirror = "eDP-1"})

hl.layer_rule({ match = { namespace = "selection" }, no_anim = true })

---------------
---- VARIABILI ----
---------------
local mainMod     = "SUPER"
local terminal    = "$TERMINAL"
local fileManager = terminal .. " $SHELL -c yazi"
local menu        = "wofi --show drun"
local lockScreen  = "hyprlock"
local browser     = "$BROWSER"
local appBar      = "waybar"

-- Valori "normali" di bordo e gaps: usati sia nel blocco general
-- sia per ripristinare tutto quando esci dallo zen mode (SUPER + E)
local normal = { border_size = 2, gaps_in = 4, gaps_out = 12 }

-- Path centralizzati, iniettati da home-manager (config.myPaths.*)
-- Non vanno mockati qui dentro: se cambiano, cambiano in
-- home-manager/modules/session/directories.nix.
local scriptsDir      = "@scriptsDir@"
local screenshotsDir  = "@screenshotsDir@"

---------------
---- AUTOSTART ----
---------------
hl.on("hyprland.start", function()
    hl.exec_cmd(lockScreen)
    hl.exec_cmd("hyprpaper")
    hl.exec_cmd(appBar)
    hl.exec_cmd(browser, { workspace = "1 silent" })
    hl.exec_cmd(terminal, { workspace = "2 silent" })
end)

-------------------
---- KEYSWITCH ----
-------------------

-----------------
---- GENERAL ----
-----------------
hl.config({
    general = {
        gaps_in = normal.gaps_in,
        gaps_out = normal.gaps_out,
        border_size = normal.border_size,
        resize_on_border = true,
        allow_tearing = false,
        layout = "dwindle",

        col = {
          active_border = "rgb(FFFFFF)",
          -- active_border = "rgb(005D8D)", -- BLUE LIKE BACKGROUND
          inactive_border = "rgba(00000000)",

        }
    },
})

-------------------
---- DECORATION ---
-------------------
hl.config({
    decoration = {
        rounding = 0,
        shadow = {
            enabled = false,
        },
        blur = {
            enabled = false,
        },
    },
})

-------------------
---- ANIMATIONS ---
-------------------
hl.config({
    animations = {
        enabled = true,
    },
})



-- prod utilizes the stored hyde.config.anim.duration_scale to dynamically change anim speed!
local prod = function(ds)
    return ds
end

hl.curve("default", {type = "bezier", points = {{0.12, 0.92}, {0.08, 1.0}}})
hl.curve("wind", {type = "bezier", points = {{0.12, 0.92}, {0.08, 1.0}}})
hl.curve("overshot", {type = "bezier", points = {{0.18, 0.95}, {0.22, 1.03}}})
hl.curve("liner", {type = "bezier", points = {{1, 1}, {1, 1}}})

hl.animation({leaf = "layersIn", enabled = true, speed = prod(4), bezier = "default", style = "popin"})
hl.animation({leaf = "layersOut", enabled = true, speed = prod(4), bezier = "default", style = "popin"})
hl.animation({leaf = "fadeLayersIn", enabled = true, speed = prod(7), bezier = "default"})
hl.animation({leaf = "fadeLayersOut", enabled = true, speed = prod(7), bezier = "default"})
hl.animation({leaf = "workspacesIn", enabled = true, speed = prod(5), bezier = "overshot"}) -- style = "slidevert"
hl.animation({leaf = "workspacesOut", enabled = true, speed = prod(5), bezier = "overshot"}) -- style = "slidevert"
hl.animation({leaf = "specialWorkspace", enabled = true, speed = prod(5), bezier = "overshot"}) -- style = "slidevert"
hl.animation({leaf = "windows", enabled = true, speed = prod(7), bezier = "wind", style = "popin"})
hl.animation({leaf = "windowsIn", enabled = true, speed = prod(7), bezier = "overshot", style = "popin"})
hl.animation({leaf = "windowsOut", enabled = true, speed = prod(5), bezier = "overshot", style = "popin"})
hl.animation({leaf = "windowsMove", enabled = true, speed = prod(6), bezier = "overshot", style = "slide"})
hl.animation({leaf = "layers", enabled = true, speed = prod(4), bezier = "default", style = "popin"})
hl.animation({leaf = "fadeIn", enabled = true, speed = prod(7), bezier = "default"})
hl.animation({leaf = "fadeOut", enabled = true, speed = prod(7), bezier = "default"})
hl.animation({leaf = "fadeSwitch", enabled = true, speed = prod(7), bezier = "default"})
hl.animation({leaf = "fadeShadow", enabled = true, speed = prod(7), bezier = "default"})
hl.animation({leaf = "fadeDim", enabled = true, speed = prod(7), bezier = "default"})
hl.animation({leaf = "fadeLayers", enabled = true, speed = prod(7), bezier = "default"})
hl.animation({leaf = "workspaces", enabled = true, speed = prod(5), bezier = "overshot", style = "slidevert"})
hl.animation({leaf = "border", enabled = true, speed = prod(1), bezier = "liner"})
hl.animation({leaf = "borderangle", enabled = true, speed = prod(24), bezier = "liner", style = "loop"})
hl.animation({leaf = "specialWorkspaceIn", enabled = true, speed = prod(5), bezier = "overshot", style = "slidevert"})
hl.animation({leaf = "specialWorkspaceOut", enabled = true, speed = prod(5), bezier = "overshot", style = "slidevert"})

---------------
---- INPUT ----
---------------
hl.config({
    input = {
        kb_layout = "us, it",
        repeat_delay = 200,
        repeat_rate = 30,
        accel_profile = "flat",
        scroll_factor = 1.0,

        touchpad = {
            natural_scroll = true,
            disable_while_typing = false,
            scroll_factor = 0.2,
        },
    },

})

hl.device({ name = "razer-razer-deathadder-essential",   sensitivity = -0.64 })
hl.device({ name = "razer-razer-deathadder-essential-1", sensitivity = -0.64 })

-- 
hl.device({ name = "synaptics-tm3276-022", sensitivity = 0.64 })
hl.device({ name = "tpps/2-ibm-trackpoint", sensitivity = 0.64 })

------------------
---- GESTURES ----
------------------
hl.gesture({
    fingers = 3,
    direction = "horizontal",
    action = "workspace",
    invert = true,

})

hl.config({
   gestures = {
        workspace_swipe_forever = true,
        workspace_swipe_create_new = true,
        workspace_swipe_distance = 250,
    },
})

----------------
---- LAYOUT ----
----------------
hl.config({
    dwindle = {
        preserve_split = true,
    },
})

hl.config({
    master = {
        new_status = "slave",
        new_on_top = true,
        mfact = 0.5,
    },
})

--------------
---- MISC ----
--------------
hl.config({
    misc = {
        animate_mouse_windowdragging = true,
        force_default_wallpaper = 0,
        disable_hyprland_logo = true,
    },
})

----------------------------
---- REGOLE FINESTRE ----
----------------------------
hl.window_rule({
    name = "suppress-maximize-events",
    match = { class = ".*" },
    suppress_event = "maximize",
})

--------------------
---- KEYBINDS ----
--------------------
hl.bind(mainMod .. " + D", hl.dsp.exec_cmd(menu))
hl.bind(mainMod .. " + Escape", hl.dsp.exec_cmd("uwsm stop"))
hl.bind(mainMod .. " + F", hl.dsp.window.float({ action = "toggle" }))
hl.bind(mainMod .. " + O", hl.dsp.layout("togglesplit"))
hl.bind(mainMod .. " + P", hl.dsp.window.pseudo())
hl.bind(mainMod .. " + Q", function()
    hl.dispatch(hl.dsp.window.kill(hl.get_active_window()))
end)
hl.bind(mainMod .. " + R", hl.dsp.exec_cmd(fileManager))
hl.bind(mainMod .. " + space", hl.dsp.window.fullscreen())
hl.bind(mainMod .. " + T", hl.dsp.exec_cmd(terminal))
hl.bind(mainMod .. " + 0", hl.dsp.exec_cmd(lockScreen))

hl.bind(mainMod .. " + L", hl.dsp.focus({ direction = "l" }))
hl.bind(mainMod .. " + H", hl.dsp.focus({ direction = "r" }))
hl.bind(mainMod .. " + K", hl.dsp.focus({ direction = "u" }))
hl.bind(mainMod .. " + J", hl.dsp.focus({ direction = "d" }))

local workspaceKeys = { "Z", "X", "C", "V", "B", "N", "M" }
for i, key in ipairs(workspaceKeys) do
    hl.bind(mainMod .. " + " .. key, hl.dsp.focus({ workspace = i }))
    hl.bind(mainMod .. " + SHIFT + " .. key, hl.dsp.window.move({ workspace = i }))
end

hl.bind(mainMod .. " + SHIFT + H", hl.dsp.window.move({ direction = "l" }))
hl.bind(mainMod .. " + SHIFT + L", hl.dsp.window.move({ direction = "r" }))
hl.bind(mainMod .. " + SHIFT + K", hl.dsp.window.move({ direction = "u" }))
hl.bind(mainMod .. " + SHIFT + J", hl.dsp.window.move({ direction = "d" }))

hl.bind(mainMod .. " + ALT + l", hl.dsp.window.resize({ x = 40,  y = 0,   relative = true }))
hl.bind(mainMod .. " + ALT + h", hl.dsp.window.resize({ x = -40, y = 0,   relative = true }))
hl.bind(mainMod .. " + ALT + j", hl.dsp.window.resize({ x = 0,   y = 40,  relative = true }))
hl.bind(mainMod .. " + ALT + k", hl.dsp.window.resize({ x = 0,   y = -40, relative = true }))

hl.bind(mainMod .. " + TAB", hl.dsp.exec_cmd("hyprctl switchxkblayout all next"))

-- Screenshot: path reale gestito da home-manager (myPaths.screenshots),
-- niente piu' "~/Media/Pictures/screenshots" mockato e fuori posto.
hl.bind(mainMod .. " + S", hl.dsp.exec_cmd(
    'grim -g "$(slurp -w 0)" ' .. screenshotsDir .. '/$(date +\'%s\')_grim.png'
))

-- Animazioni: tasto SUPER + A, chiama lo script reale gestito da
-- home-manager (myPaths.scripts), niente piu' "~/scripts" mockato.
hl.bind(mainMod .. " + A", function()
    local enabled = hl.get_config("animations.enabled")
    hl.config({ animations = { enabled = not enabled } })
end)

-- Zen mode: SUPER + E toglie bordi, gaps e waybar; premuto di nuovo ripristina
local zen = false

hl.bind(mainMod .. " + E", function()
    zen = not zen
    if zen then
        hl.config({ general = { border_size = 0, gaps_in = 0, gaps_out = 0 } })
        hl.exec_cmd("pkill " .. appBar)
    else
        hl.config({ general = {
            border_size = normal.border_size,
            gaps_in = normal.gaps_in,
            gaps_out = normal.gaps_out,
        } })
        hl.exec_cmd(appBar)
    end
end)

hl.bind(mainMod .. " + W", hl.dsp.exec_cmd(scriptsDir .. "/waybar.sh"))

hl.bind(mainMod .. " + mouse_down", hl.dsp.focus({ workspace = "e+1" }))
hl.bind(mainMod .. " + mouse_up",   hl.dsp.focus({ workspace = "e-1" }))

hl.bind(mainMod .. " + mouse:272", hl.dsp.window.drag(),   { mouse = true })
hl.bind(mainMod .. " + mouse:273", hl.dsp.window.resize(), { mouse = true })

hl.bind("XF86AudioLowerVolume",  hl.dsp.exec_cmd("wpctl set-volume @DEFAULT_AUDIO_SINK@ 5%-"),               { locked = true, repeating = true })
hl.bind("XF86AudioRaiseVolume",  hl.dsp.exec_cmd("wpctl set-volume -l 1 @DEFAULT_AUDIO_SINK@ 5%+"),          { locked = true, repeating = true })
hl.bind("XF86AudioMute",         hl.dsp.exec_cmd("wpctl set-mute @DEFAULT_AUDIO_SINK@ toggle"),              { locked = true, repeating = true })
hl.bind("XF86AudioMicMute",      hl.dsp.exec_cmd("wpctl set-mute @DEFAULT_AUDIO_SOURCE@ toggle"),            { locked = true, repeating = true })
hl.bind("XF86MonBrightnessDown", hl.dsp.exec_cmd("brightnessctl set 10%-"),                                   { locked = true, repeating = true })
hl.bind("XF86MonBrightnessUp",   hl.dsp.exec_cmd("brightnessctl set +10%"),                                   { locked = true, repeating = true })

hl.bind("XF86AudioNext",  hl.dsp.exec_cmd("playerctl next"),       { locked = true })
hl.bind("XF86AudioPause", hl.dsp.exec_cmd("playerctl play-pause"), { locked = true })
hl.bind("XF86AudioPlay",  hl.dsp.exec_cmd("playerctl play-pause"), { locked = true })
hl.bind("XF86AudioPrev",  hl.dsp.exec_cmd("playerctl previous"),   { locked = true })
