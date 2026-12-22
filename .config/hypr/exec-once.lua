hl.on("hyprland.start", function()
    hl.exec_cmd("hyprpm reload -n")
    hl.exec_cmd("kbuildsycoca6")

    hl.exec_cmd("wl-paste --watch cliphist store")
    hl.exec_cmd("dunst & hyprpaper & waybar & tg-ws-proxy & hex start & nectarlink-desktop --minimized")
    hl.exec_cmd("systemctl --user start hyprpolkitagent")

    hl.exec_cmd("obsidian & super-productivity & thunderbird")
    hl.exec_cmd("AyuGram & vesktop & " .. BROWSER)
    hl.exec_cmd("yandex-music")
end)

-- hl.workspace_rule({ workspace = "9", on_created_empty = "AyuGram & vesktop & firefox" })
