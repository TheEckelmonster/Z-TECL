if (type(mods) ~= "table" or not mods["bztitanium"]) then return end

local logistics_3_technology = data.raw["technology"]["logistics-3"]

if (logistics_3_technology) then
    local found_production_science = false
    for k, v in pairs(logistics_3_technology.unit.ingredients) do

        if (v[1] and v[1] == "production-science-pack") then
            found_production_science = true
            break
        end
    end

    if (not found_production_science) then
        table.insert(logistics_3_technology.unit.ingredients, { "production-science-pack", 1})
    end
end