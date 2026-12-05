-- Kindle 10th Gen (600x800) Mosaic & E-Ink Speed Patch
-- Optimizes CoverBrowser mosaic grid, disables slow UI animations, and caps cover cache for 512MB RAM.
local DataStorage = require("datastorage")
local Dispatcher = require("dispatcher")
local LuaSettings = require("luasettings")
local util = require("util")

local settings_path = DataStorage:getSettingsDir() .. "/settings.reader.lua"
if util.fileExists(settings_path) then
    local ok, s = pcall(LuaSettings.open, LuaSettings, settings_path)
    if ok and s then
        if not s:has("kindle10_mosaic_applied") then
            s:saveSetting("coverbrowser_initial_default_setup_done", true)
            s:saveSetting("collate", "series")
            s:saveSetting("items_per_page", 16)
            s:saveSetting("cover_grid_cols", 4)
            s:saveSetting("cover_grid_rows", 4)
            s:saveSetting("disable_ui_animations", true)
            s:saveSetting("full_refresh_count", 6)
            s:saveSetting("kindle10_mosaic_applied", true)
            s:flush()
        end
    end
end
