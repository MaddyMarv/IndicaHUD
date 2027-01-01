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
	label = "Combat & Ammo Info",
	library_label = "Combat & Ammo Info",
	localizations = {},
	member_id = "Main_hud_info_for_me",
	mod_version = 38,
	name = "main_hud_info_for_me",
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
				308.10000000000002,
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
										value = 83.299999999999997,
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
										value = 83.299999999999997,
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
					fade_in = 0.20000000000000001,
					fade_out = 0.29999999999999999,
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
					fade_in = 0.20000000000000001,
					fade_out = 0.20000000000000001,
					linger = 0.20000000000000001,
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
					fade_in = 0.20000000000000001,
					fade_out = 0.20000000000000001,
					linger = 0.20000000000000001,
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
					fade_in = 0.20000000000000001,
					fade_out = 0.20000000000000001,
					linger = 0.20000000000000001,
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
					fade_in = 0.20000000000000001,
					fade_out = 0.20000000000000001,
					linger = 0.20000000000000001,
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
					fade_in = 0.20000000000000001,
					fade_out = 0.20000000000000001,
					linger = 0.20000000000000001,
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
					fade_in = 0.20000000000000001,
					fade_out = 0.20000000000000001,
					linger = 0.20000000000000001,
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
					fade_in = 0.20000000000000001,
					fade_out = 0.20000000000000001,
					linger = 0.20000000000000001,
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
	summary = "Ammo, peril, heat, blitz, and pocketables.",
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
elseif n > state.n then\
\9state.at = t\
end\
state.who, state.max, state.n = who, max, n\
value = state.at ~= nil and t - state.at < 3",
				kind = "code",
				value = false,
			},
			id = "nades_picked_up",
			label = "Grenades Picked Up",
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
}