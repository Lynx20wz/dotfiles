-- https://github.com/gravesxe/hyprcursorblur
-- installed by hyprpm

hl.config({
    plugin = {
        cursorblur = {
            enabled = true,
            opacity = 50,
            min_speed = 15,
            trail_ms = 30,
            pause_fullscreen = true
        },
    },
})

hl.bind("CTRL + ALT + B", hl.plugin.cursorblur.dsp_toggle())
