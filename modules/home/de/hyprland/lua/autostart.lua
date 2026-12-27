local vars = require("vars")
local terminal    = "$TERMINAL"
local fileManager = "$FILEMANAGER"
local menu        = "$LAUNCHER"
local lockScreen  = "$LOCKSCREEN"
local browser     = "$BROWSER"

---------------
---- AUTOSTART ----
---------------
hl.on("hyprland.start", function()
    hl.exec_cmd(lockScreen)
    hl.exec_cmd("$WALLPAPER")
    hl.exec_cmd(vars.scriptsDir .. "/waybar.sh show")
    hl.exec_cmd(browser, { workspace = "1 silent" })
    hl.exec_cmd(terminal, { workspace = "2 silent" })
end)
