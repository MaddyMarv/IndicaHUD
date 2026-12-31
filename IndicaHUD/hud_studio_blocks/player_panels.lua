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
				expedition = true,
				mission = true,
			},
			grid_cols = 0,
			grid_rows = 0,
			label = "Compact Player Panel 2",
			library_label = "Compact Player Panel 2",
			localizations = {},
			member_id = "compact_player_panel_2",
			name = "compact_player_panel_2",
			nodes = {
				{
					id = "shade_1",
					label = "Soft Shade 1",
					offset = {
						-188,
						95,
					},
					style = {
						color = {
							120,
							15,
							12,
							9,
						},
						size = {
							205,
							195,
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
						-167,
						95,
					},
					style = {
						color = {
							120,
							15,
							12,
							9,
						},
						size = {
							205,
							195,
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
						-146,
						95,
					},
					style = {
						color = {
							120,
							15,
							12,
							9,
						},
						size = {
							205,
							195,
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
						-125,
						95,
					},
					style = {
						color = {
							120,
							15,
							12,
							9,
						},
						size = {
							205,
							195,
						},
					},
					type = "rect",
					values = {
						material = "content/ui/materials/masks/gradient_radial",
					},
				},
				{
					id = "row_line",
					label = "Weapon Row Line",
					offset = {
						-154.25,
						223.75,
					},
					style = {
						color = {
							150,
							169,
							191,
							153,
						},
						size = {
							198,
							1.5,
						},
					},
					type = "rect",
					values = {},
				},
				{
					id = "weapon_divider",
					label = "Weapon Divider",
					offset = {
						-56,
						229,
					},
					style = {
						color = {
							150,
							169,
							191,
							153,
						},
						size = {
							1.5,
							26.25,
						},
					},
					type = "rect",
					values = {},
				},
				{
					id = "rect_6",
					label = "Backing Color",
					offset = {
						-70.25,
						172.75,
					},
					style = {
						color = {
							128,
							15,
							12,
							9,
						},
						size = {
							114,
							23.25,
						},
					},
					type = "rect",
					values = {},
				},
				{
					id = "accent_line",
					label = "Accent Line",
					offset = {
						-70.25,
						196.75,
					},
					style = {
						color = {
							255,
							169,
							191,
							153,
						},
						size = {
							114,
							1.5,
						},
					},
					type = "rect",
					values = {},
				},
				{
					id = "name_line",
					label = "Name Line",
					offset = {
						-70.25,
						169.75,
					},
					style = {
						color = {
							255,
							169,
							191,
							153,
						},
						size = {
							114,
							1.5,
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
								source = "player_2",
							},
							visible = {
								conditions = {
									rows = {
										{
											join = "and",
											lhs = {
												field = "state.in_play",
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
					id = "health_frame",
					label = "Health Segment Frame",
					offset = {
						-70.25,
						186.25,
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
						rotation = 0,
						segment_gap = 4,
						size = {
							114,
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
								source = "player_2",
							},
							max = {
								kind = "fixed",
							},
							segments = {
								field = "status.wounds_max",
								kind = "source",
								source = "player_2",
							},
							visible = {
								conditions = {
									rows = {
										{
											join = "and",
											lhs = {
												field = "state.in_play",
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
					id = "health_bar",
					label = "Health Bar",
					offset = {
						-69.5,
						187,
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
						rotation = 0,
						segment_gap = 5.5,
						size = {
							112.5,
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
							segments = {
								field = "ability.max_charges",
								kind = "source",
								source = "player_2",
							},
							visible = {
								conditions = {
									rows = {
										{
											join = "and",
											lhs = {
												field = "state.in_play",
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
					id = "charge_frame",
					label = "Ability Charge Frame",
					offset = {
						-70.25,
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
							111,
							125,
							103,
						},
						segment_gap = 3,
						size = {
							114,
							4.5,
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
								field = "identity.slot_color",
								kind = "source",
								source = "player_2",
							},
							current = {
								field = "ability.progress_percent_to_max_charges",
								kind = "source",
								source = "player_2",
							},
							max = {
								kind = "fixed",
							},
							segments = {
								field = "ability.max_charges",
								kind = "source",
								source = "player_2",
							},
							thresholds = {
								kind = "fixed",
							},
							visible = {
								conditions = {
									rows = {
										{
											join = "and",
											lhs = {
												field = "state.in_play",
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
					id = "ability_charge_bar",
					label = "Ability Charge Bar",
					offset = {
						-69.5,
						173.5,
					},
					style = {
						bg_color = {
							255,
							28,
							25,
							21,
						},
						color = {
							255,
							57,
							223,
							186,
						},
						segment_gap = 4.5,
						size = {
							112.5,
							3,
						},
						thresholds = {
							{
								color = {
									255,
									248,
									80,
									63,
								},
								pct = 0,
							},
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
								source = "player_2",
							},
							max = {
								kind = "fixed",
							},
							segments = {
								field = "status.wounds_max",
								kind = "source",
								source = "player_2",
							},
							visible = {
								conditions = {
									rows = {
										{
											join = "and",
											lhs = {
												field = "state.in_play",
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
					id = "corruption_bar",
					label = "Corruption Bar",
					offset = {
						-69.5,
						187,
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
						orientation = "right_left",
						rotation = 0,
						segment_gap = 5.5,
						size = {
							112.5,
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
					},
					type = "progress_bar",
					values = {
						current = 68,
						max = 100,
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
												field = "state.in_play",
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
					id = "toughness_frame",
					label = "Toughness Frame",
					offset = {
						-70.25,
						178.75,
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
						segment_gap = 4,
						size = {
							114,
							6,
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
								source = "player_2",
							},
							max = {
								kind = "fixed",
							},
							visible = {
								conditions = {
									rows = {
										{
											join = "and",
											lhs = {
												field = "state.in_play",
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
					id = "progress_bar_1",
					label = "Toughness Bar",
					offset = {
						-69.5,
						179.5,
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
						segment_gap = 4,
						size = {
							112.5,
							4.5,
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
								field = "identity.slot_color",
								kind = "source",
								source = "player_2",
							},
							font_size = {
								kind = "fixed",
							},
							text = {
								field = "identity.text_icon",
								kind = "source",
								source = "player_2",
							},
						},
					},
					id = "class_icon",
					label = "Class Icon",
					offset = {
						-70.25,
						150.25,
					},
					style = {
						align = "center_center",
						color = {
							255,
							255,
							255,
							255,
						},
						font_size = 15,
						font_type = "proxima_nova_bold",
						segment_order = {
							1,
						},
						shadow = true,
						size = {
							16,
							19,
						},
					},
					type = "text",
					values = {
						mode = "fixed",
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
								source = "player_2",
							},
							font_size = {
								kind = "fixed",
							},
							text = {
								body = "local p = sources.player_2\
local name = p and p.profile and p.profile.name or \"\"\
if state.full_name ~= name then\
\9state.full_name = name\
\9local plain = name:gsub(\"{#[^}]*}\", \"\")\
\9local _, length = plain:gsub(\"[^\\128-\\191]\", \"\")\
\9if length > 22 then\
\9\9local count, last = 0, #plain\
\9\9for i = 1, #plain do\
\9\9\9local byte = plain:byte(i)\
\9\9\9if byte < 128 or byte > 191 then\
\9\9\9\9count = count + 1\
\9\9\9\9if count == 21 then\
\9\9\9\9\9last = i - 1\
\9\9\9\9\9break\
\9\9\9\9end\
\9\9\9end\
\9\9end\
\9\9state.cut_name = plain:sub(1, last):gsub(\"%s+$\", \"\") .. \"...\"\
\9else\
\9\9state.cut_name = name\
\9end\
end\
text = state.cut_name",
								kind = "code",
							},
						},
					},
					id = "character_name",
					label = "Character Name",
					offset = {
						-52.25,
						149.5,
					},
					style = {
						align = "center_left",
						color = {
							255,
							255,
							255,
							255,
						},
						font_size = 14,
						font_type = "proxima_nova_bold",
						segment_order = {
							1,
						},
						shadow = true,
						shrink_to_fit = true,
						size = {
							96,
							19,
						},
					},
					type = "text",
					values = {
						mode = "fixed",
						text = "Text",
						value_mode = "chain",
					},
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
							text = {
								field = "profile.platform_icon",
								kind = "source",
								source = "player_2",
							},
							visible = {
								conditions = {
									rows = {
										{
											join = "and",
											lhs = {
												field = "profile.account_name",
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
					id = "account_icon",
					label = "Account Icon",
					offset = {
						-70.25,
						132.75,
					},
					style = {
						align = "center_center",
						color = {
							190,
							236,
							224,
							198,
						},
						font_size = 12,
						font_type = "proxima_nova_bold",
						segment_order = {
							1,
						},
						shadow = true,
						size = {
							16,
							19,
						},
					},
					type = "text",
					values = {
						mode = "fixed",
						text = "",
						value_mode = "chain",
					},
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
							text = {
								body = "local p = sources.player_2\
local name = p and p.profile and p.profile.account_name or \"\"\
if state.full_account_name ~= name then\
\9state.full_account_name = name\
\9local plain = name:gsub(\"{#[^}]*}\", \"\")\
\9local _, length = plain:gsub(\"[^\\128-\\191]\", \"\")\
\9if length > 22 then\
\9\9local count, last = 0, #plain\
\9\9for i = 1, #plain do\
\9\9\9local byte = plain:byte(i)\
\9\9\9if byte < 128 or byte > 191 then\
\9\9\9\9count = count + 1\
\9\9\9\9if count == 21 then\
\9\9\9\9\9last = i - 1\
\9\9\9\9\9break\
\9\9\9\9end\
\9\9\9end\
\9\9end\
\9\9state.cut_account_name = plain:sub(1, last):gsub(\"%s+$\", \"\") .. \"...\"\
\9else\
\9\9state.cut_account_name = name\
\9end\
end\
text = state.cut_account_name",
								kind = "code",
							},
							visible = {
								conditions = {
									rows = {
										{
											join = "and",
											lhs = {
												field = "profile.account_name",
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
					id = "account_name",
					label = "Account Name",
					offset = {
						-52.25,
						133.5,
					},
					style = {
						align = "center_left",
						color = {
							190,
							236,
							224,
							198,
						},
						font_size = 11,
						font_type = "proxima_nova_bold",
						segment_order = {
							1,
						},
						shadow = true,
						shrink_to_fit = true,
						size = {
							96,
							19,
						},
					},
					type = "text",
					values = {
						mode = "fixed",
						opacity = 1,
						text = "Text",
						value_mode = "chain",
					},
				},
				{
					callbacks = {
						value = {
							material = {
								field = "pocketables.icon",
								kind = "source",
								options = {
									variant = "simple",
								},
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
					id = "pocketable_icon",
					label = "Pocketable Icon",
					offset = {
						-71,
						200.5,
					},
					style = {
						color = {
							255,
							255,
							255,
							255,
						},
						size = {
							15,
							15,
						},
					},
					type = "rect",
					values = {
						color_fallback = {
							84,
							255,
							255,
							255,
						},
						material_fallback = "content/ui/materials/icons/pocketables/hud/small/party_ammo_crate",
						rotation = 0,
					},
				},
				{
					callbacks = {
						value = {
							color = {
								field = "stimms.held_color",
								kind = "source",
								source = "player_2",
							},
							material = {
								field = "stimms.icon",
								kind = "source",
								options = {
									variant = "simple",
								},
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
					id = "stimm_icon",
					label = "Stimm Icon",
					offset = {
						-53.75,
						200.5,
					},
					style = {
						color = {
							255,
							255,
							255,
							255,
						},
						size = {
							15,
							15,
						},
					},
					type = "rect",
					values = {
						color_fallback = {
							83,
							255,
							255,
							255,
						},
						material_fallback = "content/ui/materials/icons/pocketables/hud/small/party_syringe_ability",
						rotation = 0,
					},
				},
				{
					callbacks = {
						value = {
							color = {
								kind = "thresholds",
								thresholds = {
									current = {
										field = "ability.resource_pool.resource_percent",
										kind = "source",
										source = "player_2",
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
											pct = 0,
										},
										{
											color = {
												255,
												227,
												144,
												5,
											},
											pct = 10,
										},
										{
											color = {
												255,
												132,
												170,
												77,
											},
											pct = 25,
										},
										{
											color = {
												255,
												236,
												224,
												198,
											},
											pct = 100,
										},
									},
									max = {
										kind = "fixed",
										value = 100,
									},
									scale = "percent",
								},
							},
							text = {
								field = "ability.secondary.charges",
								kind = "source",
								source = "player_2",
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
									},
								},
								kind = "conditions",
							},
						},
					},
					id = "ability_icon_2_count",
					label = "Second Ability Count",
					offset = {
						16.75,
						201.25,
					},
					style = {
						align = "right",
						color = {
							255,
							236,
							224,
							198,
						},
						decimals = 0,
						font_size = 16,
						font_type = "mono_tide_bold",
						shadow = true,
						size = {
							27,
							17,
						},
					},
					type = "text",
					values = {
						mode = "fixed",
					},
				},
				{
					callbacks = {
						value = {
							color = {
								kind = "fixed",
							},
							material = {
								field = "ability.secondary.icon",
								kind = "source",
								options = {
									mask = "gradient_radial_invert",
								},
								source = "player_2",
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
									},
								},
								kind = "conditions",
							},
						},
					},
					id = "ability_icon_2",
					label = "Second Ability Icon",
					offset = {
						7.75,
						198.25,
					},
					style = {
						color = {
							255,
							255,
							255,
							255,
						},
						size = {
							21.75,
							20.25,
						},
					},
					type = "rect",
					values = {
						material = "content/ui/materials/hud/icons/party_throwable",
						rotation = 0,
					},
				},
				{
					callbacks = {
						value = {
							color = {
								kind = "thresholds",
								thresholds = {
									current = {
										field = "blitz.count_percent",
										kind = "source",
										source = "player_2",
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
											pct = 0,
										},
										{
											color = {
												255,
												227,
												144,
												5,
											},
											pct = 1,
										},
										{
											color = {
												255,
												132,
												170,
												77,
											},
											pct = 34,
										},
										{
											color = {
												255,
												236,
												224,
												198,
											},
											pct = 100,
										},
									},
									max = {
										kind = "fixed",
										value = 100,
									},
									scale = "percent",
								},
							},
							text = {
								field = "blitz.count",
								kind = "source",
								source = "player_2",
							},
							text2 = {
								field = "equipment.melee_special_charges",
								kind = "source",
								source = "player_2",
							},
							visible = {
								conditions = {
									rows = {
										{
											join = "and",
											lhs = {
												field = "blitz.uses_charges",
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
					id = "nades",
					label = "Blitz Count",
					offset = {
						16.75,
						201.25,
					},
					style = {
						align = "right",
						color = {
							255,
							236,
							224,
							198,
						},
						decimals = 0,
						font_size = 16,
						font_type = "mono_tide_bold",
						shadow = true,
						size = {
							27,
							17,
						},
					},
					type = "text",
					values = {
						mode = "fixed",
						mode2 = "fixed",
					},
				},
				{
					callbacks = {
						value = {
							color = {
								kind = "fixed",
							},
							material = {
								field = "blitz.icon",
								kind = "source",
								source = "player_2",
							},
							visible = {
								conditions = {
									rows = {
										{
											join = "and",
											lhs = {
												field = "blitz.uses_charges",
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
					id = "blitz_icon",
					label = "Blitz Icon",
					offset = {
						2.5,
						196,
					},
					style = {
						color = {
							255,
							255,
							255,
							255,
						},
						size = {
							25.5,
							24,
						},
					},
					type = "rect",
					values = {
						material = "content/ui/materials/hud/icons/party_throwable",
						rotation = 0,
					},
				},
				{
					callbacks = {
						value = {
							color = {
								kind = "thresholds",
								thresholds = {
									current = {
										field = "equipment.ranged_is_equipped",
										kind = "source",
										source = "player_2",
										value = false,
									},
									list = {
										{
											color = {
												255,
												236,
												224,
												198,
											},
											pct = 0,
										},
										{
											color = {
												105,
												169,
												191,
												153,
											},
											pct = 25,
										},
										{
											color = {
												105,
												169,
												191,
												153,
											},
											pct = 50,
										},
									},
									max = {
										field = "ability.progress_percent_to_max_charges",
										kind = "source",
										source = "player_2",
										value = 100,
									},
									scale = "boolean",
								},
							},
							material = {
								field = "equipment.icon",
								kind = "source",
								options = {
									weapon = "ranged",
								},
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
					id = "ranged_icon",
					label = "Ranged Icon",
					offset = {
						-50.75,
						224.5,
					},
					style = {
						color = {
							255,
							236,
							224,
							198,
						},
						size = {
							91.5,
							36.75,
						},
					},
					type = "rect",
					values = {
						clip_amount = 100,
						clip_mode = "clip_center",
						material = "content/ui/materials/hud/icons/party_ammo",
						rotation = 0,
					},
				},
				{
					callbacks = {
						value = {
							color = {
								kind = "thresholds",
								thresholds = {
									current = {
										field = "equipment.melee_is_equipped",
										kind = "source",
										source = "player_2",
										value = false,
									},
									list = {
										{
											color = {
												255,
												236,
												224,
												198,
											},
											pct = 0,
										},
										{
											color = {
												105,
												169,
												191,
												153,
											},
											pct = 25,
										},
										{
											color = {
												105,
												169,
												191,
												153,
											},
											pct = 50,
										},
									},
									max = {
										kind = "fixed",
										value = 100,
									},
									scale = "boolean",
								},
							},
							material = {
								field = "equipment.icon",
								kind = "source",
								options = {
									weapon = "melee",
								},
								source = "player_2",
							},
							material_fallback = {
								kind = "fixed",
							},
							visible = {
								conditions = {
									rows = {},
								},
								kind = "conditions",
							},
						},
					},
					id = "melee_icon",
					label = "Melee Icon",
					offset = {
						-151.25,
						224.5,
					},
					style = {
						color = {
							255,
							236,
							224,
							198,
						},
						size = {
							92.25,
							36.75,
						},
					},
					type = "rect",
					values = {
						clip_amount = 100,
						clip_mode = "clip_center",
						material = "content/ui/materials/hud/icons/party_ammo",
						rotation = 0,
					},
				},
				{
					callbacks = {
						value = {
							color = {
								kind = "thresholds",
								thresholds = {
									current = {
										field = "equipment.ammo_rounds_remaining_percent",
										kind = "source",
										source = "player_2",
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
											pct = 0,
										},
										{
											color = {
												255,
												227,
												144,
												5,
											},
											pct = 10,
										},
										{
											color = {
												255,
												132,
												170,
												77,
											},
											pct = 25,
										},
										{
											color = {
												255,
												236,
												224,
												198,
											},
											pct = 100,
										},
									},
									max = {
										kind = "fixed",
										value = 100,
									},
									scale = "percent",
								},
							},
							text = {
								field = "equipment.ammo_rounds_remaining_percent",
								kind = "source",
								source = "player_2",
							},
							visible = {
								conditions = {
									rows = {
										{
											join = "and",
											lhs = {
												field = "equipment.ranged_uses_ammo",
												kind = "source",
												source = "player_2",
												value = "",
											},
											op = "true",
										},
									},
								},
								kind = "conditions",
							},
						},
					},
					id = "ammo_percent",
					label = "Ammo %",
					offset = {
						-34.25,
						198.25,
					},
					style = {
						font_size = 16,
						font_type = "proxima_nova_bold",
						shadow = true,
						size = {
							59,
							24,
						},
					},
					type = "text",
					values = {
						mode = "fixed",
						text = "Text",
						text2 = "%",
						value_mode = "chain",
					},
				},
				{
					callbacks = {
						value = {
							text = {
								kind = "fixed",
							},
							text2 = {
								field = "state.seconds_until_rescuable",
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
					id = "rescue_text",
					label = "Rescue In...",
					offset = {
						-71,
						178.75,
					},
					players = {
						player_2 = {
							dead = true,
						},
					},
					style = {
						align = "center_center",
						color = {
							255,
							255,
							255,
							255,
						},
						font_size = 16,
						font_type = "mono_tide_bold",
						shrink_to_fit = true,
						size = {
							114,
							16,
						},
					},
					type = "text",
					values = {
						mode = "fixed",
						mode2 = "fixed",
						text = "Rescue: ",
						text3 = " sec",
						value_mode = "chain",
					},
				},
				{
					callbacks = {
						value = {
							text = {
								kind = "fixed",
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
												field = "state.hogtied",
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
					id = "hogtied",
					label = "Hogtied",
					offset = {
						-65.75,
						178.75,
					},
					style = {
						align = "top_center",
						color = {
							255,
							255,
							8,
							82,
						},
						font_size = 24,
						font_type = "mono_tide_bold",
						shadow = true,
						shrink_to_fit = true,
						size = {
							105,
							16,
						},
					},
					type = "text",
					values = {
						mode = "fixed",
						mode2 = "fixed",
						text = "HOGTIED",
						text3 = " sec",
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
												field = "ability.icon",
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
					id = "ability_placeholder",
					label = "Ability Placeholder",
					offset = {
						-154.25,
						151,
					},
					style = {
						color = {
							102,
							10,
							10,
							10,
						},
						size = {
							82.5,
							69.75,
						},
					},
					type = "rect",
					values = {
						material = "content/ui/materials/icons/talents/zealot_3/zealot_3_combat",
					},
				},
				{
					callbacks = {
						value = {
							text = {
								field = "identity.text_icon",
								kind = "source",
								source = "player_2",
							},
							visible = {
								body = "state.bdi = state.bdi or get_mod(\"better_downed_indicators\")\
local p = sources.player_2\
visible = not (p and p.ability and p.ability.icon) and not (state.bdi and state.bdi.should_show(p))",
								kind = "code",
							},
						},
					},
					id = "ability_placeholder_glyph",
					label = "Ability Placeholder Glyph",
					offset = {
						-154.25,
						151,
					},
					style = {
						align = "center_center",
						color = {
							255,
							255,
							255,
							255,
						},
						font_size = 32,
						shadow = true,
						size = {
							82,
							70,
						},
					},
					type = "text",
					values = {
						mode = "fixed",
						text = "",
					},
				},
				{
					callbacks = {
						value = {
							material = {
								field = "ability.icon",
								kind = "source",
								options = {
									mask = "hexagon",
								},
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
					id = "rect_1",
					label = "Ability Icon",
					offset = {
						-149,
						154.75,
					},
					style = {
						color = {
							255,
							255,
							255,
							255,
						},
						size = {
							72,
							62.25,
						},
					},
					type = "rect",
					values = {
						material = "content/ui/materials/icons/talents/veteran_2/veteran_2_combat",
					},
				},
				{
					callbacks = {
						value = {
							visible = {
								body = "state.bdi = state.bdi or get_mod(\"better_downed_indicators\")\
visible = state.bdi and state.bdi.should_show(sources.player_2)",
								kind = "code",
							},
						},
					},
					id = "rect_1",
					label = "Hexagon Backing",
					offset = {
						-154.25,
						151,
					},
					style = {
						color = {
							150,
							0,
							0,
							0,
						},
						size = {
							82.5,
							69.75,
						},
					},
					type = "rect",
					values = {
						material = "content/ui/materials/icons/talents/zealot_3/zealot_3_combat",
					},
				},
				{
					callbacks = {
						value = {
							color = {
								body = "state.bdi = state.bdi or get_mod(\"better_downed_indicators\")\
color = state.bdi and state.bdi.get_color(sources.player_2)",
								kind = "code",
							},
							material = {
								body = "state.bdi = state.bdi or get_mod(\"better_downed_indicators\")\
material = state.bdi and state.bdi.get_icon(sources.player_2)",
								kind = "code",
							},
							visible = {
								body = "state.bdi = state.bdi or get_mod(\"better_downed_indicators\")\
visible = state.bdi and state.bdi.should_show(sources.player_2)",
								kind = "code",
							},
						},
					},
					id = "rect_1",
					label = "Status Icon",
					offset = {
						-143,
						156.25,
					},
					style = {
						color = {
							255,
							255,
							255,
							255,
						},
						size = {
							60,
							60,
						},
					},
					type = "rect",
					values = {
						material = "content/ui/materials/mission_board/circumstances/maelstrom_01",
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
							material = {
								kind = "fixed",
							},
							visible = {
								field = "ability.is_ready",
								kind = "source",
								source = "player_2",
							},
						},
					},
					id = "ability_ready",
					label = "Ability Ready Glow",
					offset = {
						-158,
						144.25,
					},
					style = {
						color = {
							150,
							169,
							191,
							153,
						},
						size = {
							90.75,
							82.5,
						},
						transition = {
							fade_in = 0.20000000000000001,
						},
					},
					type = "rect",
					values = {
						material = "content/ui/materials/frames/talents/nodes/hex_frame_glow",
					},
				},
				{
					callbacks = {
						value = {
							material = {
								kind = "fixed",
							},
						},
					},
					id = "combat_frame_inner",
					label = "Combat Frame Inner",
					offset = {
						-161.75,
						136,
					},
					style = {
						color = {
							255,
							169,
							191,
							153,
						},
						size = {
							99.75,
							99.75,
						},
					},
					type = "rect",
					values = {
						material = "content/ui/materials/icons/talents/hud/combat_frame_inner",
					},
				},
			},
			offset = {
				-181,
				245,
			},
			opacity = {
				kind = "fixed",
				value = 1,
			},
			read_from = {
				offer = false,
			},
			save_name = "compact_player_panel_2",
			screen_anchor = "bottom",
			shift = {
				body = "local p2, p3, p4 = sources.player_2, sources.player_3, sources.player_4\
local h2 = p2 and p2.state and p2.state.exists and not p2.state.bot\
local h3 = p3 and p3.state and p3.state.exists and not p3.state.bot\
local h4 = p4 and p4.state and p4.state.exists and not p4.state.bot\
local count = (h2 and 1 or 0) + (h3 and 1 or 0) + (h4 and 1 or 0)\
local dx = count == 1 and 234 or count == 2 and 117 or 0\
local c = state.center\
if not c or c[1] ~= dx then\
\9c = { dx, 0 }\
\9state.center = c\
end\
shift = c",
				kind = "code",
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
												source = "player_2",
											},
											op = "true",
										},
									},
								},
								value = {
									255,
									255,
									31,
									31,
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
												source = "player_2",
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
			},
			version = 10,
			visible = {
				conditions = {
					rows = {
						{
							join = "and",
							lhs = {
								field = "state.exists",
								kind = "source",
								source = "player_2",
							},
							op = "true",
						},
						{
							join = "and",
							lhs = {
								field = "state.bot",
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
		{
			design_aspect = 1.7777777777777777,
			design_hud_scale = 1,
			design_resolution = {
				2560,
				1440,
			},
			gamemodes = {
				expedition = true,
				mission = true,
			},
			grid_cols = 0,
			grid_rows = 0,
			label = "Compact Player Panel 3",
			library_label = "Compact Player Panel 3",
			localizations = {},
			member_id = "compact_player_panel_3",
			name = "compact_player_panel_3",
			nodes = {
				{
					id = "shade_1",
					label = "Soft Shade 1",
					offset = {
						-188,
						95,
					},
					style = {
						color = {
							120,
							15,
							12,
							9,
						},
						size = {
							205,
							195,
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
						-167,
						95,
					},
					style = {
						color = {
							120,
							15,
							12,
							9,
						},
						size = {
							205,
							195,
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
						-146,
						95,
					},
					style = {
						color = {
							120,
							15,
							12,
							9,
						},
						size = {
							205,
							195,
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
						-125,
						95,
					},
					style = {
						color = {
							120,
							15,
							12,
							9,
						},
						size = {
							205,
							195,
						},
					},
					type = "rect",
					values = {
						material = "content/ui/materials/masks/gradient_radial",
					},
				},
				{
					id = "row_line",
					label = "Weapon Row Line",
					offset = {
						-154.25,
						223.75,
					},
					style = {
						color = {
							150,
							169,
							191,
							153,
						},
						size = {
							198,
							1.5,
						},
					},
					type = "rect",
					values = {},
				},
				{
					id = "weapon_divider",
					label = "Weapon Divider",
					offset = {
						-56,
						229,
					},
					style = {
						color = {
							150,
							169,
							191,
							153,
						},
						size = {
							1.5,
							26.25,
						},
					},
					type = "rect",
					values = {},
				},
				{
					id = "rect_6",
					label = "Backing Color",
					offset = {
						-70.25,
						172.75,
					},
					style = {
						color = {
							128,
							15,
							12,
							9,
						},
						size = {
							114,
							23.25,
						},
					},
					type = "rect",
					values = {},
				},
				{
					id = "accent_line",
					label = "Accent Line",
					offset = {
						-70.25,
						196.75,
					},
					style = {
						color = {
							255,
							169,
							191,
							153,
						},
						size = {
							114,
							1.5,
						},
					},
					type = "rect",
					values = {},
				},
				{
					id = "name_line",
					label = "Name Line",
					offset = {
						-70.25,
						169.75,
					},
					style = {
						color = {
							255,
							169,
							191,
							153,
						},
						size = {
							114,
							1.5,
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
								source = "player_3",
							},
							visible = {
								conditions = {
									rows = {
										{
											join = "and",
											lhs = {
												field = "state.in_play",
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
					id = "health_frame",
					label = "Health Segment Frame",
					offset = {
						-70.25,
						186.25,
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
						rotation = 0,
						segment_gap = 4,
						size = {
							114,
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
								source = "player_3",
							},
							max = {
								kind = "fixed",
							},
							segments = {
								field = "status.wounds_max",
								kind = "source",
								source = "player_3",
							},
							visible = {
								conditions = {
									rows = {
										{
											join = "and",
											lhs = {
												field = "state.in_play",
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
					id = "health_bar",
					label = "Health Bar",
					offset = {
						-69.5,
						187,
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
						rotation = 0,
						segment_gap = 5.5,
						size = {
							112.5,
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
							segments = {
								field = "ability.max_charges",
								kind = "source",
								source = "player_3",
							},
							visible = {
								conditions = {
									rows = {
										{
											join = "and",
											lhs = {
												field = "state.in_play",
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
					id = "charge_frame",
					label = "Ability Charge Frame",
					offset = {
						-70.25,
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
							111,
							125,
							103,
						},
						segment_gap = 3,
						size = {
							114,
							4.5,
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
								field = "identity.slot_color",
								kind = "source",
								source = "player_3",
							},
							current = {
								field = "ability.progress_percent_to_max_charges",
								kind = "source",
								source = "player_3",
							},
							max = {
								kind = "fixed",
							},
							segments = {
								field = "ability.max_charges",
								kind = "source",
								source = "player_3",
							},
							thresholds = {
								kind = "fixed",
							},
							visible = {
								conditions = {
									rows = {
										{
											join = "and",
											lhs = {
												field = "state.in_play",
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
					id = "ability_charge_bar",
					label = "Ability Charge Bar",
					offset = {
						-69.5,
						173.5,
					},
					style = {
						bg_color = {
							255,
							28,
							25,
							21,
						},
						color = {
							255,
							57,
							223,
							186,
						},
						segment_gap = 4.5,
						size = {
							112.5,
							3,
						},
						thresholds = {
							{
								color = {
									255,
									248,
									80,
									63,
								},
								pct = 0,
							},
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
								source = "player_3",
							},
							max = {
								kind = "fixed",
							},
							segments = {
								field = "status.wounds_max",
								kind = "source",
								source = "player_3",
							},
							visible = {
								conditions = {
									rows = {
										{
											join = "and",
											lhs = {
												field = "state.in_play",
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
					id = "corruption_bar",
					label = "Corruption Bar",
					offset = {
						-69.5,
						187,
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
						orientation = "right_left",
						rotation = 0,
						segment_gap = 5.5,
						size = {
							112.5,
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
					},
					type = "progress_bar",
					values = {
						current = 68,
						max = 100,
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
												field = "state.in_play",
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
					id = "toughness_frame",
					label = "Toughness Frame",
					offset = {
						-70.25,
						178.75,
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
						segment_gap = 4,
						size = {
							114,
							6,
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
								source = "player_3",
							},
							max = {
								kind = "fixed",
							},
							visible = {
								conditions = {
									rows = {
										{
											join = "and",
											lhs = {
												field = "state.in_play",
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
					id = "progress_bar_1",
					label = "Toughness Bar",
					offset = {
						-69.5,
						179.5,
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
						segment_gap = 4,
						size = {
							112.5,
							4.5,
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
								field = "identity.slot_color",
								kind = "source",
								source = "player_3",
							},
							font_size = {
								kind = "fixed",
							},
							text = {
								field = "identity.text_icon",
								kind = "source",
								source = "player_3",
							},
						},
					},
					id = "class_icon",
					label = "Class Icon",
					offset = {
						-70.25,
						150.25,
					},
					style = {
						align = "center_center",
						color = {
							255,
							255,
							255,
							255,
						},
						font_size = 15,
						font_type = "proxima_nova_bold",
						segment_order = {
							1,
						},
						shadow = true,
						size = {
							16,
							19,
						},
					},
					type = "text",
					values = {
						mode = "fixed",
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
							font_size = {
								kind = "fixed",
							},
							text = {
								body = "local p = sources.player_3\
local name = p and p.profile and p.profile.name or \"\"\
if state.full_name ~= name then\
\9state.full_name = name\
\9local plain = name:gsub(\"{#[^}]*}\", \"\")\
\9local _, length = plain:gsub(\"[^\\128-\\191]\", \"\")\
\9if length > 22 then\
\9\9local count, last = 0, #plain\
\9\9for i = 1, #plain do\
\9\9\9local byte = plain:byte(i)\
\9\9\9if byte < 128 or byte > 191 then\
\9\9\9\9count = count + 1\
\9\9\9\9if count == 21 then\
\9\9\9\9\9last = i - 1\
\9\9\9\9\9break\
\9\9\9\9end\
\9\9\9end\
\9\9end\
\9\9state.cut_name = plain:sub(1, last):gsub(\"%s+$\", \"\") .. \"...\"\
\9else\
\9\9state.cut_name = name\
\9end\
end\
text = state.cut_name",
								kind = "code",
							},
						},
					},
					id = "character_name",
					label = "Character Name",
					offset = {
						-52.25,
						149.5,
					},
					style = {
						align = "center_left",
						color = {
							255,
							255,
							255,
							255,
						},
						font_size = 14,
						font_type = "proxima_nova_bold",
						segment_order = {
							1,
						},
						shadow = true,
						shrink_to_fit = true,
						size = {
							96,
							19,
						},
					},
					type = "text",
					values = {
						mode = "fixed",
						text = "Text",
						value_mode = "chain",
					},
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
							text = {
								field = "profile.platform_icon",
								kind = "source",
								source = "player_3",
							},
							visible = {
								conditions = {
									rows = {
										{
											join = "and",
											lhs = {
												field = "profile.account_name",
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
					id = "account_icon",
					label = "Account Icon",
					offset = {
						-70.25,
						132.75,
					},
					style = {
						align = "center_center",
						color = {
							190,
							236,
							224,
							198,
						},
						font_size = 12,
						font_type = "proxima_nova_bold",
						segment_order = {
							1,
						},
						shadow = true,
						size = {
							16,
							19,
						},
					},
					type = "text",
					values = {
						mode = "fixed",
						text = "",
						value_mode = "chain",
					},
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
							text = {
								body = "local p = sources.player_3\
local name = p and p.profile and p.profile.account_name or \"\"\
if state.full_account_name ~= name then\
\9state.full_account_name = name\
\9local plain = name:gsub(\"{#[^}]*}\", \"\")\
\9local _, length = plain:gsub(\"[^\\128-\\191]\", \"\")\
\9if length > 22 then\
\9\9local count, last = 0, #plain\
\9\9for i = 1, #plain do\
\9\9\9local byte = plain:byte(i)\
\9\9\9if byte < 128 or byte > 191 then\
\9\9\9\9count = count + 1\
\9\9\9\9if count == 21 then\
\9\9\9\9\9last = i - 1\
\9\9\9\9\9break\
\9\9\9\9end\
\9\9\9end\
\9\9end\
\9\9state.cut_account_name = plain:sub(1, last):gsub(\"%s+$\", \"\") .. \"...\"\
\9else\
\9\9state.cut_account_name = name\
\9end\
end\
text = state.cut_account_name",
								kind = "code",
							},
							visible = {
								conditions = {
									rows = {
										{
											join = "and",
											lhs = {
												field = "profile.account_name",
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
					id = "account_name",
					label = "Account Name",
					offset = {
						-52.25,
						133.5,
					},
					style = {
						align = "center_left",
						color = {
							190,
							236,
							224,
							198,
						},
						font_size = 11,
						font_type = "proxima_nova_bold",
						segment_order = {
							1,
						},
						shadow = true,
						shrink_to_fit = true,
						size = {
							96,
							19,
						},
					},
					type = "text",
					values = {
						mode = "fixed",
						opacity = 1,
						text = "Text",
						value_mode = "chain",
					},
				},
				{
					callbacks = {
						value = {
							material = {
								field = "pocketables.icon",
								kind = "source",
								options = {
									variant = "simple",
								},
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
					id = "pocketable_icon",
					label = "Pocketable Icon",
					offset = {
						-71,
						200.5,
					},
					style = {
						color = {
							255,
							255,
							255,
							255,
						},
						size = {
							15,
							15,
						},
					},
					type = "rect",
					values = {
						color_fallback = {
							84,
							255,
							255,
							255,
						},
						material_fallback = "content/ui/materials/icons/pocketables/hud/small/party_ammo_crate",
						rotation = 0,
					},
				},
				{
					callbacks = {
						value = {
							color = {
								field = "stimms.held_color",
								kind = "source",
								source = "player_3",
							},
							material = {
								field = "stimms.icon",
								kind = "source",
								options = {
									variant = "simple",
								},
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
					id = "stimm_icon",
					label = "Stimm Icon",
					offset = {
						-53.75,
						200.5,
					},
					style = {
						color = {
							255,
							255,
							255,
							255,
						},
						size = {
							15,
							15,
						},
					},
					type = "rect",
					values = {
						color_fallback = {
							83,
							255,
							255,
							255,
						},
						material_fallback = "content/ui/materials/icons/pocketables/hud/small/party_syringe_ability",
						rotation = 0,
					},
				},
				{
					callbacks = {
						value = {
							color = {
								kind = "thresholds",
								thresholds = {
									current = {
										field = "ability.resource_pool.resource_percent",
										kind = "source",
										source = "player_3",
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
											pct = 0,
										},
										{
											color = {
												255,
												227,
												144,
												5,
											},
											pct = 10,
										},
										{
											color = {
												255,
												132,
												170,
												77,
											},
											pct = 25,
										},
										{
											color = {
												255,
												236,
												224,
												198,
											},
											pct = 100,
										},
									},
									max = {
										kind = "fixed",
										value = 100,
									},
									scale = "percent",
								},
							},
							text = {
								field = "ability.secondary.charges",
								kind = "source",
								source = "player_3",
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
									},
								},
								kind = "conditions",
							},
						},
					},
					id = "ability_icon_2_count",
					label = "Second Ability Count",
					offset = {
						16.75,
						201.25,
					},
					style = {
						align = "right",
						color = {
							255,
							236,
							224,
							198,
						},
						decimals = 0,
						font_size = 16,
						font_type = "mono_tide_bold",
						shadow = true,
						size = {
							27,
							17,
						},
					},
					type = "text",
					values = {
						mode = "fixed",
					},
				},
				{
					callbacks = {
						value = {
							color = {
								kind = "fixed",
							},
							material = {
								field = "ability.secondary.icon",
								kind = "source",
								options = {
									mask = "gradient_radial_invert",
								},
								source = "player_3",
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
									},
								},
								kind = "conditions",
							},
						},
					},
					id = "ability_icon_2",
					label = "Second Ability Icon",
					offset = {
						7.75,
						198.25,
					},
					style = {
						color = {
							255,
							255,
							255,
							255,
						},
						size = {
							21.75,
							20.25,
						},
					},
					type = "rect",
					values = {
						material = "content/ui/materials/hud/icons/party_throwable",
						rotation = 0,
					},
				},
				{
					callbacks = {
						value = {
							color = {
								kind = "thresholds",
								thresholds = {
									current = {
										field = "blitz.count_percent",
										kind = "source",
										source = "player_3",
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
											pct = 0,
										},
										{
											color = {
												255,
												227,
												144,
												5,
											},
											pct = 1,
										},
										{
											color = {
												255,
												132,
												170,
												77,
											},
											pct = 34,
										},
										{
											color = {
												255,
												236,
												224,
												198,
											},
											pct = 100,
										},
									},
									max = {
										kind = "fixed",
										value = 100,
									},
									scale = "percent",
								},
							},
							text = {
								field = "blitz.count",
								kind = "source",
								source = "player_3",
							},
							text2 = {
								field = "equipment.melee_special_charges",
								kind = "source",
								source = "player_3",
							},
							visible = {
								conditions = {
									rows = {
										{
											join = "and",
											lhs = {
												field = "blitz.uses_charges",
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
					id = "nades",
					label = "Blitz Count",
					offset = {
						16.75,
						201.25,
					},
					style = {
						align = "right",
						color = {
							255,
							236,
							224,
							198,
						},
						decimals = 0,
						font_size = 16,
						font_type = "mono_tide_bold",
						shadow = true,
						size = {
							27,
							17,
						},
					},
					type = "text",
					values = {
						mode = "fixed",
						mode2 = "fixed",
					},
				},
				{
					callbacks = {
						value = {
							color = {
								kind = "fixed",
							},
							material = {
								field = "blitz.icon",
								kind = "source",
								source = "player_3",
							},
							visible = {
								conditions = {
									rows = {
										{
											join = "and",
											lhs = {
												field = "blitz.uses_charges",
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
					id = "blitz_icon",
					label = "Blitz Icon",
					offset = {
						2.5,
						196,
					},
					style = {
						color = {
							255,
							255,
							255,
							255,
						},
						size = {
							25.5,
							24,
						},
					},
					type = "rect",
					values = {
						material = "content/ui/materials/hud/icons/party_throwable",
						rotation = 0,
					},
				},
				{
					callbacks = {
						value = {
							color = {
								kind = "thresholds",
								thresholds = {
									current = {
										field = "equipment.ranged_is_equipped",
										kind = "source",
										source = "player_3",
										value = false,
									},
									list = {
										{
											color = {
												255,
												236,
												224,
												198,
											},
											pct = 0,
										},
										{
											color = {
												105,
												169,
												191,
												153,
											},
											pct = 25,
										},
										{
											color = {
												105,
												169,
												191,
												153,
											},
											pct = 50,
										},
									},
									max = {
										field = "ability.progress_percent_to_max_charges",
										kind = "source",
										source = "player_3",
										value = 100,
									},
									scale = "boolean",
								},
							},
							material = {
								field = "equipment.icon",
								kind = "source",
								options = {
									weapon = "ranged",
								},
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
					id = "ranged_icon",
					label = "Ranged Icon",
					offset = {
						-50.75,
						224.5,
					},
					style = {
						color = {
							255,
							236,
							224,
							198,
						},
						size = {
							91.5,
							36.75,
						},
					},
					type = "rect",
					values = {
						clip_amount = 100,
						clip_mode = "clip_center",
						material = "content/ui/materials/hud/icons/party_ammo",
						rotation = 0,
					},
				},
				{
					callbacks = {
						value = {
							color = {
								kind = "thresholds",
								thresholds = {
									current = {
										field = "equipment.melee_is_equipped",
										kind = "source",
										source = "player_3",
										value = false,
									},
									list = {
										{
											color = {
												255,
												236,
												224,
												198,
											},
											pct = 0,
										},
										{
											color = {
												105,
												169,
												191,
												153,
											},
											pct = 25,
										},
										{
											color = {
												105,
												169,
												191,
												153,
											},
											pct = 50,
										},
									},
									max = {
										kind = "fixed",
										value = 100,
									},
									scale = "boolean",
								},
							},
							material = {
								field = "equipment.icon",
								kind = "source",
								options = {
									weapon = "melee",
								},
								source = "player_3",
							},
							material_fallback = {
								kind = "fixed",
							},
							visible = {
								conditions = {
									rows = {},
								},
								kind = "conditions",
							},
						},
					},
					id = "melee_icon",
					label = "Melee Icon",
					offset = {
						-151.25,
						224.5,
					},
					style = {
						color = {
							255,
							236,
							224,
							198,
						},
						size = {
							92.25,
							36.75,
						},
					},
					type = "rect",
					values = {
						clip_amount = 100,
						clip_mode = "clip_center",
						material = "content/ui/materials/hud/icons/party_ammo",
						rotation = 0,
					},
				},
				{
					callbacks = {
						value = {
							color = {
								kind = "thresholds",
								thresholds = {
									current = {
										field = "equipment.ammo_rounds_remaining_percent",
										kind = "source",
										source = "player_3",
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
											pct = 0,
										},
										{
											color = {
												255,
												227,
												144,
												5,
											},
											pct = 10,
										},
										{
											color = {
												255,
												132,
												170,
												77,
											},
											pct = 25,
										},
										{
											color = {
												255,
												236,
												224,
												198,
											},
											pct = 100,
										},
									},
									max = {
										kind = "fixed",
										value = 100,
									},
									scale = "percent",
								},
							},
							text = {
								field = "equipment.ammo_rounds_remaining_percent",
								kind = "source",
								source = "player_3",
							},
							visible = {
								conditions = {
									rows = {
										{
											join = "and",
											lhs = {
												field = "equipment.ranged_uses_ammo",
												kind = "source",
												source = "player_3",
												value = "",
											},
											op = "true",
										},
									},
								},
								kind = "conditions",
							},
						},
					},
					id = "ammo_percent",
					label = "Ammo %",
					offset = {
						-34.25,
						198.25,
					},
					style = {
						font_size = 16,
						font_type = "proxima_nova_bold",
						shadow = true,
						size = {
							59,
							24,
						},
					},
					type = "text",
					values = {
						mode = "fixed",
						text = "Text",
						text2 = "%",
						value_mode = "chain",
					},
				},
				{
					callbacks = {
						value = {
							text = {
								kind = "fixed",
							},
							text2 = {
								field = "state.seconds_until_rescuable",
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
					id = "rescue_text",
					label = "Rescue In...",
					offset = {
						-71,
						178.75,
					},
					players = {
						player_3 = {
							dead = true,
						},
					},
					style = {
						align = "center_center",
						color = {
							255,
							255,
							255,
							255,
						},
						font_size = 16,
						font_type = "mono_tide_bold",
						shrink_to_fit = true,
						size = {
							114,
							16,
						},
					},
					type = "text",
					values = {
						mode = "fixed",
						mode2 = "fixed",
						text = "Rescue: ",
						text3 = " sec",
						value_mode = "chain",
					},
				},
				{
					callbacks = {
						value = {
							text = {
								kind = "fixed",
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
												field = "state.hogtied",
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
					id = "hogtied",
					label = "Hogtied",
					offset = {
						-65.75,
						178.75,
					},
					style = {
						align = "top_center",
						color = {
							255,
							255,
							8,
							82,
						},
						font_size = 24,
						font_type = "mono_tide_bold",
						shadow = true,
						shrink_to_fit = true,
						size = {
							105,
							16,
						},
					},
					type = "text",
					values = {
						mode = "fixed",
						mode2 = "fixed",
						text = "HOGTIED",
						text3 = " sec",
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
												field = "ability.icon",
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
					id = "ability_placeholder",
					label = "Ability Placeholder",
					offset = {
						-154.25,
						151,
					},
					style = {
						color = {
							102,
							10,
							10,
							10,
						},
						size = {
							82.5,
							69.75,
						},
					},
					type = "rect",
					values = {
						material = "content/ui/materials/icons/talents/zealot_3/zealot_3_combat",
					},
				},
				{
					callbacks = {
						value = {
							text = {
								field = "identity.text_icon",
								kind = "source",
								source = "player_3",
							},
							visible = {
								body = "state.bdi = state.bdi or get_mod(\"better_downed_indicators\")\
local p = sources.player_3\
visible = not (p and p.ability and p.ability.icon) and not (state.bdi and state.bdi.should_show(p))",
								kind = "code",
							},
						},
					},
					id = "ability_placeholder_glyph",
					label = "Ability Placeholder Glyph",
					offset = {
						-154.25,
						151,
					},
					style = {
						align = "center_center",
						color = {
							255,
							255,
							255,
							255,
						},
						font_size = 32,
						shadow = true,
						size = {
							82,
							70,
						},
					},
					type = "text",
					values = {
						mode = "fixed",
						text = "",
					},
				},
				{
					callbacks = {
						value = {
							material = {
								field = "ability.icon",
								kind = "source",
								options = {
									mask = "hexagon",
								},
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
					id = "rect_1",
					label = "Ability Icon",
					offset = {
						-149,
						154.75,
					},
					style = {
						color = {
							255,
							255,
							255,
							255,
						},
						size = {
							72,
							62.25,
						},
					},
					type = "rect",
					values = {
						material = "content/ui/materials/icons/talents/veteran_2/veteran_2_combat",
					},
				},
				{
					callbacks = {
						value = {
							visible = {
								body = "state.bdi = state.bdi or get_mod(\"better_downed_indicators\")\
visible = state.bdi and state.bdi.should_show(sources.player_3)",
								kind = "code",
							},
						},
					},
					id = "rect_1",
					label = "Hexagon Backing",
					offset = {
						-154.25,
						151,
					},
					style = {
						color = {
							150,
							0,
							0,
							0,
						},
						size = {
							82.5,
							69.75,
						},
					},
					type = "rect",
					values = {
						material = "content/ui/materials/icons/talents/zealot_3/zealot_3_combat",
					},
				},
				{
					callbacks = {
						value = {
							color = {
								body = "state.bdi = state.bdi or get_mod(\"better_downed_indicators\")\
color = state.bdi and state.bdi.get_color(sources.player_3)",
								kind = "code",
							},
							material = {
								body = "state.bdi = state.bdi or get_mod(\"better_downed_indicators\")\
material = state.bdi and state.bdi.get_icon(sources.player_3)",
								kind = "code",
							},
							visible = {
								body = "state.bdi = state.bdi or get_mod(\"better_downed_indicators\")\
visible = state.bdi and state.bdi.should_show(sources.player_3)",
								kind = "code",
							},
						},
					},
					id = "rect_1",
					label = "Status Icon",
					offset = {
						-143,
						156.25,
					},
					style = {
						color = {
							255,
							255,
							255,
							255,
						},
						size = {
							60,
							60,
						},
					},
					type = "rect",
					values = {
						material = "content/ui/materials/mission_board/circumstances/maelstrom_01",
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
							material = {
								kind = "fixed",
							},
							visible = {
								field = "ability.is_ready",
								kind = "source",
								source = "player_3",
							},
						},
					},
					id = "ability_ready",
					label = "Ability Ready Glow",
					offset = {
						-158,
						144.25,
					},
					style = {
						color = {
							150,
							169,
							191,
							153,
						},
						size = {
							90.75,
							82.5,
						},
						transition = {
							fade_in = 0.20000000000000001,
						},
					},
					type = "rect",
					values = {
						material = "content/ui/materials/frames/talents/nodes/hex_frame_glow",
					},
				},
				{
					callbacks = {
						value = {
							material = {
								kind = "fixed",
							},
						},
					},
					id = "combat_frame_inner",
					label = "Combat Frame Inner",
					offset = {
						-161.75,
						136,
					},
					style = {
						color = {
							255,
							169,
							191,
							153,
						},
						size = {
							99.75,
							99.75,
						},
					},
					type = "rect",
					values = {
						material = "content/ui/materials/icons/talents/hud/combat_frame_inner",
					},
				},
			},
			offset = {
				53,
				245,
			},
			opacity = {
				kind = "fixed",
				value = 1,
			},
			save_name = "compact_player_panel_3",
			screen_anchor = "bottom",
			shift = {
				body = "local p2, p3, p4 = sources.player_2, sources.player_3, sources.player_4\
local h2 = p2 and p2.state and p2.state.exists and not p2.state.bot\
local h3 = p3 and p3.state and p3.state.exists and not p3.state.bot\
local h4 = p4 and p4.state and p4.state.exists and not p4.state.bot\
local count = (h2 and 1 or 0) + (h3 and 1 or 0) + (h4 and 1 or 0)\
local dx = count == 2 and (h2 and 117 or -117) or 0\
local c = state.center\
if not c or c[1] ~= dx then\
\9c = { dx, 0 }\
\9state.center = c\
end\
shift = c",
				kind = "code",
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
												source = "player_3",
											},
											op = "true",
										},
									},
								},
								value = {
									255,
									255,
									31,
									31,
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
												source = "player_3",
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
			},
			version = 10,
			visible = {
				conditions = {
					rows = {
						{
							join = "and",
							lhs = {
								field = "state.exists",
								kind = "source",
								source = "player_3",
							},
							op = "true",
						},
						{
							join = "and",
							lhs = {
								field = "state.bot",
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
		{
			design_aspect = 1.7777777777777777,
			design_hud_scale = 1,
			design_resolution = {
				2560,
				1440,
			},
			gamemodes = {
				expedition = true,
				mission = true,
			},
			grid_cols = 0,
			grid_rows = 0,
			label = "Compact Player Panel 4",
			library_label = "Compact Player Panel 4",
			localizations = {},
			member_id = "compact_player_panel_4",
			name = "compact_player_panel_4",
			nodes = {
				{
					id = "shade_1",
					label = "Soft Shade 1",
					offset = {
						-188,
						95,
					},
					style = {
						color = {
							120,
							15,
							12,
							9,
						},
						size = {
							205,
							195,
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
						-167,
						95,
					},
					style = {
						color = {
							120,
							15,
							12,
							9,
						},
						size = {
							205,
							195,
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
						-146,
						95,
					},
					style = {
						color = {
							120,
							15,
							12,
							9,
						},
						size = {
							205,
							195,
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
						-125,
						95,
					},
					style = {
						color = {
							120,
							15,
							12,
							9,
						},
						size = {
							205,
							195,
						},
					},
					type = "rect",
					values = {
						material = "content/ui/materials/masks/gradient_radial",
					},
				},
				{
					id = "row_line",
					label = "Weapon Row Line",
					offset = {
						-154.25,
						223.75,
					},
					style = {
						color = {
							150,
							169,
							191,
							153,
						},
						size = {
							198,
							1.5,
						},
					},
					type = "rect",
					values = {},
				},
				{
					id = "weapon_divider",
					label = "Weapon Divider",
					offset = {
						-56,
						229,
					},
					style = {
						color = {
							150,
							169,
							191,
							153,
						},
						size = {
							1.5,
							26.25,
						},
					},
					type = "rect",
					values = {},
				},
				{
					id = "rect_6",
					label = "Backing Color",
					offset = {
						-70.25,
						172.75,
					},
					style = {
						color = {
							128,
							15,
							12,
							9,
						},
						size = {
							114,
							23.25,
						},
					},
					type = "rect",
					values = {},
				},
				{
					id = "accent_line",
					label = "Accent Line",
					offset = {
						-70.25,
						196.75,
					},
					style = {
						color = {
							255,
							169,
							191,
							153,
						},
						size = {
							114,
							1.5,
						},
					},
					type = "rect",
					values = {},
				},
				{
					id = "name_line",
					label = "Name Line",
					offset = {
						-70.25,
						169.75,
					},
					style = {
						color = {
							255,
							169,
							191,
							153,
						},
						size = {
							114,
							1.5,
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
								source = "player_4",
							},
							visible = {
								conditions = {
									rows = {
										{
											join = "and",
											lhs = {
												field = "state.in_play",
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
					id = "health_frame",
					label = "Health Segment Frame",
					offset = {
						-70.25,
						186.25,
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
						rotation = 0,
						segment_gap = 4,
						size = {
							114,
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
								source = "player_4",
							},
							max = {
								kind = "fixed",
							},
							segments = {
								field = "status.wounds_max",
								kind = "source",
								source = "player_4",
							},
							visible = {
								conditions = {
									rows = {
										{
											join = "and",
											lhs = {
												field = "state.in_play",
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
					id = "health_bar",
					label = "Health Bar",
					offset = {
						-69.5,
						187,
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
						rotation = 0,
						segment_gap = 5.5,
						size = {
							112.5,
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
							segments = {
								field = "ability.max_charges",
								kind = "source",
								source = "player_4",
							},
							visible = {
								conditions = {
									rows = {
										{
											join = "and",
											lhs = {
												field = "state.in_play",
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
					id = "charge_frame",
					label = "Ability Charge Frame",
					offset = {
						-70.25,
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
							111,
							125,
							103,
						},
						segment_gap = 3,
						size = {
							114,
							4.5,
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
								field = "identity.slot_color",
								kind = "source",
								source = "player_4",
							},
							current = {
								field = "ability.progress_percent_to_max_charges",
								kind = "source",
								source = "player_4",
							},
							max = {
								kind = "fixed",
							},
							segments = {
								field = "ability.max_charges",
								kind = "source",
								source = "player_4",
							},
							thresholds = {
								kind = "fixed",
							},
							visible = {
								conditions = {
									rows = {
										{
											join = "and",
											lhs = {
												field = "state.in_play",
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
					id = "ability_charge_bar",
					label = "Ability Charge Bar",
					offset = {
						-69.5,
						173.5,
					},
					style = {
						bg_color = {
							255,
							28,
							25,
							21,
						},
						color = {
							255,
							57,
							223,
							186,
						},
						segment_gap = 4.5,
						size = {
							112.5,
							3,
						},
						thresholds = {
							{
								color = {
									255,
									248,
									80,
									63,
								},
								pct = 0,
							},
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
								source = "player_4",
							},
							max = {
								kind = "fixed",
							},
							segments = {
								field = "status.wounds_max",
								kind = "source",
								source = "player_4",
							},
							visible = {
								conditions = {
									rows = {
										{
											join = "and",
											lhs = {
												field = "state.in_play",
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
					id = "corruption_bar",
					label = "Corruption Bar",
					offset = {
						-69.5,
						187,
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
						orientation = "right_left",
						rotation = 0,
						segment_gap = 5.5,
						size = {
							112.5,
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
					},
					type = "progress_bar",
					values = {
						current = 68,
						max = 100,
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
												field = "state.in_play",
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
					id = "toughness_frame",
					label = "Toughness Frame",
					offset = {
						-70.25,
						178.75,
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
						segment_gap = 4,
						size = {
							114,
							6,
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
								source = "player_4",
							},
							max = {
								kind = "fixed",
							},
							visible = {
								conditions = {
									rows = {
										{
											join = "and",
											lhs = {
												field = "state.in_play",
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
					id = "progress_bar_1",
					label = "Toughness Bar",
					offset = {
						-69.5,
						179.5,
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
						segment_gap = 4,
						size = {
							112.5,
							4.5,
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
								field = "identity.slot_color",
								kind = "source",
								source = "player_4",
							},
							font_size = {
								kind = "fixed",
							},
							text = {
								field = "identity.text_icon",
								kind = "source",
								source = "player_4",
							},
						},
					},
					id = "class_icon",
					label = "Class Icon",
					offset = {
						-70.25,
						150.25,
					},
					style = {
						align = "center_center",
						color = {
							255,
							255,
							255,
							255,
						},
						font_size = 15,
						font_type = "proxima_nova_bold",
						segment_order = {
							1,
						},
						shadow = true,
						size = {
							16,
							19,
						},
					},
					type = "text",
					values = {
						mode = "fixed",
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
							font_size = {
								kind = "fixed",
							},
							text = {
								body = "local p = sources.player_4\
local name = p and p.profile and p.profile.name or \"\"\
if state.full_name ~= name then\
\9state.full_name = name\
\9local plain = name:gsub(\"{#[^}]*}\", \"\")\
\9local _, length = plain:gsub(\"[^\\128-\\191]\", \"\")\
\9if length > 22 then\
\9\9local count, last = 0, #plain\
\9\9for i = 1, #plain do\
\9\9\9local byte = plain:byte(i)\
\9\9\9if byte < 128 or byte > 191 then\
\9\9\9\9count = count + 1\
\9\9\9\9if count == 21 then\
\9\9\9\9\9last = i - 1\
\9\9\9\9\9break\
\9\9\9\9end\
\9\9\9end\
\9\9end\
\9\9state.cut_name = plain:sub(1, last):gsub(\"%s+$\", \"\") .. \"...\"\
\9else\
\9\9state.cut_name = name\
\9end\
end\
text = state.cut_name",
								kind = "code",
							},
						},
					},
					id = "character_name",
					label = "Character Name",
					offset = {
						-52.25,
						149.5,
					},
					style = {
						align = "center_left",
						color = {
							255,
							255,
							255,
							255,
						},
						font_size = 14,
						font_type = "proxima_nova_bold",
						segment_order = {
							1,
						},
						shadow = true,
						shrink_to_fit = true,
						size = {
							96,
							19,
						},
					},
					type = "text",
					values = {
						mode = "fixed",
						text = "Text",
						value_mode = "chain",
					},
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
							text = {
								field = "profile.platform_icon",
								kind = "source",
								source = "player_4",
							},
							visible = {
								conditions = {
									rows = {
										{
											join = "and",
											lhs = {
												field = "profile.account_name",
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
					id = "account_icon",
					label = "Account Icon",
					offset = {
						-70.25,
						132.75,
					},
					style = {
						align = "center_center",
						color = {
							190,
							236,
							224,
							198,
						},
						font_size = 12,
						font_type = "proxima_nova_bold",
						segment_order = {
							1,
						},
						shadow = true,
						size = {
							16,
							19,
						},
					},
					type = "text",
					values = {
						mode = "fixed",
						text = "",
						value_mode = "chain",
					},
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
							text = {
								body = "local p = sources.player_4\
local name = p and p.profile and p.profile.account_name or \"\"\
if state.full_account_name ~= name then\
\9state.full_account_name = name\
\9local plain = name:gsub(\"{#[^}]*}\", \"\")\
\9local _, length = plain:gsub(\"[^\\128-\\191]\", \"\")\
\9if length > 22 then\
\9\9local count, last = 0, #plain\
\9\9for i = 1, #plain do\
\9\9\9local byte = plain:byte(i)\
\9\9\9if byte < 128 or byte > 191 then\
\9\9\9\9count = count + 1\
\9\9\9\9if count == 21 then\
\9\9\9\9\9last = i - 1\
\9\9\9\9\9break\
\9\9\9\9end\
\9\9\9end\
\9\9end\
\9\9state.cut_account_name = plain:sub(1, last):gsub(\"%s+$\", \"\") .. \"...\"\
\9else\
\9\9state.cut_account_name = name\
\9end\
end\
text = state.cut_account_name",
								kind = "code",
							},
							visible = {
								conditions = {
									rows = {
										{
											join = "and",
											lhs = {
												field = "profile.account_name",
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
					id = "account_name",
					label = "Account Name",
					offset = {
						-52.25,
						133.5,
					},
					style = {
						align = "center_left",
						color = {
							190,
							236,
							224,
							198,
						},
						font_size = 11,
						font_type = "proxima_nova_bold",
						segment_order = {
							1,
						},
						shadow = true,
						shrink_to_fit = true,
						size = {
							96,
							19,
						},
					},
					type = "text",
					values = {
						mode = "fixed",
						opacity = 1,
						text = "Text",
						value_mode = "chain",
					},
				},
				{
					callbacks = {
						value = {
							material = {
								field = "pocketables.icon",
								kind = "source",
								options = {
									variant = "simple",
								},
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
					id = "pocketable_icon",
					label = "Pocketable Icon",
					offset = {
						-71,
						200.5,
					},
					style = {
						color = {
							255,
							255,
							255,
							255,
						},
						size = {
							15,
							15,
						},
					},
					type = "rect",
					values = {
						color_fallback = {
							84,
							255,
							255,
							255,
						},
						material_fallback = "content/ui/materials/icons/pocketables/hud/small/party_ammo_crate",
						rotation = 0,
					},
				},
				{
					callbacks = {
						value = {
							color = {
								field = "stimms.held_color",
								kind = "source",
								source = "player_4",
							},
							material = {
								field = "stimms.icon",
								kind = "source",
								options = {
									variant = "simple",
								},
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
					id = "stimm_icon",
					label = "Stimm Icon",
					offset = {
						-53.75,
						200.5,
					},
					style = {
						color = {
							255,
							255,
							255,
							255,
						},
						size = {
							15,
							15,
						},
					},
					type = "rect",
					values = {
						color_fallback = {
							83,
							255,
							255,
							255,
						},
						material_fallback = "content/ui/materials/icons/pocketables/hud/small/party_syringe_ability",
						rotation = 0,
					},
				},
				{
					callbacks = {
						value = {
							color = {
								kind = "thresholds",
								thresholds = {
									current = {
										field = "ability.resource_pool.resource_percent",
										kind = "source",
										source = "player_4",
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
											pct = 0,
										},
										{
											color = {
												255,
												227,
												144,
												5,
											},
											pct = 10,
										},
										{
											color = {
												255,
												132,
												170,
												77,
											},
											pct = 25,
										},
										{
											color = {
												255,
												236,
												224,
												198,
											},
											pct = 100,
										},
									},
									max = {
										kind = "fixed",
										value = 100,
									},
									scale = "percent",
								},
							},
							text = {
								field = "ability.secondary.charges",
								kind = "source",
								source = "player_4",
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
									},
								},
								kind = "conditions",
							},
						},
					},
					id = "ability_icon_2_count",
					label = "Second Ability Count",
					offset = {
						16.75,
						201.25,
					},
					style = {
						align = "right",
						color = {
							255,
							236,
							224,
							198,
						},
						decimals = 0,
						font_size = 16,
						font_type = "mono_tide_bold",
						shadow = true,
						size = {
							27,
							17,
						},
					},
					type = "text",
					values = {
						mode = "fixed",
					},
				},
				{
					callbacks = {
						value = {
							color = {
								kind = "fixed",
							},
							material = {
								field = "ability.secondary.icon",
								kind = "source",
								options = {
									mask = "gradient_radial_invert",
								},
								source = "player_4",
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
									},
								},
								kind = "conditions",
							},
						},
					},
					id = "ability_icon_2",
					label = "Second Ability Icon",
					offset = {
						7.75,
						198.25,
					},
					style = {
						color = {
							255,
							255,
							255,
							255,
						},
						size = {
							21.75,
							20.25,
						},
					},
					type = "rect",
					values = {
						material = "content/ui/materials/hud/icons/party_throwable",
						rotation = 0,
					},
				},
				{
					callbacks = {
						value = {
							color = {
								kind = "thresholds",
								thresholds = {
									current = {
										field = "blitz.count_percent",
										kind = "source",
										source = "player_4",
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
											pct = 0,
										},
										{
											color = {
												255,
												227,
												144,
												5,
											},
											pct = 1,
										},
										{
											color = {
												255,
												132,
												170,
												77,
											},
											pct = 34,
										},
										{
											color = {
												255,
												236,
												224,
												198,
											},
											pct = 100,
										},
									},
									max = {
										kind = "fixed",
										value = 100,
									},
									scale = "percent",
								},
							},
							text = {
								field = "blitz.count",
								kind = "source",
								source = "player_4",
							},
							text2 = {
								field = "equipment.melee_special_charges",
								kind = "source",
								source = "player_4",
							},
							visible = {
								conditions = {
									rows = {
										{
											join = "and",
											lhs = {
												field = "blitz.uses_charges",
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
					id = "nades",
					label = "Blitz Count",
					offset = {
						16.75,
						201.25,
					},
					style = {
						align = "right",
						color = {
							255,
							236,
							224,
							198,
						},
						decimals = 0,
						font_size = 16,
						font_type = "mono_tide_bold",
						shadow = true,
						size = {
							27,
							17,
						},
					},
					type = "text",
					values = {
						mode = "fixed",
						mode2 = "fixed",
					},
				},
				{
					callbacks = {
						value = {
							color = {
								kind = "fixed",
							},
							material = {
								field = "blitz.icon",
								kind = "source",
								source = "player_4",
							},
							visible = {
								conditions = {
									rows = {
										{
											join = "and",
											lhs = {
												field = "blitz.uses_charges",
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
					id = "blitz_icon",
					label = "Blitz Icon",
					offset = {
						2.5,
						196,
					},
					style = {
						color = {
							255,
							255,
							255,
							255,
						},
						size = {
							25.5,
							24,
						},
					},
					type = "rect",
					values = {
						material = "content/ui/materials/hud/icons/party_throwable",
						rotation = 0,
					},
				},
				{
					callbacks = {
						value = {
							color = {
								kind = "thresholds",
								thresholds = {
									current = {
										field = "equipment.ranged_is_equipped",
										kind = "source",
										source = "player_4",
										value = false,
									},
									list = {
										{
											color = {
												255,
												236,
												224,
												198,
											},
											pct = 0,
										},
										{
											color = {
												105,
												169,
												191,
												153,
											},
											pct = 25,
										},
										{
											color = {
												105,
												169,
												191,
												153,
											},
											pct = 50,
										},
									},
									max = {
										field = "ability.progress_percent_to_max_charges",
										kind = "source",
										source = "player_4",
										value = 100,
									},
									scale = "boolean",
								},
							},
							material = {
								field = "equipment.icon",
								kind = "source",
								options = {
									weapon = "ranged",
								},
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
					id = "ranged_icon",
					label = "Ranged Icon",
					offset = {
						-50.75,
						224.5,
					},
					style = {
						color = {
							255,
							236,
							224,
							198,
						},
						size = {
							91.5,
							36.75,
						},
					},
					type = "rect",
					values = {
						clip_amount = 100,
						clip_mode = "clip_center",
						material = "content/ui/materials/hud/icons/party_ammo",
						rotation = 0,
					},
				},
				{
					callbacks = {
						value = {
							color = {
								kind = "thresholds",
								thresholds = {
									current = {
										field = "equipment.melee_is_equipped",
										kind = "source",
										source = "player_4",
										value = false,
									},
									list = {
										{
											color = {
												255,
												236,
												224,
												198,
											},
											pct = 0,
										},
										{
											color = {
												105,
												169,
												191,
												153,
											},
											pct = 25,
										},
										{
											color = {
												105,
												169,
												191,
												153,
											},
											pct = 50,
										},
									},
									max = {
										kind = "fixed",
										value = 100,
									},
									scale = "boolean",
								},
							},
							material = {
								field = "equipment.icon",
								kind = "source",
								options = {
									weapon = "melee",
								},
								source = "player_4",
							},
							material_fallback = {
								kind = "fixed",
							},
							visible = {
								conditions = {
									rows = {},
								},
								kind = "conditions",
							},
						},
					},
					id = "melee_icon",
					label = "Melee Icon",
					offset = {
						-151.25,
						224.5,
					},
					style = {
						color = {
							255,
							236,
							224,
							198,
						},
						size = {
							92.25,
							36.75,
						},
					},
					type = "rect",
					values = {
						clip_amount = 100,
						clip_mode = "clip_center",
						material = "content/ui/materials/hud/icons/party_ammo",
						rotation = 0,
					},
				},
				{
					callbacks = {
						value = {
							color = {
								kind = "thresholds",
								thresholds = {
									current = {
										field = "equipment.ammo_rounds_remaining_percent",
										kind = "source",
										source = "player_4",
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
											pct = 0,
										},
										{
											color = {
												255,
												227,
												144,
												5,
											},
											pct = 10,
										},
										{
											color = {
												255,
												132,
												170,
												77,
											},
											pct = 25,
										},
										{
											color = {
												255,
												236,
												224,
												198,
											},
											pct = 100,
										},
									},
									max = {
										kind = "fixed",
										value = 100,
									},
									scale = "percent",
								},
							},
							text = {
								field = "equipment.ammo_rounds_remaining_percent",
								kind = "source",
								source = "player_4",
							},
							visible = {
								conditions = {
									rows = {
										{
											join = "and",
											lhs = {
												field = "equipment.ranged_uses_ammo",
												kind = "source",
												source = "player_4",
												value = "",
											},
											op = "true",
										},
									},
								},
								kind = "conditions",
							},
						},
					},
					id = "ammo_percent",
					label = "Ammo %",
					offset = {
						-34.25,
						198.25,
					},
					style = {
						font_size = 16,
						font_type = "proxima_nova_bold",
						shadow = true,
						size = {
							59,
							24,
						},
					},
					type = "text",
					values = {
						mode = "fixed",
						text = "Text",
						text2 = "%",
						value_mode = "chain",
					},
				},
				{
					callbacks = {
						value = {
							text = {
								kind = "fixed",
							},
							text2 = {
								field = "state.seconds_until_rescuable",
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
					id = "rescue_text",
					label = "Rescue In...",
					offset = {
						-71,
						178.75,
					},
					players = {
						player_4 = {
							dead = true,
						},
					},
					style = {
						align = "center_center",
						color = {
							255,
							255,
							255,
							255,
						},
						font_size = 16,
						font_type = "mono_tide_bold",
						shrink_to_fit = true,
						size = {
							114,
							16,
						},
					},
					type = "text",
					values = {
						mode = "fixed",
						mode2 = "fixed",
						text = "Rescue: ",
						text3 = " sec",
						value_mode = "chain",
					},
				},
				{
					callbacks = {
						value = {
							text = {
								kind = "fixed",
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
												field = "state.hogtied",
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
					id = "hogtied",
					label = "Hogtied",
					offset = {
						-65.75,
						178.75,
					},
					style = {
						align = "top_center",
						color = {
							255,
							255,
							8,
							82,
						},
						font_size = 24,
						font_type = "mono_tide_bold",
						shadow = true,
						shrink_to_fit = true,
						size = {
							105,
							16,
						},
					},
					type = "text",
					values = {
						mode = "fixed",
						mode2 = "fixed",
						text = "HOGTIED",
						text3 = " sec",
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
												field = "ability.icon",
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
					id = "ability_placeholder",
					label = "Ability Placeholder",
					offset = {
						-154.25,
						151,
					},
					style = {
						color = {
							102,
							10,
							10,
							10,
						},
						size = {
							82.5,
							69.75,
						},
					},
					type = "rect",
					values = {
						material = "content/ui/materials/icons/talents/zealot_3/zealot_3_combat",
					},
				},
				{
					callbacks = {
						value = {
							text = {
								field = "identity.text_icon",
								kind = "source",
								source = "player_4",
							},
							visible = {
								body = "state.bdi = state.bdi or get_mod(\"better_downed_indicators\")\
local p = sources.player_4\
visible = not (p and p.ability and p.ability.icon) and not (state.bdi and state.bdi.should_show(p))",
								kind = "code",
							},
						},
					},
					id = "ability_placeholder_glyph",
					label = "Ability Placeholder Glyph",
					offset = {
						-154.25,
						151,
					},
					style = {
						align = "center_center",
						color = {
							255,
							255,
							255,
							255,
						},
						font_size = 32,
						shadow = true,
						size = {
							82,
							70,
						},
					},
					type = "text",
					values = {
						mode = "fixed",
						text = "",
					},
				},
				{
					callbacks = {
						value = {
							material = {
								field = "ability.icon",
								kind = "source",
								options = {
									mask = "hexagon",
								},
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
					id = "rect_1",
					label = "Ability Icon",
					offset = {
						-149,
						154.75,
					},
					style = {
						color = {
							255,
							255,
							255,
							255,
						},
						size = {
							72,
							62.25,
						},
					},
					type = "rect",
					values = {
						material = "content/ui/materials/icons/talents/veteran_2/veteran_2_combat",
					},
				},
				{
					callbacks = {
						value = {
							visible = {
								body = "state.bdi = state.bdi or get_mod(\"better_downed_indicators\")\
visible = state.bdi and state.bdi.should_show(sources.player_4)",
								kind = "code",
							},
						},
					},
					id = "rect_1",
					label = "Hexagon Backing",
					offset = {
						-154.25,
						151,
					},
					style = {
						color = {
							150,
							0,
							0,
							0,
						},
						size = {
							82.5,
							69.75,
						},
					},
					type = "rect",
					values = {
						material = "content/ui/materials/icons/talents/zealot_3/zealot_3_combat",
					},
				},
				{
					callbacks = {
						value = {
							color = {
								body = "state.bdi = state.bdi or get_mod(\"better_downed_indicators\")\
color = state.bdi and state.bdi.get_color(sources.player_4)",
								kind = "code",
							},
							material = {
								body = "state.bdi = state.bdi or get_mod(\"better_downed_indicators\")\
material = state.bdi and state.bdi.get_icon(sources.player_4)",
								kind = "code",
							},
							visible = {
								body = "state.bdi = state.bdi or get_mod(\"better_downed_indicators\")\
visible = state.bdi and state.bdi.should_show(sources.player_4)",
								kind = "code",
							},
						},
					},
					id = "rect_1",
					label = "Status Icon",
					offset = {
						-143,
						156.25,
					},
					style = {
						color = {
							255,
							255,
							255,
							255,
						},
						size = {
							60,
							60,
						},
					},
					type = "rect",
					values = {
						material = "content/ui/materials/mission_board/circumstances/maelstrom_01",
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
							material = {
								kind = "fixed",
							},
							visible = {
								field = "ability.is_ready",
								kind = "source",
								source = "player_4",
							},
						},
					},
					id = "ability_ready",
					label = "Ability Ready Glow",
					offset = {
						-158,
						144.25,
					},
					style = {
						color = {
							150,
							169,
							191,
							153,
						},
						size = {
							90.75,
							82.5,
						},
						transition = {
							fade_in = 0.20000000000000001,
						},
					},
					type = "rect",
					values = {
						material = "content/ui/materials/frames/talents/nodes/hex_frame_glow",
					},
				},
				{
					callbacks = {
						value = {
							material = {
								kind = "fixed",
							},
						},
					},
					id = "combat_frame_inner",
					label = "Combat Frame Inner",
					offset = {
						-161.75,
						136,
					},
					style = {
						color = {
							255,
							169,
							191,
							153,
						},
						size = {
							99.75,
							99.75,
						},
					},
					type = "rect",
					values = {
						material = "content/ui/materials/icons/talents/hud/combat_frame_inner",
					},
				},
			},
			offset = {
				287,
				245,
			},
			opacity = {
				kind = "fixed",
				value = 1,
			},
			save_name = "compact_player_panel_4",
			screen_anchor = "bottom",
			shift = {
				body = "local p2, p3, p4 = sources.player_2, sources.player_3, sources.player_4\
local h2 = p2 and p2.state and p2.state.exists and not p2.state.bot\
local h3 = p3 and p3.state and p3.state.exists and not p3.state.bot\
local h4 = p4 and p4.state and p4.state.exists and not p4.state.bot\
local count = (h2 and 1 or 0) + (h3 and 1 or 0) + (h4 and 1 or 0)\
local dx = count == 1 and -234 or count == 2 and -117 or 0\
local c = state.center\
if not c or c[1] ~= dx then\
\9c = { dx, 0 }\
\9state.center = c\
end\
shift = c",
				kind = "code",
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
												source = "player_4",
											},
											op = "true",
										},
									},
								},
								value = {
									255,
									255,
									31,
									31,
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
												source = "player_4",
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
			},
			version = 10,
			visible = {
				conditions = {
					rows = {
						{
							join = "and",
							lhs = {
								field = "state.exists",
								kind = "source",
								source = "player_4",
							},
							op = "true",
						},
						{
							join = "and",
							lhs = {
								field = "state.bot",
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
	kind = "folder",
	label = "Player Panels (Full Set)",
	mod_version = 25,
	summary = "Full set of compact player panels for slots 2, 3, and 4. Status icons (downed, netted, pounced and more) need Player State Indicators.",
}