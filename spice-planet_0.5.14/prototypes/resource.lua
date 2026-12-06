local resource_autoplace = require("resource-autoplace")

-- Item: Spice-Erz
local spice_item = table.deepcopy(data.raw["item"]["tungsten-ore"] or data.raw["item"]["iron-ore"])
spice_item.name = "spice-ore"
spice_item.icon = nil
spice_item.icons = {
  {
    icon = "__space-age__/graphics/icons/tungsten-ore.png",
    icon_size = 64,
    tint = {r = 1.0, g = 0.45, b = 0.05, a = 1.0}
  }
}
spice_item.subgroup = "raw-resource"
spice_item.order = "z[spice-ore]"
spice_item.stack_size = 50
spice_item.weight = 2000

-- Autoplace Control für Spice
local spice_control = {
  type = "autoplace-control",
  name = "spice-ore",
  localised_name = {"", "[entity=spice-ore] ", {"entity-name.spice-ore"}},
  richness = true,
  order = "z-a[spice-ore]",
  category = "resource"
}

-- Resource Entity: Spice-Erz
local spice_resource = table.deepcopy(data.raw["resource"]["tungsten-ore"] or data.raw["resource"]["iron-ore"])
spice_resource.name = "spice-ore"
spice_resource.icon = nil
spice_resource.icons = {
  {
    icon = "__space-age__/graphics/icons/tungsten-ore.png",
    icon_size = 64,
    tint = {r = 1.0, g = 0.45, b = 0.05, a = 1.0}
  }
}
spice_resource.order = "z[spice-ore]"
spice_resource.map_color = {r = 1.0, g = 0.45, b = 0.05}
spice_resource.minable = {
  mining_particle = "stone-particle",
  mining_time = 2.0,
  result = "spice-ore"
}
if spice_resource.stages and spice_resource.stages.sheet then
  spice_resource.stages.sheet.tint = {r = 1.0, g = 0.45, b = 0.05, a = 1.0}
end

spice_resource.autoplace = resource_autoplace.resource_autoplace_settings({
  name = "spice-ore",
  order = "z",
  base_density = 6,
  base_spots_per_km2 = 1.5,
  has_starting_area_placement = true,
  regular_rq_factor_multiplier = 1.1,
  starting_rq_factor_multiplier = 1.2
})

data:extend({
  spice_item,
  spice_control,
  spice_resource
})
