local pipWidth = 700
local pipHeight = pipWidth / 1.7784

hl.workspace_rule({ workspace = "9", layout = "master", })


hl.window_rule({

    name     = "fix-xwayland-drags",
    match    = {
        class      = "^$",
        xwayland   = true,
        float      = true,
        fullscreen = false,
        pin        = false,
    },

    no_focus = true,
})

hl.window_rule({
    name  = "move-hyprland-run",
    match = { class = "hyprland-run" },

    move  = "20 monitor_h-120",
    float = true,
})

hl.window_rule({
    name              = BROWSER .. "-pip",
    match             = { class = BROWSER, title = "^Picture-in-Picture$" },

    float             = true,
    pin               = true,
    size              = { pipWidth, pipHeight },
    move              = { "monitor_w-" .. pipWidth, "monitor_h-" .. pipHeight },
    keep_aspect_ratio = true,
})

hl.window_rule({
    name  = "audio window",
    match = { class = "org.pulseaudio.pavucontrol" },

    float = true,
    size  = { pipWidth, pipHeight },
    move  = { "monitor_w-" .. pipWidth, 30 },
})

hl.window_rule({
    name = "TG Media viewer",
    match = { title = "^Media viewer$" },
    fullscreen = true,
    float = true,
})

hl.window_rule({
    name      = "8th workspace",
    match     = { class = "^(md\\.obsidian\\.Obsidian|superproductivity|org\\.mozilla\\.Thunderbird)$" },

    workspace = "8 silent",
})

hl.window_rule({
    name      = "9th workspace",
    match     = { class = "^(com\\.ayugram\\.desktop|vesktop|" .. BROWSER .. ")$" },

    workspace = "9",
})

hl.window_rule({
    name      = "10th workspace",
    match     = { class = "^YandexMusic$" },

    workspace = "10 silent",
})
