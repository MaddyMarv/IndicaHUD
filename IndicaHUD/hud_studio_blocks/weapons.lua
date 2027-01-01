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
	label = "Weapons",
	library_label = "Weapons",
	localizations = {},
	member_id = "weapons",
	mod_version = 9,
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
						field = "equipment.melee_special_charges",
						kind = "source",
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
				decimals = 0,
				font_size = 15,
				font_type = "mono_tide_bold",
				prefix = "x",
				shadow = true,
				size = {
					40.5,
					17.25,
				},
			},
			type = "text",
			values = {
				mode = "fixed",
				text = "3",
				value_mode = "chain",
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
						field = "equipment.melee_special_charges",
						kind = "source",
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
				decimals = 0,
				font_size = 12,
				font_type = "mono_tide_bold",
				prefix = "x",
				shadow = true,
				size = {
					31.5,
					13.5,
				},
			},
			type = "text",
			values = {
				mode = "fixed",
				text = "3",
				value_mode = "chain",
			},
		},
	},
	offset = {
		0,
		0,
	},
	save_name = "weapons",
	screen_anchor = "bottom_right",
	summary = "Primary and secondary weapons, colored by special attack mode. Based on A La Mode by Wobin.",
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
}