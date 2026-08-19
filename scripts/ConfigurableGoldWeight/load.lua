---@diagnostic disable: undefined-global, unused-local
---@omw-context load
local content = require("openmw.content")
local storage = require("openmw.storage")

local settings = storage.playerSection("SettingsConfigurableGoldWeight")

local coins = {
    gold_001 = 1,
    gold_005 = 5,
    gold_010 = 10,
    gold_025 = 25,
    gold_100 = 100,
    gold_dae_cursed_001 = 1,
    gold_dae_cursed_005 = 5,
    lucky_coin = 1,
}

return {
    engineHandlers = {
        onContentFilesLoaded = function()
            local coinWeight = settings:get("coinWeight") or 0.01
            if coinWeight < 0 then
                return
            end

            local records = content.miscs.records
            for id, count in pairs(coins) do
                records[id].weight = coinWeight * count
            end
        end,
    },
}
