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
				meatgrinder = true,
				mission = true,
			},
			grid_cols = 0,
			grid_rows = 0,
			label = "Health & Toughness",
			library_label = "Health & Toughness",
			localizations = {},
			member_id = "hp_and_toughness",
			name = "health_toughness",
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
							fade_in = 0.25,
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
							fade_in = 0.25,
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
							fade_in = 0.25,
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
			screen_anchor = "bottom_right",
			transition = {
				fade_in = 0.25,
				fade_out = 0.25,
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
				meatgrinder = true,
				mission = true,
			},
			grid_cols = 0,
			grid_rows = 0,
			label = "Combat & Ammo Info",
			library_label = "Combat & Ammo Info",
			localizations = {},
			member_id = "Main_hud_info_for_me",
			name = "combat_ammo_info",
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
												field = "stimms.held",
												kind = "source",
												source = "player_spectated",
											},
											op = "true",
										},
										{
											join = "and",
											lhs = {
												field = "pocketables.held",
												kind = "source",
												source = "player_spectated",
											},
											op = "true",
										},
									},
								},
								kind = "conditions",
							},
						},
					},
					id = "deco_carry_shade",
					label = "Stimm & Crate Shade",
					offset = {
						291.75,
						201,
					},
					style = {
						color = {
							65,
							15,
							12,
							9,
						},
						size = {
							110,
							64,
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
												field = "stimms.held",
												kind = "source",
												source = "player_spectated",
											},
											op = "true",
										},
										{
											join = "and",
											lhs = {
												field = "pocketables.held",
												kind = "source",
												source = "player_spectated",
											},
											negate = true,
											op = "true",
										},
									},
								},
								kind = "conditions",
							},
						},
					},
					id = "deco_carry_shade_stimm",
					label = "Stimm Only Shade",
					offset = {
						305.75,
						207,
					},
					style = {
						color = {
							65,
							15,
							12,
							9,
						},
						size = {
							56,
							52,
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
												field = "pocketables.held",
												kind = "source",
												source = "player_spectated",
											},
											op = "true",
										},
										{
											join = "and",
											lhs = {
												field = "stimms.held",
												kind = "source",
												source = "player_spectated",
											},
											negate = true,
											op = "true",
										},
									},
								},
								kind = "conditions",
							},
						},
					},
					id = "deco_carry_shade_crate",
					label = "Crate Only Shade",
					offset = {
						308,
						207,
					},
					style = {
						color = {
							65,
							15,
							12,
							9,
						},
						size = {
							56,
							52,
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
												field = "equipment.ranged_uses_ammo",
												kind = "source",
												source = "player_spectated",
											},
											op = "true",
										},
										{
											join = "and",
											lhs = {
												field = "equipment.ranged_is_equipped",
												kind = "source",
												source = "player_spectated",
											},
											op = "true",
										},
										{
											join = "or",
											lhs = {
												field = "equipment.ammo_mag_remaining_percent",
												kind = "source",
												source = "player_spectated",
											},
											op = "<",
											rhs = {
												kind = "fixed",
												value = 25,
											},
										},
										{
											join = "and",
											lhs = {
												field = "equipment.ranged_uses_ammo",
												kind = "source",
												source = "player_spectated",
											},
											op = "true",
										},
										{
											join = "or",
											lhs = {
												field = "equipment.ammo_rounds_remaining_percent",
												kind = "source",
												source = "player_spectated",
											},
											op = "<",
											rhs = {
												kind = "fixed",
												value = 25,
											},
										},
										{
											join = "and",
											lhs = {
												field = "equipment.ranged_uses_ammo",
												kind = "source",
												source = "player_spectated",
											},
											op = "true",
										},
										{
											join = "or",
											lhs = {
												kind = "variable",
												variable = "ammo_picked_up",
											},
											op = "true",
										},
										{
											join = "and",
											lhs = {
												field = "equipment.ranged_uses_ammo",
												kind = "source",
												source = "player_spectated",
											},
											op = "true",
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
												value = "ammo_cache_pocketable",
											},
										},
										{
											join = "and",
											lhs = {
												field = "equipment.ranged_uses_ammo",
												kind = "source",
												source = "player_spectated",
											},
											op = "true",
										},
									},
								},
								kind = "conditions",
							},
						},
					},
					id = "deco_ammo_shade",
					label = "Ammo Shade",
					offset = {
						456,
						180.25,
					},
					style = {
						color = {
							65,
							15,
							12,
							9,
						},
						size = {
							120,
							88,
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
							color = {
								kind = "thresholds",
								thresholds = {
									current = {
										field = "equipment.ammo_reserve_percent",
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
												80,
												145,
												255,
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
								field = "equipment.ammo_reserve",
								kind = "source",
								source = "player_spectated",
							},
							visible = {
								conditions = {
									rows = {
										{
											join = "and",
											lhs = {
												field = "equipment.ranged_uses_ammo",
												kind = "source",
												source = "player_spectated",
											},
											op = "true",
										},
										{
											join = "and",
											lhs = {
												field = "equipment.ranged_is_equipped",
												kind = "source",
												source = "player_spectated",
											},
											op = "true",
										},
										{
											join = "or",
											lhs = {
												field = "equipment.ammo_mag_remaining_percent",
												kind = "source",
												source = "player_spectated",
											},
											op = "<",
											rhs = {
												kind = "fixed",
												value = 25,
											},
										},
										{
											join = "and",
											lhs = {
												field = "equipment.ranged_uses_ammo",
												kind = "source",
												source = "player_spectated",
											},
											op = "true",
										},
										{
											join = "or",
											lhs = {
												field = "equipment.ammo_rounds_remaining_percent",
												kind = "source",
												source = "player_spectated",
											},
											op = "<",
											rhs = {
												kind = "fixed",
												value = 25,
											},
										},
										{
											join = "and",
											lhs = {
												field = "equipment.ranged_uses_ammo",
												kind = "source",
												source = "player_spectated",
											},
											op = "true",
										},
										{
											join = "or",
											lhs = {
												kind = "variable",
												variable = "ammo_picked_up",
											},
											op = "true",
										},
										{
											join = "and",
											lhs = {
												field = "equipment.ranged_uses_ammo",
												kind = "source",
												source = "player_spectated",
											},
											op = "true",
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
												value = "ammo_cache_pocketable",
											},
										},
										{
											join = "and",
											lhs = {
												field = "equipment.ranged_uses_ammo",
												kind = "source",
												source = "player_spectated",
											},
											op = "true",
										},
									},
								},
								kind = "conditions",
							},
						},
					},
					id = "ranged_reserve",
					label = "Ranged Reserve",
					offset = {
						484,
						228.75,
					},
					style = {
						align = "center",
						font_size = 15,
						font_type = "mono_tide_bold",
						shadow = true,
						size = {
							64,
							14,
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
							color = {
								kind = "thresholds",
								thresholds = {
									current = {
										field = "equipment.ammo_mag_remaining_percent",
										kind = "source",
										source = "player_spectated",
										value = false,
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
												80,
												145,
												255,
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
								field = "equipment.ammo_mag_remaining",
								kind = "source",
								source = "player_spectated",
							},
							text3 = {
								field = "equipment.ammo_mag_max",
								kind = "source",
								source = "player_spectated",
							},
							visible = {
								conditions = {
									rows = {
										{
											join = "and",
											lhs = {
												field = "equipment.ranged_uses_ammo",
												kind = "source",
												source = "player_spectated",
											},
											op = "true",
										},
										{
											join = "and",
											lhs = {
												field = "equipment.ranged_is_equipped",
												kind = "source",
												source = "player_spectated",
											},
											op = "true",
										},
										{
											join = "or",
											lhs = {
												field = "equipment.ammo_mag_remaining_percent",
												kind = "source",
												source = "player_spectated",
											},
											op = "<",
											rhs = {
												kind = "fixed",
												value = 25,
											},
										},
										{
											join = "and",
											lhs = {
												field = "equipment.ranged_uses_ammo",
												kind = "source",
												source = "player_spectated",
											},
											op = "true",
										},
										{
											join = "or",
											lhs = {
												field = "equipment.ammo_rounds_remaining_percent",
												kind = "source",
												source = "player_spectated",
											},
											op = "<",
											rhs = {
												kind = "fixed",
												value = 25,
											},
										},
										{
											join = "and",
											lhs = {
												field = "equipment.ranged_uses_ammo",
												kind = "source",
												source = "player_spectated",
											},
											op = "true",
										},
										{
											join = "or",
											lhs = {
												kind = "variable",
												variable = "ammo_picked_up",
											},
											op = "true",
										},
										{
											join = "and",
											lhs = {
												field = "equipment.ranged_uses_ammo",
												kind = "source",
												source = "player_spectated",
											},
											op = "true",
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
												value = "ammo_cache_pocketable",
											},
										},
										{
											join = "and",
											lhs = {
												field = "equipment.ranged_uses_ammo",
												kind = "source",
												source = "player_spectated",
											},
											op = "true",
										},
									},
								},
								kind = "conditions",
							},
						},
					},
					id = "ranged_mag",
					label = "Ranged Mag",
					offset = {
						454.75,
						207.75,
					},
					style = {
						align = "center",
						font_size = 18,
						font_type = "mono_tide_bold",
						shadow = true,
						size = {
							123,
							20,
						},
					},
					type = "text",
					values = {
						mode = "fixed",
						mode3 = "fixed",
						text = "Text",
					},
				},
				{
					callbacks = {
						value = {
							color = {
								body = "local p = sources.player_spectated\
local maxed = math.max(p.status.peril_percent or 0, p.equipment.ranged_overheat_percent or 0) >= 98\
local alpha = anim.osc(maxed and 0.35 or 0.7, 50, 190)\
color = maxed and { alpha, 233, 0, 177 } or { alpha, 255, 54, 54 }",
								kind = "code",
							},
							visible = {
								conditions = {
									rows = {
										{
											join = "and",
											lhs = {
												field = "status.peril_percent",
												kind = "source",
												source = "player_spectated",
											},
											op = ">=",
											rhs = {
												kind = "fixed",
												value = 83,
											},
										},
										{
											join = "or",
											lhs = {
												field = "equipment.ranged_overheat_percent",
												kind = "source",
												source = "player_spectated",
											},
											op = ">=",
											rhs = {
												kind = "fixed",
												value = 83,
											},
										},
									},
								},
								kind = "conditions",
							},
						},
					},
					id = "danger_glow",
					label = "Danger Pulse",
					offset = {
						350,
						151.5,
					},
					style = {
						color = {
							0,
							255,
							54,
							54,
						},
						size = {
							160,
							43.5,
						},
						transition = {
							fade_in = 0.25,
							fade_out = 0.25,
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
												field = "status.peril_percent",
												kind = "source",
												source = "player_spectated",
											},
											op = ">=",
											rhs = {
												kind = "fixed",
												value = 1,
											},
										},
										{
											join = "or",
											lhs = {
												field = "equipment.ranged_overheat_percent",
												kind = "source",
												source = "player_spectated",
											},
											op = ">",
											rhs = {
												kind = "fixed",
												value = 0,
											},
										},
									},
								},
								kind = "conditions",
							},
						},
					},
					id = "danger_frame",
					label = "Heat / Peril Frame",
					offset = {
						393.25,
						171,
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
						size = {
							73.5,
							4.5,
						},
						transition = {
							fade_in = 0.25,
							fade_out = 0.25,
							linger = 0.25,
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
									current = {
										field = "status.peril_percent",
										kind = "source",
										source = "player_spectated",
										value = 0,
									},
									list = {
										{
											color = {
												255,
												191,
												238,
												255,
											},
											pct = 0,
										},
										{
											color = {
												255,
												144,
												208,
												230,
											},
											pct = 10,
										},
										{
											color = {
												255,
												146,
												241,
												219,
											},
											pct = 15,
										},
										{
											color = {
												255,
												127,
												239,
												176,
											},
											pct = 20,
										},
										{
											color = {
												255,
												109,
												244,
												138,
											},
											pct = 25,
										},
										{
											color = {
												255,
												124,
												246,
												78,
											},
											pct = 30,
										},
										{
											color = {
												255,
												163,
												251,
												49,
											},
											pct = 45,
										},
										{
											color = {
												255,
												198,
												254,
												25,
											},
											pct = 50,
										},
										{
											color = {
												255,
												221,
												255,
												31,
											},
											pct = 55,
										},
										{
											color = {
												255,
												240,
												255,
												22,
											},
											pct = 60,
										},
										{
											color = {
												255,
												250,
												227,
												0,
											},
											pct = 65,
										},
										{
											color = {
												255,
												255,
												196,
												20,
											},
											pct = 70,
										},
										{
											color = {
												255,
												251,
												174,
												0,
											},
											pct = 75,
										},
										{
											color = {
												255,
												255,
												132,
												24,
											},
											pct = 80,
										},
										{
											color = {
												255,
												255,
												54,
												54,
											},
											pct = 85,
										},
										{
											color = {
												255,
												233,
												0,
												177,
											},
											pct = 100,
										},
									},
									max = {
										kind = "fixed",
										value = 98,
									},
									scale = "percent",
								},
							},
							current = {
								field = "status.peril_percent",
								kind = "source",
								source = "player_spectated",
							},
							visible = {
								conditions = {
									rows = {
										{
											join = "and",
											lhs = {
												field = "status.peril_percent",
												kind = "source",
												source = "player_spectated",
											},
											op = ">=",
											rhs = {
												kind = "fixed",
												value = 1,
											},
										},
									},
								},
								kind = "conditions",
							},
						},
					},
					id = "peril_bar",
					label = "Peril Bar",
					offset = {
						394,
						171.75,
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
							191,
							238,
							255,
						},
						size = {
							72,
							3,
						},
						transition = {
							fade_in = 0.25,
							fade_out = 0.25,
							linger = 0.25,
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
								kind = "thresholds",
								thresholds = {
									current = {
										field = "equipment.ranged_overheat_percent",
										kind = "source",
										source = "player_spectated",
										value = 0,
									},
									list = {
										{
											color = {
												255,
												191,
												238,
												255,
											},
											pct = 0,
										},
										{
											color = {
												255,
												144,
												208,
												230,
											},
											pct = 10,
										},
										{
											color = {
												255,
												233,
												0,
												177,
											},
											pct = 100,
										},
										{
											color = {
												255,
												146,
												241,
												219,
											},
											pct = 15,
										},
										{
											color = {
												255,
												127,
												239,
												176,
											},
											pct = 20,
										},
										{
											color = {
												255,
												109,
												244,
												138,
											},
											pct = 25,
										},
										{
											color = {
												255,
												124,
												246,
												78,
											},
											pct = 30,
										},
										{
											color = {
												255,
												163,
												251,
												49,
											},
											pct = 45,
										},
										{
											color = {
												255,
												198,
												254,
												25,
											},
											pct = 50,
										},
										{
											color = {
												255,
												221,
												255,
												31,
											},
											pct = 55,
										},
										{
											color = {
												255,
												240,
												255,
												22,
											},
											pct = 60,
										},
										{
											color = {
												255,
												250,
												227,
												0,
											},
											pct = 65,
										},
										{
											color = {
												255,
												255,
												196,
												20,
											},
											pct = 70,
										},
										{
											color = {
												255,
												251,
												174,
												0,
											},
											pct = 75,
										},
										{
											color = {
												255,
												255,
												132,
												24,
											},
											pct = 80,
										},
										{
											color = {
												255,
												255,
												54,
												54,
											},
											pct = 85,
										},
									},
									max = {
										kind = "fixed",
										value = 98,
									},
									scale = "percent",
								},
							},
							current = {
								field = "equipment.ranged_overheat_percent",
								kind = "source",
								source = "player_spectated",
							},
							visible = {
								conditions = {
									rows = {
										{
											join = "and",
											lhs = {
												field = "equipment.ranged_overheat_percent",
												kind = "source",
												source = "player_spectated",
											},
											op = ">",
											rhs = {
												kind = "fixed",
												value = 0,
											},
										},
									},
								},
								kind = "conditions",
							},
						},
					},
					id = "heat_bar",
					label = "Heat Bar",
					offset = {
						394,
						171.75,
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
							191,
							238,
							255,
						},
						size = {
							72,
							3,
						},
						transition = {
							fade_in = 0.25,
							fade_out = 0.25,
							linger = 0.25,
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
							visible = {
								conditions = {
									rows = {
										{
											join = "and",
											lhs = {
												field = "status.peril_percent",
												kind = "source",
												source = "player_spectated",
											},
											op = ">=",
											rhs = {
												kind = "fixed",
												value = 1,
											},
										},
										{
											join = "or",
											lhs = {
												field = "equipment.ranged_overheat_percent",
												kind = "source",
												source = "player_spectated",
											},
											op = ">",
											rhs = {
												kind = "fixed",
												value = 0,
											},
										},
									},
								},
								kind = "conditions",
							},
						},
					},
					id = "danger_side_left",
					label = "Heat / Peril Left",
					offset = {
						388.75,
						168.75,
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
							9,
						},
						transition = {
							fade_in = 0.25,
							fade_out = 0.25,
							linger = 0.25,
						},
					},
					type = "rect",
					values = {},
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
												field = "status.peril_percent",
												kind = "source",
												source = "player_spectated",
											},
											op = ">=",
											rhs = {
												kind = "fixed",
												value = 1,
											},
										},
										{
											join = "or",
											lhs = {
												field = "equipment.ranged_overheat_percent",
												kind = "source",
												source = "player_spectated",
											},
											op = ">",
											rhs = {
												kind = "fixed",
												value = 0,
											},
										},
									},
								},
								kind = "conditions",
							},
						},
					},
					id = "danger_side_right",
					label = "Heat / Peril Right",
					offset = {
						469.75,
						168.75,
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
							9,
						},
						transition = {
							fade_in = 0.25,
							fade_out = 0.25,
							linger = 0.25,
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
										field = "status.peril_percent",
										kind = "source",
										source = "player_spectated",
										value = 0,
									},
									list = {
										{
											color = {
												255,
												191,
												238,
												255,
											},
											pct = 0,
										},
										{
											color = {
												255,
												144,
												208,
												230,
											},
											pct = 10,
										},
										{
											color = {
												255,
												146,
												241,
												219,
											},
											pct = 15,
										},
										{
											color = {
												255,
												127,
												239,
												176,
											},
											pct = 20,
										},
										{
											color = {
												255,
												109,
												244,
												138,
											},
											pct = 25,
										},
										{
											color = {
												255,
												124,
												246,
												78,
											},
											pct = 30,
										},
										{
											color = {
												255,
												163,
												251,
												49,
											},
											pct = 45,
										},
										{
											color = {
												255,
												198,
												254,
												25,
											},
											pct = 50,
										},
										{
											color = {
												255,
												221,
												255,
												31,
											},
											pct = 55,
										},
										{
											color = {
												255,
												240,
												255,
												22,
											},
											pct = 60,
										},
										{
											color = {
												255,
												250,
												227,
												0,
											},
											pct = 65,
										},
										{
											color = {
												255,
												255,
												196,
												20,
											},
											pct = 70,
										},
										{
											color = {
												255,
												251,
												174,
												0,
											},
											pct = 75,
										},
										{
											color = {
												255,
												255,
												132,
												24,
											},
											pct = 80,
										},
										{
											color = {
												255,
												255,
												54,
												54,
											},
											pct = 85,
										},
										{
											color = {
												255,
												233,
												0,
												177,
											},
											pct = 100,
										},
									},
									max = {
										kind = "fixed",
										value = 98,
									},
									scale = "percent",
								},
							},
							font_size = {
								kind = "fixed",
							},
							text = {
								field = "status.peril_percent",
								kind = "source",
								source = "player_spectated",
							},
							visible = {
								conditions = {
									rows = {
										{
											join = "and",
											lhs = {
												field = "status.peril_percent",
												kind = "source",
												source = "player_spectated",
											},
											op = ">=",
											rhs = {
												kind = "fixed",
												value = 1,
											},
										},
									},
								},
								kind = "conditions",
							},
						},
					},
					id = "peril",
					label = "Peril",
					offset = {
						384.25,
						147,
					},
					style = {
						align = "center",
						color = {
							255,
							236,
							224,
							198,
						},
						font_size = 25,
						font_type = "mono_tide_bold",
						shadow = true,
						size = {
							97,
							28,
						},
						transition = {
							fade_in = 0.25,
							fade_out = 0.25,
							linger = 0.25,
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
							color = {
								kind = "thresholds",
								thresholds = {
									current = {
										field = "equipment.ranged_overheat_percent",
										kind = "source",
										source = "player_spectated",
										value = 0,
									},
									list = {
										{
											color = {
												255,
												191,
												238,
												255,
											},
											pct = 0,
										},
										{
											color = {
												255,
												144,
												208,
												230,
											},
											pct = 10,
										},
										{
											color = {
												255,
												233,
												0,
												177,
											},
											pct = 100,
										},
										{
											color = {
												255,
												146,
												241,
												219,
											},
											pct = 15,
										},
										{
											color = {
												255,
												127,
												239,
												176,
											},
											pct = 20,
										},
										{
											color = {
												255,
												109,
												244,
												138,
											},
											pct = 25,
										},
										{
											color = {
												255,
												124,
												246,
												78,
											},
											pct = 30,
										},
										{
											color = {
												255,
												163,
												251,
												49,
											},
											pct = 45,
										},
										{
											color = {
												255,
												198,
												254,
												25,
											},
											pct = 50,
										},
										{
											color = {
												255,
												221,
												255,
												31,
											},
											pct = 55,
										},
										{
											color = {
												255,
												240,
												255,
												22,
											},
											pct = 60,
										},
										{
											color = {
												255,
												250,
												227,
												0,
											},
											pct = 65,
										},
										{
											color = {
												255,
												255,
												196,
												20,
											},
											pct = 70,
										},
										{
											color = {
												255,
												251,
												174,
												0,
											},
											pct = 75,
										},
										{
											color = {
												255,
												255,
												132,
												24,
											},
											pct = 80,
										},
										{
											color = {
												255,
												255,
												54,
												54,
											},
											pct = 85,
										},
									},
									max = {
										kind = "fixed",
										value = 98,
									},
									scale = "percent",
								},
							},
							font_size = {
								kind = "fixed",
							},
							text = {
								field = "equipment.ranged_overheat_percent",
								kind = "source",
								source = "player_spectated",
							},
							visible = {
								conditions = {
									rows = {
										{
											join = "and",
											lhs = {
												field = "equipment.ranged_overheat_percent",
												kind = "source",
												source = "player_spectated",
											},
											op = ">",
											rhs = {
												kind = "fixed",
												value = 0,
											},
										},
									},
								},
								kind = "conditions",
							},
						},
					},
					id = "heat",
					label = "Heat",
					offset = {
						384.25,
						147,
					},
					style = {
						align = "center",
						color = {
							255,
							236,
							224,
							198,
						},
						font_size = 25,
						font_type = "mono_tide_bold",
						shadow = true,
						size = {
							97,
							28,
						},
						transition = {
							fade_in = 0.25,
							fade_out = 0.25,
							linger = 0.25,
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
							color = {
								kind = "variable",
								variable = "crate_tint",
							},
							material = {
								field = "pocketables.icon",
								kind = "source",
								options = {
									variant = "simple",
								},
								source = "player_spectated",
							},
							material_fallback = {
								kind = "fixed",
							},
							visible = {
								conditions = {
									rows = {
										{
											join = "and",
											lhs = {
												field = "pocketables.held",
												kind = "source",
												source = "player_spectated",
											},
											op = "true",
										},
										{
											join = "and",
											lhs = {
												field = "stimms.held",
												kind = "source",
												source = "player_spectated",
											},
											op = "true",
										},
									},
								},
								kind = "conditions",
							},
						},
					},
					id = "rect_4",
					label = "Pocketable Icon",
					offset = {
						350.5,
						225.75,
					},
					style = {
						color = {
							255,
							236,
							224,
							198,
						},
						size = {
							15,
							15,
						},
					},
					type = "rect",
					values = {
						clip_amount = 50,
						color_fallback = {
							255,
							255,
							255,
							255,
						},
						material_fallback = "content/ui/materials/effects/item_aquisition/glow_rarity_01",
						rotation = 0,
					},
				},
				{
					callbacks = {
						value = {
							color = {
								kind = "variable",
								variable = "crate_tint",
							},
							material = {
								field = "pocketables.icon",
								kind = "source",
								options = {
									variant = "simple",
								},
								source = "player_spectated",
							},
							material_fallback = {
								kind = "fixed",
							},
							visible = {
								conditions = {
									rows = {
										{
											join = "and",
											lhs = {
												field = "pocketables.held",
												kind = "source",
												source = "player_spectated",
											},
											op = "true",
										},
										{
											join = "and",
											lhs = {
												field = "stimms.held",
												kind = "source",
												source = "player_spectated",
											},
											negate = true,
											op = "true",
										},
									},
								},
								kind = "conditions",
							},
						},
					},
					id = "crate_alone",
					label = "Crate Icon (Alone)",
					offset = {
						328.75,
						225.75,
					},
					style = {
						color = {
							255,
							236,
							224,
							198,
						},
						size = {
							15,
							15,
						},
					},
					type = "rect",
					values = {
						clip_amount = 50,
						color_fallback = {
							255,
							255,
							255,
							255,
						},
						material_fallback = "content/ui/materials/effects/item_aquisition/glow_rarity_01",
						rotation = 0,
					},
				},
				{
					callbacks = {
						value = {
							color = {
								kind = "variable",
								variable = "stimm_tint",
							},
							material = {
								field = "stimms.icon",
								kind = "source",
								options = {
									variant = "simple",
								},
								source = "player_spectated",
							},
							material_fallback = {
								kind = "fixed",
							},
							visible = {
								field = "stimms.held",
								kind = "source",
								source = "player_spectated",
							},
						},
					},
					id = "pocketable_icon",
					label = "Stimm Icon",
					offset = {
						325,
						224.25,
					},
					style = {
						color = {
							118,
							169,
							169,
							169,
						},
						size = {
							18,
							18,
						},
					},
					type = "rect",
					values = {
						material = "content/ui/materials/icons/pocketables/hud/small/party_syringe_ability",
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
												80,
												145,
												255,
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
							material = {
								field = "blitz.icon",
								kind = "source",
								source = "player_spectated",
							},
							shift = {
								body = "local t = state.fit\
if not t then\
\9local p = \"content/ui/materials/icons/throwables/hud/\"\
\9t = {\
\9\9[p .. \"adamant_grenade\"] = { 0.75, 0 },\
\9\9[p .. \"shock_mine\"] = { -0.75, 3 },\
\9\9[p .. \"adamant_whistle\"] = { -3, -1.5 },\
\9\9[p .. \"cryptic_arc_grenade\"] = { -2.25, 0 },\
\9\9[p .. \"quick_flash_grenade\"] = { 3.75, 0 },\
\9\9[p .. \"missile_launcher\"] = { -1.5, 0.75 },\
\9\9[p .. \"tox_grenade\"] = { 3.75, 0 },\
\9\9[p .. \"cryptic_force_field\"] = { -1.5, 0 },\
\9\9[p .. \"cryptic_servo_skull_order_shooting\"] = { 2.25, -0.75 },\
\9\9[p .. \"ogryn_grenade_box\"] = { -0.75, 1.5 },\
\9\9[p .. \"ogryn_frag_grenade\"] = { 3, 0 },\
\9\9[p .. \"ogryn_friend_rock\"] = { 0.75, 0 },\
\9\9[p .. \"psyker_throwing_knives\"] = { -1.5, 1.5 },\
\9\9[p .. \"frag_grenade\"] = { 0.75, 0 },\
\9\9[p .. \"krak_grenade\"] = { 1.5, 0 },\
\9\9[p .. \"smoke_grenade\"] = { 1.5, 0 },\
\9\9[p .. \"fire_grenade\"] = { 0.75, 0 },\
\9\9[p .. \"shock_grenade\"] = { 1.5, 0 },\
\9\9[p .. \"zealot_throwing_knives\"] = { 7.5, -0.75 },\
\9}\
\9state.fit = t\
\9state.other = { 0.75, 0 }\
end\
local b = sources.player_spectated and sources.player_spectated.blitz\
shift = b and b.icon and t[b.icon] or state.other",
								kind = "code",
							},
							visible = {
								conditions = {
									rows = {
										{
											join = "and",
											lhs = {
												field = "blitz.is_equipped",
												kind = "source",
												source = "player_spectated",
											},
											op = "true",
										},
										{
											join = "and",
											lhs = {
												field = "blitz.uses_charges",
												kind = "source",
												source = "player_spectated",
											},
											op = "true",
										},
										{
											join = "or",
											lhs = {
												field = "blitz.count_percent",
												kind = "source",
												source = "player_spectated",
											},
											op = "<",
											rhs = {
												kind = "fixed",
												value = 34,
											},
										},
										{
											join = "and",
											lhs = {
												field = "blitz.uses_charges",
												kind = "source",
												source = "player_spectated",
											},
											op = "true",
										},
										{
											join = "or",
											lhs = {
												field = "blitz.count",
												kind = "source",
												source = "player_spectated",
											},
											op = "==",
											rhs = {
												kind = "fixed",
												value = 1,
											},
										},
										{
											join = "and",
											lhs = {
												field = "blitz.count_percent",
												kind = "source",
												source = "player_spectated",
											},
											op = "<",
											rhs = {
												kind = "fixed",
												value = 100,
											},
										},
										{
											join = "and",
											lhs = {
												field = "blitz.uses_charges",
												kind = "source",
												source = "player_spectated",
											},
											op = "true",
										},
										{
											join = "or",
											lhs = {
												kind = "variable",
												variable = "nades_picked_up",
											},
											op = "true",
										},
										{
											join = "and",
											lhs = {
												field = "blitz.uses_charges",
												kind = "source",
												source = "player_spectated",
											},
											op = "true",
										},
									},
								},
								kind = "conditions",
							},
						},
					},
					classes = {
						adamant = true,
						broker = true,
						cryptic = true,
						ogryn = true,
						psyker = true,
						veteran = true,
						zealot = true,
					},
					id = "blitz_icon",
					label = "Blitz Icon",
					offset = {
						469,
						213.75,
					},
					style = {
						color = {
							255,
							255,
							255,
							255,
						},
						size = {
							31.5,
							30,
						},
					},
					type = "rect",
					values = {
						clip_amount = 100,
						clip_mode = "clip_left_center",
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
												80,
												145,
												255,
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
							font_size = {
								kind = "fixed",
							},
							shift = {
								body = "local t = state.fit\
if not t then\
\9local p = \"content/ui/materials/icons/throwables/hud/\"\
\9t = {\
\9\9[p .. \"adamant_grenade\"] = { -0.75, 0 },\
\9\9[p .. \"shock_mine\"] = { -6, 0 },\
\9\9[p .. \"adamant_whistle\"] = { -10.5, 0 },\
\9\9[p .. \"cryptic_arc_grenade\"] = { -8.25, 0 },\
\9\9[p .. \"quick_flash_grenade\"] = { 3.75, 0 },\
\9\9[p .. \"missile_launcher\"] = { -7.5, 0 },\
\9\9[p .. \"tox_grenade\"] = { 3.75, 0 },\
\9\9[p .. \"cryptic_force_field\"] = { -7.5, 0 },\
\9\9[p .. \"cryptic_servo_skull_order_shooting\"] = { -0.75, 0 },\
\9\9[p .. \"ogryn_grenade_box\"] = { -5.25, 0 },\
\9\9[p .. \"ogryn_frag_grenade\"] = { 0.75, 0 },\
\9\9[p .. \"ogryn_friend_rock\"] = { -3, 0 },\
\9\9[p .. \"psyker_throwing_knives\"] = { -7.5, 0 },\
\9\9[p .. \"frag_grenade\"] = { -0.75, 0 },\
\9\9[p .. \"krak_grenade\"] = { -1.5, 0 },\
\9\9[p .. \"smoke_grenade\"] = { -0.75, 0 },\
\9\9[p .. \"fire_grenade\"] = { -0.75, 0 },\
\9\9[p .. \"shock_grenade\"] = { -1.5, 0 },\
\9\9[p .. \"zealot_throwing_knives\"] = { 10.5, 0 },\
\9}\
\9state.fit = t\
\9state.other = { -0.75, 0 }\
end\
local b = sources.player_spectated and sources.player_spectated.blitz\
shift = b and b.icon and t[b.icon] or state.other",
								kind = "code",
							},
							text = {
								field = "blitz.count",
								kind = "source",
								source = "player_spectated",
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
												field = "blitz.is_equipped",
												kind = "source",
												source = "player_spectated",
											},
											op = "true",
										},
										{
											join = "and",
											lhs = {
												field = "blitz.uses_charges",
												kind = "source",
												source = "player_spectated",
											},
											op = "true",
										},
										{
											join = "or",
											lhs = {
												field = "blitz.count_percent",
												kind = "source",
												source = "player_spectated",
											},
											op = "<",
											rhs = {
												kind = "fixed",
												value = 34,
											},
										},
										{
											join = "and",
											lhs = {
												field = "blitz.uses_charges",
												kind = "source",
												source = "player_spectated",
											},
											op = "true",
										},
										{
											join = "or",
											lhs = {
												field = "blitz.count",
												kind = "source",
												source = "player_spectated",
											},
											op = "==",
											rhs = {
												kind = "fixed",
												value = 1,
											},
										},
										{
											join = "and",
											lhs = {
												field = "blitz.count_percent",
												kind = "source",
												source = "player_spectated",
											},
											op = "<",
											rhs = {
												kind = "fixed",
												value = 100,
											},
										},
										{
											join = "and",
											lhs = {
												field = "blitz.uses_charges",
												kind = "source",
												source = "player_spectated",
											},
											op = "true",
										},
										{
											join = "or",
											lhs = {
												kind = "variable",
												variable = "nades_picked_up",
											},
											op = "true",
										},
										{
											join = "and",
											lhs = {
												field = "blitz.uses_charges",
												kind = "source",
												source = "player_spectated",
											},
											op = "true",
										},
									},
								},
								kind = "conditions",
							},
						},
					},
					classes = {
						adamant = true,
						broker = true,
						cryptic = true,
						ogryn = true,
						psyker = true,
						veteran = true,
						zealot = true,
					},
					id = "nades",
					label = "Blitz Count",
					offset = {
						445,
						228.75,
					},
					style = {
						align = "top_right",
						color = {
							255,
							236,
							224,
							198,
						},
						decimals = 0,
						font_size = 15,
						font_type = "mono_tide_bold",
						shadow = true,
						size = {
							31,
							14,
						},
					},
					type = "text",
					values = {
						mode = "fixed",
						mode2 = "fixed",
						value_mode = "chain",
					},
				},
				{
					callbacks = {
						value = {
							visible = {
								field = "equipment.is_reloading",
								kind = "source",
								source = "player_spectated",
							},
						},
					},
					id = "reload_frame",
					label = "Reload Frame",
					offset = {
						499,
						201,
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
						size = {
							33.75,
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
								kind = "thresholds",
								thresholds = {
									current = {
										field = "equipment.progress_percent_to_reload_finish",
										kind = "source",
										source = "player_spectated",
										value = 0,
									},
									list = {
										{
											color = {
												255,
												169,
												191,
												153,
											},
											pct = 0,
										},
										{
											color = {
												255,
												255,
												0,
												0,
											},
											pct = 100,
										},
									},
									max = {
										kind = "fixed",
										value = 100,
									},
									mirror = false,
									scale = "percent",
								},
							},
							current = {
								field = "equipment.progress_percent_to_reload_animation_finish",
								kind = "source",
								source = "player_spectated",
							},
							visible = {
								field = "equipment.is_reloading",
								kind = "source",
								source = "player_spectated",
							},
						},
					},
					id = "progress_bar_1",
					label = "Reload Bar",
					offset = {
						499.75,
						201.75,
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
							169,
							191,
							153,
						},
						size = {
							32.25,
							3,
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
								kind = "thresholds",
								thresholds = {
									current = {
										field = "equipment.progress_percent_to_reload_finish",
										kind = "source",
										source = "player_spectated",
										value = 0,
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
												255,
												255,
												0,
												0,
											},
											pct = 100,
										},
									},
									max = {
										kind = "fixed",
										value = 100,
									},
									mirror = false,
									scale = "percent",
								},
							},
							text = {
								field = "equipment.reload_time_remaining_seconds",
								kind = "source",
								source = "player_spectated",
							},
							visible = {
								field = "equipment.is_reloading",
								kind = "source",
								source = "player_spectated",
							},
						},
					},
					id = "text_1",
					label = "Reload Timer",
					offset = {
						516.25,
						186.75,
					},
					style = {
						align = "center",
						color = {
							255,
							236,
							224,
							198,
						},
						decimals = 1,
						font_size = 15,
						font_type = "mono_tide_bold",
						shadow = true,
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
							visible = {
								conditions = {
									rows = {
										{
											join = "and",
											lhs = {
												field = "equipment.ranged_uses_ammo",
												kind = "source",
												source = "player_spectated",
											},
											op = "true",
										},
										{
											join = "and",
											lhs = {
												field = "equipment.ranged_is_equipped",
												kind = "source",
												source = "player_spectated",
											},
											op = "true",
										},
										{
											join = "or",
											lhs = {
												field = "equipment.ammo_mag_remaining_percent",
												kind = "source",
												source = "player_spectated",
											},
											op = "<",
											rhs = {
												kind = "fixed",
												value = 25,
											},
										},
										{
											join = "and",
											lhs = {
												field = "equipment.ranged_uses_ammo",
												kind = "source",
												source = "player_spectated",
											},
											op = "true",
										},
										{
											join = "or",
											lhs = {
												field = "equipment.ammo_rounds_remaining_percent",
												kind = "source",
												source = "player_spectated",
											},
											op = "<",
											rhs = {
												kind = "fixed",
												value = 25,
											},
										},
										{
											join = "and",
											lhs = {
												field = "equipment.ranged_uses_ammo",
												kind = "source",
												source = "player_spectated",
											},
											op = "true",
										},
										{
											join = "or",
											lhs = {
												kind = "variable",
												variable = "ammo_picked_up",
											},
											op = "true",
										},
										{
											join = "and",
											lhs = {
												field = "equipment.ranged_uses_ammo",
												kind = "source",
												source = "player_spectated",
											},
											op = "true",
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
												value = "ammo_cache_pocketable",
											},
										},
										{
											join = "and",
											lhs = {
												field = "equipment.ranged_uses_ammo",
												kind = "source",
												source = "player_spectated",
											},
											op = "true",
										},
									},
								},
								kind = "conditions",
							},
						},
					},
					id = "deco_ammo_line",
					label = "Ammo Divider",
					offset = {
						499,
						225,
					},
					style = {
						color = {
							255,
							169,
							191,
							153,
						},
						size = {
							33.75,
							1.5,
						},
					},
					type = "rect",
					values = {},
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
												field = "stimms.held",
												kind = "source",
												source = "player_spectated",
											},
											op = "true",
										},
										{
											join = "and",
											lhs = {
												field = "pocketables.held",
												kind = "source",
												source = "player_spectated",
											},
											op = "true",
										},
									},
								},
								kind = "conditions",
							},
						},
					},
					id = "deco_carry_line",
					label = "Stimm & Crate Divider",
					offset = {
						346,
						225,
					},
					style = {
						color = {
							200,
							169,
							191,
							153,
						},
						size = {
							1.5,
							15.75,
						},
					},
					type = "rect",
					values = {},
				},
			},
			offset = {
				-430,
				-36,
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
			save_name = "main_hud_info_for_me",
			screen_anchor = "bottom_right",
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
									},
								},
								value = {
									255,
									98,
									160,
									92,
								},
							},
							{
								conditions = {
									rows = {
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
												value = "syringe_ability_boost_pocketable",
											},
										},
									},
								},
								value = {
									255,
									214,
									174,
									70,
								},
							},
							{
								conditions = {
									rows = {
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
												value = "syringe_power_boost_pocketable",
											},
										},
									},
								},
								value = {
									255,
									204,
									78,
									58,
								},
							},
							{
								conditions = {
									rows = {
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
												value = "syringe_speed_boost_pocketable",
											},
										},
									},
								},
								value = {
									255,
									84,
									150,
									206,
								},
							},
							{
								conditions = {
									rows = {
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
												value = "syringe_broker_pocketable",
											},
										},
									},
								},
								value = {
									255,
									164,
									92,
									180,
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
					id = "stimm_tint",
					label = "Stimm Tint",
					type = "color",
				},
				{
					binding = {
						cases = {
							{
								conditions = {
									rows = {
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
									},
								},
								value = {
									255,
									98,
									160,
									92,
								},
							},
							{
								conditions = {
									rows = {
										{
											join = "and",
											lhs = {
												field = "pocketables.tome_is_held",
												kind = "source",
												source = "player_spectated",
											},
											op = "true",
										},
									},
								},
								value = {
									255,
									235,
									200,
									110,
								},
							},
							{
								conditions = {
									rows = {
										{
											join = "and",
											lhs = {
												field = "pocketables.grimoire_is_held",
												kind = "source",
												source = "player_spectated",
											},
											op = "true",
										},
									},
								},
								value = {
									255,
									175,
									95,
									220,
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
					id = "crate_tint",
					label = "Crate Tint",
					type = "color",
				},
				{
					binding = {
						body = "local p = sources.player_spectated\
local e = p.equipment\
local who, id, max, n = p.profile.name, e.ranged_id, e.ammo_reserve_max, e.ammo_rounds_remaining or 0\
if state.who ~= who or state.id ~= id or state.max ~= max then\
\9state.at = nil\
elseif n > state.n then\
\9state.at = t\
end\
state.who, state.id, state.max, state.n = who, id, max, n\
value = state.at ~= nil and t - state.at < 3",
						kind = "code",
						value = false,
					},
					id = "ammo_picked_up",
					label = "Ammo Picked Up",
					type = "bool",
					value = false,
				},
				{
					binding = {
						body = "local p = sources.player_spectated\
local b = p.blitz\
local who, max, n = p.profile.name, b.max_count, b.count or 0\
if state.who ~= who or state.max ~= max then\
\9state.at = nil\
elseif n ~= state.n then\
\9state.at = t\
end\
state.who, state.max, state.n = who, max, n\
value = state.at ~= nil and t - state.at < 3",
						kind = "code",
						value = false,
					},
					id = "nades_picked_up",
					label = "Grenade Count Changed",
					type = "bool",
					value = false,
				},
			},
			version = 10,
			visible = {
				conditions = {
					rows = {},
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
				meatgrinder = true,
				mission = true,
			},
			grid_cols = 0,
			grid_rows = 0,
			label = "Coherency Aura",
			library_label = "Coherency Aura",
			localizations = {},
			member_id = "coherency",
			name = "coherency_aura",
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
							70,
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
			save_name = "coherency",
			screen_anchor = "bottom_right",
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
				meatgrinder = true,
				mission = true,
			},
			grid_cols = 0,
			grid_rows = 0,
			label = "Stamina",
			library_label = "Stamina",
			localizations = {},
			member_id = "stamina",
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
			screen_anchor = "bottom_right",
			transition = {
				fade_in = 0.125,
				fade_out = 0.5,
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
								value = 99,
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
								value = 99,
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
				meatgrinder = true,
				mission = true,
			},
			grid_cols = 0,
			grid_rows = 0,
			label = "Weapons",
			library_label = "Weapons",
			localizations = {},
			member_id = "weapons",
			name = "weapons",
			nodes = {
				{
					id = "weap_shade_1",
					label = "Soft Shade 1",
					offset = {
						690,
						400,
					},
					style = {
						color = {
							95,
							15,
							12,
							9,
						},
						size = {
							240,
							150,
						},
					},
					type = "rect",
					values = {
						material = "content/ui/materials/masks/gradient_radial",
					},
				},
				{
					id = "weap_shade_2",
					label = "Soft Shade 2",
					offset = {
						740,
						400,
					},
					style = {
						color = {
							95,
							15,
							12,
							9,
						},
						size = {
							240,
							150,
						},
					},
					type = "rect",
					values = {
						material = "content/ui/materials/masks/gradient_radial",
					},
				},
				{
					id = "weap_shade_3",
					label = "Soft Shade 3",
					offset = {
						785,
						400,
					},
					style = {
						color = {
							95,
							15,
							12,
							9,
						},
						size = {
							240,
							150,
						},
					},
					type = "rect",
					values = {
						material = "content/ui/materials/masks/gradient_radial",
					},
				},
				{
					id = "weap_bottom",
					label = "Line bottom",
					offset = {
						738,
						526.5,
					},
					style = {
						color = {
							255,
							169,
							191,
							153,
						},
						size = {
							200.25,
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
					id = "weap_side",
					label = "Line side",
					offset = {
						886.875,
						477.375,
					},
					style = {
						color = {
							255,
							169,
							191,
							153,
						},
						size = {
							100.5,
							2.25,
						},
					},
					type = "rect",
					values = {
						material = "content/ui/materials/hud/backgrounds/fade_horizontal",
						rotation = 90,
					},
				},
				{
					callbacks = {
						value = {
							color = {
								kind = "variable",
								variable = "melee_color",
							},
							material = {
								field = "equipment.icon",
								kind = "source",
								options = {
									weapon = "melee",
								},
								source = "player_spectated",
							},
							visible = {
								conditions = {
									rows = {
										{
											join = "and",
											lhs = {
												field = "equipment.melee_id",
												kind = "source",
												source = "player_spectated",
											},
											op = "true",
										},
										{
											join = "and",
											lhs = {
												field = "equipment.icon",
												kind = "source",
												source = "player_spectated",
											},
											negate = true,
											op = "==",
											rhs = {
												field = "equipment.icon",
												kind = "source",
												options = {
													weapon = "ranged",
												},
												source = "player_spectated",
											},
										},
									},
								},
								kind = "conditions",
							},
						},
					},
					id = "weap_melee_icon_big",
					label = "Melee Icon",
					offset = {
						778.5,
						463.5,
					},
					style = {
						color = {
							255,
							236,
							224,
							198,
						},
						size = {
							150,
							60,
						},
					},
					type = "rect",
					values = {},
				},
				{
					callbacks = {
						value = {
							color = {
								kind = "variable",
								variable = "melee_gauge",
							},
							current = {
								field = "equipment.melee_overheat_percent",
								kind = "source",
								source = "player_spectated",
							},
							fill_material = {
								field = "equipment.icon",
								kind = "source",
								options = {
									weapon = "melee",
								},
								source = "player_spectated",
							},
							visible = {
								conditions = {
									rows = {
										{
											join = "and",
											lhs = {
												field = "equipment.melee_id",
												kind = "source",
												source = "player_spectated",
											},
											op = "match",
											rhs = {
												kind = "fixed",
												value = "powersword_p2_|powersword_2h_p1_",
											},
										},
										{
											join = "and",
											lhs = {
												field = "equipment.icon",
												kind = "source",
												source = "player_spectated",
											},
											negate = true,
											op = "==",
											rhs = {
												field = "equipment.icon",
												kind = "source",
												options = {
													weapon = "ranged",
												},
												source = "player_spectated",
											},
										},
									},
								},
								kind = "conditions",
							},
						},
					},
					id = "weap_melee_gauge_heat_big",
					label = "Melee Heat Gauge",
					offset = {
						778.5,
						463.5,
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
							255,
							255,
							0,
						},
						orientation = "right_left",
						size = {
							150,
							60,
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
								kind = "variable",
								variable = "melee_gauge",
							},
							current = {
								field = "equipment.progress_percent_to_melee_special_charge",
								kind = "source",
								source = "player_spectated",
							},
							fill_material = {
								field = "equipment.icon",
								kind = "source",
								options = {
									weapon = "melee",
								},
								source = "player_spectated",
							},
							visible = {
								conditions = {
									rows = {
										{
											join = "and",
											lhs = {
												field = "equipment.melee_id",
												kind = "source",
												source = "player_spectated",
											},
											op = "match",
											rhs = {
												kind = "fixed",
												value = "powermaul_2h_p1_m2|ogryn_powermaul_p1_m1",
											},
										},
										{
											join = "and",
											lhs = {
												field = "equipment.melee_special_charges",
												kind = "source",
												source = "player_spectated",
											},
											op = "<",
											rhs = {
												kind = "fixed",
												value = 1,
											},
										},
										{
											join = "and",
											lhs = {
												field = "equipment.icon",
												kind = "source",
												source = "player_spectated",
											},
											negate = true,
											op = "==",
											rhs = {
												field = "equipment.icon",
												kind = "source",
												options = {
													weapon = "ranged",
												},
												source = "player_spectated",
											},
										},
									},
								},
								kind = "conditions",
							},
						},
					},
					id = "weap_melee_gauge_cooldown_big",
					label = "Melee Cooldown Gauge",
					offset = {
						778.5,
						463.5,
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
							255,
							255,
							0,
						},
						orientation = "right_left",
						size = {
							150,
							60,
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
								kind = "variable",
								variable = "melee_gauge",
							},
							current = {
								field = "equipment.progress_percent_to_melee_special_charges",
								kind = "source",
								source = "player_spectated",
							},
							fill_material = {
								field = "equipment.icon",
								kind = "source",
								options = {
									weapon = "melee",
								},
								source = "player_spectated",
							},
							visible = {
								conditions = {
									rows = {
										{
											join = "and",
											lhs = {
												field = "equipment.melee_id",
												kind = "source",
												source = "player_spectated",
											},
											op = "match",
											rhs = {
												kind = "fixed",
												value = "forcesword_2h_p1_|powermaul_p3_m1|powersword_p3_m1|^maul_2h_p1_m1|powermaul_shield_p1_",
											},
										},
										{
											join = "and",
											lhs = {
												field = "equipment.icon",
												kind = "source",
												source = "player_spectated",
											},
											negate = true,
											op = "==",
											rhs = {
												field = "equipment.icon",
												kind = "source",
												options = {
													weapon = "ranged",
												},
												source = "player_spectated",
											},
										},
									},
								},
								kind = "conditions",
							},
						},
					},
					id = "weap_melee_gauge_charge_big",
					label = "Melee Charge Gauge",
					offset = {
						778.5,
						463.5,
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
							255,
							255,
							0,
						},
						orientation = "right_left",
						size = {
							150,
							60,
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
								kind = "variable",
								variable = "ranged_color",
							},
							material = {
								field = "equipment.icon",
								kind = "source",
								options = {
									weapon = "ranged",
								},
								source = "player_spectated",
							},
							visible = {
								conditions = {
									rows = {
										{
											join = "and",
											lhs = {
												field = "equipment.ranged_id",
												kind = "source",
												source = "player_spectated",
											},
											op = "true",
										},
										{
											join = "and",
											lhs = {
												field = "equipment.icon",
												kind = "source",
												source = "player_spectated",
											},
											op = "==",
											rhs = {
												field = "equipment.icon",
												kind = "source",
												options = {
													weapon = "ranged",
												},
												source = "player_spectated",
											},
										},
									},
								},
								kind = "conditions",
							},
						},
					},
					id = "weap_ranged_icon_big",
					label = "Ranged Icon",
					offset = {
						778.5,
						463.5,
					},
					style = {
						color = {
							255,
							236,
							224,
							198,
						},
						size = {
							150,
							60,
						},
					},
					type = "rect",
					values = {},
				},
				{
					callbacks = {
						value = {
							color = {
								kind = "variable",
								variable = "ranged_gauge",
							},
							current = {
								field = "equipment.progress_percent_to_ranged_special_charges",
								kind = "source",
								source = "player_spectated",
							},
							fill_material = {
								field = "equipment.icon",
								kind = "source",
								options = {
									weapon = "ranged",
								},
								source = "player_spectated",
							},
							visible = {
								conditions = {
									rows = {
										{
											join = "and",
											lhs = {
												field = "equipment.ranged_id",
												kind = "source",
												source = "player_spectated",
											},
											op = "match",
											rhs = {
												kind = "fixed",
												value = "shotgun_p4_",
											},
										},
										{
											join = "and",
											lhs = {
												field = "equipment.icon",
												kind = "source",
												source = "player_spectated",
											},
											op = "==",
											rhs = {
												field = "equipment.icon",
												kind = "source",
												options = {
													weapon = "ranged",
												},
												source = "player_spectated",
											},
										},
									},
								},
								kind = "conditions",
							},
						},
					},
					id = "weap_ranged_gauge_charge_big",
					label = "Ranged Charge Gauge",
					offset = {
						778.5,
						463.5,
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
							255,
							255,
							0,
						},
						orientation = "right_left",
						size = {
							150,
							60,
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
								kind = "variable",
								variable = "melee_color",
							},
							material = {
								field = "equipment.icon",
								kind = "source",
								options = {
									weapon = "melee",
								},
								source = "player_spectated",
							},
							visible = {
								conditions = {
									rows = {
										{
											join = "and",
											lhs = {
												field = "equipment.melee_id",
												kind = "source",
												source = "player_spectated",
											},
											op = "true",
										},
										{
											join = "and",
											lhs = {
												field = "equipment.icon",
												kind = "source",
												source = "player_spectated",
											},
											op = "==",
											rhs = {
												field = "equipment.icon",
												kind = "source",
												options = {
													weapon = "ranged",
												},
												source = "player_spectated",
											},
										},
									},
								},
								kind = "conditions",
							},
						},
					},
					id = "weap_melee_icon_small",
					label = "Melee Icon",
					offset = {
						843,
						427.5,
					},
					style = {
						color = {
							255,
							236,
							224,
							198,
						},
						size = {
							85.5,
							33.75,
						},
					},
					type = "rect",
					values = {},
				},
				{
					callbacks = {
						value = {
							color = {
								kind = "variable",
								variable = "melee_gauge",
							},
							current = {
								field = "equipment.melee_overheat_percent",
								kind = "source",
								source = "player_spectated",
							},
							fill_material = {
								field = "equipment.icon",
								kind = "source",
								options = {
									weapon = "melee",
								},
								source = "player_spectated",
							},
							visible = {
								conditions = {
									rows = {
										{
											join = "and",
											lhs = {
												field = "equipment.melee_id",
												kind = "source",
												source = "player_spectated",
											},
											op = "match",
											rhs = {
												kind = "fixed",
												value = "powersword_p2_|powersword_2h_p1_",
											},
										},
										{
											join = "and",
											lhs = {
												field = "equipment.icon",
												kind = "source",
												source = "player_spectated",
											},
											op = "==",
											rhs = {
												field = "equipment.icon",
												kind = "source",
												options = {
													weapon = "ranged",
												},
												source = "player_spectated",
											},
										},
									},
								},
								kind = "conditions",
							},
						},
					},
					id = "weap_melee_gauge_heat_small",
					label = "Melee Heat Gauge",
					offset = {
						843,
						427.5,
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
							255,
							255,
							0,
						},
						orientation = "right_left",
						size = {
							85.5,
							33.75,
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
								kind = "variable",
								variable = "melee_gauge",
							},
							current = {
								field = "equipment.progress_percent_to_melee_special_charge",
								kind = "source",
								source = "player_spectated",
							},
							fill_material = {
								field = "equipment.icon",
								kind = "source",
								options = {
									weapon = "melee",
								},
								source = "player_spectated",
							},
							visible = {
								conditions = {
									rows = {
										{
											join = "and",
											lhs = {
												field = "equipment.melee_id",
												kind = "source",
												source = "player_spectated",
											},
											op = "match",
											rhs = {
												kind = "fixed",
												value = "powermaul_2h_p1_m2|ogryn_powermaul_p1_m1",
											},
										},
										{
											join = "and",
											lhs = {
												field = "equipment.melee_special_charges",
												kind = "source",
												source = "player_spectated",
											},
											op = "<",
											rhs = {
												kind = "fixed",
												value = 1,
											},
										},
										{
											join = "and",
											lhs = {
												field = "equipment.icon",
												kind = "source",
												source = "player_spectated",
											},
											op = "==",
											rhs = {
												field = "equipment.icon",
												kind = "source",
												options = {
													weapon = "ranged",
												},
												source = "player_spectated",
											},
										},
									},
								},
								kind = "conditions",
							},
						},
					},
					id = "weap_melee_gauge_cooldown_small",
					label = "Melee Cooldown Gauge",
					offset = {
						843,
						427.5,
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
							255,
							255,
							0,
						},
						orientation = "right_left",
						size = {
							85.5,
							33.75,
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
								kind = "variable",
								variable = "melee_gauge",
							},
							current = {
								field = "equipment.progress_percent_to_melee_special_charges",
								kind = "source",
								source = "player_spectated",
							},
							fill_material = {
								field = "equipment.icon",
								kind = "source",
								options = {
									weapon = "melee",
								},
								source = "player_spectated",
							},
							visible = {
								conditions = {
									rows = {
										{
											join = "and",
											lhs = {
												field = "equipment.melee_id",
												kind = "source",
												source = "player_spectated",
											},
											op = "match",
											rhs = {
												kind = "fixed",
												value = "forcesword_2h_p1_|powermaul_p3_m1|powersword_p3_m1|^maul_2h_p1_m1|powermaul_shield_p1_",
											},
										},
										{
											join = "and",
											lhs = {
												field = "equipment.icon",
												kind = "source",
												source = "player_spectated",
											},
											op = "==",
											rhs = {
												field = "equipment.icon",
												kind = "source",
												options = {
													weapon = "ranged",
												},
												source = "player_spectated",
											},
										},
									},
								},
								kind = "conditions",
							},
						},
					},
					id = "weap_melee_gauge_charge_small",
					label = "Melee Charge Gauge",
					offset = {
						843,
						427.5,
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
							255,
							255,
							0,
						},
						orientation = "right_left",
						size = {
							85.5,
							33.75,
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
								kind = "variable",
								variable = "ranged_color",
							},
							material = {
								field = "equipment.icon",
								kind = "source",
								options = {
									weapon = "ranged",
								},
								source = "player_spectated",
							},
							visible = {
								conditions = {
									rows = {
										{
											join = "and",
											lhs = {
												field = "equipment.ranged_id",
												kind = "source",
												source = "player_spectated",
											},
											op = "true",
										},
										{
											join = "and",
											lhs = {
												field = "equipment.icon",
												kind = "source",
												source = "player_spectated",
											},
											negate = true,
											op = "==",
											rhs = {
												field = "equipment.icon",
												kind = "source",
												options = {
													weapon = "ranged",
												},
												source = "player_spectated",
											},
										},
									},
								},
								kind = "conditions",
							},
						},
					},
					id = "weap_ranged_icon_small",
					label = "Ranged Icon",
					offset = {
						843,
						427.5,
					},
					style = {
						color = {
							255,
							236,
							224,
							198,
						},
						size = {
							85.5,
							33.75,
						},
					},
					type = "rect",
					values = {},
				},
				{
					callbacks = {
						value = {
							color = {
								kind = "variable",
								variable = "ranged_gauge",
							},
							current = {
								field = "equipment.progress_percent_to_ranged_special_charges",
								kind = "source",
								source = "player_spectated",
							},
							fill_material = {
								field = "equipment.icon",
								kind = "source",
								options = {
									weapon = "ranged",
								},
								source = "player_spectated",
							},
							visible = {
								conditions = {
									rows = {
										{
											join = "and",
											lhs = {
												field = "equipment.ranged_id",
												kind = "source",
												source = "player_spectated",
											},
											op = "match",
											rhs = {
												kind = "fixed",
												value = "shotgun_p4_",
											},
										},
										{
											join = "and",
											lhs = {
												field = "equipment.icon",
												kind = "source",
												source = "player_spectated",
											},
											negate = true,
											op = "==",
											rhs = {
												field = "equipment.icon",
												kind = "source",
												options = {
													weapon = "ranged",
												},
												source = "player_spectated",
											},
										},
									},
								},
								kind = "conditions",
							},
						},
					},
					id = "weap_ranged_gauge_charge_small",
					label = "Ranged Charge Gauge",
					offset = {
						843,
						427.5,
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
							255,
							255,
							0,
						},
						orientation = "right_left",
						size = {
							85.5,
							33.75,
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
								kind = "variable",
								variable = "melee_color",
							},
							text = {
								body = "text = \"x\" .. (sources.player_spectated.equipment.melee_special_charges or 0)",
								kind = "code",
							},
							visible = {
								conditions = {
									rows = {
										{
											join = "and",
											lhs = {
												field = "equipment.melee_id",
												kind = "source",
												source = "player_spectated",
											},
											op = "match",
											rhs = {
												kind = "fixed",
												value = "dual_shivs_p1_",
											},
										},
										{
											join = "and",
											lhs = {
												field = "equipment.icon",
												kind = "source",
												source = "player_spectated",
											},
											negate = true,
											op = "==",
											rhs = {
												field = "equipment.icon",
												kind = "source",
												options = {
													weapon = "ranged",
												},
												source = "player_spectated",
											},
										},
									},
								},
								kind = "conditions",
							},
						},
					},
					id = "weap_melee_count_big",
					label = "Melee Charge Count big",
					offset = {
						888,
						506.25,
					},
					style = {
						align = "right",
						color = {
							255,
							236,
							224,
							198,
						},
						font_size = 15,
						font_type = "mono_tide_bold",
						shadow = true,
						size = {
							40.5,
							17.25,
						},
					},
					type = "text",
					values = {
						mode = "fixed",
						text = "x3",
					},
				},
				{
					callbacks = {
						value = {
							color = {
								kind = "variable",
								variable = "melee_color",
							},
							text = {
								body = "text = \"x\" .. (sources.player_spectated.equipment.melee_special_charges or 0)",
								kind = "code",
							},
							visible = {
								conditions = {
									rows = {
										{
											join = "and",
											lhs = {
												field = "equipment.melee_id",
												kind = "source",
												source = "player_spectated",
											},
											op = "match",
											rhs = {
												kind = "fixed",
												value = "dual_shivs_p1_",
											},
										},
										{
											join = "and",
											lhs = {
												field = "equipment.icon",
												kind = "source",
												source = "player_spectated",
											},
											op = "==",
											rhs = {
												field = "equipment.icon",
												kind = "source",
												options = {
													weapon = "ranged",
												},
												source = "player_spectated",
											},
										},
									},
								},
								kind = "conditions",
							},
						},
					},
					id = "weap_melee_count_small",
					label = "Melee Charge Count small",
					offset = {
						897,
						449.25,
					},
					style = {
						align = "right",
						color = {
							255,
							236,
							224,
							198,
						},
						font_size = 12,
						font_type = "mono_tide_bold",
						shadow = true,
						size = {
							31.5,
							13.5,
						},
					},
					type = "text",
					values = {
						mode = "fixed",
						text = "x3",
					},
				},
			},
			offset = {
				0,
				0,
			},
			save_name = "weapons",
			screen_anchor = "bottom_right",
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
												field = "equipment.melee_id",
												kind = "source",
												source = "player_spectated",
											},
											op = "match",
											rhs = {
												kind = "fixed",
												value = "combatsword_p4_m1",
											},
										},
										{
											join = "and",
											lhs = {
												field = "buffs.is_active",
												kind = "source",
												options = {
													buff_id = "melee_power_bonus_on_bless",
												},
												source = "player_spectated",
											},
											op = "true",
										},
										{
											join = "and",
											lhs = {
												field = "equipment.melee_special_active",
												kind = "source",
												source = "player_spectated",
											},
											op = "true",
										},
									},
								},
								value = {
									255,
									236,
									200,
									96,
								},
							},
							{
								conditions = {
									rows = {
										{
											join = "and",
											lhs = {
												field = "equipment.melee_id",
												kind = "source",
												source = "player_spectated",
											},
											op = "match",
											rhs = {
												kind = "fixed",
												value = "combatsword_p4_m1",
											},
										},
										{
											join = "and",
											lhs = {
												field = "buffs.is_active",
												kind = "source",
												options = {
													buff_id = "melee_power_bonus_on_bless",
												},
												source = "player_spectated",
											},
											op = "true",
										},
									},
								},
								value = {
									255,
									115,
									205,
									220,
								},
							},
							{
								conditions = {
									rows = {
										{
											join = "and",
											lhs = {
												field = "equipment.melee_id",
												kind = "source",
												source = "player_spectated",
											},
											op = "match",
											rhs = {
												kind = "fixed",
												value = "combatsword_shield_p1_",
											},
										},
										{
											join = "and",
											lhs = {
												field = "buffs.is_active",
												kind = "source",
												options = {
													buff_id = "block_cost_reduction_on_bless",
												},
												source = "player_spectated",
											},
											op = "true",
										},
									},
								},
								value = {
									255,
									115,
									205,
									220,
								},
							},
							{
								conditions = {
									rows = {
										{
											join = "and",
											lhs = {
												field = "equipment.melee_id",
												kind = "source",
												source = "player_spectated",
											},
											op = "match",
											rhs = {
												kind = "fixed",
												value = "powersword_p2_|powersword_2h_p1_",
											},
										},
										{
											join = "and",
											lhs = {
												field = "equipment.melee_overheat_lockout",
												kind = "source",
												source = "player_spectated",
											},
											op = "true",
										},
										{
											join = "or",
											lhs = {
												field = "equipment.melee_id",
												kind = "source",
												source = "player_spectated",
											},
											op = "match",
											rhs = {
												kind = "fixed",
												value = "powersword_2h_p1_",
											},
										},
										{
											join = "and",
											lhs = {
												field = "equipment.melee_overheat_percent",
												kind = "source",
												source = "player_spectated",
											},
											op = ">=",
											rhs = {
												kind = "fixed",
												value = 99.5,
											},
										},
									},
								},
								value = {
									255,
									160,
									55,
									50,
								},
							},
							{
								conditions = {
									rows = {
										{
											join = "and",
											lhs = {
												field = "equipment.melee_id",
												kind = "source",
												source = "player_spectated",
											},
											op = "match",
											rhs = {
												kind = "fixed",
												value = "powermaul_2h_p1_m2|ogryn_powermaul_p1_m1",
											},
										},
										{
											join = "and",
											lhs = {
												field = "equipment.melee_special_active",
												kind = "source",
												source = "player_spectated",
											},
											op = "false",
										},
										{
											join = "and",
											lhs = {
												field = "equipment.melee_special_charges",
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
									228,
									82,
									72,
								},
							},
							{
								conditions = {
									rows = {
										{
											join = "and",
											lhs = {
												field = "equipment.melee_id",
												kind = "source",
												source = "player_spectated",
											},
											op = "match",
											rhs = {
												kind = "fixed",
												value = "forcesword_2h_p1_|powermaul_p3_m1|powersword_p3_m1",
											},
										},
										{
											join = "and",
											lhs = {
												field = "equipment.melee_special_active",
												kind = "source",
												source = "player_spectated",
											},
											op = "true",
										},
										{
											join = "and",
											lhs = {
												field = "equipment.progress_percent_to_melee_special_charges",
												kind = "source",
												source = "player_spectated",
											},
											op = ">",
											rhs = {
												kind = "fixed",
												value = 0,
											},
										},
										{
											join = "or",
											lhs = {
												field = "equipment.melee_id",
												kind = "source",
												source = "player_spectated",
											},
											op = "match",
											rhs = {
												kind = "fixed",
												value = "powersword_p2_|powersword_2h_p1_",
											},
										},
										{
											join = "and",
											lhs = {
												field = "equipment.melee_special_active",
												kind = "source",
												source = "player_spectated",
											},
											op = "true",
										},
										{
											join = "and",
											lhs = {
												field = "equipment.melee_overheat_percent",
												kind = "source",
												source = "player_spectated",
											},
											op = ">",
											rhs = {
												kind = "fixed",
												value = 0,
											},
										},
									},
								},
								value = {
									255,
									70,
									150,
									155,
								},
							},
							{
								conditions = {
									rows = {
										{
											join = "and",
											lhs = {
												field = "equipment.melee_id",
												kind = "source",
												source = "player_spectated",
											},
											op = "match",
											rhs = {
												kind = "fixed",
												value = "saw_p1_m1|crowbar_p1_m1|combataxe_p3_m2|combataxe_p3_m3|ogryn_club_p1_m2|ogryn_club_p1_m3|transonic_sword|combatsword_p4_m1",
											},
										},
										{
											join = "and",
											lhs = {
												field = "equipment.melee_special_active",
												kind = "source",
												source = "player_spectated",
											},
											op = "true",
										},
									},
								},
								value = {
									255,
									205,
									125,
									215,
								},
							},
							{
								conditions = {
									rows = {
										{
											join = "and",
											lhs = {
												field = "equipment.melee_id",
												kind = "source",
												source = "player_spectated",
											},
											op = "match",
											rhs = {
												kind = "fixed",
												value = "chainsword_|chainaxe_|powersword_|forcesword_|thunderhammer_2h_|powermaul_2h_p1_|ogryn_powermaul_p1_m1|powermaul_p3_m1",
											},
										},
										{
											join = "and",
											lhs = {
												field = "equipment.melee_special_active",
												kind = "source",
												source = "player_spectated",
											},
											op = "true",
										},
									},
								},
								value = {
									255,
									115,
									205,
									220,
								},
							},
							{
								conditions = {
									rows = {
										{
											join = "and",
											lhs = {
												field = "equipment.melee_id",
												kind = "source",
												source = "player_spectated",
											},
											op = "match",
											rhs = {
												kind = "fixed",
												value = "saw_p1_m1",
											},
										},
									},
								},
								value = {
									255,
									236,
									200,
									96,
								},
							},
							{
								conditions = {
									rows = {
										{
											join = "and",
											lhs = {
												field = "equipment.melee_is_equipped",
												kind = "source",
												source = "player_spectated",
											},
											op = "false",
										},
									},
								},
								value = {
									185,
									169,
									191,
									153,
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
					id = "melee_color",
					label = "Melee Icon Color",
					type = "color",
					value = {
						255,
						236,
						224,
						198,
					},
				},
				{
					binding = {
						cases = {
							{
								conditions = {
									rows = {
										{
											join = "and",
											lhs = {
												field = "equipment.ranged_id",
												kind = "source",
												source = "player_spectated",
											},
											op = "match",
											rhs = {
												kind = "fixed",
												value = "shotgun_p4_",
											},
										},
										{
											join = "and",
											lhs = {
												field = "equipment.ranged_special_active",
												kind = "source",
												source = "player_spectated",
											},
											op = "true",
										},
										{
											join = "and",
											lhs = {
												field = "equipment.progress_percent_to_ranged_special_charges",
												kind = "source",
												source = "player_spectated",
											},
											op = ">",
											rhs = {
												kind = "fixed",
												value = 0,
											},
										},
									},
								},
								value = {
									255,
									70,
									150,
									155,
								},
							},
							{
								conditions = {
									rows = {
										{
											join = "and",
											lhs = {
												field = "equipment.ranged_id",
												kind = "source",
												source = "player_spectated",
											},
											op = "match",
											rhs = {
												kind = "fixed",
												value = "flamer_pistol_p1_m1",
											},
										},
										{
											join = "and",
											lhs = {
												field = "equipment.ranged_is_equipped",
												kind = "source",
												source = "player_spectated",
											},
											op = "true",
										},
										{
											join = "and",
											lhs = {
												field = "equipment.ranged_special_active",
												kind = "source",
												source = "player_spectated",
											},
											op = "true",
										},
									},
								},
								value = {
									255,
									205,
									125,
									215,
								},
							},
							{
								conditions = {
									rows = {
										{
											join = "and",
											lhs = {
												field = "equipment.ranged_id",
												kind = "source",
												source = "player_spectated",
											},
											op = "match",
											rhs = {
												kind = "fixed",
												value = "shotgun_p1_|shotgun_p4_|crossbow_p1_m1|needlepistol_p1_",
											},
										},
										{
											join = "and",
											lhs = {
												field = "equipment.ranged_special_active",
												kind = "source",
												source = "player_spectated",
											},
											op = "true",
										},
									},
								},
								value = {
									255,
									115,
									205,
									220,
								},
							},
							{
								conditions = {
									rows = {
										{
											join = "and",
											lhs = {
												field = "equipment.ranged_id",
												kind = "source",
												source = "player_spectated",
											},
											op = "match",
											rhs = {
												kind = "fixed",
												value = "needlepistol_p1_",
											},
										},
									},
								},
								value = {
									255,
									236,
									200,
									96,
								},
							},
							{
								conditions = {
									rows = {
										{
											join = "and",
											lhs = {
												field = "equipment.ranged_is_equipped",
												kind = "source",
												source = "player_spectated",
											},
											op = "false",
										},
									},
								},
								value = {
									185,
									169,
									191,
									153,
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
					id = "ranged_color",
					label = "Ranged Icon Color",
					type = "color",
					value = {
						255,
						236,
						224,
						198,
					},
				},
				{
					binding = {
						cases = {
							{
								conditions = {
									rows = {
										{
											join = "and",
											lhs = {
												field = "equipment.melee_id",
												kind = "source",
												source = "player_spectated",
											},
											op = "match",
											rhs = {
												kind = "fixed",
												value = "^maul_2h_p1_m1|powermaul_shield_p1_",
											},
										},
										{
											join = "and",
											lhs = {
												field = "equipment.melee_special_thresholds_current",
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
									127,
									236,
									200,
									96,
								},
							},
							{
								conditions = {
									rows = {
										{
											join = "and",
											lhs = {
												field = "equipment.melee_id",
												kind = "source",
												source = "player_spectated",
											},
											op = "match",
											rhs = {
												kind = "fixed",
												value = "powersword_p2_|powersword_2h_p1_",
											},
										},
										{
											join = "and",
											lhs = {
												field = "equipment.melee_overheat_lockout",
												kind = "source",
												source = "player_spectated",
											},
											op = "true",
										},
										{
											join = "or",
											lhs = {
												field = "equipment.melee_id",
												kind = "source",
												source = "player_spectated",
											},
											op = "match",
											rhs = {
												kind = "fixed",
												value = "powersword_2h_p1_",
											},
										},
										{
											join = "and",
											lhs = {
												field = "equipment.melee_overheat_percent",
												kind = "source",
												source = "player_spectated",
											},
											op = ">=",
											rhs = {
												kind = "fixed",
												value = 99.5,
											},
										},
									},
								},
								value = {
									255,
									228,
									82,
									72,
								},
							},
							{
								conditions = {
									rows = {
										{
											join = "and",
											lhs = {
												field = "equipment.melee_id",
												kind = "source",
												source = "player_spectated",
											},
											op = "match",
											rhs = {
												kind = "fixed",
												value = "forcesword_2h_p1_|powermaul_p3_m1|powersword_p3_m1|powersword_p2_|powersword_2h_p1_",
											},
										},
										{
											join = "and",
											lhs = {
												field = "equipment.melee_special_active",
												kind = "source",
												source = "player_spectated",
											},
											op = "true",
										},
									},
								},
								value = {
									255,
									115,
									205,
									220,
								},
							},
							{
								conditions = {
									rows = {
										{
											join = "and",
											lhs = {
												field = "equipment.melee_id",
												kind = "source",
												source = "player_spectated",
											},
											op = "match",
											rhs = {
												kind = "fixed",
												value = "^maul_2h_p1_m1",
											},
										},
										{
											join = "and",
											lhs = {
												field = "equipment.melee_special_thresholds_current",
												kind = "source",
												source = "player_spectated",
											},
											op = ">=",
											rhs = {
												kind = "fixed",
												value = 3,
											},
										},
									},
								},
								value = {
									255,
									228,
									82,
									72,
								},
							},
							{
								conditions = {
									rows = {
										{
											join = "and",
											lhs = {
												field = "equipment.melee_id",
												kind = "source",
												source = "player_spectated",
											},
											op = "match",
											rhs = {
												kind = "fixed",
												value = "^maul_2h_p1_m1|powermaul_shield_p1_",
											},
										},
										{
											join = "and",
											lhs = {
												field = "equipment.melee_special_thresholds_current",
												kind = "source",
												source = "player_spectated",
											},
											op = ">=",
											rhs = {
												kind = "fixed",
												value = 2,
											},
										},
									},
								},
								value = {
									255,
									255,
									165,
									0,
								},
							},
						},
						kind = "cases",
						value = {
							255,
							236,
							200,
							96,
						},
					},
					id = "melee_gauge",
					label = "Melee Gauge Color",
					type = "color",
				},
				{
					binding = {
						cases = {
							{
								conditions = {
									rows = {
										{
											join = "and",
											lhs = {
												field = "equipment.ranged_special_active",
												kind = "source",
												source = "player_spectated",
											},
											op = "true",
										},
									},
								},
								value = {
									255,
									115,
									205,
									220,
								},
							},
						},
						kind = "cases",
						value = {
							255,
							236,
							200,
							96,
						},
					},
					id = "ranged_gauge",
					label = "Ranged Gauge Color",
					type = "color",
				},
			},
			version = 10,
		},
	},
	kind = "folder",
	label = "Main HUD (Full Set)",
	mod_version = 47,
	summary = "Full main HUD with health, toughness, and combat info.",
}