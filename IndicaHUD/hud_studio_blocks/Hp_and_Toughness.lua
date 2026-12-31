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
	label = "Health & Toughness",
	library_label = "Health & Toughness",
	localizations = {},
	member_id = "hp_and_toughness",
	mod_version = 15,
	name = "hp_and_toughness",
	nodes = {
		{
			id = "deco_shade_1",
			label = "Soft Shade 1",
			offset = {
				-162,
				165,
			},
			style = {
				color = {
					50,
					15,
					12,
					9,
				},
				size = {
					230,
					41,
				},
			},
			type = "rect",
			values = {
				material = "content/ui/materials/masks/gradient_radial",
			},
		},
		{
			id = "deco_shade_2",
			label = "Soft Shade 2",
			offset = {
				-112,
				165,
			},
			style = {
				color = {
					50,
					15,
					12,
					9,
				},
				size = {
					230,
					41,
				},
			},
			type = "rect",
			values = {
				material = "content/ui/materials/masks/gradient_radial",
			},
		},
		{
			id = "deco_shade_3",
			label = "Soft Shade 3",
			offset = {
				-62,
				165,
			},
			style = {
				color = {
					50,
					15,
					12,
					9,
				},
				size = {
					230,
					41,
				},
			},
			type = "rect",
			values = {
				material = "content/ui/materials/masks/gradient_radial",
			},
		},
		{
			id = "deco_shade_4",
			label = "Soft Shade 4",
			offset = {
				-12,
				165,
			},
			style = {
				color = {
					50,
					15,
					12,
					9,
				},
				size = {
					230,
					41,
				},
			},
			type = "rect",
			values = {
				material = "content/ui/materials/masks/gradient_radial",
			},
		},
		{
			id = "rect_6",
			label = "Backing Color",
			offset = {
				-71.75,
				172.75,
			},
			style = {
				color = {
					96,
					15,
					12,
					9,
				},
				size = {
					199.5,
					26.25,
				},
			},
			type = "rect",
			values = {},
		},
		{
			callbacks = {
				value = {
					segments = {
						field = "status.wounds_max",
						kind = "source",
						source = "player_spectated",
					},
				},
			},
			id = "health_frame",
			label = "Health Segment Frame",
			offset = {
				-71.75,
				189.25,
			},
			style = {
				bg_color = {
					0,
					0,
					0,
					0,
				},
				color = {
					255,
					111,
					125,
					103,
				},
				fill_shadow_color = {
					158,
					0,
					0,
					0,
				},
				size = {
					199.5,
					9.75,
				},
				thresholds = {
					{
						color = {
							255,
							243,
							87,
							87,
						},
						pct = 0,
					},
					{
						color = {
							255,
							245,
							245,
							245,
						},
						pct = 25,
					},
				},
				transition = {
					fade_in = 0.20000000000000001,
				},
			},
			type = "progress_bar",
			values = {
				current = 100,
				max = 100,
			},
		},
		{
			callbacks = {
				value = {
					color = {
						kind = "variable",
						variable = "health_tint",
					},
					current = {
						field = "status.health_percent",
						kind = "source",
						source = "player_spectated",
					},
					max = {
						kind = "fixed",
					},
					segments = {
						field = "status.wounds_max",
						kind = "source",
						source = "player_spectated",
					},
				},
			},
			id = "health_bar",
			label = "Health Bar",
			offset = {
				-71,
				190,
			},
			style = {
				bg_color = {
					255,
					30,
					26,
					22,
				},
				color = {
					255,
					255,
					255,
					255,
				},
				fill_shadow_color = {
					158,
					0,
					0,
					0,
				},
				segment_gap = 4.5,
				size = {
					198,
					8.25,
				},
				thresholds = {
					{
						color = {
							255,
							243,
							87,
							87,
						},
						pct = 0,
					},
					{
						color = {
							255,
							245,
							245,
							245,
						},
						pct = 25,
					},
				},
				transition = {
					fade_in = 0.20000000000000001,
				},
			},
			type = "progress_bar",
			values = {
				current = 60,
				max = 100,
			},
		},
		{
			callbacks = {
				value = {
					color = {
						kind = "fixed",
					},
					current = {
						field = "status.corruption_percent",
						kind = "source",
						source = "player_spectated",
					},
					max = {
						kind = "fixed",
					},
					segments = {
						field = "status.wounds_max",
						kind = "source",
						source = "player_spectated",
					},
				},
			},
			id = "corruption_bar",
			label = "Corruption Bar",
			offset = {
				-71,
				190,
			},
			style = {
				bg_color = {
					0,
					0,
					0,
					0,
				},
				color = {
					255,
					174,
					81,
					220,
				},
				fill_shadow_color = {
					158,
					0,
					0,
					0,
				},
				orientation = "right_left",
				segment_gap = 4.5,
				size = {
					198,
					8.25,
				},
				thresholds = {
					{
						color = {
							255,
							177,
							120,
							255,
						},
						pct = 0,
					},
				},
				transition = {
					fade_in = 0.20000000000000001,
				},
			},
			type = "progress_bar",
			values = {
				current = 68,
				max = 100,
			},
		},
		{
			callbacks = {
				value = {},
			},
			id = "toughness_frame",
			label = "Toughness Frame",
			offset = {
				-71.75,
				172.75,
			},
			style = {
				bg_color = {
					0,
					0,
					0,
					0,
				},
				color = {
					255,
					92,
					126,
					142,
				},
				size = {
					199.5,
					12,
				},
			},
			type = "progress_bar",
			values = {
				current = 100,
				max = 100,
			},
		},
		{
			callbacks = {
				value = {
					color = {
						kind = "thresholds",
						thresholds = {
							list = {
								{
									color = {
										255,
										112,
										168,
										190,
									},
									pct = 0,
								},
								{
									color = {
										255,
										237,
										170,
										17,
									},
									pct = 101,
								},
							},
							mirror = {
								current = "current",
								max = "max",
							},
							scale = "percent",
						},
					},
					current = {
						field = "status.toughness_percent",
						kind = "source",
						source = "player_spectated",
					},
					max = {
						kind = "fixed",
					},
				},
			},
			id = "progress_bar_1",
			label = "Toughness Bar",
			offset = {
				-71,
				173.5,
			},
			style = {
				bg_color = {
					255,
					20,
					27,
					31,
				},
				color = {
					255,
					112,
					168,
					190,
				},
				fill_shadow_color = {
					158,
					0,
					0,
					0,
				},
				size = {
					198,
					10.5,
				},
			},
			type = "progress_bar",
			values = {
				current = 60,
				max = 100,
			},
		},
		{
			id = "deco_top_right",
			label = "Accent Line Top Right",
			offset = {
				28,
				169,
			},
			style = {
				color = {
					255,
					169,
					191,
					153,
				},
				size = {
					150,
					2.25,
				},
			},
			type = "rect",
			values = {
				material = "content/ui/materials/hud/backgrounds/fade_horizontal",
			},
		},
		{
			id = "deco_top_left",
			label = "Accent Line Top Left",
			offset = {
				-122,
				169,
			},
			style = {
				color = {
					255,
					169,
					191,
					153,
				},
				size = {
					150,
					2.25,
				},
			},
			type = "rect",
			values = {
				flip = "flip_x",
				material = "content/ui/materials/hud/backgrounds/fade_horizontal",
			},
		},
		{
			id = "deco_bottom_right",
			label = "Accent Line Bottom Right",
			offset = {
				28,
				202,
			},
			style = {
				color = {
					255,
					169,
					191,
					153,
				},
				size = {
					150,
					2.25,
				},
			},
			type = "rect",
			values = {
				material = "content/ui/materials/hud/backgrounds/fade_horizontal",
			},
		},
		{
			id = "deco_bottom_left",
			label = "Accent Line Bottom Left",
			offset = {
				-122,
				202,
			},
			style = {
				color = {
					255,
					169,
					191,
					153,
				},
				size = {
					150,
					2.25,
				},
			},
			type = "rect",
			values = {
				flip = "flip_x",
				material = "content/ui/materials/hud/backgrounds/fade_horizontal",
			},
		},
		{
			id = "deco_side_left",
			label = "Side Divider Left",
			offset = {
				-77.75,
				174.25,
			},
			style = {
				color = {
					255,
					169,
					191,
					153,
				},
				size = {
					1.5,
					24,
				},
			},
			type = "rect",
			values = {},
		},
		{
			id = "deco_side_right",
			label = "Side Divider Right",
			offset = {
				132.25,
				174.25,
			},
			style = {
				color = {
					255,
					169,
					191,
					153,
				},
				size = {
					1.5,
					24,
				},
			},
			type = "rect",
			values = {},
		},
	},
	offset = {
		-28,
		92,
	},
	opacity = {
		kind = "thresholds",
		thresholds = {
			current = {
				conditions = {
					rows = {
						{
							join = "and",
							lhs = {
								field = "device.is_equipped",
								kind = "source",
								source = "player_spectated",
							},
							op = "true",
							rhs = {
								kind = "fixed",
								value = "auspex_scanner",
							},
						},
						{
							join = "and",
							lhs = {
								field = "device.id",
								kind = "source",
								source = "player_spectated",
							},
							op = "==",
							rhs = {
								kind = "fixed",
								value = "auspex_scanner",
							},
						},
						{
							join = "or",
							lhs = {
								field = "device.is_equipped",
								kind = "source",
								source = "player_spectated",
							},
							op = "true",
							rhs = {
								kind = "fixed",
								value = "auspex_scanner",
							},
						},
						{
							join = "and",
							lhs = {
								field = "device.id",
								kind = "source",
								source = "player_spectated",
							},
							op = "==",
							rhs = {
								kind = "fixed",
								value = "scanner_map",
							},
						},
					},
				},
				kind = "conditions",
				value = true,
			},
			list = {
				{
					number = 0,
					pct = 0,
				},
				{
					number = 1,
					pct = 0,
				},
				{
					number = 0,
					pct = 0,
				},
			},
			max = {
				kind = "fixed",
				value = 100,
			},
			payload = "number",
			scale = "boolean",
		},
		value = 1,
	},
	save_name = "hp_and_toughness",
	summary = "Health, toughness, and corruption bars.",
	transition = {
		fade_in = 0.20000000000000001,
		fade_out = 0.20000000000000001,
		linger = 1,
	},
	variables = {
		{
			binding = {
				cases = {
					{
						conditions = {
							rows = {
								{
									join = "and",
									lhs = {
										field = "state.downed",
										kind = "source",
										source = "player_spectated",
									},
									op = "true",
								},
							},
						},
						value = {
							255,
							194,
							0,
							0,
						},
					},
					{
						conditions = {
							rows = {
								{
									join = "and",
									lhs = {
										field = "status.has_golden_health",
										kind = "source",
										source = "player_spectated",
									},
									op = "true",
								},
							},
						},
						value = {
							255,
							196,
							195,
							108,
						},
					},
				},
				kind = "cases",
				value = {
					255,
					236,
					224,
					198,
				},
			},
			id = "health_tint",
			label = "Health Tint",
			type = "color",
		},
		{
			binding = {
				body = "local player = Managers.player and Managers.player:local_player_safe(1)\
local unit = player and player.player_unit\
local interactor = unit and ScriptUnit.has_extension(unit, \"interactor_system\")\
local target = interactor and (interactor:target_unit() or interactor:focus_unit())\
local interactee = target and ScriptUnit.has_extension(target, \"interactee_system\")\
value = interactee ~= nil and interactee ~= false and interactee:interaction_type() == \"health_station\"",
				kind = "code",
				value = false,
			},
			id = "at_med_station",
			label = "Looking At Med Station",
			type = "bool",
			value = false,
		},
	},
	version = 10,
	visible = {
		conditions = {
			rows = {
				{
					join = "and",
					lhs = {
						field = "status.toughness_percent",
						kind = "source",
						source = "player_spectated",
						value = "",
					},
					op = "<",
					rhs = {
						kind = "fixed",
						value = 100,
					},
				},
				{
					join = "or",
					lhs = {
						field = "status.health_percent",
						kind = "source",
						source = "player_spectated",
					},
					op = "changed",
				},
				{
					join = "or",
					lhs = {
						field = "status.toughness_percent",
						kind = "source",
						source = "player_spectated",
					},
					op = ">",
					rhs = {
						kind = "fixed",
						value = 101,
					},
				},
				{
					join = "or",
					lhs = {
						field = "status.corruption_percent",
						kind = "source",
						source = "player_spectated",
					},
					op = "changed",
				},
				{
					join = "or",
					lhs = {
						field = "state.blocking",
						kind = "source",
						source = "player_spectated",
					},
					op = "true",
				},
				{
					join = "or",
					lhs = {
						field = "status.health_percent",
						kind = "source",
						source = "player_spectated",
					},
					op = "<",
					rhs = {
						kind = "fixed",
						value = 60,
					},
				},
				{
					join = "or",
					lhs = {
						field = "stimms.stimm_is_equipped",
						kind = "source",
						source = "player_spectated",
					},
					op = "true",
				},
				{
					join = "and",
					lhs = {
						field = "stimms.id",
						kind = "source",
						source = "player_spectated",
					},
					op = "==",
					rhs = {
						kind = "fixed",
						value = "syringe_corruption_pocketable",
					},
				},
				{
					join = "or",
					lhs = {
						field = "pocketables.is_equipped",
						kind = "source",
						source = "player_spectated",
					},
					op = "true",
				},
				{
					join = "and",
					lhs = {
						field = "pocketables.id",
						kind = "source",
						source = "player_spectated",
					},
					op = "==",
					rhs = {
						kind = "fixed",
						value = "medical_crate_pocketable",
					},
				},
				{
					join = "or",
					lhs = {
						kind = "variable",
						variable = "at_med_station",
					},
					op = "true",
				},
			},
		},
		kind = "conditions",
	},
}