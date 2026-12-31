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
	label = "Coherency Aura",
	library_label = "Coherency Aura",
	localizations = {},
	member_id = "coherency",
	mod_version = 5,
	name = "coherency",
	nodes = {
		{
			callbacks = {
				value = {
					visible = {
						conditions = {
							rows = {
								{
									join = "and",
									lhs = {
										field = "state.in_your_coherency",
										kind = "source",
										source = "player_2",
									},
									op = "true",
								},
								{
									join = "or",
									lhs = {
										field = "state.in_your_coherency",
										kind = "source",
										source = "player_3",
									},
									op = "true",
								},
								{
									join = "or",
									lhs = {
										field = "state.in_your_coherency",
										kind = "source",
										source = "player_4",
									},
									op = "true",
								},
							},
						},
						kind = "conditions",
					},
				},
			},
			id = "deco_shade",
			label = "Soft Shade",
			offset = {
				-105,
				70,
			},
			style = {
				color = {
					140,
					15,
					12,
					9,
				},
				size = {
					150,
					56,
				},
			},
			type = "rect",
			values = {
				material = "content/ui/materials/masks/gradient_radial",
			},
		},
		{
			callbacks = {
				value = {
					visible = {
						conditions = {
							rows = {
								{
									join = "and",
									lhs = {
										field = "state.in_your_coherency",
										kind = "source",
										source = "player_2",
									},
									op = "true",
								},
								{
									join = "or",
									lhs = {
										field = "state.in_your_coherency",
										kind = "source",
										source = "player_3",
									},
									op = "true",
								},
								{
									join = "or",
									lhs = {
										field = "state.in_your_coherency",
										kind = "source",
										source = "player_4",
									},
									op = "true",
								},
							},
						},
						kind = "conditions",
					},
				},
			},
			id = "deco_line_right",
			label = "Accent Line Right",
			offset = {
				-30,
				112,
			},
			style = {
				color = {
					255,
					169,
					191,
					153,
				},
				size = {
					60,
					2.25,
				},
			},
			type = "rect",
			values = {
				material = "content/ui/materials/hud/backgrounds/fade_horizontal",
			},
		},
		{
			callbacks = {
				value = {
					visible = {
						conditions = {
							rows = {
								{
									join = "and",
									lhs = {
										field = "state.in_your_coherency",
										kind = "source",
										source = "player_2",
									},
									op = "true",
								},
								{
									join = "or",
									lhs = {
										field = "state.in_your_coherency",
										kind = "source",
										source = "player_3",
									},
									op = "true",
								},
								{
									join = "or",
									lhs = {
										field = "state.in_your_coherency",
										kind = "source",
										source = "player_4",
									},
									op = "true",
								},
							},
						},
						kind = "conditions",
					},
				},
			},
			id = "deco_line_left",
			label = "Accent Line Left",
			offset = {
				-90,
				112,
			},
			style = {
				color = {
					255,
					169,
					191,
					153,
				},
				size = {
					60,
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
			callbacks = {
				value = {
					color = {
						field = "identity.slot_color",
						kind = "source",
						source = "player_2",
					},
					offset = {
						kind = "fixed",
					},
					shift = {
						body = "local n, at = 0, 0\
for k = 2, 4 do\
  local p = sources[\"player_\" .. k]\
  if p and p.state and p.state.in_your_coherency then\
    n = n + 1\
    if k == 2 then at = n end\
  end\
end\
local dx = at > 0 and (at - (n + 1) / 2) * 33 - -33 or 0\
local c = state.center\
if not c or c[1] ~= dx then\
  c = { dx, 0 }\
  state.center = c\
end\
shift = c",
						kind = "code",
					},
					text = {
						field = "identity.text_icon",
						kind = "source",
						source = "player_2",
					},
					text2 = {
						kind = "fixed",
					},
					visible = {
						conditions = {
							rows = {
								{
									join = "and",
									lhs = {
										field = "state.in_your_coherency",
										kind = "source",
										source = "player_2",
									},
									op = "true",
								},
							},
						},
						kind = "conditions",
					},
				},
			},
			id = "text_slot_2",
			label = "Slot 2",
			offset = {
				-63,
				82,
			},
			style = {
				align = "center",
				font_size = 28,
				shadow = true,
			},
			type = "text",
			values = {
				mode = "fixed",
				mode2 = "fixed",
				text = "Text",
				value_mode = "chain",
			},
		},
		{
			callbacks = {
				value = {
					color = {
						field = "identity.slot_color",
						kind = "source",
						source = "player_3",
					},
					offset = {
						kind = "fixed",
					},
					shift = {
						body = "local n, at = 0, 0\
for k = 2, 4 do\
  local p = sources[\"player_\" .. k]\
  if p and p.state and p.state.in_your_coherency then\
    n = n + 1\
    if k == 3 then at = n end\
  end\
end\
local dx = at > 0 and (at - (n + 1) / 2) * 33 - 0 or 0\
local c = state.center\
if not c or c[1] ~= dx then\
  c = { dx, 0 }\
  state.center = c\
end\
shift = c",
						kind = "code",
					},
					text = {
						field = "identity.text_icon",
						kind = "source",
						source = "player_3",
					},
					text2 = {
						kind = "fixed",
					},
					visible = {
						conditions = {
							rows = {
								{
									join = "and",
									lhs = {
										field = "state.in_your_coherency",
										kind = "source",
										source = "player_3",
									},
									op = "true",
								},
							},
						},
						kind = "conditions",
					},
				},
			},
			id = "text_slot_3",
			label = "Slot 3",
			offset = {
				-30,
				82,
			},
			style = {
				align = "center",
				font_size = 28,
				shadow = true,
			},
			type = "text",
			values = {
				mode = "fixed",
				mode2 = "fixed",
				text = "Text",
				value_mode = "chain",
			},
		},
		{
			callbacks = {
				value = {
					color = {
						field = "identity.slot_color",
						kind = "source",
						source = "player_4",
					},
					offset = {
						kind = "fixed",
					},
					shift = {
						body = "local n, at = 0, 0\
for k = 2, 4 do\
  local p = sources[\"player_\" .. k]\
  if p and p.state and p.state.in_your_coherency then\
    n = n + 1\
    if k == 4 then at = n end\
  end\
end\
local dx = at > 0 and (at - (n + 1) / 2) * 33 - 33 or 0\
local c = state.center\
if not c or c[1] ~= dx then\
  c = { dx, 0 }\
  state.center = c\
end\
shift = c",
						kind = "code",
					},
					text = {
						field = "identity.text_icon",
						kind = "source",
						source = "player_4",
					},
					text2 = {
						kind = "fixed",
					},
					visible = {
						conditions = {
							rows = {
								{
									join = "and",
									lhs = {
										field = "state.in_your_coherency",
										kind = "source",
										source = "player_4",
									},
									op = "true",
								},
							},
						},
						kind = "conditions",
					},
				},
			},
			id = "text_slot_4",
			label = "Slot 4",
			offset = {
				3,
				82,
			},
			style = {
				align = "center",
				font_size = 28,
				shadow = true,
			},
			type = "text",
			values = {
				mode = "fixed",
				mode2 = "fixed",
				text = "Text",
			},
		},
	},
	offset = {
		30,
		266,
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
								source = "player_1",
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
								source = "player_1",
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
								source = "player_1",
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
								source = "player_1",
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
	read_from = {
		offer = false,
	},
	save_name = "coherency",
	screen_anchor = "bottom",
	summary = "Shows who is in your coherency aura.",
	version = 10,
	visible = {
		conditions = {
			rows = {
				{
					join = "and",
					lhs = {
						field = "state.hogtied",
						kind = "source",
						source = "player_1",
					},
					op = "false",
				},
				{
					join = "and",
					lhs = {
						field = "state.dead",
						kind = "source",
						source = "player_1",
					},
					op = "false",
				},
			},
		},
		kind = "conditions",
	},
}