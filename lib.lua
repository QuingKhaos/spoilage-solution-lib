local khaoslib_item = require("__khaoslib__.prototypes.item")
local khaoslib_recipe = require("__khaoslib__.prototypes.recipe")
local util = require("util")

--- @class SpoilageSolutionLib
local spoilage_solution_lib = {}

--- @diagnostic disable: assign-type-mismatch

--- @class SpoilageSolutionLib.Config
--- @field public canned_modifier integer The multiplier for canned items.
--- @field public frozen_modifier integer The multiplier for frozen items.
--- @field public freeze_stops boolean Whether freezing stops spoilage or not.
--- @field public MAX_TICKS integer The maximum number of ticks for spoilage.
spoilage_solution_lib.config = {
  canned_modifier = settings.startup["canned-modifier"].value,
  frozen_modifier = settings.startup["frozen-modifier"].value,
  freeze_stops = settings.startup["freeze-stops-spoilage"].value,
  MAX_TICKS = 4104000000,
}

--- @diagnostic enable: assign-type-mismatch

--- @class SpoilageSolutionLib.CannedPerishableDefinition
--- @field public type string The type of the perishable item to can.
--- @field public name string The name of the perishable item to can.
--- @field public icons data.IconData[] The icons of the perishable item to can.
--- @field public order data.Order The order of the canned perishable item.
--- @field public tint data.Color The tint to apply to the barrel.
--- @field public default_import_location data.SpaceLocationID The default import location for the canned perishable item.
--- @field public spoil_result data.ItemID? The item to produce when the canned perishable item spoils. Defaults to "canned-spoilage".
--- @field public spoil_to_trigger_result data.SpoilToTriggerResult? The trigger result to produce when the canned perishable item spoils. Defaults to nil.
--- @field public no_spoilage boolean? Whether the canned perishable item should spoil or not. Defaults to false.

--- @class SpoilageSolutionLib.FrozenPerishableDefinition
--- @field public type string The type of the perishable item to freeze.
--- @field public name string The name of the perishable item to freeze.
--- @field public icons data.IconData[] The icons of the perishable item to freeze.
--- @field public order data.Order The order of the frozen perishable item.
--- @field public subgroup data.ItemSubGroupID The subgroups to place the frozen perishable item in.
--- @field public default_import_location data.SpaceLocationID The default import location for the frozen perishable item.
--- @field public spoil_result data.ItemID? The item to produce when the frozen perishable item spoils. Defaults to "spoilage".
--- @field public spoil_to_trigger_result data.SpoilToTriggerResult? The trigger result to produce when the frozen perishable item spoils. Defaults to nil.
--- @field public no_spoilage boolean? Whether the frozen perishable item should spoil or not. Defaults to false.

--- Build the layered icons for a canned perishable.
--- @param icons data.IconData[] The icons of the perishable item to can.
--- @param tint data.Color Tint to apply to the barrel.
--- @return data.IconData[] icons The layered icons for the canned perishable item.
function spoilage_solution_lib.build_canned_icons(icons, tint)
  local result = {
    {icon = "__base__/graphics/icons/fluid/barreling/barrel-fill.png", icon_size = 64},
    {icon = "__base__/graphics/icons/fluid/barreling/barrel-fill-side-mask.png", icon_size = 64, tint = tint},
    {icon = "__base__/graphics/icons/fluid/barreling/barrel-fill-top-mask.png", icon_size = 64, tint = tint},
  }

  for i = 1, #icons do
    local icon = table.deepcopy(icons[i])
    icon.scale = ((icon.scale == nil) and (0.5 * defines.default_icon_size / (icon.icon_size or defines.default_icon_size)) or icon.scale) * 0.5
    icon.shift = util.mul_shift(icon.shift, 0.5)
    icon.shift = util.add_shift(icon.shift, {-8, -8})
    icon.draw_background = true
    table.insert(result, icon)
  end

  return result
end

--- Build the layered icons for uncanning perishable.
--- @param icons data.IconData[] The icons of the perishable item to uncan.
--- @param tint data.Color Tint to apply to the barrel.
--- @return data.IconData[] icons The layered icons for the uncanning perishable.
function spoilage_solution_lib.build_uncanning_icons(icons, tint)
  local result = {
    {icon = "__base__/graphics/icons/fluid/barreling/barrel-empty.png", icon_size = 64},
    {icon = "__base__/graphics/icons/fluid/barreling/barrel-empty-side-mask.png", icon_size = 64, tint = tint},
    {icon = "__base__/graphics/icons/fluid/barreling/barrel-empty-top-mask.png", icon_size = 64, tint = tint},
  }

  for i = 1, #icons do
    local icon = table.deepcopy(icons[i])
    icon.scale = ((icon.scale == nil) and (0.5 * defines.default_icon_size / (icon.icon_size or defines.default_icon_size)) or icon.scale) * 0.5
    icon.shift = util.mul_shift(icon.shift, 0.5)
    icon.shift = util.add_shift(icon.shift, {8, 8})
    icon.draw_background = true
    table.insert(result, icon)
  end

  return result
end

--- Build the layered icons for a frozen perishable.
--- @param icons data.IconData[] The icons of the perishable item to freeze.
--- @return data.IconData[] icons The layered icons for the frozen perishable item.
function spoilage_solution_lib.build_frozen_icons(icons)
  local result = {
    {icon = "__space-age__/graphics/icons/ice.png", icon_size = 64},
  }

  for i = 1, #icons do
    local icon = table.deepcopy(icons[i])
    icon.scale = ((icon.scale == nil) and (0.5 * defines.default_icon_size / (icon.icon_size or defines.default_icon_size)) or icon.scale) * 0.8
    icon.shift = util.mul_shift(icon.shift, 0.8)
    table.insert(result, icon)
  end

  table.insert(result, {icon = "__spoilage-solution-lib__/graphics/icons/ice-top.png", icon_size = 64})

  return result
end

--- Build the layered icons for freezing a perishable.
--- @param icons data.IconData[] The icons of the perishable item to freeze.
--- @return data.IconData[] icons The layered icons for the frozen perishable item.
function spoilage_solution_lib.build_freezing_icons(icons)
  local result = {
    {icon = "__spoilage-solution-lib__/graphics/icons/ice-half.png", icon_size = 64},
  }

  for i = 1, #icons do
    local icon = table.deepcopy(icons[i])
    icon.scale = ((icon.scale == nil) and (0.5 * defines.default_icon_size / (icon.icon_size or defines.default_icon_size)) or icon.scale) * 0.8
    icon.shift = util.mul_shift(icon.shift, 0.8)
    table.insert(result, icon)
  end

  table.insert(result, {icon = "__spoilage-solution-lib__/graphics/icons/ice-half-open.png", icon_size = 64})
  table.insert(result, {icon = "__spoilage-solution-lib__/graphics/icons/freeze.png", icon_size = 64, scale = 0.2, shift = {12, -12}})

  return result
end

--- Build the layered icons for unfreezing a perishable.
--- @param icons data.IconData[] The icons of the perishable item to unfreeze.
--- @return data.IconData[] icons The layered icons for the unfrozen perishable item.
function spoilage_solution_lib.build_unfreezing_icons(icons)
  local result = {
    {icon = "__space-age__/graphics/icons/ice.png", icon_size = 64},
  }

  for i = 1, #icons do
    local icon = table.deepcopy(icons[i])
    icon.scale = ((icon.scale == nil) and (0.5 * defines.default_icon_size / (icon.icon_size or defines.default_icon_size)) or icon.scale) * 0.8
    icon.shift = util.mul_shift(icon.shift, 0.8)
    table.insert(result, icon)
  end

  table.insert(result, {icon = "__spoilage-solution-lib__/graphics/icons/ice-top.png", icon_size = 64})
  table.insert(result, {icon = "__spoilage-solution-lib__/graphics/icons/unfreeze.png", icon_size = 64, scale = 0.2, shift = {12, -12}})

  return result
end

--- @param def SpoilageSolutionLib.CannedPerishableDefinition
function spoilage_solution_lib.create_canned_item(def)
  local item = khaoslib_item:load {
    type = "item",
    name = "canned-" .. def.name,
    subgroup = "fill-barrel",
    order = def.order,
    stack_size = 10,
    weight = 1 / 100 * tons,
    default_import_location = def.default_import_location,
  } :set_icons(spoilage_solution_lib.build_canned_icons(def.icons, def.tint))

  if not def.no_spoilage then
    item:set {spoil_ticks = math.min(data.raw[def.type][def.name].spoil_ticks * spoilage_solution_lib.config.canned_modifier, spoilage_solution_lib.config.MAX_TICKS)}
    if def.spoil_to_trigger_result then
      item:set {spoil_to_trigger_result = def.spoil_to_trigger_result}
    else
      item:set {spoil_result = def.spoil_result or "canned-spoilage"}
    end
  end

  item:commit()
end

--- @param def SpoilageSolutionLib.CannedPerishableDefinition
function spoilage_solution_lib.create_canning_recipe(def)
  khaoslib_recipe:load {
    type = "recipe",
    name = "conservate-" .. def.name,
    subgroup = "intermediate-recipe",
    order = "b",
    enabled = false,
    energy_required = 1.25,
    allow_decomposition = false,
    allow_quality = false,
  } :set_ingredients {
    {type = "item", name = def.name, amount = 5},
    {type = "item", name = "barrel", amount = 1},
    {type = "fluid", name = "canning_fluid", amount = 5},
  } :set_results {
    {type = "item", name = "canned-" .. def.name, amount = 1, ignored_by_productivity = 1},
  } :set_categories {"crafting-with-fluid"}
    :set_icons(spoilage_solution_lib.build_canned_icons(def.icons, def.tint))
    :add_unlock("canning")
    :commit()
end

--- @param def SpoilageSolutionLib.CannedPerishableDefinition
function spoilage_solution_lib.create_uncanning_recipe(def)
  khaoslib_recipe:load {
    type = "recipe",
    name = "deconservate-" .. def.name,
    subgroup = "intermediate-recipe",
    order = "b",
    enabled = false,
    energy_required = 1.25,
    allow_decomposition = false,
    allow_quality = false,
  } :set_ingredients {
    {type = "item", name = "canned-" .. def.name, amount = 1},
  } :set_results {
    {type = "item", name = def.name, amount = 5, ignored_by_productivity = 5},
	  {type = "item", name = "barrel", amount = 1, ignored_by_productivity = 1},
  } :set_categories {"advanced-crafting"}
    :set_icons(spoilage_solution_lib.build_uncanning_icons(def.icons, def.tint))
    :add_unlock("canning")
    :commit()
end

--- @param def SpoilageSolutionLib.FrozenPerishableDefinition
function spoilage_solution_lib.create_frozen_item(def)
  local item = khaoslib_item:load {
    type = "item",
    name = "frozen-" .. def.name,
    subgroup = def.subgroup,
    order = def.order,
    stack_size = 25,
    weight = 1 / 500 * tons,
    default_import_location = def.default_import_location,
  } :set_icons(spoilage_solution_lib.build_frozen_icons(def.icons))

  if not def.no_spoilage then
    item:set {spoil_ticks = spoilage_solution_lib.config.freeze_stops and 0 or math.min(data.raw[def.type][def.name].spoil_ticks * spoilage_solution_lib.config.frozen_modifier, spoilage_solution_lib.config.MAX_TICKS)}
    if def.spoil_to_trigger_result then
      item:set {spoil_to_trigger_result = def.spoil_to_trigger_result}
    else
      item:set {spoil_result = def.spoil_result or "spoilage"}
    end
  end

  item:commit()
end

--- @param def SpoilageSolutionLib.FrozenPerishableDefinition
function spoilage_solution_lib.create_freezing_recipe(def)
  khaoslib_recipe:load {
    type = "recipe",
    name = "freeze-" .. def.name,
    subgroup = "intermediate-recipe",
    order = "c",
    enabled = false,
    energy_required = 0.5,
    allow_decomposition = false,
    allow_quality = false,
  } :set_ingredients {
    {type = "item", name = def.name, amount = 1},
    {type = "fluid", name = "canning_fluid", amount = 5},
    {type = "fluid", name = "fluoroketone-cold", amount = 10},
  } :set_results {
    {type = "item", name = "frozen-" .. def.name, amount = 1, ignored_by_productivity = 1},
    {type = "fluid", name = "fluoroketone-hot", amount = 10, ignored_by_productivity = 10},
  } :set_categories {"cryogenics"}
    :set_icons(spoilage_solution_lib.build_freezing_icons(def.icons))
    :add_unlock("freezing")
    :commit()
end

--- @param def SpoilageSolutionLib.FrozenPerishableDefinition
function spoilage_solution_lib.create_unfreezing_recipe(def)
  khaoslib_recipe:load {
    type = "recipe",
    name = "unfreeze-" .. def.name,
    subgroup = "intermediate-recipe",
    order = "c",
    enabled = false,
    energy_required = 0.5,
    allow_decomposition = false,
    allow_quality = false,
  } :set_ingredients {
    {type = "item", name = "frozen-" .. def.name, amount = 1},
  } :set_results {
    {type = "item", name = def.name, amount = 1, ignored_by_productivity = 1},
  } :set_categories {"cryogenics"}
    :set_icons(spoilage_solution_lib.build_unfreezing_icons(def.icons))
    :add_unlock("freezing")
    :commit()
end

--- Create canned perishable prototypes based on the provided definition.
--- @param def SpoilageSolutionLib.CannedPerishableDefinition
function spoilage_solution_lib.create_canned_perishable(def)
  if not data.raw[def.type][def.name] then
    error("Perishable not found: " .. def.type .. "/" .. def.name, 2)
  end

  spoilage_solution_lib.create_canned_item(def)
  spoilage_solution_lib.create_canning_recipe(def)
  spoilage_solution_lib.create_uncanning_recipe(def)
end

--- Create frozen perishable prototypes based on the provided definition.
--- @param def SpoilageSolutionLib.FrozenPerishableDefinition
function spoilage_solution_lib.create_frozen_perishable(def)
  if not data.raw[def.type][def.name] then
    error("Perishable not found: " .. def.type .. "/" .. def.name, 2)
  end

  spoilage_solution_lib.create_frozen_item(def)
  spoilage_solution_lib.create_freezing_recipe(def)
  spoilage_solution_lib.create_unfreezing_recipe(def)
end

return spoilage_solution_lib
