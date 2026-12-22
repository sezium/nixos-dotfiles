local vars = require("vars")
local terminal    = "$TERMINAL"
local fileManager = "$FILEMANAGER"
local menu        = "$LAUNCHER"
local lockScreen  = "$LOCKSCREEN"
local browser     = "$BROWSER"
local mainMod = "SUPER"
local normal = require("theme")
local scriptsDir = vars.scriptsDir
local screenshotsDir = vars.screenshotsDir

--------------------
---- KEYBINDS ----
--------------------
hl.bind(mainMod .. " + D", hl.dsp.exec_cmd(menu))
hl.bind(mainMod .. " + Escape", hl.dsp.exit())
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

hl.bind(mainMod .. " + L", hl.dsp.focus({ direction = "r" }))
hl.bind(mainMod .. " + H", hl.dsp.focus({ direction = "l" }))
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
        hl.exec_cmd(scriptsDir .. "/waybar.sh hide")
    else
        hl.config({ general = {
            border_size = normal.border_size,
            gaps_in = normal.gaps_in,
            gaps_out = normal.gaps_out,
        } })
        hl.exec_cmd(scriptsDir .. "/waybar.sh show")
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
