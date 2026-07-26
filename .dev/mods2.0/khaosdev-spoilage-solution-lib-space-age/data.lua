local khaoslib_item = require("__khaoslib__.prototypes.item")
local spoilage_solution_lib = require("__spoilage-solution-lib__.lib")

khaoslib_item:load("electronic-circuit")
  :set {spoil_ticks = 60 * minute}
  :commit()

spoilage_solution_lib.create_canned_perishable {
  type = "item",
  name = "electronic-circuit",
  icons = khaoslib_item.get_icons("electronic-circuit"),
  order = "e[fill-barrel]-b[canned-nauvis]-i[canned-electronic-circuit]",
  tint = util.color("1aa103"),
  default_import_location = "nauvis",
}

spoilage_solution_lib.create_frozen_perishable {
  type = "item",
  name = "electronic-circuit",
  icons = khaoslib_item.get_icons("electronic-circuit"),
  order = "b[circuits]-a[frozen-electronic-circuit]",
  subgroup = "intermediate-product",
  default_import_location = "nauvis",
  spoil_result = "electronic-circuit",
}
