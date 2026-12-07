local colorsTable             = require("constants.colors")
local programs                = require("constants.programs")
local workspace               = require("constants.workspace")

local scriptPath              = os.getenv("HOME") .. "/.config/hypr/script/"

local scriptScreenshot        = scriptPath .. "screenshot.sh "
local scriptWallpaperSwitcher = scriptPath .. "wallpaperSwitcher.sh "
local scriptBrightness        = scriptPath .. "brightness.sh "
local scriptVolumeControl     = scriptPath .. "volumeControl.sh "
local scriptMediaPlayer       = scriptPath .. "mediaPlayer.sh "
local fuzzelWindows           = scriptPath .. "fuzzel-select.sh "

local scripts                 = {
    screenshot        = scriptScreenshot,
    wallpaperSwitcher = scriptWallpaperSwitcher,
    scriptBrightness  = scriptBrightness,
    volumeControl     = scriptVolumeControl,
    mediaPlayer       = scriptMediaPlayer,
    fuzzelWindows     = fuzzelWindows,
}

local constants               = {
    scripts   = scripts,
    colors    = colorsTable.colors,
    colorsHex = colorsTable.colorsHex,
    programs  = programs,
    workspace = workspace,
}

return constants
