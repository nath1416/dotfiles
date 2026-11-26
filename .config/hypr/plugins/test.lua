local loadTest = false

if (not loadTest) then
    goto EOF
end
---
LOG({ text = "Loaded test lua file", icon = 1 })




local windows = hl.get_windows()

local options = {}

for _, window in ipairs(windows) do
    table.insert(options, window.class)
end

local option = table.concat(options, ",")

local mainMod = CONSTANTS.programs.mainMod

local kill_or_start = function(programName, program)
    return hl.dsp.exec_cmd("pkill " .. programName .. " || " .. program)
end

hl.bind(mainMod .. " + C", kill_or_start(CONSTANTS.programs.menuName, CONSTANTS.programs.menu .. " -o " .. option),{ submap_universal = true })

---
::EOF::
