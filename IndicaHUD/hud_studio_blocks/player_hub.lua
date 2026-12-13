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
	mod_version = 23,
	name = "player_hub",
	nodes = {
		{
			callbacks = {
				value = {},
			},
			id = "background",
			label = "Background",
			offset = {
				-955,
				213,
			},
			style = {
				color = {
					255,
					48,
					119,
					238,
				},
				size = {
					315,
					120,
				},
			},
			type = "rect",
			values = {
				material = "content/ui/materials/buttons/background_selected",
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
				236,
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
				210,
			},
			players = {
				player_2 = {
					in_party = true,
				},
			},
			style = {
				align = "center_left",
				color = {
					255,
					255,
					255,
					255,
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
				-795,
				240,
			},
			style = {
				color = {
					255,
					255,
					255,
					255,
				},
				size = {
					100,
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
				-795,
				284,
			},
			style = {
				color = {
					255,
					255,
					255,
					255,
				},
				size = {
					100,
					40,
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
				-691,
				240,
			},
			style = {
				align = "center_center",
				color = {
					255,
					255,
					255,
					255,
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
				-691,
				284,
			},
			style = {
				color = {
					255,
					255,
					255,
					255,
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
				-860,
				284.5,
			},
			style = {
				color = {
					255,
					255,
					255,
					255,
				},
				size = {
					51,
					45,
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
				-869.5,
				253,
			},
			style = {
				color = {
					255,
					255,
					255,
					255,
				},
				size = {
					70,
					61,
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
				-869.5,
				253,
			},
			style = {
				color = {
					255,
					255,
					255,
					255,
				},
				size = {
					70,
					61,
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
				-872,
				251,
			},
			style = {
				color = {
					255,
					255,
					140,
					30,
				},
				size = {
					75,
					65,
				},
			},
			type = "rect",
			values = {
				material = "content/ui/materials/icons/talents/menu/frame_combat_highlight",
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
			id = "highlight_ability",
			label = "Ability Highlight",
			offset = {
				-872,
				251,
			},
			style = {
				color = {
					255,
					255,
					140,
					30,
				},
				size = {
					75,
					65,
				},
			},
			type = "rect",
			values = {
				material = "content/ui/materials/icons/talents/menu/frame_combat_highlight",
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
				-860,
				238.5,
			},
			style = {
				color = {
					255,
					255,
					255,
					255,
				},
				size = {
					51,
					45,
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
				-862,
				237,
			},
			style = {
				color = {
					255,
					255,
					140,
					30,
				},
				size = {
					55,
					48,
				},
			},
			type = "rect",
			values = {
				material = "content/ui/materials/icons/talents/menu/frame_combat_highlight",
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
			id = "highlight_ability_small",
			label = "Small Ability Highlight",
			offset = {
				-862,
				237,
			},
			style = {
				color = {
					255,
					255,
					140,
					30,
				},
				size = {
					55,
					48,
				},
			},
			type = "rect",
			values = {
				material = "content/ui/materials/icons/talents/menu/frame_combat_highlight",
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
				-862,
				283,
			},
			style = {
				color = {
					255,
					255,
					140,
					30,
				},
				size = {
					55,
					48,
				},
			},
			type = "rect",
			values = {
				material = "content/ui/materials/icons/talents/menu/frame_combat_highlight",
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
			id = "highlight_ability_2",
			label = "Second Ability Highlight",
			offset = {
				-862,
				283,
			},
			style = {
				color = {
					255,
					255,
					140,
					30,
				},
				size = {
					55,
					48,
				},
			},
			type = "rect",
			values = {
				material = "content/ui/materials/icons/talents/menu/frame_combat_highlight",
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
local c = state.reflow_BlitzFrame\
if not c or c[1] ~= dx or c[2] ~= dy then\
\9c = { dx, dy }\
\9state.reflow_BlitzFrame = c\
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
			id = "frame_blitz",
			label = "Blitz Frame",
			offset = {
				-703,
				272,
			},
			style = {
				color = {
					255,
					80,
					145,
					255,
				},
				size = {
					65,
					65,
				},
			},
			type = "rect",
			values = {
				material = "content/ui/materials/mission_board/mission_frame_selected_corner",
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
local c = state.reflow_InsigniaFrame\
if not c or c[1] ~= dx or c[2] ~= dy then\
\9c = { dx, dy }\
\9state.reflow_InsigniaFrame = c\
end\
shift = c",
						kind = "code",
					},
				},
			},
			id = "frame_insignia",
			label = "Insignia Frame",
			offset = {
				-703,
				227,
			},
			style = {
				color = {
					255,
					80,
					145,
					255,
				},
				size = {
					65,
					65,
				},
			},
			type = "rect",
			values = {
				material = "content/ui/materials/mission_board/mission_frame_selected_corner",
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
local c = state.reflow_MeleeFrame\
if not c or c[1] ~= dx or c[2] ~= dy then\
\9c = { dx, dy }\
\9state.reflow_MeleeFrame = c\
end\
shift = c",
						kind = "code",
					},
				},
			},
			id = "frame_melee",
			label = "Melee Frame",
			offset = {
				-805,
				272,
			},
			style = {
				color = {
					255,
					80,
					145,
					255,
				},
				size = {
					120,
					65,
				},
			},
			type = "rect",
			values = {
				material = "content/ui/materials/mission_board/mission_frame_selected_corner",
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
			id = "frame_ranged",
			label = "Ranged Frame",
			offset = {
				-805,
				227,
			},
			style = {
				color = {
					255,
					80,
					145,
					255,
				},
				size = {
					120,
					65,
				},
			},
			type = "rect",
			values = {
				material = "content/ui/materials/mission_board/mission_frame_selected_corner",
			},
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
	version = 9,
	visible = {
		kind = "conditions",
	},
}