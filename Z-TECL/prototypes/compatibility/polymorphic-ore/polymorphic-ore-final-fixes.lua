if (mods and mods["polymorphic-ore"]) then
    local Settings_Constants = require("__polymorphic-ore__.settings.settings-constants")

    ---@type ItemPrototype
    local Item = require("__TheEckelmonster-core-library__.libs.prototypes.item-prototype")

    local mod_constant = Item.__util.deepcopy(Item:get("constant-combinator"))

    mod_constant.name = Settings_Constants.mod_name
    mod_constant.hidden = true
    mod_constant.hidden_in_factoriopedia = true

    data:extend({ mod_constant, })
end
