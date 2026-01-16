if (type(mods) ~= "table" or not mods["enriching-industry"]) then return end

local recipe_pattern = "ei%-enriched%-%a+%-%a*%-*recrystallization"
local result_pattern = "ei%-enriched%-%a+%-%a*%-*ore"

local function highest_modulo(value)
    if (type(value) ~= "number") then return 1 end
    local modulo = 1
    for i = 9, 1, -1 do
        if (value % i == 0) then
            modulo = i
            break
        end
    end

    return modulo
end

if (data.raw["recipe"]) then
    for k1, v1 in pairs(data.raw["recipe"]) do
        if (v1.name:find(recipe_pattern)) then
            for k2, v2 in pairs(v1.results) do
                if (v2.name:find(result_pattern) or v2.name:find("sulfur", 1, true)) then
                    if (type(v2.probability) == "number") then
                        local divisor = highest_modulo(math.floor(v2.probability * 100))

                        if (divisor < 4) then divisor = 4 end

                        v2.probability = v2.probability / divisor
                    end
                end
            end
        end
    end
end