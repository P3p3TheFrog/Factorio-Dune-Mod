local function get_recipe_categories(template_recipe_name, fallback_categories)
  local tpl = data.raw["recipe"][template_recipe_name]
  if tpl then
    if type(tpl.categories) == "table" and #tpl.categories > 0 then
      return table.deepcopy(tpl.categories)
    elseif type(tpl.category) == "string" then
      return { tpl.category }
    end
  end
  local valid = {}
  for _, cat in ipairs(fallback_categories) do
    if data.raw["recipe-category"][cat] then
      table.insert(valid, cat)
    end
  end
  if #valid > 0 then
    return valid
  end
  return { "crafting" }
end

local giant_drill_categories = get_recipe_categories("big-mining-drill", { "metallurgy-or-assembling", "crafting" })
local thruster_categories = get_recipe_categories("thruster", { "crafting" })

local recipes_to_add = {
  -- Spice-Veredelung in der Spice-Fabrik
  {
    type = "recipe",
    name = "spice-refining",
    categories = { "spice-processing" },
    enabled = false,
    hidden = false,
    hide_from_player_crafting = true,
    energy_required = 4,
    ingredients = {
      { type = "item", name = "spice-ore", amount = 1 },
      { type = "fluid", name = "water", amount = 100 }
    },
    results = {
      { type = "item", name = "pure-spice", amount = 1, independent_probability = 0.01 },
      { type = "item", name = "normal-spice", amount = 1, independent_probability = 0.49 },
      { type = "item", name = "impure-spice", amount = 1, independent_probability = 0.50 },
      { type = "item", name = "arrakis-sand", amount = 10 }
    },
    main_product = "normal-spice",
    subgroup = "intermediate-product",
    order = "z[arrakis]-a[spice-refining]",
    allow_productivity = true,
    allow_quality = true
  },

  -- Wasserbrunnen-Förderung (fördert ein wenig Wasser aus der Erde)
  {
    type = "recipe",
    name = "water-well-pumping",
    categories = { "spice-processing" },
    enabled = false,
    hidden = false,
    hide_from_player_crafting = true,
    energy_required = 1,
    ingredients = {},
    results = {
      { type = "fluid", name = "water", amount = 15 }
    },
    subgroup = "fluid-recipes",
    order = "z[arrakis]-b[water-well-pumping]"
  },

  -- Tempomodul 4 (nur auf Arrakis herstellbar)
  {
    type = "recipe",
    name = "speed-module-4",
    categories = { "arrakis-crafting" },
    enabled = false,
    hidden = false,
    hide_from_player_crafting = false,
    energy_required = 30,
    ingredients = {
      { type = "item", name = "processing-unit", amount = 25 },
      { type = "item", name = "speed-module-3", amount = 5 },
      { type = "item", name = "normal-spice", amount = 2 }
    },
    results = {
      { type = "item", name = "speed-module-4", amount = 1 }
    },
    allow_productivity = false,
    allow_quality = true
  },

  -- Produktivitätsmodul 4 (nur auf Arrakis herstellbar)
  {
    type = "recipe",
    name = "productivity-module-4",
    categories = { "arrakis-crafting" },
    enabled = false,
    hidden = false,
    hide_from_player_crafting = false,
    energy_required = 30,
    ingredients = {
      { type = "item", name = "processing-unit", amount = 25 },
      { type = "item", name = "productivity-module-3", amount = 5 },
      { type = "item", name = "normal-spice", amount = 2 }
    },
    results = {
      { type = "item", name = "productivity-module-4", amount = 1 }
    },
    allow_productivity = false,
    allow_quality = true
  },

  -- Effizienzmodul 4 (nur auf Arrakis herstellbar)
  {
    type = "recipe",
    name = "efficiency-module-4",
    categories = { "arrakis-crafting" },
    enabled = false,
    hidden = false,
    hide_from_player_crafting = false,
    energy_required = 30,
    ingredients = {
      { type = "item", name = "processing-unit", amount = 20 },
      { type = "item", name = "efficiency-module-3", amount = 5 },
      { type = "item", name = "normal-spice", amount = 2 }
    },
    results = {
      { type = "item", name = "efficiency-module-4", amount = 1 }
    },
    allow_productivity = false,
    allow_quality = true
  },

  -- Qualitätsmodul 4 (nur auf Arrakis herstellbar)
  {
    type = "recipe",
    name = "quality-module-4",
    categories = { "arrakis-crafting" },
    enabled = false,
    hidden = false,
    hide_from_player_crafting = false,
    energy_required = 60,
    ingredients = {
      { type = "item", name = "processing-unit", amount = 100 },
      { type = "item", name = "quality-module-3", amount = 10 },
      { type = "item", name = "pure-spice", amount = 1 }
    },
    results = {
      { type = "item", name = "quality-module-4", amount = 1 }
    },
    allow_productivity = false,
    allow_quality = true
  },

  -- Riesiger Erzförderer (8x8)
  {
    type = "recipe",
    name = "giant-mining-drill",
    categories = giant_drill_categories,
    enabled = false,
    hidden = false,
    hide_from_player_crafting = false,
    energy_required = 30,
    ingredients = {
      { type = "item", name = "big-mining-drill", amount = 4 },
      { type = "item", name = "tungsten-plate", amount = 80 },
      { type = "item", name = "electric-engine-unit", amount = 40 },
      { type = "item", name = "processing-unit", amount = 25 },
      { type = "item", name = "pipe", amount = 40 }
    },
    results = {
      { type = "item", name = "giant-mining-drill", amount = 1 }
    }
  },

  -- Spice-Fabrik (3x3)
  {
    type = "recipe",
    name = "spice-factory",
    categories = { "crafting" },
    enabled = false,
    hidden = false,
    hide_from_player_crafting = false,
    energy_required = 10,
    ingredients = {
      { type = "item", name = "chemical-plant", amount = 2 },
      { type = "item", name = "steel-plate", amount = 40 },
      { type = "item", name = "processing-unit", amount = 15 },
      { type = "item", name = "pipe", amount = 20 }
    },
    results = {
      { type = "item", name = "spice-factory", amount = 1 }
    }
  },

  -- Wasserbrunnen (3x3)
  {
    type = "recipe",
    name = "water-well",
    categories = { "crafting" },
    enabled = false,
    hidden = false,
    hide_from_player_crafting = false,
    energy_required = 10,
    ingredients = {
      { type = "item", name = "steel-plate", amount = 30 },
      { type = "item", name = "pipe", amount = 25 },
      { type = "item", name = "electronic-circuit", amount = 15 }
    },
    results = {
      { type = "item", name = "water-well", amount = 1 }
    }
  }
}

if data.raw["fluid"]["pure-spice-fuel"] then
  table.insert(recipes_to_add, {
    type = "recipe",
    name = "spice-fuel-factory",
    categories = { "crafting" },
    enabled = false,
    hidden = false,
    hide_from_player_crafting = false,
    energy_required = 10,
    ingredients = {
      { type = "item", name = "chemical-plant", amount = 2 },
      { type = "item", name = "tungsten-plate", amount = 20 },
      { type = "item", name = "processing-unit", amount = 15 },
      { type = "item", name = "pipe", amount = 20 }
    },
    results = {
      { type = "item", name = "spice-fuel-factory", amount = 1 }
    }
  })

  table.insert(recipes_to_add, {
    type = "recipe",
    name = "pure-spice-fuel",
    categories = { "spice-fuel-crafting" },
    enabled = false,
    hidden = false,
    hide_from_player_crafting = true,
    energy_required = 2,
    ingredients = {
      { type = "item", name = "pure-spice", amount = 1 }
    },
    results = {
      { type = "fluid", name = "pure-spice-fuel", amount = 100 }
    },
    subgroup = "fluid-recipes",
    order = "z[arrakis]-c[pure-spice-fuel]",
    allow_productivity = true
  })
end

if data.raw["thruster"]["spice-thruster"] then
  table.insert(recipes_to_add, {
    type = "recipe",
    name = "spice-thruster",
    categories = thruster_categories,
    enabled = false,
    hidden = false,
    hide_from_player_crafting = false,
    energy_required = 20,
    ingredients = {
      { type = "item", name = "thruster", amount = 2 },
      { type = "item", name = "pure-spice", amount = 20 },
      { type = "item", name = "tungsten-plate", amount = 50 },
      { type = "item", name = "processing-unit", amount = 20 }
    },
    results = {
      { type = "item", name = "spice-thruster", amount = 1 }
    },
    surface_conditions = {
      {
        property = "pressure",
        min = 1200,
        max = 1200
      }
    }
  })
end

data:extend(recipes_to_add)
