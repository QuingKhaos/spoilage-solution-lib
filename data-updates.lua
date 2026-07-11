local khaoslib_item = require("__khaoslib__.prototypes.item")
local khaoslib_recipe = require("__khaoslib__.prototypes.recipe")
local spoilage_solution_lib = require("__spoilage-solution-lib__.lib")
local util = require("util")

local yumako_tint = util.color("f72124")
local canned_yumako = spoilage_solution_lib.build_canned_icons({
  {icon = "__space-age__/graphics/icons/yumako.png", icon_size = 64},
}, yumako_tint)

khaoslib_item:load("canned-yumako"):set_icons(canned_yumako):commit()
khaoslib_recipe:load("conservate-yumako"):set_icons(canned_yumako):commit()
khaoslib_recipe:load("deconservate-yumako"):set_icons(spoilage_solution_lib.build_uncanning_icons({
  {icon = "__space-age__/graphics/icons/yumako.png", icon_size = 64},
}, yumako_tint)):commit()

local jellynut_tint = util.color("d784df")
local canned_jellynut = spoilage_solution_lib.build_canned_icons({
  {icon = "__space-age__/graphics/icons/jellynut.png", icon_size = 64},
}, jellynut_tint)

khaoslib_item:load("canned-jellynut"):set_icons(canned_jellynut):commit()
khaoslib_recipe:load("conservate-jellynut"):set_icons(canned_jellynut):commit()
khaoslib_recipe:load("deconservate-jellynut"):set_icons(spoilage_solution_lib.build_uncanning_icons({
  {icon = "__space-age__/graphics/icons/jellynut.png", icon_size = 64},
}, jellynut_tint)):commit()

local bioflux_tint = util.color("fa8033")
local canned_bioflux = spoilage_solution_lib.build_canned_icons({
  {icon = "__space-age__/graphics/icons/bioflux.png", icon_size = 64},
}, bioflux_tint)

khaoslib_item:load("canned-bioflux"):set_icons(canned_bioflux):commit()
khaoslib_recipe:load("conservate-bioflux"):set_icons(canned_bioflux):commit()
khaoslib_recipe:load("deconservate-bioflux"):set_icons(spoilage_solution_lib.build_uncanning_icons({
  {icon = "__space-age__/graphics/icons/bioflux.png", icon_size = 64},
}, bioflux_tint)):commit()

local agricultural_science_pack_tint = util.color("c0d907")
local canned_agricultural_science_pack = spoilage_solution_lib.build_canned_icons({
  {icon = "__space-age__/graphics/icons/agricultural-science-pack.png", icon_size = 64},
}, agricultural_science_pack_tint)

khaoslib_item:load("canned-agricultural-science-pack"):set_icons(canned_agricultural_science_pack):commit()
khaoslib_recipe:load("conservate-agricultural-science-pack"):set_icons(canned_agricultural_science_pack):commit()
khaoslib_recipe:load("deconservate-agricultural-science-pack"):set_icons(spoilage_solution_lib.build_uncanning_icons({
  {icon = "__space-age__/graphics/icons/agricultural-science-pack.png", icon_size = 64},
}, agricultural_science_pack_tint)):commit()

local spoilage_tint = util.color("676c42")
local canned_spoilage = spoilage_solution_lib.build_canned_icons({
  {icon = "__space-age__/graphics/icons/spoilage.png", icon_size = 64},
}, spoilage_tint)

khaoslib_item:load("canned-spoilage"):set_icons(canned_spoilage):commit()
khaoslib_recipe:load("deconservate-spoilage"):set_icons(spoilage_solution_lib.build_uncanning_icons({
  {icon = "__space-age__/graphics/icons/spoilage.png", icon_size = 64},
}, spoilage_tint)):commit()

local frozen_items = {
  "yumako",
  "jellynut",
  "bioflux",
  "agricultural-science-pack",
  "pentapod-egg",
  "biter-egg",
}

for _, item in pairs(frozen_items) do
  local frozen_item = "frozen-" .. item
  local freeze_recipe = "freeze-" .. item
  local unfreeze_recipe = "unfreeze-" .. item

  if khaoslib_item.exists(frozen_item) then
    khaoslib_item:load(frozen_item):set_icons(spoilage_solution_lib.build_frozen_icons({
      {icon = "__space-age__/graphics/icons/" .. item .. ".png", icon_size = 64},
    })):commit()
  end

  if khaoslib_recipe.exists(freeze_recipe) then
    khaoslib_recipe:load(freeze_recipe):set_icons(spoilage_solution_lib.build_freezing_icons({
      {icon = "__space-age__/graphics/icons/" .. item .. ".png", icon_size = 64},
    })):commit()
  end

  if khaoslib_recipe.exists(unfreeze_recipe) then
    khaoslib_recipe:load(unfreeze_recipe):set_icons(spoilage_solution_lib.build_unfreezing_icons({
      {icon = "__space-age__/graphics/icons/" .. item .. ".png", icon_size = 64},
    })):commit()
  end
end
