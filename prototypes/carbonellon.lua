local carbonellon = table.deepcopy(data.raw["car"]["car"])

carbonellon.name = "carbonellon"
carbonellon.icon = "__carbonellon__/graphics/carbonellon_icon.png"
carbonellon.icon_size = 64
carbonellon.collision_mask = { layers = { ground_tile = true, train = true, car = true, is_object = true } }

carbonellon.collision_box = { { -1.2, -2.2 }, { 1.2, 4.2 } }
carbonellon.selection_box = { { -1.2, -0.2 }, { 1.2, 6.2 } }
carbonellon.localised_description = { "entity-description.carbonellon" }
carbonellon.selection_priority = 60
carbonellon.max_health = 1500
carbonellon.weight = 1000
carbonellon.braking_force = 300
--carbonellon.friction = 0.002
--carbonellon.friction = 0.03
--carbonellon.friction_force = 0.01
carbonellon.friction_force = 0.015
carbonellon.terrain_friction_modifier = 0.2
carbonellon.minable = { mining_time = 1, result = "carbonellon" }
carbonellon.rotation_speed = 0.010
carbonellon.inventory_size = 40
carbonellon.energy_source = { type = "void" }
if mods["space-age"] then
	carbonellon.surface_conditions =
	{
		{
			property = "gravity",
			min = 1
		},
		{
			property = "sea_hostility_level",
			min = 5
		}
	}
end
carbonellon.guns = {
	"carbonellon-cannon-gun",
}
carbonellon.allow_remote_driving = true

carbonellon.working_sound = {
	sound = {
		filename = "__carbonellon__/Sound/ship-sailing.ogg",
		volume = 0.7,
		min_speed = 0.6,
		max_speed = 0.9,
	},
	activate_sound = {
		filename = "__carbonellon__/Sound/ship-start.ogg",
		volume = 1,
		speed = 0.6,
	},
	deactivate_sound = {
		filename = "__carbonellon__/Sound/ship-start.ogg",
		volume = 1,
		speed = 0.6,
	},
	match_speed_to_activity = true,
}

carbonellon.stop_trigger = {
	{
		type = "play-sound",
		sound = { filename = "__carbonellon__/Sound/ship-start.ogg", volume = 0.5 },
	},
}

carbonellon.animation = {
	layers = {
		{
			priority = "low",
			direction_count = 128,
			width = 1002,
			height = 1002,
			stripes = {
				{
					filename = "__carbonellon__/graphics/newRend_0.png",
					width_in_frames = 8,
					height_in_frames = 8,
				},
				{
					filename = "__carbonellon__/graphics/newRend_1.png",
					width_in_frames = 8,
					height_in_frames = 8,
				},
			},
			shift = util.by_pixel(0, 0),
			scale = 1,
			max_advance = 0.2,
		},
	},
}

carbonellon.turret_animation = nil
carbonellon.light_animation = nil
carbonellon.corpse = nil

data.extend({ carbonellon })

data:extend({

	{
		type = "item-with-entity-data",
		name = "carbonellon",
		icon = "__carbonellon__/graphics/carbonellon_icon.png",
		icon_size = 64,
		subgroup = "transport",
		order = "a[water-system]-f[carbonellon]",
		place_result = "carbonellon",
		stack_size = 5,
	},
})
