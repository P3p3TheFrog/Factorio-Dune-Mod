data:extend({
  {
    type = "noise-expression",
    name = "arrakis_hard_sand_probability",
    expression = "clamp(multioctave_noise{x = x, y = y, persistence = 0.7, seed0 = map_seed, seed1 = 4242, octaves = 3, input_scale = 1/40} + 0.35, 0, 1)"
  },
  {
    type = "noise-expression",
    name = "arrakis_deep_sand_probability",
    expression = "0.6"
  },
  {
    type = "noise-expression",
    name = "arrakis_rare_water_probability",
    expression = "0"
  }
})

local function create_arrakis_map_gen()
  return {
    property_expression_names = {
      elevation = "vulcanus_elevation",
      temperature = "vulcanus_temperature",
      moisture = "0",
      aux = "0.5",
      cliffiness = "0",
      cliff_elevation = "0",
      ["entity:spice-ore:richness"] = "spice_ore_richness",
      ["entity:spice-ore:probability"] = "spice_ore_probability"
    },
    cliff_settings = {
      name = "cliff-vulcanus",
      cliff_elevation_0 = 1024,
      cliff_elevation_interval = 10,
      richness = 0
    },
    territory_settings = {
      units = {
        "small-demolisher",
        "medium-demolisher",
        "big-demolisher"
      },
      territory_index_expression = "demolisher_territory_expression",
      territory_variation_expression = "demolisher_variation_expression",
      minimum_territory_size = 10
    },
    autoplace_controls = {
      ["spice-ore"] = {}
    },
    autoplace_settings = {
      ["tile"] = {
        settings = {
          ["arrakis-deep-sand"] = {},
          ["arrakis-hard-sand"] = {},
          ["arrakis-rare-water"] = {}
        }
      },
      ["decorative"] = {
        settings = {}
      },
      ["entity"] = {
        settings = {
          ["spice-ore"] = {}
        }
      }
    }
  }
end

local vulcanus = data.raw["planet"]["vulcanus"]
local nauvis = data.raw["planet"]["nauvis"]
local nauvis_icon = (nauvis and nauvis.icon) or "__base__/graphics/icons/nauvis.png"
local nauvis_icon_size = (nauvis and nauvis.icon_size) or 64
local vulcanus_icon = (vulcanus and vulcanus.icon) or "__space-age__/graphics/icons/vulcanus.png"
local vulcanus_icon_size = (vulcanus and vulcanus.icon_size) or 64

local arrakis = table.deepcopy(vulcanus)
arrakis.name = "arrakis"
arrakis.icon = vulcanus_icon
arrakis.icons = {
  {
    icon = vulcanus_icon,
    icon_size = vulcanus_icon_size,
    tint = {r = 1.0, g = 0.75, b = 0.35, a = 1.0}
  }
}
arrakis.starmap_icon = "__space-age__/graphics/icons/starmap-planet-vulcanus.png"
arrakis.starmap_icons = {
  {
    icon = "__space-age__/graphics/icons/starmap-planet-vulcanus.png",
    icon_size = 512,
    tint = {r = 1.0, g = 0.75, b = 0.35, a = 1.0}
  }
}
arrakis.gravity_pull = 12
arrakis.distance = 17
arrakis.orientation = 0.18
arrakis.magnitude = 1.1
arrakis.order = "z[arrakis]"
arrakis.subgroup = "planets"
arrakis.pollutant_type = nil
arrakis.solar_power_in_space = 250
arrakis.surface_properties = {
  ["day-night-cycle"] = 5 * 60 * 60,
  ["magnetic-field"] = 10,
  ["solar-power"] = 220,
  pressure = 1200,
  gravity = 12
}
arrakis.map_gen_settings = create_arrakis_map_gen()

-- Raumrouten nach Arrakis
local conn_vulcanus_arrakis = table.deepcopy(data.raw["space-connection"]["nauvis-vulcanus"])
conn_vulcanus_arrakis.name = "vulcanus-arrakis"
conn_vulcanus_arrakis.from = "vulcanus"
conn_vulcanus_arrakis.to = "arrakis"
conn_vulcanus_arrakis.length = 15000
conn_vulcanus_arrakis.order = "z[vulcanus-arrakis]"
conn_vulcanus_arrakis.icon = nil
conn_vulcanus_arrakis.icons = {
  {
    icon = "__space-age__/graphics/icons/planet-route.png",
    icon_size = 64
  },
  {
    icon = vulcanus_icon,
    icon_size = vulcanus_icon_size,
    scale = 0.333,
    shift = {-6, -6}
  },
  {
    icon = vulcanus_icon,
    icon_size = vulcanus_icon_size,
    tint = {r = 1.0, g = 0.75, b = 0.35, a = 1.0},
    scale = 0.333,
    shift = {6, 6}
  }
}

local conn_nauvis_arrakis = table.deepcopy(data.raw["space-connection"]["nauvis-vulcanus"])
conn_nauvis_arrakis.name = "nauvis-arrakis"
conn_nauvis_arrakis.from = "nauvis"
conn_nauvis_arrakis.to = "arrakis"
conn_nauvis_arrakis.length = 20000
conn_nauvis_arrakis.order = "z[nauvis-arrakis]"
conn_nauvis_arrakis.icon = nil
conn_nauvis_arrakis.icons = {
  {
    icon = "__space-age__/graphics/icons/planet-route.png",
    icon_size = 64
  },
  {
    icon = nauvis_icon,
    icon_size = nauvis_icon_size,
    scale = 0.333,
    shift = {-6, -6}
  },
  {
    icon = vulcanus_icon,
    icon_size = vulcanus_icon_size,
    tint = {r = 1.0, g = 0.75, b = 0.35, a = 1.0},
    scale = 0.333,
    shift = {6, 6}
  }
}

data:extend({
  arrakis,
  conn_vulcanus_arrakis,
  conn_nauvis_arrakis
})
