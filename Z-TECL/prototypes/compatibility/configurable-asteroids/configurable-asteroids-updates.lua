local asteroid_chunks_dictionary = {}

for _, v in pairs(data.raw["asteroid-chunk"]) do
    local _, _, name = v.name:find("(%a+%-asteroid)%-chunk")

    if (type(name) == "string" and #name > 0) then
        asteroid_chunks_dictionary[name .. "-crushing"] = true
        asteroid_chunks_dictionary["advanced-" .. name .. "-crushing"] = true
        if (name == "oxide-asteroid" and mods["bzzirconium"]) then
            asteroid_chunks_dictionary["advanced-" .. name .. "-crushing-zirc"] = true
        end
    end
end

for _, v in pairs(data.raw["recipe"]) do
    if (asteroid_chunks_dictionary[v.name]) then
        if (v.result) then
            local results = { v.result, }
            v.results = results
            v.result = nil
        end

        local stone_already_present = false
        for i, j in pairs(v.results) do
            if (j.name == "stone") then
                stone_already_present = true
                break
            end
        end

        if (not stone_already_present) then
            if (v.name:find("advanced-", 1, true)) then
                table.insert(v.results, {
                    type = "item",
                    name = "stone",
                    amount_min = 2,
                    amount_max = 8,
                    probability = 0.01
                })
            else
                table.insert(v.results, {
                    type = "item",
                    name = "stone",
                    amount_min = 3,
                    amount_max = 12,
                    probability = 0.02
                })
            end
        end
    end
end