data:extend({
	{
		type = "recipe",
		name = "carbonellon-cannonball",
		categories = { "advanced-crafting" },
		enabled = false,
		energy_required = 5,
		ingredients = {
			{ type = "item", name = "iron-plate", amount = 20 },
			{ type = "item", name = "coal", amount = 5 },
		},
		results = {
			{ type = "item", name = "carbonellon-cannonball", amount = 1 },
		},
	},
	{
		type = "recipe",
		name = "carbonellon",
		enabled = false,
		energy_required = 10,
		ingredients = {
			{ type = "item", name = "carbon", amount = 100 },
		},
		results = {
			{ type = "item", name = "carbonellon", amount = 1 },
		},
	},
})
