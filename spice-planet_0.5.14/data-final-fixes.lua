for _, tile_name in pairs({"arrakis-deep-sand", "arrakis-hard-sand", "arrakis-rare-water"}) do
  local tile = data.raw["tile"][tile_name]
  if tile and not tile.autoplace then
    if tile_name == "arrakis-hard-sand" then
      tile.autoplace = { probability_expression = "arrakis_hard_sand_probability" }
    elseif tile_name == "arrakis-rare-water" then
      tile.autoplace = { probability_expression = "arrakis_rare_water_probability" }
    else
      tile.autoplace = { probability_expression = "arrakis_deep_sand_probability" }
    end
  end
end

local mod_items = {
  ["spice-ore"] = true,
  ["arrakis-sand"] = true,
  ["impure-spice"] = true,
  ["normal-spice"] = true,
  ["pure-spice"] = true,
  ["speed-module-4"] = true,
  ["productivity-module-4"] = true,
  ["efficiency-module-4"] = true,
  ["quality-module-4"] = true,
  ["giant-mining-drill"] = true,
  ["spice-factory"] = true,
  ["spice-fuel-factory"] = true,
  ["water-well"] = true,
  ["spice-thruster"] = true
}

for _, item_type in pairs({"item", "module", "tool", "armor", "gun", "ammo", "capsule", "item-with-entity-data"}) do
  local raw_table = data.raw[item_type]
  if raw_table then
    for name, item in pairs(raw_table) do
      if mod_items[name] then
        item.hidden = false
        item.hidden_in_factoriopedia = false
      end
    end
  end
end

local machine_only_recipes = {
  ["spice-refining"] = true,
  ["water-well-pumping"] = true,
  ["pure-spice-fuel"] = true
}

for _, recipe_name in pairs({
  "spice-refining",
  "water-well-pumping",
  "pure-spice-fuel",
  "speed-module-4",
  "productivity-module-4",
  "efficiency-module-4",
  "quality-module-4",
  "giant-mining-drill",
  "spice-factory",
  "spice-fuel-factory",
  "water-well",
  "spice-thruster"
}) do
  local recipe = data.raw["recipe"][recipe_name]
  if recipe then
    recipe.hidden = false
    recipe.hide_from_player_crafting = machine_only_recipes[recipe_name] or false
  end
end

-- Tier-4-Module sollen exakt wie Spice-Treibstoff und Spice-Triebwerke nur auf Arrakis herstellbar sein:
-- 1) Nur auf Oberflächen mit Arrakis-Druck (pressure = 1200) herstellbar (nicht auf Nauvis, Vulcanus, Fulgora, Gleba oder Raumplattformen)
-- 2) Nur in Maschinen auf Arrakis ('arrakis-crafting') und nicht per Hand-Crafting
for _, category_name in pairs({"assembling-machine", "rocket-silo"}) do
  local proto_map = data.raw[category_name]
  if proto_map then
    for ent_name, ent in pairs(proto_map) do
      if ent_name ~= "spice-factory" and ent_name ~= "spice-fuel-factory" and ent_name ~= "water-well" then
        ent.crafting_categories = ent.crafting_categories or {}
        local found = false
        for _, c in ipairs(ent.crafting_categories) do
          if c == "arrakis-crafting" then
            found = true
            break
          end
        end
        if not found then
          table.insert(ent.crafting_categories, "arrakis-crafting")
        end
      end
    end
  end
end

for _, mod_recipe_name in pairs({"speed-module-4", "productivity-module-4", "efficiency-module-4", "quality-module-4"}) do
  local r = data.raw["recipe"][mod_recipe_name]
  if r then
    r.category = nil
    r.categories = { "arrakis-crafting" }
    r.hide_from_player_crafting = true
    r.surface_conditions = {
      {
        property = "pressure",
        min = 1200,
        max = 1200
      }
    }
  end
end
