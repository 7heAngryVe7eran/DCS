--======================================--
--==AGM-84D Harpoon by 7heAngryVe7eran==--
--======================================--


dofile("Scripts/Database/Weapons/warheads.lua")


----------------------------------------------------------------------------
--BRU-32/ADU-703 Rack----http://www.anft.net/f-14/f14-detail-rack-bomb.htm--
----------------------------------------------------------------------------

local function bru_32_agm84d(clsid,weapon_info,bottom,attach_offset)
	local bru_32_mass = 57.38
	local lvl2 = weapon_info.level2
	if type(weapon_info.wsType)=="table" then
	lvl2 = weapon_info.wsType[2]
end

	local ret = {
		category = weapon_info.category,
		CLSID =	clsid,
		Picture = weapon_info.picture,
		attribute = {wsType_Weapon, lvl2, wsType_Container, WSTYPE_PLACEHOLDER},
		Cx_pil = 0.0001,
		JettisonSubmunitionOnly = false,
		Elements = {
	},
	settings = weapon_info.settings
}

	if weapon_info.ejectVelocity then
	ret.ejectVelocity = weapon_info.ejectVelocity
end

	if weapon_info.ejectDirection then
	ret.ejectDirection = weapon_info.ejectDirection
end

	if weapon_info.ejectPitchRate then
	ret.ejectPitchRate = weapon_info.ejectPitchRate
end

	if type(weapon_info.wsType)=="table" and weapon_info.wsType[4] ~= nil then
	ret.wsTypeOfWeapon = weapon_info.wsType
end

	if type(weapon_info.wsType)=="string" then
	ret.wsTypeOfWeapon = weapon_info.wsType
end

	ret.Elements[#ret.Elements + 1] = { ShapeName = "HB_F14_EXT_BRU34", IsAdapter = true}
	local sz = 0

	if bottom then
        sz = sz + 1
        ret.Elements[#ret.Elements + 1] = {ShapeName = weapon_info.ShapeName, connector_name = "WEP_BRU-34_MK84"}
	if (attach_offset ~= nil) then
	ret.Elements[#ret.Elements].attach_point_position = attach_offset
end
end

	ret.Count = sz
	ret.Weight = bru_32_mass + sz * weapon_info.Weight
	ret.Cx_pil = 0.0001
	if sz > 1 then
	ret.displayName = sz.." "..weapon_info.name
	else
	ret.displayName = weapon_info.name
end

	declare_loadout(ret)
	return ret
end


--------------------------------------------------
--F14 Pheonix Pylon Adapters Left and Right Side--
--------------------------------------------------

local function phx_adapter_agm84d_l(clsid,nested_loadout)
	local phx_adapter_mass = 90
	local ret = {
		category = nested_loadout.category,
		CLSID =	clsid,
		Picture = nested_loadout.Picture,
		attribute = {wsType_Weapon, nested_loadout.attribute[2], wsType_Container, WSTYPE_PLACEHOLDER},
		Cx_pil = 0.0001,
   		JettisonSubmunitionOnly = true,
		Elements = {
	},
	settings = nested_loadout.settings
}

	if nested_loadout.wsTypeOfWeapon ~= nil then
	ret.wsTypeOfWeapon = nested_loadout.wsTypeOfWeapon
end

	ret.Elements[#ret.Elements + 1] = {ShapeName = "HB_F14_EXT_SHOULDER_PHX_L", IsAdapter = true}
	ret.Elements[#ret.Elements + 1] = {payload_CLSID = nested_loadout.CLSID, connector_name = "WEP_Phoenix_Connector", attach_point_position = {0.0, 0.03, 0.0}}
	ret.Count = nested_loadout.Count
	ret.Weight = phx_adapter_mass + nested_loadout.Weight
	ret.Cx_pil = 0.0001
	ret.displayName = nested_loadout.displayName
	declare_loadout(ret)
	return ret
end

local function phx_adapter_agm84d_r(clsid,nested_loadout)
	local phx_adapter_mass = 90
	local ret = {
		category = nested_loadout.category,
		CLSID =	clsid,
		Picture = nested_loadout.Picture,
		attribute = {wsType_Weapon, nested_loadout.attribute[2], wsType_Container, WSTYPE_PLACEHOLDER},
		Cx_pil = 0.0001,
   		JettisonSubmunitionOnly = true,
		Elements = {
	},
	settings = nested_loadout.settings
}

	if nested_loadout.wsTypeOfWeapon ~= nil then
	ret.wsTypeOfWeapon = nested_loadout.wsTypeOfWeapon
end

	ret.Elements[#ret.Elements + 1] = {ShapeName = "HB_F14_EXT_SHOULDER_PHX_R", IsAdapter = true}
	ret.Elements[#ret.Elements + 1] = {payload_CLSID = nested_loadout.CLSID, connector_name = "WEP_Phoenix_Connector", attach_point_position = {0.0, 0.03, 0.0}}
	ret.Count = nested_loadout.Count
	ret.Weight = phx_adapter_mass + nested_loadout.Weight
	ret.Cx_pil = 0.0001
	ret.displayName = nested_loadout.displayName
	declare_loadout(ret)
	return ret
end


-------------------
--AGM-84D Harpoon--
-------------------

local f14_agm84d = {
	category = CAT_MISSILES,
	name = "AGM84D",
	user_name = _("AGM-84D"),
	display_name_short = _"AGM-84",
	scheme = "Harpoon",
	class_name = "wAmmunitionAntiShip",
	model = "agm-84d",
	mass = 540,
	wsTypeOfWeapon = {wsType_Weapon,wsType_Missile,wsType_AS_Missile,WSTYPE_PLACEHOLDER},

	M = 540.0,
	Diam = 343.0,
	Head_Form = 0,
	Head_Type = 5,
	Nr_max = 6,
	Mach_max = 0.95,
	Life_Time = 100000,
	Escort = 0,
	sigma = {20, 20, 20},
	H_max = 12000.0,
	H_min = -1,
	H_min_t = 500.0,
	D_max = 180000.0,
	D_min = 5000.0,
	v_min = 170.0,
	v_mid = 237.5,
	Range_max = 180000.0,
	Range_min = 1000,
	Fi_start = 0.35,
	Fi_rak = 3.14152,
	Fi_excort = 0.7,
	Fi_search = 99.9,
	OmViz_max = 99.9,
	t_b = 0.0,
	t_acc = 5.0,
	t_marsh	= 10000.0,
	X_back = 0,
	Y_back = 0,
	Z_back = 0,
	Reflection = 0.08,
	KillDistance = 0.0,
	Cx_pil = 8,
	manualWeaponFlag = 2,

LaunchDistData = {
		17,		8,

				50,		75,		100,	150,	200,	250,	300,	350,		
		100,	0,		0,		0,		142200,	147100,	150650,	153525,	155875,	
		200,	0,		0,		117525,	142375,	147350,	150950,	153800,	156200,	
		300,	0,		0,		116750,	142550,	147625,	151250,	154150,	156525,	
		500,	0,		86725,	115325,	143000,	148150,	151825,	154750,	157175,	
		700,	0,		86450,	114025,	143425,	148700,	152400,	156250,	158700,	
		1000,	0,		86050,	112300,	144075,	149450,	153225,	156225,	158750,	
		2000,	96400,	127000,	140150,	148000,	152150,	155650,	158450,	160900,	
		3000,	138900,	144100,	147100,	151200,	154700,	157900,	160700,	162850,	
		4000,	143100,	147400,	150300,	153900,	157000,	159900,	163000,	164800,	
		5000,	145800,	149800,	152700,	156300,	159200,	161800,	164800,	166800,	
		6000,	148000,	151500,	154500,	158000,	160750,	163500,	166000,	168750,	
		7000,	150000,	153000,	156250,	159750,	162500,	165250,	167750,	170750,	
		8000,	151500,	155000,	157750,	161500,	164250,	166750,	169250,	172250,	
		9000,	153000,	155000,	159000,	163250,	165750,	168500,	171000,	173500,	
		10000,	154500,	156000,	160000,	164000,	167500,	170000,	172500,	175500,	
		11000,	155500,	157500,	161500,	165500,	170000,	171500,	175000,	178000,	
		12000,	157000,	158500,	162500,	167000,	170500,	173500,	177000,	180000,	
},

MinLaunchDistData = {
		17,		8,

				50,		75,		100,	150,	200,	250,	300,	350,		
		100,	0,		0,		0,		16125,	13350,	12600,	12500,	12825,	
		200,	0,		0,		18925,	15775,	13825,	14050,	13975,	14375,	
		300,	0,		0,		18000,	15500,	14975,	15050,	15225,	15425,	
		500,	0,		18400,	16775,	16125,	16000,	16375,	16875,	17000,	
		700,	0,		16725,	16725,	17000,	17075,	17475,	18025,	18475,	
		1000,	0,		15225,	15800,	17675,	18425,	18800,	19375,	20050,	
		2000,	18150,	19350,	20150,	21100,	21700,	22150,	22750,	23550,	
		3000,	22800,	22750,	23100,	23700,	24300,	24850,	25300,	26200,	
		4000,	25400,	25400,	25700,	26200,	26700,	27300,	27600,	28500,	
		5000,	27700,	27800,	28100,	28600,	29100,	29500,	29900,	30700,	
		6000,	30250,	30000,	30250,	30750,	31250,	32000,	32500,	32750,	
		7000,	32250,	32500,	32500,	33250,	33500,	34250,	34750,	35000,	
		8000,	34250,	35000,	34750,	35500,	36000,	36250,	37000,	37500,	
		9000,	36500,	37500,	37250,	37750,	38250,	38750,	39250,	40000,	
		10000,	38500,	39500,	39500,	39500,	40500,	41000,	41500,	42500,	
		11000,	40500,	42000,	41500,	42000,	43000,	43500,	44000,	45000,	
		12000,	42500,	44000,	44000,	44500,	45500,	46000,	46500,	47500,	
},
	
	add_attributes = {"Cruise missiles", "Anti-Ship missiles", "Air"},

shape_table_data = {
	{
		name = "AGM84D",
		file = "agm-84d",
		life = 1,
		fire = { 0, 1},
		username = _("AGM-84D"),
		index = WSTYPE_PLACEHOLDER,
	},
},
	
fm = {
	mass = 540.0,  
	caliber = 0.343,  
	cx_coeff = {1,0.39,0.38,0.236,1.31},
	L = 3.85,
	I = 1 / 12 * 661.5 * 3.85 * 3.85,
	Ma = 0.68,
	Mw = 1.116,
	wind_sigma = 0.0,
	wind_time = 1000.0,
	Sw = 0.7,
	dCydA = {0.07, 0.036},
	A = 0.5,
	maxAoa = 0.3,
	finsTau = 0.05,
	Ma_x = 3,
	Ma_z = 3,
	Kw_x = 0.05,
},
	
seeker = {
	delay = 2.0,
	op_time = 9999.0,
	FOV = math.rad(65),
	max_w_LOS = 0.15,
	max_target_speed = 33.0,
	max_target_speed_rnd_coeff = 10.0,
	ship_track_by_default = 0,
	flag_dist = 5000.0,
	sens_near_dist = 50.0,
	sens_far_dist = 185000.0,
	primary_target_filter = 1,
	add_y = 1.5,		
	sens_ref_rcs = 20000.0,
	sens_ref_dist = 150000.0,
	ship_l_error_k = 0.33,
	mid_vel = 237,
},
	
autopilot = {
	glide_height = 15.0,
	dont_climb_on_cruise_height = 1,
	vel_proj_div = 6.0,
	default_glide_height = 3000,
	pre_maneuver_glide_height = 30,
	skim_glide_height = 8,
	use_start_bar_height = 1,
	altim_vel_k = 4,
	min_glide_height = 15,	
	delay = 1.0,
	op_time = 9999,
	Kw = 2.0,
	Ks = 0.9,
	K = 1.6,
	Kd = 0.0,
	Ki = 20.0,
	Kx = 0.04,
	Kdx = 0.001,
	w_limit = math.rad(5),
	fins_limit = math.rad(50),
	fins_limit_x = math.rad(25),
	rotated_WLOS_input = 0,
	conv_input = 0,
	PN_dist_data = {2000, 0, 500, 0},						
	max_climb_angle = math.rad(10),
	max_dive_angle = math.rad(-25),
	max_climb_ang_hdiff = 200,
	max_dive_ang_hdiff = -500,
	Ksd = 0.0,
	Ksi = 0.0,
	integr_val_limit = 0.5,
	hor_err_limit = 0.5,
	max_climb_vel = 200,
	min_climb_vel = 120,
	min_climb_vel_factor = 0,
	max_climb_h = 3000,
	min_climb_h = 3000,
	min_climb_h_factor = 0.5,
	inertial_km_error = 0.5,
	glide_height_eq_error = 0.01,
	glide_height_abs_error = 1.5,
},	
	
final_autopilot = {
	delay = 1.0,
	op_time = 9999,
	Kw = 1.0,
	Ks = 8.0,
	K = 5.4,
	Kd = 0.0,
	Ki = 0.0,
	Kx = 0.0,
	Kix = 0.0,
	w_limit = math.rad(15),
	fins_limit = 1.0,
	rotated_WLOS_input = 0,
	conv_input = 0,
	PN_dist_data = { 2000, 1, 500, 1},
	add_err_val = 0,
	add_err_vert = 0,
	add_out_val = 0.03,
	add_out_vert = 1,
	loft_angle = math.rad(8),
	loft_trig_angle = math.rad(14),
	K_loft_err = 1,
	loft_angle_vert = 1,
	loft_active_by_default = 0,
},
	
triggers_control = {
	sensor_tg_dist = 185000,
	final_maneuver_tg_dist = 4000,
	straight_nav_tg_dist = 1000,
	self_destruct_tg_dist = 200000,
	target_upd_jump_dist = 150000,
	update_pos_from_input = 0,
	can_increase_tg_dist = 1,
	send_final_maneuver_by_default = 0,
	final_maneuver_trig_v_lim = 3,
	use_horiz_dist = 1,
	pre_maneuver_glide_height = 15,
	check_self_destruct_dist_with_no_target = 0,
},
	
controller = {
	boost_start = 0,
	march_start = 0,
},
	
boost = {
	impulse = 0,
	fuel_mass = 0,
	work_time = 0,
	boost_time = 0,
	boost_factor = 0,
	nozzle_position = {{0, 0, 0}},
	nozzle_orientationXYZ = {{0, 0, 0}},
	tail_width = 0.0,
	smoke_color = {0.0, 0.0, 0.0},
	smoke_transparency = 0.0,
	custom_smoke_dissipation_factor = 0.0,				
	},
	
march = {
	impulse = 3300,
	fuel_mass = 32.0,
	work_time = 9999,
	min_fuel_rate = 0.005,
	min_thrust = -100,
	max_thrust = 3000,
	thrust_Tau = 0.0017,
	nozzle_position = {{-1.70, 0.0, 0.0}},
	nozzle_orientationXYZ = {{0.0, 0.0, 0.0}},
	tail_width = 0.5,
	smoke_color = {0.5, 0.5, 0.5},
	smoke_transparency = 0.02,
	custom_smoke_dissipation_factor = 0.2,
	start_burn_effect = 1,
	start_effect_delay = {0.0, 0.3, 0.8},
	start_effect_time = {0.7, 1.0, 0.1},
	start_effect_size = {0.09, 0.104, 0.11},
	start_effect_smoke = {0.01, 0.4, 0.01},
	start_effect_x_pow = {1.0, 1.0, 1.0},
	start_effect_x_dist = {1.1, 0.9, 0.0},
	start_effect_x_shift = {0.15, 0.15, 0.2},
},
	
engine_control = {
	default_speed	= 237,
	K = 350,
	Kd = 1.0,
	Ki = 0.001,
	speed_delta = 5,
},
	
	warhead = predefined_warhead("AGM_84D"),
	warhead_air = predefined_warhead("AGM_84D"),
}

declare_weapon(f14_agm84d)


local AGM84D_Harpoon = {
	category = CAT_MISSILES,
	level2 = wsType_Missile,
	name = _("AGM-84D Radar Guided Anti Ship Missile"),
	payload_CLSID = "{F14_AGM84D}", 
	mass = 540,
	Weight = 540,
	wsType = f14_agm84d.wsTypeOfWeapon,
	Cx = 4 / 4096.0,
	ShapeName = "agm-84d",
	picture = "agm84d.png",
}


-------------------------------------
--Nested Rack and Adapter Functions--
-------------------------------------

bru_32_agm84d("{BRU32_1xF14AGM84D}", AGM84D_Harpoon, true)

phx_adapter_agm84d_r("{PHX_1xF14AGM84D_R}", bru_32_agm84d("{BRU32_1xF14AGM84D_R}", AGM84D_Harpoon, true) )
phx_adapter_agm84d_l("{PHX_1xF14AGM84D_L}", bru_32_agm84d("{BRU32_1xF14AGM84D_L}", AGM84D_Harpoon, true) )
