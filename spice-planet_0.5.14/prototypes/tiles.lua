local base_tile = data.raw["tile"]["smooth-ice"]
  or data.raw["tile"]["ice-platform"]
  or data.raw["tile"]["snow-flat"]
  or data.raw["tile"]["sand-1"]
  or data.raw["tile"]["grass-1"]

local hard_tile = data.raw["tile"]["ice-platform"]
  or data.raw["tile"]["rough-ice"]
  or base_tile

local water_template = data.raw["tile"]["water"]

local function build_sand_collision_mask(source_tile)
  local mask = {
    layers = {}
  }
  if source_tile and source_tile.collision_mask and source_tile.collision_mask.layers then
    for layer_name, enabled in pairs(source_tile.collision_mask.layers) do
      if enabled and data.raw["collision-layer"][layer_name] then
        mask.layers[layer_name] = true
      end
    end
  end
  if next(mask.layers) == nil then
    if data.raw["collision-layer"]["ground_tile"] then
      mask.layers["ground_tile"] = true
    end
  end
  return mask
end

local deep_dune_sand = table.deepcopy(base_tile)
deep_dune_sand.name = "arrakis-deep-sand"
deep_dune_sand.order = "z[arrakis]-a[deep-sand]"
deep_dune_sand.map_color = {r = 218, g = 165, b = 95}
deep_dune_sand.tint = {r = 1.0, g = 0.82, b = 0.55, a = 1.0}
deep_dune_sand.walking_speed_modifier = 0.75
deep_dune_sand.vehicle_friction_modifier = 2.4
deep_dune_sand.allows_being_covered = true
deep_dune_sand.collision_mask = build_sand_collision_mask(base_tile)
deep_dune_sand.frozen_variant = nil
deep_dune_sand.thawed_variant = nil
deep_dune_sand.autoplace = {
  probability_expression = "arrakis_deep_sand_probability"
}

local hard_dune_sand = table.deepcopy(hard_tile)
hard_dune_sand.name = "arrakis-hard-sand"
hard_dune_sand.order = "z[arrakis]-b[hard-sand]"
hard_dune_sand.map_color = {r = 198, g = 145, b = 80}
hard_dune_sand.tint = {r = 0.90, g = 0.72, b = 0.45, a = 1.0}
hard_dune_sand.walking_speed_modifier = 0.85
hard_dune_sand.vehicle_friction_modifier = 1.8
hard_dune_sand.allows_being_covered = true
hard_dune_sand.collision_mask = build_sand_collision_mask(hard_tile)
hard_dune_sand.frozen_variant = nil
hard_dune_sand.thawed_variant = nil
hard_dune_sand.autoplace = {
  probability_expression = "arrakis_hard_sand_probability"
}

local rare_water = nil
if water_template then
  rare_water = table.deepcopy(water_template)
  rare_water.name = "arrakis-rare-water"
  rare_water.order = "a[arrakis]-c[rare-water]"
  rare_water.map_color = {r = 35, g = 145, b = 215}
  rare_water.tint = {r = 0.35, g = 0.78, b = 0.95, a = 1.0}
  rare_water.autoplace = {
    probability_expression = "arrakis_rare_water_probability"
  }
end

local to_extend = {deep_dune_sand, hard_dune_sand}
if rare_water then
  table.insert(to_extend, rare_water)
end

data:extend(to_extend)
