local terminal     = "kitty"
local fileManager  = "dolphin"
local menu         = "rofi"
local editor       = "zeditor"

-- source of key codes: https://github.com/xkbcommon/libxkbcommon/blob/master/include/xkbcommon/xkbcommon-keysyms.h
local hyprshutdown = hl.bind(MAINMOD .. " + M",
    hl.dsp.exec_cmd("command -v hyprshutdown >/dev/null 2>&1 && hyprshutdown || hyprctl dispatch 'hl.dsp.exit()'"))
hyprshutdown:set_enabled(false)


hl.bind(MAINMOD .. " + Q", hl.dsp.exec_cmd(terminal))
hl.bind(MAINMOD .. " + C", hl.dsp.window.close())
hl.bind(MAINMOD .. " + E", hl.dsp.exec_cmd(fileManager))
hl.bind(MAINMOD .. " + V", hl.dsp.window.float({ action = "toggle" }))
hl.bind(MAINMOD .. " + R", hl.dsp.exec_cmd(menu))
hl.bind(MAINMOD .. " + P", hl.dsp.window.pseudo())
hl.bind(MAINMOD .. " + J", hl.dsp.layout("togglesplit"))
hl.bind(MAINMOD .. " + M", hl.dsp.window.fullscreen())
hl.bind(MAINMOD .. " + Return", hl.dsp.exec_cmd("qalculate-qt")) -- Return = Enter

-- Move focus with MAINMOD + arrow keys
hl.bind(MAINMOD .. " + left", hl.dsp.focus({ direction = "left" }))
hl.bind(MAINMOD .. " + right", hl.dsp.focus({ direction = "right" }))
hl.bind(MAINMOD .. " + up", hl.dsp.focus({ direction = "up" }))
hl.bind(MAINMOD .. " + down", hl.dsp.focus({ direction = "down" }))

-- Switch workspaces with MAINMOD + [0-9]
-- Move active window to a workspace with MAINMOD + SHIFT + [0-9]
for i = 1, 10 do
    local key = i % 10 -- 10 maps to key 0
    hl.bind(MAINMOD .. " + " .. key, hl.dsp.focus({ workspace = i }))
    hl.bind(MAINMOD .. " + SHIFT + " .. key, hl.dsp.window.move({ workspace = i }))
end

-- Example special workspace (scratchpad)
hl.bind(MAINMOD .. " + S", hl.dsp.workspace.toggle_special("magic"))
hl.bind(MAINMOD .. " + SHIFT + S", hl.dsp.window.move({ workspace = "special:magic" }))

-- Scroll through existing workspaces with MAINMOD + scroll
hl.bind(MAINMOD .. " + mouse_down", hl.dsp.focus({ workspace = "m-1" }))
hl.bind(MAINMOD .. " + mouse_up", hl.dsp.focus({ workspace = "m+1" }))

-- Move/resize windows with MAINMOD + LMB/RMB and dragging
hl.bind(MAINMOD .. " + mouse:272", hl.dsp.window.drag(), { mouse = true })
hl.bind(MAINMOD .. " + mouse:273", hl.dsp.window.resize(), { mouse = true })

-- Laptop multimedia keys for volume and LCD brightness
hl.bind("XF86AudioRaiseVolume", hl.dsp.exec_cmd("wpctl set-volume -l 1 @DEFAULT_AUDIO_SINK@ 5%+"),
    { locked = true, repeating = true })
hl.bind("XF86AudioLowerVolume", hl.dsp.exec_cmd("wpctl set-volume @DEFAULT_AUDIO_SINK@ 5%-"),
    { locked = true, repeating = true })
hl.bind("XF86AudioMute", hl.dsp.exec_cmd("wpctl set-mute @DEFAULT_AUDIO_SINK@ toggle"),
    { locked = true, repeating = true })
hl.bind("XF86AudioMicMute", hl.dsp.exec_cmd("wpctl set-mute @DEFAULT_AUDIO_SOURCE@ toggle"),
    { locked = true, repeating = true })
hl.bind("XF86MonBrightnessUp", hl.dsp.exec_cmd("brightnessctl -e4 -n2 set 5%+"), { locked = true, repeating = true })
hl.bind("XF86MonBrightnessDown", hl.dsp.exec_cmd("brightnessctl -e4 -n2 set 5%-"), { locked = true, repeating = true })

-- Requires playerctl
hl.bind("XF86AudioNext", hl.dsp.exec_cmd("playerctl next"), { locked = true })
hl.bind("XF86AudioPause", hl.dsp.exec_cmd("playerctl play-pause"), { locked = true })
hl.bind("XF86AudioPlay", hl.dsp.exec_cmd("playerctl play-pause"), { locked = true })
hl.bind("XF86AudioPrev", hl.dsp.exec_cmd("playerctl previous"), { locked = true })

-- Mine
hl.bind("ALT + SHIFT + C", hl.dsp.exec_cmd("hyprpicker -a"))
hl.bind("CTRL + SHIFT + Escape", hl.dsp.exec_cmd(terminal .. " -e btop"))

-- open apps
hl.bind(MAINMOD .. " + L", hl.dsp.exec_cmd("hyprlock"))
hl.bind(MAINMOD .. " + Z", hl.dsp.exec_cmd(editor))
hl.bind(MAINMOD .. " + F", hl.dsp.exec_cmd(BROWSER))

-- rofi
-- hl.bind("ALT + Space", hl.dsp.exec_cmd("~/.config/rofi/scripts/launcher_my"))
hl.bind("ALT + Space", hl.dsp.exec_cmd("wofi"))
hl.bind("CTRL + ALT + Delete", hl.dsp.exec_cmd("~/.config/rofi/scripts/powermenu_t1"))
hl.bind("ALT + V", hl.dsp.exec_cmd("cliphist list | rofi -dmenu -display-columns 2 | cliphist decode | wl-copy"))

-- screenshot
hl.bind("ALT + SHIFT + S",
    hl.dsp.exec_cmd(
        "hyprshot -zsm region -o ~/data/pictures/Screenshots/ -f \"$(date '+%Y-%m-%d %H:%M:%S') Hyprshot.png\""))
hl.bind(MAINMOD .. "+ ALT + S",
    hl.dsp.exec_cmd(
        "hyprshot -zsm region --raw | tensaku --filename - --actions-on-escape=save-to-file --floating-hack --disable-notifications -o \"~/data/pictures/Screenshots/$(date '+%Y-%m-%d %H:%M:%S') Hyprshot-Tensaku.png\""))
hl.bind("ALT + SHIFT + W",
    hl.dsp.exec_cmd(
        "hyprshot -zsm window -o ~/data/pictures/Screenshots/ -f \"$(date '+%Y-%m-%d %H:%M:%S') Hyprshot.png\""))
hl.bind("Print",
    hl.dsp.exec_cmd(
        "hyprshot -zsm output -o ~/data/pictures/Screenshots/ -f \"$(date '+%Y-%m-%d %H:%M:%S') Hyprshot.png\""))

-- stop music
hl.bind("CTRL + ALT + KP_Insert", hl.dsp.exec_cmd("playerctl play-pause"))
-- output change
hl.bind("CTRL + ALT + Home",
    hl.dsp.exec_cmd("pactl set-default-sink alsa_output.usb-MV-SILICON_fifine_AM8_Pro_20190808-00.analog-stereo"))
hl.bind("CTRL + ALT + End", hl.dsp.exec_cmd("pactl set-default-sink alsa_output.pci-0000_0f_00.6.analog-stereo"))

-- monitoring
hl.bind("CTRL + ALT + Page_Down", hl.dsp.exec_cmd("~/.local/bin/monitoring-switch toggle"))

-- programm pass
hl.bind(MAINMOD .. " + Pause", hl.dsp.pass({ window = "class:^(com\\.obsproject\\.Studio)$" }))
hl.bind("ALT + Pause", hl.dsp.pass({ window = "class:^(com\\.obsproject\\.Studio)$" }))
hl.bind("Pause", hl.dsp.pass({ window = "class:^" .. BROWSER .. "$" }))
hl.bind("ALT+grave", hl.dsp.global("anomaly.hex:dictation"))
