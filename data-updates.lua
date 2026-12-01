data:extend({
	--registering ships can fail because of wrong entity order.
	{
		type = "mod-data",
		name = "01-carbonellon-ship-definition",
		data_type = "cargo-ships.ship-definition",
		data = {
			name = "carbonellon_rail",
			engine = "carbonellon_engine",
			engine_scale = 0.6,
			engine_at_front = true,
		},
	},
	{
		type = "mod-data",
		name = "02-carbonellon-boat-definition",
		data_type = "cargo-ships.boat-definition",
		data = {
			name = "carbonellon",
			rail_version = "carbonellon_rail",
		},
	},
})

if mods["space-age"] and not mods["galleon"] then
	data.raw["planet"]["vulcanus"].surface_properties["sea_hostility_level"] = 10
	data.raw["planet"]["aquilo"].surface_properties["sea_hostility_level"] = 7
end
