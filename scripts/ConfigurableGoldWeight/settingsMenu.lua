---@diagnostic disable: missing-fields
---@omw-context menu
local I = require("openmw.interfaces")

I.Settings.registerPage {
    key = "ConfigurableGoldWeight",
    l10n = "ConfigurableGoldWeight",
    name = "page_name",
    description = "page_description",
}

I.Settings.registerGroup {
    key = "SettingsConfigurableGoldWeight",
    page = "ConfigurableGoldWeight",
    l10n = "ConfigurableGoldWeight",
    name = "settings_groupName",
    description = "settings_groupDesc",
    permanentStorage = true,
    order = 1,
    settings = {
        {
            key = "coinWeight",
            name = "coinWeight_name",
            description = "coinWeight_desc",
            renderer = "number",
            default = 0.01,
        },
    }
}
