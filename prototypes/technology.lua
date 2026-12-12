	local cannonball_tech = {
		type = "technology",
		name = "galleon-cannonball",
		icon = "__carbonellon__/graphics/cannonball1.png",
		icon_size = 199,
		prerequisites = { "military-science-pack", "logistic-science-pack", "carbonellon", "rocketry" },
		effects = {
			{ type = "unlock-recipe", recipe = "galleon-cannonball" },
		},
		unit = {
			count = 100,
			ingredients = {
				{ "automation-science-pack", 1 },
				{ "logistic-science-pack", 1 },
				{ "military-science-pack", 1 },
			},
			time = 30,
		},
	}
	if mods["galleon"] then
		cannonball_tech.localised_description = { "technology-description.galleon-cannonball-both" }
	end

data:extend({
	{
		type = "technology",
		name = "carbonellon",
		icon = "__carbonellon__/graphics/carbonellon_tech_icon.png",
		icon_size = 256,
		prerequisites = { "tungsten-carbide" },
		effects = {
			{ type = "unlock-recipe", recipe = "carbonellon" },
		},
		research_trigger = {
			type = "craft-item",
			item = "carbon",
			count = 100,
		},
	},
	cannonball_tech,
})
for i = 1, 7 do
	local tech = data.raw.technology["stronger-explosives-" .. i]
	if tech then
		table.insert(tech.effects, {
			type = "ammo-damage",
			ammo_category = "galleon-cannon",
			modifier = 0.075 * i,
		})
	end
end
