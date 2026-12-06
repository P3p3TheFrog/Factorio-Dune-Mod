local pipecovers_ok, pipecovers_mod = pcall(require, "__base__.prototypes.entity.pipecovers")
local assemblerpipes_ok, assemblerpipes_mod = pcall(require, "__base__.prototypes.entity.assemblerpipes")

local function get_pipe_covers()
  if type(pipecoverspictures) == "function" then
    return pipecoverspictures()
  end
  if pipecovers_ok and type(pipecovers_mod) == "function" then
    return pipecovers_mod()
  end
  local chem = data.raw["assembling-machine"]["chemical-plant"]
  if chem and chem.fluid_boxes and chem.fluid_boxes[1] and chem.fluid_boxes[1].pipe_covers then
    return table.deepcopy(chem.fluid_boxes[1].pipe_covers)
  end
  return nil
end

local function get_assembler_pipe_picture()
  if type(assembler3pipepictures) == "function" then
    return assembler3pipepictures()
  end
  if assemblerpipes_ok and type(assemblerpipes_mod) == "function" then
    return assemblerpipes_mod()
  end
  local asm3 = data.raw["assembling-machine"]["assembling-machine-3"]
  if asm3 and asm3.fluid_boxes and asm3.fluid_boxes[1] and asm3.fluid_boxes[1].pipe_picture then
    return table.deepcopy(asm3.fluid_boxes[1].pipe_picture)
  end
  return nil
end

local function scale_shift(shift, factor)
  if not shift then return nil end
  return { (shift[1] or shift.x or 0) * factor, (shift[2] or shift.y or 0) * factor }
end

local function scale_sprite_layer(layer, factor)
  if not layer then return end
  if layer.scale then
    layer.scale = layer.scale * factor
  else
    layer.scale = factor
  end
  if layer.shift then
    layer.shift = scale_shift(layer.shift, factor)
  end
end

local function scale_animation_recursive(node, factor, visited)
  if type(node) ~= "table" then return end
  visited = visited or {}
  if visited[node] then return end
  visited[node] = true

  if node.filename or node.filenames or node.stripes then
    scale_sprite_layer(node, factor)
  end
  for _, v in pairs(node) do
    if type(v) == "table" then
      scale_animation_recursive(v, factor, visited)
    end
  end
end

-- 1. Riesiger Erzförderer (8x8, mehr Module als großer Erzförderer, benötigt Wasser zum Laufen)
local big_drill = data.raw["mining-drill"]["big-mining-drill"] or data.raw["mining-drill"]["electric-mining-drill"]
local giant_drill = table.deepcopy(big_drill)
giant_drill.name = "giant-mining-drill"
giant_drill.hidden = false
giant_drill.hidden_in_factoriopedia = false
giant_drill.minable = { mining_time = 1.5, result = "giant-mining-drill" }
giant_drill.icon = nil
giant_drill.icons = {
  {
    icon = "__space-age__/graphics/icons/big-mining-drill.png",
    icon_size = 64,
    tint = {r = 1.0, g = 0.72, b = 0.32, a = 1.0}
  }
}

giant_drill.collision_box = {{-3.8, -3.8}, {3.8, 3.8}}
giant_drill.selection_box = {{-4.0, -4.0}, {4.0, 4.0}}
giant_drill.drawing_box_vertical_extension = 1.5
giant_drill.resource_searching_radius = 8.99
giant_drill.vector_to_place_result = {0, -4.35}
giant_drill.mining_speed = (big_drill.mining_speed or 2.5) * 2.5
giant_drill.resource_drain_rate_percent = big_drill.resource_drain_rate_percent or 50

local big_slots = big_drill.module_slots or 4
giant_drill.module_slots = math.max(big_slots + 4, 8)
giant_drill.allowed_effects = {"consumption", "speed", "productivity", "pollution", "quality"}

giant_drill.energy_usage = "1500kW"
giant_drill.energy_source = {
  type = "fluid",
  burns_fluid = false,
  scale_fluid_usage = true,
  fluid_usage_per_tick = 1.0, -- 60 Wasser/Sekunde bei Volllast
  effectivity = 1,
  emissions_per_minute = { pollution = 20 },
  fluid_box = {
    volume = 400,
    filter = "water",
    pipe_covers = get_pipe_covers(),
    pipe_connections = {
      { flow_direction = "input-output", direction = defines.direction.west, position = {-3.5, 0.5} },
      { flow_direction = "input-output", direction = defines.direction.east, position = {3.5, 0.5} },
      { flow_direction = "input-output", direction = defines.direction.south, position = {0.5, 3.5} }
    }
  }
}
giant_drill.input_fluid_box = nil

local scale_factor = (big_drill.name == "big-mining-drill") and 1.6 or 2.66
if giant_drill.graphics_set then
  scale_animation_recursive(giant_drill.graphics_set, scale_factor)
end
if giant_drill.wet_mining_graphics_set then
  scale_animation_recursive(giant_drill.wet_mining_graphics_set, scale_factor)
end

-- 2. Rezeptkategorien: arrakis-crafting (für Tier-4-Module nur auf Arrakis) & spice-processing
data:extend({
  {
    type = "recipe-category",
    name = "spice-processing"
  },
  {
    type = "recipe-category",
    name = "spice-fuel-crafting"
  },
  {
    type = "recipe-category",
    name = "arrakis-crafting"
  }
})

-- Spice-Fabrik (3x3)
local chem_plant = data.raw["assembling-machine"]["chemical-plant"] or data.raw["assembling-machine"]["assembling-machine-3"]
local spice_factory = table.deepcopy(chem_plant)
spice_factory.name = "spice-factory"
spice_factory.hidden = false
spice_factory.hidden_in_factoriopedia = false
spice_factory.minable = { mining_time = 0.5, result = "spice-factory" }
spice_factory.icon = nil
spice_factory.icons = {
  {
    icon = "__base__/graphics/icons/chemical-plant.png",
    icon_size = 64,
    tint = {r = 1.0, g = 0.55, b = 0.15, a = 1.0}
  }
}
spice_factory.collision_box = {{-1.2, -1.2}, {1.2, 1.2}}
spice_factory.selection_box = {{-1.5, -1.5}, {1.5, 1.5}}
spice_factory.crafting_categories = {"spice-processing"}
spice_factory.crafting_speed = 1.0
spice_factory.energy_usage = "450kW"
spice_factory.module_slots = 4
spice_factory.allowed_effects = {"consumption", "speed", "productivity", "pollution", "quality"}
spice_factory.fluid_boxes = {
  {
    production_type = "input",
    pipe_picture = get_assembler_pipe_picture(),
    pipe_covers = get_pipe_covers(),
    volume = 400,
    filter = "water",
    pipe_connections = {
      { flow_direction = "input", direction = defines.direction.north, position = {0, -1} },
      { flow_direction = "input", direction = defines.direction.south, position = {0, 1} }
    }
  }
}

-- 2b. Spice-Treibstoff-Fabrik (3x3, stellt Reiner-Spice-Treibstoff aus Reinem Spice her)
local spice_fuel_factory = table.deepcopy(chem_plant)
spice_fuel_factory.name = "spice-fuel-factory"
spice_fuel_factory.hidden = false
spice_fuel_factory.hidden_in_factoriopedia = false
spice_fuel_factory.minable = { mining_time = 0.5, result = "spice-fuel-factory" }
spice_fuel_factory.icon = nil
spice_fuel_factory.icons = {
  {
    icon = "__base__/graphics/icons/chemical-plant.png",
    icon_size = 64,
    tint = {r = 0.25, g = 0.88, b = 1.0, a = 1.0}
  }
}
spice_fuel_factory.collision_box = {{-1.2, -1.2}, {1.2, 1.2}}
spice_fuel_factory.selection_box = {{-1.5, -1.5}, {1.5, 1.5}}
spice_fuel_factory.crafting_categories = {"spice-fuel-crafting"}
spice_fuel_factory.crafting_speed = 1.0
spice_fuel_factory.energy_usage = "500kW"
spice_fuel_factory.module_slots = 4
spice_fuel_factory.allowed_effects = {"consumption", "speed", "productivity", "pollution", "quality"}
spice_fuel_factory.fluid_boxes = {
  {
    production_type = "output",
    pipe_picture = get_assembler_pipe_picture(),
    pipe_covers = get_pipe_covers(),
    volume = 400,
    filter = "pure-spice-fuel",
    pipe_connections = {
      { flow_direction = "output", direction = defines.direction.north, position = {0, -1} },
      { flow_direction = "output", direction = defines.direction.south, position = {0, 1} }
    }
  }
}

-- 3. Wasserbrunnen (3x3, fördert ein wenig Wasser aus der Erde, ohne Wasserfläche zu benötigen)
local water_well = table.deepcopy(chem_plant)
water_well.name = "water-well"
water_well.hidden = false
water_well.hidden_in_factoriopedia = false
water_well.minable = { mining_time = 0.5, result = "water-well" }
water_well.icon = nil
water_well.icons = {
  {
    icon = "__base__/graphics/icons/chemical-plant.png",
    icon_size = 64,
    tint = {r = 0.30, g = 0.80, b = 1.0, a = 1.0}
  }
}
water_well.collision_box = {{-1.2, -1.2}, {1.2, 1.2}}
water_well.selection_box = {{-1.5, -1.5}, {1.5, 1.5}}
water_well.crafting_categories = {"spice-processing"}
water_well.crafting_speed = 1.0
water_well.energy_usage = "200kW"
water_well.module_slots = 2
water_well.allowed_effects = {"consumption", "speed", "pollution"}
water_well.fluid_boxes = {
  {
    production_type = "output",
    pipe_picture = get_assembler_pipe_picture(),
    pipe_covers = get_pipe_covers(),
    volume = 200,
    filter = "water",
    pipe_connections = {
      { flow_direction = "output", direction = defines.direction.north, position = {0, -1} },
      { flow_direction = "output", direction = defines.direction.south, position = {0, 1} },
      { flow_direction = "output", direction = defines.direction.east, position = {1, 0} },
      { flow_direction = "output", direction = defines.direction.west, position = {-1, 0} }
    }
  }
}
water_well.fixed_recipe = "water-well-pumping"

-- 4. Spice-Raketenantrieb (10x Schub wie normales Raketentriebwerk, verbraucht Reinen Spice)
local base_thruster = data.raw["thruster"]["thruster"]
if base_thruster then
  local spice_thruster = table.deepcopy(base_thruster)
  spice_thruster.name = "spice-thruster"
  spice_thruster.hidden = false
  spice_thruster.hidden_in_factoriopedia = false
  spice_thruster.minable = { mining_time = 1.0, result = "spice-thruster" }
  spice_thruster.icon = nil
  spice_thruster.icons = {
    {
      icon = base_thruster.icon or "__space-age__/graphics/icons/thruster.png",
      icon_size = 64,
      tint = {r = 0.25, g = 0.88, b = 1.0, a = 1.0}
    }
  }

  -- In Factorio 2.0/2.1 Space Age berechnet ein Thruster den Schub aus der Energie/fuel_value
  -- der eingesetzten Fluide sowie min_performance / max_performance.
  -- Wenn ein neues Fluid ("pure-spice-fuel") keinen fuel_value besitzt und/oder der Oxidator
  -- ("water") keinen fuel_value hat, ergibt die Schubberechnung in der Faktoripedia 0 N!
  -- Außerdem übernehmen wir fuel_value von thruster-fuel/thruster-oxidizer (falls vorhanden)
  -- und skalieren fluid_usage (*10) sowie effectivity (*10) sauber.
  local base_fuel = data.raw["fluid"] and data.raw["fluid"]["thruster-fuel"]
  local base_oxidizer = data.raw["fluid"] and data.raw["fluid"]["thruster-oxidizer"]
  local spice_fuel_value = (base_fuel and base_fuel.fuel_value) or "100kJ"

  if base_oxidizer and not base_oxidizer.fuel_value then
    base_oxidizer.fuel_value = "100kJ"
  end

  local function tune_performance_point(perf_tbl, usage_factor, eff_factor, default_usage, default_eff)
    if type(perf_tbl) ~= "table" then
      return {
        fluid_volume = 0,
        fluid_usage = default_usage,
        effectivity = default_eff
      }
    end
    if type(perf_tbl.fluid_usage) == "number" then
      perf_tbl.fluid_usage = perf_tbl.fluid_usage * usage_factor
    elseif type(perf_tbl[2]) == "number" then
      perf_tbl[2] = perf_tbl[2] * usage_factor
    else
      perf_tbl.fluid_usage = default_usage
    end

    if type(perf_tbl.effectivity) == "number" then
      perf_tbl.effectivity = perf_tbl.effectivity * eff_factor
    elseif type(perf_tbl[3]) == "number" then
      perf_tbl[3] = perf_tbl[3] * eff_factor
    else
      perf_tbl.effectivity = default_eff
    end
    return perf_tbl
  end

  spice_thruster.min_performance = tune_performance_point(spice_thruster.min_performance, 10, 10.0, 0.25, 10.0)
  spice_thruster.max_performance = tune_performance_point(spice_thruster.max_performance, 10, 10.0, 2.0, 10.0)

  -- Treibstoff- und Oxidator-Fluidbox exakt wie beim Basis-Triebwerk konfigurieren
  if spice_thruster.fuel_fluid_box then
    spice_thruster.fuel_fluid_box.filter = "pure-spice-fuel"
  end
  if spice_thruster.oxidizer_fluid_box then
    spice_thruster.oxidizer_fluid_box.filter = "water"
  end

  local spice_thruster_item = table.deepcopy(data.raw["item"]["thruster"])
  spice_thruster_item.name = "spice-thruster"
  spice_thruster_item.place_result = "spice-thruster"
  spice_thruster_item.order = "z[arrakis]-e[spice-thruster]"
  spice_thruster_item.icon = nil
  spice_thruster_item.icons = {
    {
      icon = spice_thruster_item.icon or "__space-age__/graphics/icons/thruster.png",
      icon_size = 64,
      tint = {r = 0.25, g = 0.88, b = 1.0, a = 1.0}
    }
  }

  data:extend({
    {
      type = "fluid",
      name = "pure-spice-fuel",
      icons = {
        {
          icon = "__base__/graphics/icons/fluid/petroleum-gas.png",
          icon_size = 64,
          tint = {r = 0.25, g = 0.88, b = 1.0, a = 1.0}
        }
      },
      default_temperature = 25,
      max_temperature = 1000,
      heat_capacity = "1kJ",
      fuel_value = spice_fuel_value,
      base_color = {r = 0.25, g = 0.88, b = 1.0, a = 1.0},
      flow_color = {r = 0.45, g = 0.95, b = 1.0, a = 1.0},
      subgroup = "fluid",
      order = "z[arrakis]-f[pure-spice-fuel]"
    },
    spice_thruster,
    spice_thruster_item
  })
end

data:extend({
  giant_drill,
  spice_factory,
  spice_fuel_factory,
  water_well
})
