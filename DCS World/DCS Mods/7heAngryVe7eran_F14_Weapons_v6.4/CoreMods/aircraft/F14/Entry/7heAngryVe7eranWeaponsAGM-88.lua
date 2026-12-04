--================================--
--==F-14 HARM by 7heAngryVe7eran==--
--================================--


dofile("Scripts/Database/Weapons/warheads.lua")


----------------------
--LAU-118A Single Rack
----------------------

local function lau_118a_agm88(clsid,weapon_info,bottom,attach_offset)
	local lau_118a_mass = 54.4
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
	}
}

	if type(weapon_info.wsType)=="table" and weapon_info.wsType[4] ~= nil then
	ret.wsTypeOfWeapon = weapon_info.wsType
end

	if type(weapon_info.wsType)=="string" then
	ret.wsTypeOfWeapon = weapon_info.wsType
end

	ret.Elements[#ret.Elements + 1] = { ShapeName = "lau-118a", IsAdapter = true}
	local sz = 0

	if bottom then
        sz = sz + 1
        ret.Elements[#ret.Elements + 1] = {ShapeName = weapon_info.ShapeName, connector_name = "Point01"}
	if (attach_offset ~= nil) then
	ret.Elements[#ret.Elements].attach_point_position = attach_offset
end
end

	ret.Count = sz
	ret.Weight = lau_118a_mass + sz * weapon_info.Weight
	ret.Cx_pil = 0.0001
	if sz > 1 then
	ret.displayName = sz.." "..weapon_info.name
	else
	ret.displayName = weapon_info.name
end

	declare_loadout(ret)
	return ret
end


----------------------------------------------------------------------------
--BRU-32/ADU-703 Rack----http://www.anft.net/f-14/f14-detail-rack-bomb.htm--
----------------------------------------------------------------------------

local function bru_32_agm88(clsid,nested_loadout)
	local bru_32_mass = 34.5
	local lvl2 = wsType_Missile
	if type(nested_loadout.attribute)=="table" then
	lvl2 = nested_loadout.attribute[2]
end

	local ret = {
		category = nested_loadout.category,
		CLSID =	clsid,
		Picture = nested_loadout.Picture,
		attribute = {wsType_Weapon, lvl2, wsType_Container, WSTYPE_PLACEHOLDER},
		Cx_pil = 0.0001,
		JettisonSubmunitionOnly = true,
		Elements = {
	}
}
	if nested_loadout.wsTypeOfWeapon ~= nil then
	ret.wsTypeOfWeapon = nested_loadout.wsTypeOfWeapon
end

	ret.Elements[#ret.Elements + 1] = {ShapeName = "HB_F14_EXT_BRU34", IsAdapter = true}
	ret.Elements[#ret.Elements + 1] = {payload_CLSID = nested_loadout.CLSID, connector_name = "WEP_BRU-34_MK84"}
	ret.Count = nested_loadout.Count
	ret.Weight = bru_32_mass + nested_loadout.Weight
	ret.Cx_pil = 0.0001
	ret.displayName = nested_loadout.displayName
	declare_loadout(ret)
	return ret
end


--------------------------------------------------
--F14 Pheonix Pylon Adapters Left and Right Side--
--------------------------------------------------

local function phx_adapter_agm88_l(clsid,nested_loadout)
	local phx_adapter_mass = 0
	local ret = {
		category = nested_loadout.category,
		CLSID =	clsid,
		Picture = nested_loadout.Picture,
		attribute = {wsType_Weapon, nested_loadout.attribute[2], wsType_Container, WSTYPE_PLACEHOLDER},
		Cx_pil = 0.0001,
   		JettisonSubmunitionOnly = true,
		Elements = {
        }
}
	if nested_loadout.wsTypeOfWeapon ~= nil then
	ret.wsTypeOfWeapon = nested_loadout.wsTypeOfWeapon
end

	ret.Elements[#ret.Elements + 1] = {ShapeName = "HB_F14_EXT_SHOULDER_PHX_L", IsAdapter = true}
	ret.Elements[#ret.Elements + 1] = {payload_CLSID = nested_loadout.CLSID, connector_name = "WEP_Phoenix_Connector"}
	ret.Count = nested_loadout.Count
	ret.Weight = phx_adapter_mass + nested_loadout.Weight
	ret.Cx_pil = 0.0001
	ret.displayName = nested_loadout.displayName
	declare_loadout(ret)
	return ret
end

local function phx_adapter_agm88_r(clsid,nested_loadout)
	local phx_adapter_mass = 0
	local ret = {
		category = nested_loadout.category,
		CLSID =	clsid,
		Picture = nested_loadout.Picture,
		attribute = {wsType_Weapon, nested_loadout.attribute[2], wsType_Container, WSTYPE_PLACEHOLDER},
		Cx_pil = 0.0001,
   		JettisonSubmunitionOnly = true,
		Elements = {
        }
}
	if nested_loadout.wsTypeOfWeapon ~= nil then
	ret.wsTypeOfWeapon = nested_loadout.wsTypeOfWeapon
end

	ret.Elements[#ret.Elements + 1] = {ShapeName = "HB_F14_EXT_SHOULDER_PHX_R", IsAdapter = true}
	ret.Elements[#ret.Elements + 1] = {payload_CLSID = nested_loadout.CLSID, connector_name = "WEP_Phoenix_Connector"}
	ret.Count = nested_loadout.Count
	ret.Weight = phx_adapter_mass + nested_loadout.Weight
	ret.Cx_pil = 0.0001
	ret.displayName = nested_loadout.displayName
	declare_loadout(ret)
	return ret
end


---------------
--AGM-88 HARM--
---------------

f14_agm88d = {
	category = CAT_MISSILES,
	name = "AGM88D",
	user_name = _("AGM-88D"),
	display_name_short = "AGM-88",
	scheme = "agm_78",
	class_name = "wAmmunitionSelfHoming",
	model = "agm-88",
	mass = 361,
	wsTypeOfWeapon = {wsType_Weapon,wsType_Missile,wsType_AS_Missile,WSTYPE_PLACEHOLDER},

	M = 361,
	Diam = 254,
	Head_Form = 1,
	Head_Type = 3,
	Nr_max = 12,
	Mach_max = 3.2,
	Life_Time = 400,
	Escort = 0,
	sigma = {0, 0, 0},
	H_max = 24400,
	H_min = -1,
	H_min_t = 0,
	D_max = 151000,
	D_min = 3500,
	v_min = 170,
	v_mid = 400,
	Range_max = 151000,
	Fi_start = 0.5,
	Fi_rak = 3.14152,
	Fi_excort = 1,
	Fi_search = 99.9,
	OmViz_max = 99.9,
	t_b = 0,
	t_acc = 3.4,
	t_marsh	= 12.5,
	X_back = -1.506,
	Y_back = -0.126,
	Z_back = 0,
	Reflection = 0.08,
	KillDistance = 7.0,
	Cx_pil = 4,
	SeekerGen = 2,
	manualWeaponFlag = 1,	

MinLaunchDistData = {
	19, 8,

	100, 150, 200, 250, 300, 350, 400, 450,
100, 13080, 10830, 10490, 5130, 5360, 5600, 5840, 6070,
200, 4550, 4770, 4990, 6430, 6840, 7180, 5970, 6230,
400, 5760, 6270, 6600, 6880, 7280, 7440, 7700, 7940,
700, 6280, 6560, 6820, 7180, 7430, 7580, 7850, 8070,
1000, 6400, 6675, 6900, 7250, 7400, 7675, 7925, 8150,
2000, 6425, 6800, 6900, 7150, 7375, 4700, 7925, 8175,
3000, 4325, 6550, 6800, 7050, 7300, 7550, 7800, 8075,
4000, 4550, 4700, 7125, 7400, 5125, 5275, 5425, 5575,
5000, 4800, 4950, 5100, 7750, 5450, 5600, 5750, 5900,
6000, 6100, 6550, 6950, 7350, 7700, 8050, 8450, 8750,
7000, 5700, 6200, 6700, 7100, 7600, 7900, 8300, 8600,
8000, 5500, 6000, 6750, 7250, 7750, 7750, 8250, 8750,
9000, 5500, 6250, 6750, 7250, 7750, 8250, 8750, 9000,
10000, 5750, 6250, 6750, 7500, 8000, 8250, 8750, 9500,
11000, 6000, 6500, 7000, 7500, 8250, 8750, 9250, 10250,
12000, 6250, 6500, 7250, 8000, 8500, 9000, 9500, 10250,
13000, 6500, 7000, 7500, 8000, 9000, 9500, 10000, 11000,
14000, 6500, 7000, 7500, 8000, 9500, 9500, 11000, 11000,
15000, 7000, 7000, 7500, 8500, 9500, 10000, 11000, 11500,
},

LaunchDistData = {
	19, 8,

	100, 150, 200, 250, 300, 350, 400, 450,
100, 49880, 51840, 53810, 55380, 57290, 59160, 60950, 62700,
200, 49840, 51980, 54000, 56050, 57980, 59860, 61540, 63320,
400, 51000, 53180, 55230, 57210, 61020, 61030, 62840, 64680,
700, 52630, 54830, 56890, 60840, 62770, 62780, 64670, 66480,
1000, 54175, 56425, 58475, 62525, 62550, 64500, 66325, 68100,
2000, 59175, 63575, 63575, 65600, 67550, 69225, 71225, 73075,
3000, 63325, 65700, 67775, 69825, 71875, 73825, 75775, 77775,
4000, 67000, 69275, 71675, 73900, 75950, 78100, 80300, 82575,
5000, 70450, 72900, 75350, 78000, 80300, 82800, 85250, 87850,
6000, 74000, 76750, 79550, 82300, 85050, 87800, 90600, 93550,
7000, 77400, 80500, 83500, 86600, 89700, 92700, 95900, 99300,
8000, 80750, 84250, 87500, 91000, 94500, 97750, 101500, 105250,
9000, 84500, 88000, 91750, 95500, 99000, 103000, 107000, 111250,
10000, 88000, 91750, 95750, 100000, 104000, 108250, 113000, 117500,
11000, 91250, 95500, 100000, 104500, 109000, 113500, 118750, 130500,
12000, 94500, 99000, 104000, 108750, 113500, 118750, 124250, 130500,
13000, 97500, 102000, 107500, 112500, 117500, 130000, 130000, 141500,
14000, 100500, 105500, 110500, 116000, 128500, 128500, 140500, 146000,
15000, 102500, 108000, 114000, 120000, 126000, 138000, 144500, 151000,
},

shape_table_data = {
	{
		name = "AGM88D",
		file = "agm-88",
		life = 1,
		fire = { 0, 1},
		username = _("AGM-88D"),
		index = WSTYPE_PLACEHOLDER,
	},
},	

fm = {
	A = 0.36,
	I = 1079.0531666667,
	I_x = 50,
	L = 4.57,
	Ma = 0.3,
	Ma_x = 0.001,
	Mw = 1.116,
	Mw_x = 0.08,
	Sw = 1.65,
	caliber = 0.343,
	cx_coeff = { 1, 0.4, 1.1, 0.5, 1.4 },
	dCydA = { 0.07, 0.036 },
	finsTau = 0.1,
	mass = 361,
	maxAoa = 0.28,
	model_roll = 0.78539816339745,
	wind_sigma = 0,
	wind_time = 0,
},

radio_seeker = {
	FOV = math.rad(90),
	op_time = 400,
	keep_aim_time = 0,
	pos_memory_time = 0,
	sens_near_dist = 50,
	sens_far_dist = 100000,
	err_correct_time = 2.0,
	err_val = 0.001,
	calc_aim_dist = 500000,
	blind_rad_val = 0.3,
	blind_ctrl_dist = 1000,
	aim_y_offset = 0,
	min_sens_rad_val = 0.0000005,
	filter_by_frequency = false,
},

autopilot = {
	delay = 0.0,
	K = 300,
	Kg = 5,
	Ki = 0,
	finsLimit = 0.2,
	useJumpByDefault = 0,
	J_Power_K = 0,
	J_Diff_K = 0,
	J_Int_K = 0,
	J_Angle_K = math.rad(0),
	J_FinAngle_K = math.rad(0),
	J_Angle_W = 0,
},

controller = {
	boost_start = 0.0,
	march_start = 3.4,
},

boost = {
	custom_smoke_dissipation_factor = 0.3,
	fuel_mass = 70,
	impulse = 235,
	nozzle_exit_area = 0.01368,
	nozzle_orientationXYZ = { { 0, 0, 0 } },
	nozzle_position = { { -2.1, 0, 0 } },
	smoke_color = { 0.8, 0.8, 0.8 },
	smoke_opacity_type = 1,
	smoke_transparency = 0.2,
	tail_width = 0.4,
	work_time = 3.4,
	boost_time = 3.4,
	boost_factor = 1,
	boost_start = 0,
},

march = {
	custom_smoke_dissipation_factor = 0.3,
	fuel_mass = 57,
	impulse = 206,
	nozzle_exit_area = 0.01368,
	nozzle_orientationXYZ = { { 0, 0, 0 } },
	nozzle_position = { { -2.1, 0, 0 } },
	smoke_color = { 0.8, 0.8, 0.8 },
	smoke_opacity_type = 1,
	smoke_transparency = 0.1,
	tail_width = 0.3,
	work_time = 12.5,
	boost_time = 12.5,
	boost_factor = 1,
	boost_start = 3.4,
},

fuze = {
	default_arm_delays = { 10 },
	default_proximity_radius = 10,
	is_neg_cls_rate_req = true,
	is_proxy_tdd_always_enabled = true,
},

start_helper = {
	delay = 0,
	power = 1,
	time = 1,
	use_local_coord = false,
	max_vel = 300,
	max_height = 0,
	vh_logic_or = true,
},

simple_gyrostab_seeker = {
	omega_max = math.rad(8),
},

target_mem = {
	memory = true,
	g_bias = true,
	bias_vector = {0,0,0.0008},
	wing_loading = 2900,
	accel_profile = {0.2, 5.2, 35.2, 2.6, 86, -0.1, 10.7, -40, -0.022},
},

warhead = {
	caliber = 254,
	concrete_factors = { 1, 1, 1 },
	concrete_obj_factor = 1,
	cumulative_factor = 0,
	cumulative_thickness = 0,
	default_fuze_delay = 0,
	expl_mass = 18.42,
	fantom = 1,
	mass = 62.48,
	obj_factors = { 1, 1 },
	other_factors = { 1, 1, 1 },
	piercing_mass = 12.496,
},

warhead_air = {
	caliber = 254,
	concrete_factors = { 1, 1, 1 },
	concrete_obj_factor = 1,
	cumulative_factor = 0,
	cumulative_thickness = 0,
	default_fuze_delay = 0,
	expl_mass = 18.42,
	fantom = 1,
	mass = 62.48,
	obj_factors = { 1, 1 },
	other_factors = { 1, 1, 1 },
	piercing_mass = 12.496,
},

smoke = {
	transparency = 0.8,
	color = {1, 1, 1},
	intensity = 8,
	duration = 500,
	flare = true,
},
}

declare_weapon(f14_agm88d)


local AGM88D_HARM = {
	category = CAT_MISSILES,
	level2 = wsType_Missile,
	name = _("AGM-88D High Speed Anti-Radiation Missile"),
	payload_CLSID = "{F14_AGM88D}", 
	mass = 361,
	Weight = 361,
	wsType = f14_agm88d.wsTypeOfWeapon,
	Cx = 4 / 4096.0,
	ShapeName = "agm-88",
	picture = "agm88.png",
}


-------------------------------------
--Nested Rack and Adapter Functions--
-------------------------------------

bru_32_agm88("{BRU32_1xF14AGM88}", lau_118a_agm88("{LAU118A_1xF14AGM88}", AGM88D_HARM, true) )

phx_adapter_agm88_l("{PHX_1xF14AGM88_L}", lau_118a_agm88("{LAU118A_1xF14AGM88_L}", AGM88D_HARM, true) )
phx_adapter_agm88_r("{PHX_1xF14AGM88_R}", lau_118a_agm88("{LAU118A_1xF14AGM88_R}", AGM88D_HARM, true) )
