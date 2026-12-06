local discover_arrakis = table.deepcopy(data.raw["technology"]["planet-discovery-vulcanus"])
discover_arrakis.name = "planet-discovery-arrakis"
discover_arrakis.icon = nil
discover_arrakis.icons = {
  {
    icon = "__space-age__/graphics/technology/vulcanus.png",
    icon_size = 256,
    tint = {r = 1.0, g = 0.75, b = 0.35, a = 1.0}
  }
}
discover_arrakis.prerequisites = {"planet-discovery-vulcanus", "concrete"}
discover_arrakis.effects = {
  {
    type = "unlock-space-location",
    space_location = "arrakis",
    use_icon_overlay_constant = true
  },
  {
    type = "unlock-recipe",
    recipe = "spice-factory"
  },
  {
    type = "unlock-recipe",
    recipe = "spice-refining"
  },
  {
    type = "unlock-recipe",
    recipe = "water-well"
  },
  {
    type = "unlock-recipe",
    recipe = "water-well-pumping"
  },
  {
    type = "unlock-recipe",
    recipe = "giant-mining-drill"
  }
}
discover_arrakis.unit = {
  count = 1000,
  ingredients = {
    {"automation-science-pack", 1},
    {"logistic-science-pack", 1},
    {"chemical-science-pack", 1},
    {"space-science-pack", 1},
    {"metallurgic-science-pack", 1}
  },
  time = 60
}
discover_arrakis.order = "z[arrakis]-a[discovery]"

-- Technologie für Tier-4-Module (nur auf Arrakis herstellbar)
local tier4_modules_tech = {
  type = "technology",
  name = "arrakis-tier-4-modules",
  icons = {
    {
      icon = "__quality__/graphics/technology/quality-module-3.png",
      icon_size = 256,
      tint = {r = 0.45, g = 0.92, b = 1.0, a = 1.0}
    }
  },
  prerequisites = {"planet-discovery-arrakis", "quality-module-3"},
  effects = {
    {
      type = "unlock-recipe",
      recipe = "speed-module-4"
    },
    {
      type = "unlock-recipe",
      recipe = "productivity-module-4"
    },
    {
      type = "unlock-recipe",
      recipe = "efficiency-module-4"
    },
    {
      type = "unlock-recipe",
      recipe = "quality-module-4"
    }
  },
  unit = {
    count = 2000,
    ingredients = {
      {"automation-science-pack", 1},
      {"logistic-science-pack", 1},
      {"chemical-science-pack", 1},
      {"production-science-pack", 1},
      {"utility-science-pack", 1},
      {"space-science-pack", 1},
      {"metallurgic-science-pack", 1}
    },
    time = 60
  },
  order = "z[arrakis]-b[tier-4-modules]"
}

-- Technologie für Spice-Raketenantrieb (10x Schub, verbraucht Reinen Spice)
local spice_thruster_tech = {
  type = "technology",
  name = "spice-thruster",
  icons = {
    {
      icon = "__space-age__/graphics/icons/thruster.png",
      icon_size = 64,
      tint = {r = 0.25, g = 0.88, b = 1.0, a = 1.0}
    }
  },
  prerequisites = {"planet-discovery-arrakis", "space-platform-thruster"},
  effects = {
    {
      type = "unlock-recipe",
      recipe = "spice-fuel-factory"
    },
    {
      type = "unlock-recipe",
      recipe = "pure-spice-fuel"
    },
    {
      type = "unlock-recipe",
      recipe = "spice-thruster"
    }
  },
  unit = {
    count = 2500,
    ingredients = {
      {"automation-science-pack", 1},
      {"logistic-science-pack", 1},
      {"chemical-science-pack", 1},
      {"production-science-pack", 1},
      {"utility-science-pack", 1},
      {"space-science-pack", 1},
      {"metallurgic-science-pack", 1}
    },
    time = 60
  },
  order = "z[arrakis]-c[spice-thruster]"
}

data:extend({
  discover_arrakis,
  tier4_modules_tech,
  spice_thruster_tech
})
