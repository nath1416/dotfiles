local mainMod = CONSTANTS.programs.mainMod
local programs = CONSTANTS.programs
local scripts = CONSTANTS.scripts


hl.bind(mainMod .. " + SHIFT + XF86Favorites", hl.dsp.exec_cmd("reboot"), { submap_universal = true })


hl.config({
    binds = {
        drag_threshold = 10,
        movefocus_cycles_fullscreen = true,
        drag_center_window = false,
    }
})

local kill_or_start = function(programName, program)
    return hl.dsp.exec_cmd("pkill " .. programName .. " || " .. program)
end


local cycleWorkspace = function()
    local active_special = hl.get_active_special_workspace()
    if active_special then
        return
    end

    local active = hl.get_active_workspace()

    if active == nil or
        active.has_fullscreen or
        not active.visible then
        return
    end


    local sequence = { "dwindle", "scrolling" }
    local current_layout = active.tiled_layout
    local current_index

    for index, layout in ipairs(sequence) do
        if layout == current_layout then
            current_index = index
            break
        end
    end

    if current_index == nil then
        LOG({ text = "Invalid layout name: " .. current_layout })
        return
    end

    local next_layout = sequence[current_index % #sequence + 1]

    hl.workspace_rule({
        layout    = next_layout,
        workspace = active.name,
    })
end

local reload_hyprland_wayabr = function()
    hl.dispatch(hl.dsp.exec_cmd("systemctl --user restart waybar.service"))
    hl.dispatch(hl.dsp.reload_config())
end

-- Keybinds Universal

hl.bind(mainMod .. " + Q", hl.dsp.window.close(), { submap_universal = true })
hl.bind(mainMod .. " + W", hl.dsp.exec_cmd(programs.terminal), { submap_universal = true })
hl.bind(mainMod .. " + E", hl.dsp.exec_cmd(programs.fileManager), { submap_universal = true })
hl.bind(mainMod .. " + B", hl.dsp.exec_cmd(programs.browser), { submap_universal = true })
hl.bind(mainMod .. " + SHIFT + B", hl.dsp.exec_cmd(programs.browser .. " --private-window"), { submap_universal = true })
hl.bind(mainMod .. " + SPACE", kill_or_start(programs.menuName, programs.menu), { submap_universal = true })
hl.bind(mainMod .. " + SHIFT + SPACE", hl.dsp.exec_cmd(scripts.fuzzelWindows), { submap_universal = true })

hl.bind(mainMod .. " + U", hl.dsp.exec_cmd(scripts.wallpaperSwitcher .. "-n set-random"),
    { submap_universal = true })
hl.bind(mainMod .. " + M", hl.dsp.exec_cmd("hyprlock"), { submap_universal = true })

hl.bind(mainMod .. " + K", hl.dsp.focus({ workspace = "-1" }), { submap_universal = true })
hl.bind(mainMod .. " + J", hl.dsp.focus({ workspace = "+1" }), { submap_universal = true })
hl.bind(mainMod .. " + SHIFT + K", hl.dsp.window.move({ workspace = "-1" }), { submap_universal = true })
hl.bind(mainMod .. " + SHIFT + J", hl.dsp.window.move({ workspace = "+1" }), { submap_universal = true })

hl.bind("print", hl.dsp.exec_cmd(scripts.screenshot .. "-s"), { submap_universal = true })
hl.bind("SHIFT + print", hl.dsp.exec_cmd(scripts.screenshot .. "-f"), { submap_universal = true })


-- Keybinds Default submap

hl.bind(mainMod .. " + V", hl.dsp.window.float())
hl.bind(mainMod .. " + H", hl.dsp.focus({ direction = "left", repeating = true }))
hl.bind(mainMod .. " + L", hl.dsp.focus({ direction = "right", repeating = true }))
hl.bind(mainMod .. " + F", hl.dsp.window.fullscreen({ mode = "fullscreen", action = "toggle" }))
hl.bind("XF86Favorites", cycleWorkspace)


hl.bind(mainMod .. " + N", hl.dsp.exec_cmd("swaync-client -t -sw"))
hl.bind(mainMod .. " + Y", hl.dsp.exec_cmd("pkill -USR1 waybar"))

hl.bind(mainMod .. " + SHIFT + Y", reload_hyprland_wayabr)
hl.bind(mainMod .. " + SHIFT + C", hl.dsp.exec_cmd("hyprpicker -a"))
hl.bind(mainMod .. " + SHIFT + M", hl.dsp.exec_cmd("uwsm stop"))

hl.bind("SHIFT + XF86MonBrightnessUp", hl.dsp.exec_cmd("hyprctl hyprsunset temperature 2500"))
hl.bind("SHIFT + XF86MonBrightnessDown", hl.dsp.exec_cmd("hyprctl hyprsunset identity"))

for i = 1, 10 do
    local key = i % 10
    hl.bind(mainMod .. " + " .. key, hl.dsp.focus({ workspace = i }))
    hl.bind(mainMod .. " + SHIFT + " .. key, hl.dsp.window.move({ workspace = i }))
end

hl.bind(mainMod .. " + mouse:272", hl.dsp.window.drag(), { mouse = true })
hl.bind(mainMod .. " + mouse:273", hl.dsp.window.resize(), { mouse = true })


-- Scrolling layout keybinds

hl.bind(mainMod .. " + period", hl.dsp.layout("colresize +conf"), { submap_universal = true })
hl.bind(mainMod .. " + SHIFT + period", hl.dsp.layout("colresize -conf"), { submap_universal = true })

hl.bind(mainMod .. " + comma", hl.dsp.layout("consume_or_expel next"), { submap_universal = true })
hl.bind(mainMod .. " + SHIFT + comma", hl.dsp.layout("consume_or_expel prev"), { submap_universal = true })


-- Bash Scripts

hl.bind("XF86MonBrightnessUp",
    hl.dsp.exec_cmd(scripts.scriptBrightness .. "increase"),
    { locked = true, submap_universal = true, repeating = true }
)
hl.bind("XF86MonBrightnessDown",
    hl.dsp.exec_cmd(scripts.scriptBrightness .. "decrease"),
    { locked = true, submap_universal = true, repeating = true }
)
hl.bind("XF86AudioRaiseVolume",
    hl.dsp.exec_cmd(scripts.volumeControl .. "change 5%+"),
    { locked = true, submap_universal = true, repeating = true }
)
hl.bind("XF86AudioLowerVolume",
    hl.dsp.exec_cmd(scripts.volumeControl .. "change 5%-"),
    { locked = true, submap_universal = true, repeating = true }
)
hl.bind("XF86AudioMute",
    hl.dsp.exec_cmd(scripts.volumeControl .. "muteSpeaker"),
    { locked = true, submap_universal = true }
)
hl.bind("XF86AudioMicMute",
    hl.dsp.exec_cmd(scripts.volumeControl .. "muteMic"),
    { locked = true, submap_universal = true }
)



-- Media for external keyboard

hl.bind("XF86AudioPlay",
    hl.dsp.exec_cmd(scripts.mediaPlayer .. "play-pause"),
    { locked = true, submap_universal = true }
)

hl.bind("XF86AudioNext",
    hl.dsp.exec_cmd(scripts.mediaPlayer .. "next"),
    { locked = true, submap_universal = true }
)
hl.bind("XF86AudioPrev",
    hl.dsp.exec_cmd(scripts.mediaPlayer .. "previous"),
    { locked = true, submap_universal = true }
)


-- Media for laptop keyboard

hl.bind("XF86PickupPhone",
    hl.dsp.exec_cmd(scripts.mediaPlayer .. "play-pause"),
    { locked = true, submap_universal = true }
)
hl.bind("XF86HangupPhone",
    hl.dsp.exec_cmd(scripts.mediaPlayer .. "next"),
    { locked = true, submap_universal = true }
)
hl.bind("XF86NotificationCenter",
    hl.dsp.exec_cmd(scripts.mediaPlayer .. "previous"),
    { locked = true, submap_universal = true }
)

--[[

Missing keybinds:

# Disable laptop screen when lid is closed
bindl = , switch:on:[Lid Switch], exec, hyprctl keyword monitor "eDP-1, disable"
bindl = , switch:off:[Lid Switch], exec, hyprctl keyword monitor "eDP-1, 1920x1200, 0x0, 1"

--]]
