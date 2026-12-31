return {
	design_aspect = 1.7777777777777777,
	design_hud_scale = 1,
	design_resolution = {
		2560,
		1440,
	},
	gamemodes = {
		expedition = true,
		meatgrinder = true,
		mission = true,
	},
	grid_cols = 0,
	grid_rows = 0,
	label = "Clock",
	library_label = "Clock",
	localizations = {},
	member_id = "clock",
	mod_version = 4,
	name = "clock",
	nodes = {
		{
			callbacks = {
				value = {
					text = {
						body = "local m = get_mod(\"IndicaHUD\")\
text = m and m.clock_text and m.clock_text() or \"\"",
						kind = "code",
					},
				},
			},
			id = "clock_text",
			label = "Clock Text",
			offset = {
				816.75,
				-519,
			},
			style = {
				align = "right",
				color = {
					255,
					169,
					191,
					153,
				},
				font_size = 15,
				font_type = "mono_tide_bold",
				shadow = true,
				size = {
					114,
					16.5,
				},
			},
			type = "text",
			values = {
				mode = "fixed",
				text = "12:00 PM",
			},
		},
		{
			id = "clock_line",
			label = "Clock Line",
			offset = {
				816.75,
				-498,
			},
			style = {
				color = {
					255,
					169,
					191,
					153,
				},
				size = {
					120,
					2.25,
				},
			},
			type = "rect",
			values = {
				flip = "flip_x",
				material = "content/ui/materials/hud/backgrounds/fade_horizontal",
			},
		},
	},
	offset = {
		0,
		0,
	},
	save_name = "clock",
	screen_anchor = "top_right",
	summary = "Your computer's time in 12-hour format.",
	version = 10,
}