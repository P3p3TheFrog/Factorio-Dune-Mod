local function ensure_arrakis_crafting_on_surface(surface)
  if not (surface and surface.valid) then
    return
  end
  for _, ent in pairs(surface.find_entities_filtered({type = {"assembling-machine", "rocket-silo"}})) do
    if ent.valid and ent.name ~= "spice-factory" and ent.name ~= "spice-fuel-factory" and ent.name ~= "water-well" then
      local proto = ent.prototype
      if proto and proto.crafting_categories and proto.crafting_categories["crafting"] then
        local cats = {}
        local has_arrakis = false
        for cat_name, _ in pairs(proto.crafting_categories) do
          table.insert(cats, cat_name)
          if cat_name == "arrakis-crafting" then
            has_arrakis = true
          end
        end
        if not has_arrakis then
          table.insert(cats, "arrakis-crafting")
          -- Factorio 2.1: crafting_categories auf Entitäten sind auf Prototyp-Ebene definiert;
          -- auf Arrakis setzen wir bei Wasserbrunnen automatisch fixed_recipe.
        end
      end
    end
    if ent.valid and ent.name == "water-well" then
      pcall(function()
        ent.set_recipe("water-well-pumping")
        ent.recipe_locked = true
      end)
    end
  end
end

local function enforce_arrakis_only_recipes(event)
  local entity = event.entity or event.created_entity
  if not (entity and entity.valid) then
    return
  end

  if entity.name == "water-well" then
    pcall(function()
      entity.set_recipe("water-well-pumping")
      entity.recipe_locked = true
    end)
  end

  local arrakis_only_recipes = {
    ["speed-module-4"] = true,
    ["productivity-module-4"] = true,
    ["efficiency-module-4"] = true,
    ["quality-module-4"] = true
  }

  if entity.type == "assembling-machine" or entity.type == "rocket-silo" then
    local recipe = entity.get_recipe()
    if recipe and arrakis_only_recipes[recipe.name] and entity.surface.name ~= "arrakis" then
      pcall(function() entity.set_recipe(nil) end)
      if event.player_index and game.players[event.player_index] then
        game.players[event.player_index].create_local_flying_text({
          text = {"arrakis-message.modules-only-on-arrakis"},
          position = entity.position
        })
      end
    end
  end
end

local function on_recipe_changed(event)
  local entity = event.entity
  if not (entity and entity.valid) then
    return
  end
  local arrakis_only_recipes = {
    ["speed-module-4"] = true,
    ["productivity-module-4"] = true,
    ["efficiency-module-4"] = true,
    ["quality-module-4"] = true
  }
  local recipe = entity.get_recipe()
  if recipe and arrakis_only_recipes[recipe.name] and entity.surface.name ~= "arrakis" then
    pcall(function() entity.set_recipe(nil) end)
    if event.player_index and game.players[event.player_index] then
      game.players[event.player_index].create_local_flying_text({
        text = {"arrakis-message.modules-only-on-arrakis"},
        position = entity.position
      })
    end
  end
end

script.on_configuration_changed(function()
  for _, force in pairs(game.forces) do
    force.reset_technology_effects()
    local tech = force.technologies["planet-discovery-arrakis"]
    if tech and tech.researched then
      force.unlock_space_location("arrakis")
      if force.recipes["spice-factory"] then force.recipes["spice-factory"].enabled = true end
      if force.recipes["spice-refining"] then force.recipes["spice-refining"].enabled = true end
      if force.recipes["water-well"] then force.recipes["water-well"].enabled = true end
      if force.recipes["water-well-pumping"] then force.recipes["water-well-pumping"].enabled = true end
      if force.recipes["giant-mining-drill"] then force.recipes["giant-mining-drill"].enabled = true end
    end
    local mod_tech = force.technologies["arrakis-tier-4-modules"]
    if mod_tech and mod_tech.researched then
      for _, r_name in pairs({"speed-module-4", "productivity-module-4", "efficiency-module-4", "quality-module-4"}) do
        if force.recipes[r_name] then force.recipes[r_name].enabled = true end
      end
    end
    local thruster_tech = force.technologies["spice-thruster"]
    if thruster_tech and thruster_tech.researched then
      if force.recipes["spice-fuel-factory"] then force.recipes["spice-fuel-factory"].enabled = true end
      if force.recipes["pure-spice-fuel"] then force.recipes["pure-spice-fuel"].enabled = true end
      if force.recipes["spice-thruster"] then force.recipes["spice-thruster"].enabled = true end
    end
  end
  for _, surface in pairs(game.surfaces) do
    ensure_arrakis_crafting_on_surface(surface)
  end
end)

local function get_chunk_rng(seed, cx, cy)
  local mixed = ((seed % 1000000) * 73856093 + cx * 19349663 + cy * 83492791) % 2147483647
  if mixed <= 0 then
    mixed = mixed + 2147483646
  end
  return game.create_random_generator(mixed)
end

local function place_pumpable_water_pocket(surface, cx, cy)
  if not prototypes.tile["arrakis-rare-water"] then
    return
  end
  local tiles = {}
  for dx = -1, 1 do
    for dy = -1, 1 do
      local tx = cx + dx
      local ty = cy + dy
      local current = surface.get_tile(tx, ty)
      if current and current.valid and current.name ~= "arrakis-rare-water" then
        table.insert(tiles, {name = "arrakis-rare-water", position = {x = tx, y = ty}})
      end
    end
  end
  if #tiles > 0 then
    surface.set_tiles(tiles, true)
  end
end

local function on_chunk_generated(event)
  local surface = event.surface
  if not (surface and surface.valid and surface.name == "arrakis") then
    return
  end
  local area = event.area
  local seed = (surface.map_gen_settings and surface.map_gen_settings.seed) or 1

  storage.arrakis_water_spots = storage.arrakis_water_spots or {}

  if not storage.arrakis_start_water_placed
    and area.left_top.x <= 16 and area.right_bottom.x >= 16
    and area.left_top.y <= 12 and area.right_bottom.y >= 12 then
    storage.arrakis_start_water_placed = true
    place_pumpable_water_pocket(surface, 16, 12)
  end

  local chunk_x = math.floor(area.left_top.x / 32)
  local chunk_y = math.floor(area.left_top.y / 32)
  local key = tostring(chunk_x) .. ":" .. tostring(chunk_y)
  if storage.arrakis_water_spots[key] then
    return
  end
  storage.arrakis_water_spots[key] = true

  local rng = get_chunk_rng(seed, chunk_x, chunk_y)
  if rng() > 0.88 then
    local offset_x = rng(6, 25)
    local offset_y = rng(6, 25)
    place_pumpable_water_pocket(surface, area.left_top.x + offset_x, area.left_top.y + offset_y)
  end
end

local function is_connected_to_same_water_pocket(pump_a, pump_b)
  if pump_a.unit_number == pump_b.unit_number then
    return false
  end
  local dist = math.abs(pump_a.position.x - pump_b.position.x) + math.abs(pump_a.position.y - pump_b.position.y)
  return dist <= 6
end

local function on_entity_built(event)
  local entity = event.entity or event.created_entity
  if not (entity and entity.valid) then
    return
  end

  enforce_arrakis_only_recipes(event)

  if entity.surface.name ~= "arrakis" then
    return
  end
  if entity.type ~= "offshore-pump" then
    return
  end

  local nearby_pumps = entity.surface.find_entities_filtered({
    type = "offshore-pump",
    position = entity.position,
    radius = 7
  })

  for _, other in pairs(nearby_pumps) do
    if other.valid and is_connected_to_same_water_pocket(entity, other) then
      local player_index = event.player_index
      local item_stack = {name = entity.name, count = 1, quality = entity.quality}
      entity.destroy()

      if player_index and game.players[player_index] and game.players[player_index].valid then
        local player = game.players[player_index]
        player.insert(item_stack)
        player.create_local_flying_text({
          text = {"arrakis-message.max-one-pump"},
          position = entity.position
        })
      end
      return
    end
  end
end

script.on_event(defines.events.on_chunk_generated, on_chunk_generated)
script.on_event(defines.events.on_built_entity, on_entity_built)
script.on_event(defines.events.on_robot_built_entity, on_entity_built)
script.on_event(defines.events.script_raised_built, on_entity_built)
script.on_event(defines.events.script_raised_revive, on_entity_built)
script.on_event(defines.events.on_entity_settings_pasted, on_recipe_changed)
script.on_event(defines.events.on_gui_elem_changed, function(event)
  if event.element and event.element.valid and event.element.name == "recipe-selector" then
    -- handled safely via entity checks
  end
end)
