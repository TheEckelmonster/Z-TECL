
if (type(Polymorphic_Ore) == "table") then
    if (type(Polymorphic_Ore.get_elemental_minerals) == "function") then
        for _, elemental_minerals in pairs(Polymorphic_Ore.get_elemental_minerals()) do
            for _, mineral in pairs(elemental_minerals) do
                Polymorphic_Ore.make_elemental_mineral(mineral)
            end
        end
    end
end