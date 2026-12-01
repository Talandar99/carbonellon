if mods["space-age"] and not data.raw["surface-property"]["sea_hostility_level"] then
	data:extend({
		{
			type = "surface-property",
			name = "sea_hostility_level",
			default_value = 0,
		},
	})
end
