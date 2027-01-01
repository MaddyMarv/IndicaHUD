return {
	design_aspect = 1.7777777777777777,
	design_hud_scale = 1,
	design_resolution = {
		2560,
		1440,
	},
	gamemodes = {
		meatgrinder = true,
		mourningstar = true,
	},
	grid_cols = 0,
	grid_rows = 0,
	label = "Hub Teammate",
	library_label = "Hub Teammate",
	localizations = {},
	member_id = "player_hub",
	mod_version = 25,
	name = "player_hub",
	nodes = {
		{
			id = "shade_1",
			label = "Soft Shade 1",
			offset = {
				-990,
				180,
			},
			style = {
				color = {
					150,
					15,
					12,
					9,
				},
				size = {
					240,
					176,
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
				-957.5,
				180,
			},
			style = {
				color = {
					150,
					15,
					12,
					9,
				},
				size = {
					240,
					176,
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
				-925,
				180,
			},
			style = {
				color = {
					150,
					15,
					12,
					9,
				},
				size = {
					240,
					176,
				},
			},
			type = "rect",
			values = {
				material = "content/ui/materials/masks/gradient_radial",
			},
		},
		{
			id = "shade_4",
			label = "Soft Shade 4",
			offset = {
				-892.5,
				180,
			},
			style = {
				color = {
					150,
					15,
					12,
					9,
				},
				size = {
					240,
					176,
				},
			},
			type = "rect",
			values = {
				material = "content/ui/materials/masks/gradient_radial",
			},
		},
		{
			id = "shade_5",
			label = "Soft Shade 5",
			offset = {
				-860,
				180,
			},
			style = {
				color = {
					150,
					15,
					12,
					9,
				},
				size = {
					240,
					176,
				},
			},
			type = "rect",
			values = {
				material = "content/ui/materials/masks/gradient_radial",
			},
		},
		{
			id = "name_line",
			label = "Name Line",
			offset = {
				-953,
				234,
			},
			style = {
				color = {
					255,
					169,
					191,
					153,
				},
				size = {
					292.5,
					2.5,
				},
			},
			type = "rect",
			values = {
				material = "content/ui/materials/hud/backgrounds/fade_horizontal",
			},
		},
		{
			id = "bottom_line",
			label = "Bottom Line",
			offset = {
				-953,
				329.75,
			},
			style = {
				color = {
					255,
					169,
					191,
					153,
				},
				size = {
					292.5,
					2.5,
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
					material = {
						field = "profile.portrait",
						kind = "source",
						source = "player_2",
					},
				},
			},
			id = "portrait",
			label = "Portrait",
			offset = {
				-952,
				238.75,
			},
			style = {
				color = {
					255,
					255,
					255,
					255,
				},
				size = {
					80,
					90,
				},
			},
			type = "rect",
			values = {},
		},
		{
			callbacks = {
				value = {
					color = {
						kind = "fixed",
					},
					font_size = {
						kind = "fixed",
					},
					shadow = {
						kind = "fixed",
					},
					text = {
						field = "profile.syn_display_name",
						kind = "source",
						source = "player_2",
					},
				},
			},
			id = "true_level_name",
			label = "True Level Name",
			offset = {
				-946,
				206,
			},
			players = {
				player_2 = {
					in_party = true,
				},
			},
			style = {
				align = "bottom_left",
				color = {
					255,
					236,
					224,
					198,
				},
				font_size = 18,
				font_type = "proxima_nova_bold",
				segment_order = {
					1,
				},
				shadow = true,
				shrink_to_fit = true,
				size = {
					295,
					28,
				},
			},
			type = "text",
			values = {
				mode = "fixed",
				value_mode = "chain",
			},
		},
		{
			callbacks = {
				value = {
					material = {
						field = "equipment.icon",
						kind = "source",
						options = {
							weapon = "ranged",
						},
						source = "player_2",
					},
					shift = {
						body = "local p = sources.player_2\
local ab = p and p.ability\
local has_ability = ab and (ab.is_equipped or (ab.secondary and ab.secondary.is_equipped))\
local dx = has_ability and 0 or -62\
local dy = 0\
local c = state.reflow_RangedIcon\
if not c or c[1] ~= dx or c[2] ~= dy then\
\9c = { dx, dy }\
\9state.reflow_RangedIcon = c\
end\
shift = c",
						kind = "code",
					},
				},
			},
			id = "icon_ranged",
			label = "Ranged Icon",
			offset = {
				-796,
				241,
			},
			style = {
				color = {
					255,
					236,
					224,
					198,
				},
				size = {
					94,
					38,
				},
			},
			type = "rect",
			values = {
				clip_amount = 100,
				clip_mode = "clip_center",
			},
		},
		{
			callbacks = {
				value = {
					material = {
						field = "equipment.icon",
						kind = "source",
						options = {
							weapon = "melee",
						},
						source = "player_2",
					},
					shift = {
						body = "local p = sources.player_2\
local ab = p and p.ability\
local has_ability = ab and (ab.is_equipped or (ab.secondary and ab.secondary.is_equipped))\
local dx = has_ability and 0 or -62\
local dy = 0\
local c = state.reflow_MeleeIcon\
if not c or c[1] ~= dx or c[2] ~= dy then\
\9c = { dx, dy }\
\9state.reflow_MeleeIcon = c\
end\
shift = c",
						kind = "code",
					},
				},
			},
			id = "icon_melee",
			label = "Melee Icon",
			offset = {
				-796,
				285,
			},
			style = {
				color = {
					255,
					236,
					224,
					198,
				},
				size = {
					94,
					38,
				},
			},
			type = "rect",
			values = {
				clip_amount = 100,
				clip_mode = "clip_center",
				material_fallback = "content/ui/materials/backgrounds/mutators/havoc_mutator_parasite",
				rotation = -1,
			},
		},
		{
			callbacks = {
				value = {
					shift = {
						body = "local p = sources.player_2\
local ab = p and p.ability\
local has_ability = ab and (ab.is_equipped or (ab.secondary and ab.secondary.is_equipped))\
local dx = has_ability and 0 or -62\
local has_blitz = p and p.blitz and p.blitz.id\
local dy = has_blitz and 0 or 22.5\
local c = state.reflow_ClassInsignia\
if not c or c[1] ~= dx or c[2] ~= dy then\
\9c = { dx, dy }\
\9state.reflow_ClassInsignia = c\
end\
shift = c",
						kind = "code",
					},
					text = {
						field = "identity.text_icon",
						kind = "source",
						source = "player_2",
					},
					visible = {
						conditions = {
							rows = {},
						},
						kind = "conditions",
					},
				},
			},
			id = "class_insignia",
			label = "Class Insignia",
			offset = {
				-702.25,
				240,
			},
			style = {
				align = "center_center",
				color = {
					255,
					236,
					224,
					198,
				},
				font_size = 30,
				shadow = true,
				size = {
					40,
					40,
				},
			},
			type = "text",
			values = {
				mode = "fixed",
				text = "Text",
			},
		},
		{
			callbacks = {
				value = {
					material = {
						field = "blitz.icon",
						kind = "source",
						source = "player_2",
					},
					shift = {
						body = "local p = sources.player_2\
local ab = p and p.ability\
local has_ability = ab and (ab.is_equipped or (ab.secondary and ab.secondary.is_equipped))\
local dx = has_ability and 0 or -62\
local dy = 0\
local c = state.reflow_BlitzIcon\
if not c or c[1] ~= dx or c[2] ~= dy then\
\9c = { dx, dy }\
\9state.reflow_BlitzIcon = c\
end\
shift = c",
						kind = "code",
					},
				},
			},
			id = "icon_blitz",
			label = "Blitz Icon",
			offset = {
				-702.25,
				284,
			},
			style = {
				color = {
					255,
					236,
					224,
					198,
				},
				size = {
					40,
					40,
				},
			},
			type = "rect",
			values = {
				clip_amount = 100,
				clip_mode = "clip_center",
			},
		},
		{
			callbacks = {
				value = {
					material = {
						field = "ability.secondary.icon",
						kind = "source",
						options = {
							fill_behaviour = "full",
							mask = "hexagon",
						},
						source = "player_2",
					},
					shift = {
						body = "local p = sources.player_2\
local ab = p and p.ability\
local has_ability = ab and (ab.is_equipped or (ab.secondary and ab.secondary.is_equipped))\
local dx = has_ability and 0 or -62\
local dy = 0\
local c = state.reflow_SecondAbilityIcon\
if not c or c[1] ~= dx or c[2] ~= dy then\
\9c = { dx, dy }\
\9state.reflow_SecondAbilityIcon = c\
end\
shift = c",
						kind = "code",
					},
					visible = {
						conditions = {
							rows = {
								{
									join = "and",
									lhs = {
										field = "ability.is_equipped",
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
			id = "ability_icon_2",
			label = "Second Ability Icon",
			offset = {
				-857.5,
				285.875,
			},
			style = {
				color = {
					255,
					255,
					255,
					255,
				},
				size = {
					45.75,
					39.75,
				},
			},
			type = "rect",
			values = {
				clip_amount = 100,
				clip_mode = "clip_center",
			},
		},
		{
			callbacks = {
				value = {
					material = {
						field = "ability.secondary.icon",
						kind = "source",
						options = {
							fill_behaviour = "full",
							mask = "hexagon",
						},
						source = "player_2",
					},
					visible = {
						conditions = {
							rows = {
								{
									join = "and",
									lhs = {
										field = "ability.is_equipped",
										kind = "source",
										source = "player_2",
									},
									op = "false",
								},
								{
									join = "and",
									lhs = {
										field = "ability.secondary.is_equipped",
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
			id = "icon_ability_solo",
			label = "Solo Second Ability Icon",
			offset = {
				-868.5,
				252.44999999999999,
			},
			style = {
				color = {
					255,
					255,
					255,
					255,
				},
				size = {
					68,
					59.100000000000001,
				},
			},
			type = "rect",
			values = {},
		},
		{
			callbacks = {
				value = {
					material = {
						field = "ability.icon",
						kind = "source",
						options = {
							fill_behaviour = "full",
							mask = "hexagon",
						},
						source = "player_2",
					},
					visible = {
						conditions = {
							rows = {
								{
									join = "and",
									lhs = {
										field = "ability.is_equipped",
										kind = "source",
										source = "player_2",
									},
									op = "true",
								},
								{
									join = "and",
									lhs = {
										field = "ability.secondary.is_equipped",
										kind = "source",
										source = "player_2",
									},
									op = "false",
								},
							},
						},
						kind = "conditions",
					},
				},
			},
			id = "icon_ability",
			label = "Ability Icon",
			offset = {
				-868.5,
				252.44999999999999,
			},
			style = {
				color = {
					255,
					255,
					255,
					255,
				},
				size = {
					68,
					59.100000000000001,
				},
			},
			type = "rect",
			values = {},
		},
		{
			callbacks = {
				value = {
					material = {
						kind = "fixed",
					},
					visible = {
						conditions = {
							rows = {
								{
									join = "and",
									lhs = {
										field = "ability.is_equipped",
										kind = "source",
										source = "player_2",
									},
									op = "true",
								},
								{
									join = "and",
									lhs = {
										field = "ability.secondary.is_equipped",
										kind = "source",
										source = "player_2",
									},
									op = "false",
								},
								{
									join = "or",
									lhs = {
										field = "ability.is_equipped",
										kind = "source",
										source = "player_2",
									},
									op = "false",
								},
								{
									join = "and",
									lhs = {
										field = "ability.secondary.is_equipped",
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
			id = "frame_ability",
			label = "Ability Frame",
			offset = {
				-881.75999999999999,
				234.74000000000001,
			},
			style = {
				color = {
					255,
					169,
					191,
					153,
				},
				size = {
					94.519999999999996,
					94.519999999999996,
				},
			},
			type = "rect",
			values = {
				material = "content/ui/materials/icons/talents/hud/combat_frame_inner",
				rotation = 0,
			},
		},
		{
			callbacks = {
				value = {
					material = {
						field = "ability.icon",
						kind = "source",
						options = {
							fill_behaviour = "full",
							mask = "hexagon",
						},
						source = "player_2",
					},
					visible = {
						conditions = {
							rows = {
								{
									join = "and",
									lhs = {
										field = "ability.is_equipped",
										kind = "source",
										source = "player_2",
									},
									op = "true",
								},
								{
									join = "and",
									lhs = {
										field = "ability.secondary.is_equipped",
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
			id = "icon_ability_small",
			label = "Small Ability Icon",
			offset = {
				-857.5,
				240.875,
			},
			style = {
				color = {
					255,
					255,
					255,
					255,
				},
				size = {
					45.75,
					39.75,
				},
			},
			type = "rect",
			values = {},
		},
		{
			callbacks = {
				value = {
					material = {
						kind = "fixed",
					},
					visible = {
						conditions = {
							rows = {
								{
									join = "and",
									lhs = {
										field = "ability.is_equipped",
										kind = "source",
										source = "player_2",
									},
									op = "true",
								},
								{
									join = "and",
									lhs = {
										field = "ability.secondary.is_equipped",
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
			id = "frame_ability_small",
			label = "Small Ability Frame",
			offset = {
				-866.5,
				228.875,
			},
			style = {
				color = {
					255,
					169,
					191,
					153,
				},
				size = {
					63.75,
					63.75,
				},
			},
			type = "rect",
			values = {
				material = "content/ui/materials/icons/talents/hud/combat_frame_inner",
				rotation = 0,
			},
		},
		{
			callbacks = {
				value = {
					material = {
						kind = "fixed",
					},
					visible = {
						conditions = {
							rows = {
								{
									join = "and",
									lhs = {
										field = "ability.secondary.is_equipped",
										kind = "source",
										source = "player_2",
									},
									op = "true",
								},
								{
									join = "and",
									lhs = {
										field = "ability.is_equipped",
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
			id = "frame_ability_2",
			label = "Second Ability Frame",
			offset = {
				-866.5,
				273.875,
			},
			style = {
				color = {
					255,
					169,
					191,
					153,
				},
				size = {
					63.75,
					63.75,
				},
			},
			type = "rect",
			values = {
				material = "content/ui/materials/icons/talents/hud/combat_frame_inner",
				rotation = 0,
			},
		},
		{
			callbacks = {
				value = {
					shift = {
						body = "local p = sources.player_2\
local ab = p and p.ability\
local has_ability = ab and (ab.is_equipped or (ab.secondary and ab.secondary.is_equipped))\
local dx = has_ability and 0 or -62\
local dy = 0\
local c = state.reflow_RangedFrame\
if not c or c[1] ~= dx or c[2] ~= dy then\
\9c = { dx, dy }\
\9state.reflow_RangedFrame = c\
end\
shift = c",
						kind = "code",
					},
				},
			},
			id = "divider",
			label = "Divider",
			offset = {
				-700.75,
				244,
			},
			style = {
				color = {
					150,
					169,
					191,
					153,
				},
				size = {
					1.6666666666666665,
					76,
				},
			},
			type = "rect",
			values = {},
		},
		{
			callbacks = {
				value = {
					shift = {
						body = "local p = sources.player_2\
local ab = p and p.ability\
local has_ability = ab and (ab.is_equipped or (ab.secondary and ab.secondary.is_equipped))\
local dx = has_ability and 0 or -62\
local dy = 0\
local c = state.reflow_RangedFrame\
if not c or c[1] ~= dx or c[2] ~= dy then\
\9c = { dx, dy }\
\9state.reflow_RangedFrame = c\
end\
shift = c",
						kind = "code",
					},
				},
			},
			id = "divider_ability",
			label = "Ability Divider",
			offset = {
				-798.33333333333337,
				244,
			},
			style = {
				color = {
					150,
					169,
					191,
					153,
				},
				size = {
					1.6666666666666665,
					76,
				},
			},
			type = "rect",
			values = {},
		},
		{
			callbacks = {
				value = {
					shift = {
						body = "local p = sources.player_2\
local ab = p and p.ability\
local has_ability = ab and (ab.is_equipped or (ab.secondary and ab.secondary.is_equipped))\
local dx = has_ability and 0 or -62\
local dy = 0\
local c = state.reflow_RangedFrame\
if not c or c[1] ~= dx or c[2] ~= dy then\
\9c = { dx, dy }\
\9state.reflow_RangedFrame = c\
end\
shift = c",
						kind = "code",
					},
				},
			},
			id = "divider_weapons",
			label = "Weapon Divider",
			offset = {
				-792.25,
				281.16666666666669,
			},
			style = {
				color = {
					150,
					169,
					191,
					153,
				},
				size = {
					87,
					1.6666666666666665,
				},
			},
			type = "rect",
			values = {},
		},
		{
			callbacks = {
				value = {
					shift = {
						body = "local p = sources.player_2\
local ab = p and p.ability\
local has_ability = ab and (ab.is_equipped or (ab.secondary and ab.secondary.is_equipped))\
local dx = has_ability and 0 or -62\
local dy = 0\
local c = state.reflow_RangedFrame\
if not c or c[1] ~= dx or c[2] ~= dy then\
\9c = { dx, dy }\
\9state.reflow_RangedFrame = c\
end\
shift = c",
						kind = "code",
					},
					visible = {
						conditions = {
							rows = {
								{
									join = "and",
									lhs = {
										field = "blitz.id",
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
			id = "divider_blitz",
			label = "Blitz Divider",
			offset = {
				-695.16666666666663,
				281.16666666666669,
			},
			style = {
				color = {
					150,
					169,
					191,
					153,
				},
				size = {
					26.666666666666668,
					1.6666666666666665,
				},
			},
			type = "rect",
			values = {},
		},
	},
	offset = {
		418,
		203,
	},
	players = {
		player_2 = {
			in_party = true,
		},
	},
	read_from = {
		offer = {
			"player_1",
			"player_2",
			"player_3",
			"player_4",
			"player_spectated",
		},
		subject = "player_2",
	},
	scale = {
		kind = "fixed",
		value = 0.90000000000000002,
	},
	screen_anchor = "bottom",
	summary = "Mourningstar hub portrait. Pick any player slot or spectator.",
	version = 10,
	visible = {
		kind = "conditions",
	},
}