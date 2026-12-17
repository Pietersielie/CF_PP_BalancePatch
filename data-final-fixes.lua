local asteroid_util = require("__space-age__.prototypes.planet.asteroid-spawn-definitions")

-- Adjust Arig's surface_properties and sand recipes
if (mods['planetaris-arig']) then
    -- Adjust surface_properties to reduce bot energy usage
    if (data.raw["planet"]["arig"]) then
        data.raw["planet"]["arig"]["surface_properties"]["gravity"] = 15
    end

    -- Reduce sand input requirements for sand sifting
    data.raw.recipe["planetaris-sand-sifting"].ingredients = {{type = "fluid", name = "planetaris-sand", amount = 100}}
    data.raw.recipe["planetaris-advanced-sand-sifting"].ingredients = {{type = "fluid", name = "planetaris-sand", amount = 100}}
    data.raw.recipe["planetaris-advanced-pure-sand-sifting"].ingredients = {{type = "fluid", name = "planetaris-sand", amount = 100}}

    -- Adjust new plastic recipe surface_properties
    data.raw.recipe["plastic-bar"].surface_conditions = {{property = "planetaris-dust-concentration", max = 50, min = 0}}
end

-- Buff Hyarion's polishing recipes to reduce machine and input requirements.
if (mods['planetaris-hyarion']) then
    data.raw.recipe["planetaris-raw-diamond"].results = {{type="item", name="planetaris-raw-diamond", amount=2}}
    data.raw.recipe["planetaris-polished-quartz"].results = {{type="item", name="planetaris-polished-quartz", amount=2}}
    data.raw.recipe["planetaris-polished-emerald"].results = {{type="item", name="planetaris-polished-emerald", amount=2}}
    data.raw.recipe["planetaris-polished-ruby"].results = {{type="item", name="planetaris-polished-ruby", amount=2}}
    data.raw.recipe["planetaris-polished-sapphire"].results = {{type="item", name="planetaris-polished-sapphire", amount=2}}
    data.raw.recipe["planetaris-polished-diamond"].results = {{type="item", name="planetaris-polished-diamond", amount=2}}
end

-- Fix Tellus-Arig connection to not have big asteroids
if (mods['planetaris-tellus']) then
    data.raw["space-connection"]["arig-tellus"].asteroid_spawn_definitions = asteroid_util.spawn_definitions(asteroid_util.vulcanus_gleba)
end

if (mods['linox']) then
    data.raw.recipe["linox-recipe_rare-earth-refining"].results = {{type="item", name="rare-earth-powder", amount=4}}
    data.raw.recipe["high-concentration-erbium-solution"].results = {
        {type = "fluid", name = "high-concentration-erbium-solution", amount = 50},
        {type = "fluid", name = "waste-water", amount = 250, ignored_by_productivity = 250},
    }
    data.raw.recipe["high-concentration-neodymium-solution"].results = {
        {type = "fluid", name = "high-concentration-neodymium-solution", amount = 50},
        {type = "fluid", name = "waste-water", amount = 250, ignored_by_productivity = 250},
    }
end

-- if (mods['calciner'] and mods['pelagos']) then
--     table.insert(data.raw["recipe"]["calciner"].ingredients, { type = "item", name = "coconut-sealant", amount = 20 })
-- end

if (mods['skewer_shattered_planet']) then
    data.raw["space-connection"]["solar-system-edge-shattered-planet"].length = 200000
    
    shattered_planet_trip =
    {
        has_promethium_asteroids = true,
        probability_on_range_huge   =
        {
            {position = 0.001, probability = asteroid_util.system_edge_huge, angle_when_stopped = asteroid_util.huge_angle},
            {position = 0.999, probability = 0.013, angle_when_stopped = asteroid_util.huge_angle}
        },
        type_ratios =
        {
            {position = 0.001, ratios = asteroid_util.system_edge_ratio},
            {position = 0.002, ratios = { 3/10*16,5/10*16,2/10*16,  0.04  }},-- 3 5 2
            {position = 0.2,   ratios = { 5,3,8,    0.40/5 }},
            {position = 0.3,   ratios = { 3,9,4,    2.03/5 }},
            {position = 0.4,   ratios = { 7,6,3,    6.40/5 }},
            {position = 0.5,   ratios = { 9,2,5,   15.63/5 }},
            {position = 0.6,   ratios = { 2,6,8,   32.40/5 }},
            {position = 0.7,   ratios = { 8,2,5,   60.03/5 }},
            {position = 0.8,   ratios = { 3,9,4,  102.40/5 }},
            {position = 0.999, ratios = { 10,2,4, 164.03/5 }},
        }
    }
    
    data.raw["space-connection"]["solar-system-edge-shattered-planet"].asteroid_spawn_definitions = asteroid_util.spawn_definitions(shattered_planet_trip)
end