local function ensure_visible_item(item, subgroup, order, stack_size, weight)
  item.hidden = false
  item.hidden_in_factoriopedia = false
  if subgroup and data.raw["item-subgroup"][subgroup] then
    item.subgroup = subgroup
  elseif not item.subgroup or not data.raw["item-subgroup"][item.subgroup] then
    item.subgroup = "intermediate-product"
  end
  if order then
    item.order = order
  end
  if stack_size then
    item.stack_size = stack_size
  end
  if weight then
    item.weight = weight
  end
end

local function make_tinted_item(name, template_name, fallback_icon, tint, subgroup, order, stack_size, weight)
  local tpl = data.raw["item"][template_name] or data.raw["item"]["iron-ore"]
  local item = table.deepcopy(tpl)
  item.name = name
  item.icon = nil
  item.icons = {
    {
      icon = fallback_icon,
      icon_size = 64,
      tint = tint
    }
  }
  ensure_visible_item(item, subgroup, order, stack_size, weight)
  return item
end

local function make_module_4(name, base_name, fallback_icon, tint, order, effect_builder)
  local base_mod = data.raw["module"][base_name]
    or data.raw["module"]["speed-module-3"]
    or data.raw["module"]["productivity-module-3"]
    or data.raw["module"]["efficiency-module-3"]
    or data.raw["module"]["quality-module-3"]
  local mod = table.deepcopy(base_mod)
  mod.name = name
  mod.tier = 4
  mod.icon = nil
  mod.icons = {
    {
      icon = fallback_icon,
      icon_size = 64,
      tint = tint
    }
  }
  mod.effect = effect_builder(base_mod and base_mod.effect or {})
  ensure_visible_item(mod, "module", order, mod.stack_size or 50, mod.weight)
  return mod
end

-- 1. Sand
local sand_item = make_tinted_item(
  "arrakis-sand",
  "stone",
  "__base__/graphics/icons/stone.png",
  {r = 0.96, g = 0.80, b = 0.48, a = 1.0},
  "raw-resource",
  "z[arrakis]-a[sand]",
  200,
  500
)

-- 2. Unreiner Spice
local impure_spice = make_tinted_item(
  "impure-spice",
  "sulfur",
  "__base__/graphics/icons/sulfur.png",
  {r = 0.72, g = 0.38, b = 0.14, a = 1.0},
  "intermediate-product",
  "z[arrakis]-b[impure-spice]",
  100,
  1000
)

-- 3. Normaler Spice
local normal_spice = make_tinted_item(
  "normal-spice",
  "sulfur",
  "__base__/graphics/icons/sulfur.png",
  {r = 1.0, g = 0.52, b = 0.08, a = 1.0},
  "intermediate-product",
  "z[arrakis]-c[normal-spice]",
  100,
  1000
)

-- 4. Reiner Spice
local pure_spice = make_tinted_item(
  "pure-spice",
  "sulfur",
  "__base__/graphics/icons/sulfur.png",
  {r = 0.25, g = 0.88, b = 1.0, a = 1.0},
  "intermediate-product",
  "z[arrakis]-d[pure-spice]",
  50,
  2000
)

-- 5. Tempomodul 4 (Speed Module 4)
local speed_mod_4 = make_module_4(
  "speed-module-4",
  "speed-module-3",
  "__base__/graphics/icons/speed-module-3.png",
  {r = 0.35, g = 0.85, b = 1.0, a = 1.0},
  "a[speed]-d[speed-module-4]",
  function(eff)
    return {
      speed = (eff.speed or 0.5) * 1.6,
      consumption = (eff.consumption or 0.7) * 1.25,
      quality = eff.quality
    }
  end
)

-- 6. Produktivitätsmodul 4 (Productivity Module 4)
local prod_mod_4 = make_module_4(
  "productivity-module-4",
  "productivity-module-3",
  "__base__/graphics/icons/productivity-module-3.png",
  {r = 1.0, g = 0.45, b = 0.25, a = 1.0},
  "c[productivity]-d[productivity-module-4]",
  function(eff)
    return {
      productivity = (eff.productivity or 0.15) * 1.6,
      consumption = (eff.consumption or 0.8) * 1.25,
      speed = eff.speed or -0.15
    }
  end
)

-- 7. Effizienzmodul 4 (Efficiency Module 4)
local eff_mod_4 = make_module_4(
  "efficiency-module-4",
  "efficiency-module-3",
  "__base__/graphics/icons/efficiency-module-3.png",
  {r = 0.35, g = 1.0, b = 0.55, a = 1.0},
  "b[efficiency]-d[efficiency-module-4]",
  function(eff)
    local cons = eff.consumption or -0.5
    return {
      consumption = math.max(cons * 1.5, -0.8)
    }
  end
)

-- 8. Qualitätsmodul 4 (Quality Module 4 - doppelt so viel Quality-Chance wie Qualitätsmodul 3)
local qual_mod_4 = make_module_4(
  "quality-module-4",
  "quality-module-3",
  "__quality__/graphics/icons/quality-module-3.png",
  {r = 0.45, g = 0.92, b = 1.0, a = 1.0},
  "d[quality]-d[quality-module-4]",
  function(eff)
    return {
      quality = (eff.quality or 0.025) * 2,
      speed = eff.speed or -0.05
    }
  end
)

-- 9. Item für Riesiger Erzförderer (8x8)
local big_drill_item = data.raw["item"]["big-mining-drill"] or data.raw["item"]["electric-mining-drill"]
local giant_drill_item = table.deepcopy(big_drill_item)
giant_drill_item.name = "giant-mining-drill"
giant_drill_item.type = "item"
giant_drill_item.place_result = "giant-mining-drill"
giant_drill_item.order = "a[items]-d[giant-mining-drill]"
giant_drill_item.stack_size = 10
giant_drill_item.icon = nil
giant_drill_item.icons = {
  {
    icon = "__space-age__/graphics/icons/big-mining-drill.png",
    icon_size = 64,
    tint = {r = 1.0, g = 0.72, b = 0.32, a = 1.0}
  }
}
ensure_visible_item(giant_drill_item, "extraction-machine", "a[items]-d[giant-mining-drill]", 10, big_drill_item.weight)

-- 10. Item für Spice-Fabrik (3x3)
local chem_plant_item = data.raw["item"]["chemical-plant"] or data.raw["item"]["assembling-machine-3"]
local spice_factory_item = table.deepcopy(chem_plant_item)
spice_factory_item.name = "spice-factory"
spice_factory_item.type = "item"
spice_factory_item.place_result = "spice-factory"
spice_factory_item.order = "e[spice-factory]"
spice_factory_item.stack_size = 20
spice_factory_item.icon = nil
spice_factory_item.icons = {
  {
    icon = "__base__/graphics/icons/chemical-plant.png",
    icon_size = 64,
    tint = {r = 1.0, g = 0.55, b = 0.15, a = 1.0}
  }
}
ensure_visible_item(spice_factory_item, "production-machine", "e[spice-factory]", 20, chem_plant_item.weight)

-- 10b. Item für Spice-Treibstoff-Fabrik (3x3)
local spice_fuel_factory_item = table.deepcopy(chem_plant_item)
spice_fuel_factory_item.name = "spice-fuel-factory"
spice_fuel_factory_item.type = "item"
spice_fuel_factory_item.place_result = "spice-fuel-factory"
spice_fuel_factory_item.order = "e[spice-fuel-factory]"
spice_fuel_factory_item.stack_size = 20
spice_fuel_factory_item.icon = nil
spice_fuel_factory_item.icons = {
  {
    icon = "__base__/graphics/icons/chemical-plant.png",
    icon_size = 64,
    tint = {r = 0.25, g = 0.88, b = 1.0, a = 1.0}
  }
}
ensure_visible_item(spice_fuel_factory_item, "production-machine", "e[spice-fuel-factory]", 20, chem_plant_item.weight)

-- 11. Item für Wasserbrunnen (3x3)
local pump_item = data.raw["item"]["pumpjack"] or data.raw["item"]["offshore-pump"] or data.raw["item"]["chemical-plant"]
local water_well_item = table.deepcopy(pump_item)
water_well_item.name = "water-well"
water_well_item.type = "item"
water_well_item.place_result = "water-well"
water_well_item.order = "f[water-well]"
water_well_item.stack_size = 20
water_well_item.icon = nil
water_well_item.icons = {
  {
    icon = pump_item.icon or "__base__/graphics/icons/pumpjack.png",
    icon_size = 64,
    tint = {r = 0.30, g = 0.80, b = 1.0, a = 1.0}
  }
}
ensure_visible_item(water_well_item, "extraction-machine", "f[water-well]", 20, pump_item.weight)

data:extend({
  sand_item,
  impure_spice,
  normal_spice,
  pure_spice,
  speed_mod_4,
  prod_mod_4,
  eff_mod_4,
  qual_mod_4,
  giant_drill_item,
  spice_factory_item,
  spice_fuel_factory_item,
  water_well_item
})
