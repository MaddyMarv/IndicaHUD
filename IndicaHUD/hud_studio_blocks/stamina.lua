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
	label = "Stamina",
	library_label = "Stamina",
	localizations = {},
	member_id = "stamina",
	mod_version = 7,
	name = "stamina",
	nodes = {
		{
			id = "shade_1",
			label = "Soft Shade 1",
			offset = {
				-175,
				202,
			},
			style = {
				color = {
					45,
					15,
					12,
					9,
				},
				size = {
					230,
					28,
				},
			},
			type = "rect",
			values = {
				material = "content/ui/materials/masks/gradient_radial",
			},
		},
		{
			id = "shade_2",
			label = "Soft Shade 2",
			offset = {
				-115,
				202,
			},
			style = {
				color = {
					45,
					15,
					12,
					9,
				},
				size = {
					230,
					28,
				},
			},
			type = "rect",
			values = {
				material = "content/ui/materials/masks/gradient_radial",
			},
		},
		{
			id = "shade_3",
			label = "Soft Shade 3",
			offset = {
				-55,
				202,
			},
			style = {
				color = {
					45,
					15,
					12,
					9,
				},
				size = {
					230,
					28,
				},
			},
			type = "rect",
			values = {
				material = "content/ui/materials/masks/gradient_radial",
			},
		},
		{
			callbacks = {
				value = {},
			},
			id = "stamina_frame",
			label = "Stamina Frame",
			offset = {
				-99.75,
				212.25,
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
				segment_gap = 2,
				size = {
					199.5,
					7.5,
				},
			},
			type = "progress_bar",
			values = {
				current = 100,
				max = 100,
				segments = 4,
			},
		},
		{
			callbacks = {
				value = {
					current = {
						field = "status.stamina_percent",
						kind = "source",
						source = "player_spectated",
					},
				},
			},
			id = "stamina",
			label = "Stamina",
			offset = {
				-99,
				213,
			},
			style = {
				bg_color = {
					255,
					24,
					28,
					22,
				},
				color = {
					255,
					216,
					229,
					207,
				},
				ghost_color = {
					110,
					216,
					229,
					207,
				},
				segment_gap = 3.5,
				size = {
					198,
					6,
				},
			},
			type = "progress_bar",
			values = {
				current = 100,
				max = 100,
				segments = 4,
			},
		},
		{
			callbacks = {
				value = {
					color = {
						body = "local f = state.f or 0\
local a = state.a and state.c1 or state.c2\
if not a then state.c1 = { 255, 98, 160, 92 } state.c2 = { 255, 98, 160, 92 } a = state.c1 end\
state.a = a ~= state.c1\
a[2] = 98 + 116 * f a[3] = 170 - 100 * f a[4] = 92 - 34 * f\
color = a",
						kind = "code",
					},
					current = {
						body = "local f = 0\
local unit = unit_from_player_slot(0)\
local data = unit and ScriptUnit.has_extension(unit, \"unit_data_system\")\
local stam = data and data:read_component(\"stamina\")\
local arch = data and data:archetype()\
if stam and stam.last_drain_time and arch and arch.stamina then\
  local buffs = ScriptUnit.has_extension(unit, \"buff_system\")\
  local stats = buffs and buffs:stat_buffs()\
  local delay = arch.stamina.regeneration_delay + (stats and stats.stamina_regeneration_delay or 0)\
  local passed = Managers.time:time(\"gameplay\") - stam.last_drain_time\
  local sprint = data:read_component(\"sprint_character_state\")\
  if stam.current_fraction < 1 and sprint and sprint.is_sprinting then\
    f = 1\
  elseif delay > 0 and passed < delay then\
    f = math.max(0, math.min(1, 1 - passed / delay))\
  end\
end\
state.f = f\
current = f * 100",
						kind = "code",
					},
				},
			},
			id = "stamina_recovery",
			label = "Stamina Recovery",
			offset = {
				-99.75,
				221.25,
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
					98,
					160,
					92,
				},
				size = {
					199.5,
					2.25,
				},
			},
			type = "progress_bar",
			values = {
				current = 100,
				max = 100,
				segments = 1,
			},
		},
		{
			callbacks = {
				value = {
					color = {
						kind = "variable",
						variable = "stamina_tint",
					},
					text = {
						field = "status.stamina_percent",
						kind = "source",
						source = "player_spectated",
					},
				},
			},
			id = "stamina_text",
			label = "Stamina Percent",
			offset = {
				-170.25,
				207,
			},
			style = {
				align = "center_right",
				font_size = 18,
				font_type = "proxima_nova_bold",
				shadow = true,
				size = {
					60,
					18,
				},
			},
			type = "text",
			values = {
				mode = "fixed",
				text = "100",
				text2 = "%",
				value_mode = "chain",
			},
		},
		{
			id = "side_left",
			label = "Side Divider Left",
			offset = {
				-105.75,
				210.75,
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
					13.5,
				},
			},
			type = "rect",
			values = {},
		},
		{
			id = "side_right",
			label = "Side Divider Right",
			offset = {
				104.25,
				210.75,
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
					13.5,
				},
			},
			type = "rect",
			values = {},
		},
		{
			callbacks = {
				value = {
					color = {
						kind = "thresholds",
						thresholds = {
							current = {
								field = "status.dodges",
								kind = "source",
								source = "player_spectated",
								value = 0,
							},
							list = {
								{
									color = {
										255,
										249,
										69,
										69,
									},
									pct = -1,
								},
								{
									color = {
										255,
										227,
										144,
										5,
									},
									pct = 0,
								},
								{
									color = {
										255,
										236,
										224,
										198,
									},
									pct = 1,
								},
							},
							max = {
								field = "status.dodges_max",
								kind = "source",
								source = "player_spectated",
								value = 100,
							},
							payload = "color",
							scale = "number",
						},
					},
					text = {
						field = "status.dodges",
						kind = "source",
						source = "player_spectated",
					},
					text3 = {
						field = "status.dodges_max",
						kind = "source",
						source = "player_spectated",
					},
					visible = {
						conditions = {
							rows = {
								{
									join = "and",
									lhs = {
										field = "status.dodges",
										kind = "source",
										source = "player_spectated",
									},
									negate = true,
									op = "==",
									rhs = {
										field = "status.dodges_max",
										kind = "source",
										source = "player_spectated",
									},
								},
								{
									join = "and",
									lhs = {
										field = "status.dodges_max",
										kind = "source",
										source = "player_spectated",
									},
									op = "<",
									rhs = {
										kind = "fixed",
										value = 13,
									},
								},
							},
						},
						kind = "conditions",
					},
				},
			},
			id = "dodge",
			label = "Dodge Count",
			offset = {
				110.25,
				207,
			},
			style = {
				align = "center_left",
				font_size = 18,
				font_type = "proxima_nova_bold",
				shadow = true,
				size = {
					60,
					18,
				},
			},
			type = "text",
			values = {
				mode = "fixed",
				mode3 = "fixed",
				text = "Text",
				text2 = "/",
				value_mode = "chain",
			},
		},
	},
	offset = {
		0,
		0,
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
				value = false,
			},
			list = {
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
	save_name = "stamina",
	summary = "Stamina bar with percentage.",
	transition = {
		fade_in = 0.10000000000000001,
		fade_out = 0.59999999999999998,
		linger = 2.5,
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
										field = "status.stamina_percent",
										kind = "source",
										source = "player_spectated",
									},
									op = "<",
									rhs = {
										kind = "fixed",
										value = 1,
									},
								},
							},
						},
						value = {
							255,
							249,
							69,
							69,
						},
					},
				},
				kind = "cases",
				value = {
					255,
					216,
					229,
					207,
				},
			},
			id = "stamina_tint",
			label = "Stamina Tint",
			type = "color",
		},
	},
	version = 10,
	visible = {
		conditions = {
			rows = {
				{
					join = "and",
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
						field = "state.sprinting",
						kind = "source",
						source = "player_spectated",
					},
					op = "true",
				},
				{
					join = "or",
					lhs = {
						field = "status.stamina_percent",
						kind = "source",
						source = "player_spectated",
					},
					op = "<",
					rhs = {
						kind = "fixed",
						value = 99.900000000000006,
					},
				},
				{
					join = "or",
					lhs = {
						field = "status.dodge_refresh_percent",
						kind = "source",
						source = "player_spectated",
					},
					op = "<",
					rhs = {
						kind = "fixed",
						value = 99.900000000000006,
					},
				},
				{
					join = "or",
					lhs = {
						field = "state.dodging",
						kind = "source",
						source = "player_spectated",
					},
					op = "true",
				},
			},
		},
		kind = "conditions",
	},
}