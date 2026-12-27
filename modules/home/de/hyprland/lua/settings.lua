local normal = require("theme")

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

---------------
---- INPUT ----
---------------
hl.config({
    input = {
        kb_layout = "us,it",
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
