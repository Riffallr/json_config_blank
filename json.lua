local json = require("dkjson")
local imgui = require("ImGui")

local scriptName = thisScript().name
local configPath = getWorkingDirectory() .. "\\"..scriptName..".json"


local defaultSettings = {
    -- settings -- 
}
-- До function main()
local function loadSettings()
    local file = io.open(configPath, "r")
    if not file then
        return defaultSettings
    end
    local content = file:read("*a")
    file:close()
    
    local result, pos, err = json.decode(content)
    if err or type(result) ~= "table" then
        return defaultSettings
    end
    
    for key, defaultValue in pairs(defaultSettings) do
        if result[key] == nil then
            result[key] = defaultValue
        end
    end
    return result
end

local function saveSettingsToFile(settingsTable)
    local jsonString = json.encode(settingsTable, { indent = true })
    local file = io.open(configPath, "w")
    if file then
        file:write(jsonString)
        file:close()
    end
end
-- 
local settings = loadSettings()



function imgui.BeforeDrawFrame()


    -- code --

    saveSettingsToFile(settings)
end