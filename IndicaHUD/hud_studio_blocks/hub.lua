return {
	blocks = {
		{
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
			label = "Hub Player 1",
			localizations = {},
			member_id = "player_1",
			name = "hub_player_1",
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
								source = "player_1",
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
								source = "player_1",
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
						player_1 = {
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
								source = "player_1",
							},
							shift = {
								body = "local p = sources.player_1\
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
								source = "player_1",
							},
							shift = {
								body = "local p = sources.player_1\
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
								body = "local p = sources.player_1\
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
								source = "player_1",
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
								source = "player_1",
							},
							shift = {
								body = "local p = sources.player_1\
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
								source = "player_1",
							},
							shift = {
								body = "local p = sources.player_1\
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
												source = "player_1",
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
								source = "player_1",
							},
							visible = {
								conditions = {
									rows = {
										{
											join = "and",
											lhs = {
												field = "ability.is_equipped",
												kind = "source",
												source = "player_1",
											},
											op = "false",
										},
										{
											join = "and",
											lhs = {
												field = "ability.secondary.is_equipped",
												kind = "source",
												source = "player_1",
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
								source = "player_1",
							},
							visible = {
								conditions = {
									rows = {
										{
											join = "and",
											lhs = {
												field = "ability.is_equipped",
												kind = "source",
												source = "player_1",
											},
											op = "true",
										},
										{
											join = "and",
											lhs = {
												field = "ability.secondary.is_equipped",
												kind = "source",
												source = "player_1",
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
												source = "player_1",
											},
											op = "true",
										},
										{
											join = "and",
											lhs = {
												field = "ability.secondary.is_equipped",
												kind = "source",
												source = "player_1",
											},
											op = "false",
										},
										{
											join = "or",
											lhs = {
												field = "ability.is_equipped",
												kind = "source",
												source = "player_1",
											},
											op = "false",
										},
										{
											join = "and",
											lhs = {
												field = "ability.secondary.is_equipped",
												kind = "source",
												source = "player_1",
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
												source = "player_1",
											},
											op = "true",
										},
										{
											join = "and",
											lhs = {
												field = "ability.secondary.is_equipped",
												kind = "source",
												source = "player_1",
											},
											op = "false",
										},
										{
											join = "or",
											lhs = {
												field = "ability.is_equipped",
												kind = "source",
												source = "player_1",
											},
											op = "false",
										},
										{
											join = "and",
											lhs = {
												field = "ability.secondary.is_equipped",
												kind = "source",
												source = "player_1",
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
								source = "player_1",
							},
							visible = {
								conditions = {
									rows = {
										{
											join = "and",
											lhs = {
												field = "ability.is_equipped",
												kind = "source",
												source = "player_1",
											},
											op = "true",
										},
										{
											join = "and",
											lhs = {
												field = "ability.secondary.is_equipped",
												kind = "source",
												source = "player_1",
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
												source = "player_1",
											},
											op = "true",
										},
										{
											join = "and",
											lhs = {
												field = "ability.secondary.is_equipped",
												kind = "source",
												source = "player_1",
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
												source = "player_1",
											},
											op = "true",
										},
										{
											join = "and",
											lhs = {
												field = "ability.secondary.is_equipped",
												kind = "source",
												source = "player_1",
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
												source = "player_1",
											},
											op = "true",
										},
										{
											join = "and",
											lhs = {
												field = "ability.is_equipped",
												kind = "source",
												source = "player_1",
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
												source = "player_1",
											},
											op = "true",
										},
										{
											join = "and",
											lhs = {
												field = "ability.is_equipped",
												kind = "source",
												source = "player_1",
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
								body = "local p = sources.player_1\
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
												source = "player_1",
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
								body = "local p = sources.player_1\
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
								body = "local p = sources.player_1\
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
								body = "local p = sources.player_1\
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
				10,
				196,
			},
			players = {
				player_1 = {
					in_party = true,
				},
			},
			read_from = {
				offer = false,
			},
			screen_anchor = "bottom_left",
			version = 9,
			visible = {
				kind = "conditions",
			},
		},
		{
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
			label = "Hub Player 2",
			localizations = {},
			member_id = "player_2",
			name = "hub_player_2",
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
				408,
				203,
			},
			players = {
				player_2 = {
					in_party = true,
				},
			},
			scale = {
				kind = "fixed",
				value = 0.90000000000000002,
			},
			screen_anchor = "bottom_left",
			shift = {
				body = "local p2, p3, p4 = sources.player_2, sources.player_3, sources.player_4\
local h2 = p2 and p2.state and p2.state.in_party and not p2.state.bot\
local h3 = p3 and p3.state and p3.state.in_party and not p3.state.bot\
local h4 = p4 and p4.state and p4.state.in_party and not p4.state.bot\
local count = (h2 and 1 or 0) + (h3 and 1 or 0) + (h4 and 1 or 0)\
local dx = count == 1 and 311 or count == 2 and 155.5 or 0\
local c = state.center\
if not c or c[1] ~= dx then\
\9c = { dx, 0 }\
\9state.center = c\
end\
shift = c",
				kind = "code",
			},
			version = 9,
			visible = {
				kind = "conditions",
			},
		},
		{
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
			label = "Hub Player 3",
			localizations = {},
			member_id = "player_3",
			name = "hub_player_3",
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
								source = "player_3",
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
								source = "player_3",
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
						player_3 = {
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
								source = "player_3",
							},
							shift = {
								body = "local p = sources.player_3\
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
								source = "player_3",
							},
							shift = {
								body = "local p = sources.player_3\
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
								body = "local p = sources.player_3\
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
								source = "player_3",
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
								source = "player_3",
							},
							shift = {
								body = "local p = sources.player_3\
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
								source = "player_3",
							},
							shift = {
								body = "local p = sources.player_3\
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
								source = "player_3",
							},
							visible = {
								conditions = {
									rows = {
										{
											join = "and",
											lhs = {
												field = "ability.is_equipped",
												kind = "source",
												source = "player_3",
											},
											op = "false",
										},
										{
											join = "and",
											lhs = {
												field = "ability.secondary.is_equipped",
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
								source = "player_3",
							},
							visible = {
								conditions = {
									rows = {
										{
											join = "and",
											lhs = {
												field = "ability.is_equipped",
												kind = "source",
												source = "player_3",
											},
											op = "true",
										},
										{
											join = "and",
											lhs = {
												field = "ability.secondary.is_equipped",
												kind = "source",
												source = "player_3",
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
												source = "player_3",
											},
											op = "true",
										},
										{
											join = "and",
											lhs = {
												field = "ability.secondary.is_equipped",
												kind = "source",
												source = "player_3",
											},
											op = "false",
										},
										{
											join = "or",
											lhs = {
												field = "ability.is_equipped",
												kind = "source",
												source = "player_3",
											},
											op = "false",
										},
										{
											join = "and",
											lhs = {
												field = "ability.secondary.is_equipped",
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
												source = "player_3",
											},
											op = "true",
										},
										{
											join = "and",
											lhs = {
												field = "ability.secondary.is_equipped",
												kind = "source",
												source = "player_3",
											},
											op = "false",
										},
										{
											join = "or",
											lhs = {
												field = "ability.is_equipped",
												kind = "source",
												source = "player_3",
											},
											op = "false",
										},
										{
											join = "and",
											lhs = {
												field = "ability.secondary.is_equipped",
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
								source = "player_3",
							},
							visible = {
								conditions = {
									rows = {
										{
											join = "and",
											lhs = {
												field = "ability.is_equipped",
												kind = "source",
												source = "player_3",
											},
											op = "true",
										},
										{
											join = "and",
											lhs = {
												field = "ability.secondary.is_equipped",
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
												source = "player_3",
											},
											op = "true",
										},
										{
											join = "and",
											lhs = {
												field = "ability.secondary.is_equipped",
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
												source = "player_3",
											},
											op = "true",
										},
										{
											join = "and",
											lhs = {
												field = "ability.secondary.is_equipped",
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
												source = "player_3",
											},
											op = "true",
										},
										{
											join = "and",
											lhs = {
												field = "ability.is_equipped",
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
												source = "player_3",
											},
											op = "true",
										},
										{
											join = "and",
											lhs = {
												field = "ability.is_equipped",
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
								body = "local p = sources.player_3\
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
								body = "local p = sources.player_3\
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
								body = "local p = sources.player_3\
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
								body = "local p = sources.player_3\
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
				719,
				203,
			},
			players = {
				player_3 = {
					in_party = true,
				},
			},
			scale = {
				kind = "fixed",
				value = 0.90000000000000002,
			},
			screen_anchor = "bottom_left",
			shift = {
				body = "local p2, p3, p4 = sources.player_2, sources.player_3, sources.player_4\
local h2 = p2 and p2.state and p2.state.in_party and not p2.state.bot\
local h3 = p3 and p3.state and p3.state.in_party and not p3.state.bot\
local h4 = p4 and p4.state and p4.state.in_party and not p4.state.bot\
local count = (h2 and 1 or 0) + (h3 and 1 or 0) + (h4 and 1 or 0)\
local dx = count == 2 and (h2 and 155.5 or -155.5) or 0\
local c = state.center\
if not c or c[1] ~= dx then\
\9c = { dx, 0 }\
\9state.center = c\
end\
shift = c",
				kind = "code",
			},
			version = 9,
			visible = {
				kind = "conditions",
			},
		},
		{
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
			label = "Hub Player 4",
			localizations = {},
			member_id = "player_4",
			name = "hub_player_4",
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
								source = "player_4",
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
								source = "player_4",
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
						player_4 = {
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
								source = "player_4",
							},
							shift = {
								body = "local p = sources.player_4\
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
								source = "player_4",
							},
							shift = {
								body = "local p = sources.player_4\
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
								body = "local p = sources.player_4\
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
								source = "player_4",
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
								source = "player_4",
							},
							shift = {
								body = "local p = sources.player_4\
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
								source = "player_4",
							},
							shift = {
								body = "local p = sources.player_4\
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
								source = "player_4",
							},
							visible = {
								conditions = {
									rows = {
										{
											join = "and",
											lhs = {
												field = "ability.is_equipped",
												kind = "source",
												source = "player_4",
											},
											op = "false",
										},
										{
											join = "and",
											lhs = {
												field = "ability.secondary.is_equipped",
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
								source = "player_4",
							},
							visible = {
								conditions = {
									rows = {
										{
											join = "and",
											lhs = {
												field = "ability.is_equipped",
												kind = "source",
												source = "player_4",
											},
											op = "true",
										},
										{
											join = "and",
											lhs = {
												field = "ability.secondary.is_equipped",
												kind = "source",
												source = "player_4",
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
												source = "player_4",
											},
											op = "true",
										},
										{
											join = "and",
											lhs = {
												field = "ability.secondary.is_equipped",
												kind = "source",
												source = "player_4",
											},
											op = "false",
										},
										{
											join = "or",
											lhs = {
												field = "ability.is_equipped",
												kind = "source",
												source = "player_4",
											},
											op = "false",
										},
										{
											join = "and",
											lhs = {
												field = "ability.secondary.is_equipped",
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
												source = "player_4",
											},
											op = "true",
										},
										{
											join = "and",
											lhs = {
												field = "ability.secondary.is_equipped",
												kind = "source",
												source = "player_4",
											},
											op = "false",
										},
										{
											join = "or",
											lhs = {
												field = "ability.is_equipped",
												kind = "source",
												source = "player_4",
											},
											op = "false",
										},
										{
											join = "and",
											lhs = {
												field = "ability.secondary.is_equipped",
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
								source = "player_4",
							},
							visible = {
								conditions = {
									rows = {
										{
											join = "and",
											lhs = {
												field = "ability.is_equipped",
												kind = "source",
												source = "player_4",
											},
											op = "true",
										},
										{
											join = "and",
											lhs = {
												field = "ability.secondary.is_equipped",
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
												source = "player_4",
											},
											op = "true",
										},
										{
											join = "and",
											lhs = {
												field = "ability.secondary.is_equipped",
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
												source = "player_4",
											},
											op = "true",
										},
										{
											join = "and",
											lhs = {
												field = "ability.secondary.is_equipped",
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
												source = "player_4",
											},
											op = "true",
										},
										{
											join = "and",
											lhs = {
												field = "ability.is_equipped",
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
												source = "player_4",
											},
											op = "true",
										},
										{
											join = "and",
											lhs = {
												field = "ability.is_equipped",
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
								body = "local p = sources.player_4\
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
								body = "local p = sources.player_4\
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
								body = "local p = sources.player_4\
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
								body = "local p = sources.player_4\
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
				1030,
				203,
			},
			players = {
				player_4 = {
					in_party = true,
				},
			},
			scale = {
				kind = "fixed",
				value = 0.90000000000000002,
			},
			screen_anchor = "bottom_left",
			shift = {
				body = "local p2, p3, p4 = sources.player_2, sources.player_3, sources.player_4\
local h2 = p2 and p2.state and p2.state.in_party and not p2.state.bot\
local h3 = p3 and p3.state and p3.state.in_party and not p3.state.bot\
local h4 = p4 and p4.state and p4.state.in_party and not p4.state.bot\
local count = (h2 and 1 or 0) + (h3 and 1 or 0) + (h4 and 1 or 0)\
local dx = count == 1 and -311 or count == 2 and -155.5 or 0\
local c = state.center\
if not c or c[1] ~= dx then\
\9c = { dx, 0 }\
\9state.center = c\
end\
shift = c",
				kind = "code",
			},
			version = 9,
			visible = {
				kind = "conditions",
			},
		},
	},
	kind = "folder",
	label = "Hub Portraits (Full Set)",
	mod_version = 14,
	summary = "Mourningstar hub frames and portraits for you and your team.",
}