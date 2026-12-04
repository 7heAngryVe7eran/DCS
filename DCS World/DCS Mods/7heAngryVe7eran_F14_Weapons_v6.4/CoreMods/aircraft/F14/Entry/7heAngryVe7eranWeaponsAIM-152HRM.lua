--=======================================--
--==F-14 AIM-154 HRM by 7heAngryVe7eran==--
--=======================================--


dofile("Scripts/Database/Weapons/warheads.lua")


----------------------
--Single AIM-152 HRM--
----------------------

local function aim152hrm(clsid,weapon_info,connector_name)
	local ret = {
        	category = weapon_info.category,
        	CLSID = clsid,
        	Picture = weapon_info.picture,
        	attribute = weapon_info.wsType,
        	Cx_pil = weapon_info.Cx_pil,
        	Count = 1,
        	Weight = weapon_info.mass,
        	displayName = weapon_info.name,
        	Elements = {
	},
	wsTypeOfWeapon = weapon_info.wsType
}

	ret.Elements[#ret.Elements + 1] = {ShapeName = weapon_info.ShapeName, connector_name = connector_name}

	declare_loadout(ret)
	return ret
end


------------------------
--LAU-92 Sparrow Pylon--
------------------------

local function lau_92_aim152hrm(clsid,weapon_info,bottom,attach_offset)
	local lau_92_mass = 90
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
		Elements = {
	}
}

	if type(weapon_info.wsType)=="table" and weapon_info.wsType[4] ~= nil then
	ret.wsTypeOfWeapon = weapon_info.wsType
end

	if type(weapon_info.wsType)=="string" then
	ret.wsTypeOfWeapon = weapon_info.wsType
end

	ret.Elements[#ret.Elements + 1] = {ShapeName = "hb_f14_ext_sparrow_pylon", IsAdapter = true}
	local sz = 0

	if bottom then
	sz = sz + 1
	ret.Elements[#ret.Elements + 1] = {ShapeName = weapon_info.ShapeName, connector_name = "WEP_Sparrow_Connector", attach_point_position = {0.12, -0.07, 0.08}, Rotation = {45, 0, 0}}
	if (attach_offset ~= nil) then
	ret.Elements[#ret.Elements].attach_point_position = attach_offset
end
end

	ret.Count = sz
	ret.Weight = lau_92_mass + sz * weapon_info.mass
	ret.Cx_pil = 0.0001
	if sz > 1 then
	ret.displayName = sz.." "..weapon_info.name
	else
	ret.displayName = weapon_info.name
end

	declare_loadout(ret)
	return ret
end


---------------
--AIM-152 HRM--
---------------

local f14_aim152hrm = {
	category = CAT_AIR_TO_AIR,
	name = "AIM152HRM",
	user_name = _("AIM-152 HRM"),
	wsTypeOfWeapon = {wsType_Weapon,wsType_Missile,wsType_AA_Missile,WSTYPE_PLACEHOLDER},

	M = 205.0,
	Diam = 178.0,
	Head_Form = 1.0,
	Head_Type = 2,
	Nr_max = 45,
	Mach_max = 5.0,
	Life_Time = 600.0,
	Escort = 0,
	sigma = {5, 5, 5},
	H_max = 20000.0,
	H_min = 1.0,
	H_min_t = 1.0,		
	D_max = 200000.0,
	D_min = 1000.0,
	v_min = 140.0,
	v_mid = 700.0,
	Range_max = 200000,
	Range_min = 1000,
	PN_gain = 4.0,
	supersonic_A_coef_skew = 0.1,
	t_acc = 1.8,
	t_b = 0.3,
	t_marsh = 43.8,
	nozzle_exit_area = 0.0132,
	exhaust	= {0.9, 0.9, 0.9, 0.10},
	smoke_opacity_type = 1,
	X_back = -2.00,
	Y_back = -0.00,
	Z_back = 0.00,
	Fi_start = 0.88,
	Fi_rak = 3.14152,
	Fi_excort = 1.05,
	Fi_search = 1.05,
	OmViz_max = math.rad(30),
	go_active_by_default = 1,
	active_radar_lock_dist = 120000,
	loft = 1,
	loft_factor = 1.0,
	rad_correction = 1,
	ccm_k0 = 0.05,
	hoj = 1,
	Reflection = 0.08,
	KillDistance = 20.0,

shape_table_data = {
	{
		name = "AIM152HRM",
		file = "AIM-152_HRM",
		life = 1,
		fire = {0, 1},
		username = _("AIM152HRM"),
		index = WSTYPE_PLACEHOLDER,
	},
},

warhead = {
	caliber = 180,
	mass = 23.0,
	expl_mass = 20.0,
	piercing_mass = 1.0,
	concrete_factors = { 0.0, 0.0, 0.0 },
	concrete_obj_factor = 0.0,
 	cumulative_factor = 0.0,
	cumulative_thickness = 0.0,
	obj_factors = { 1.4, 1.4 },
	other_factors = { 1.0, 1.0, 1.0 },
	fantom = 0,
},

warhead_air = {
	caliber = 180,
	mass = 23.0,
	expl_mass = 20.0,
	piercing_mass = 1.0,
	concrete_factors = { 0.0, 0.0, 0.0 },
	concrete_obj_factor = 0.0,
 	cumulative_factor = 0.0,
	cumulative_thickness = 0.0,
	obj_factors = { 1.4, 1.4 },
	other_factors = { 1.0, 1.0, 1.0 },
	fantom = 0,
},

ModelData = {
	58,
	0.034,
	0.030,
	0.070,
	0.01,
	-0.30,
	0.12,
	0.75,
	1.8,
	1.0,
	1.2,
	0.45,
	0.0,

	-1.0, -1.0, 3.0, 43.8, 0.0, 0.0, 1.0e9,
	0.0, 0.0, 10.0, 1.3, 0.0, 0.0, 0.0,
	0.0, 0.0, 16000, 3900, 0.0, 0.0, 0.0,

	1.0e9,
	600.0,
	0,
	1.0,
	40000,
	30000,
	0.27925,
	32.0,
	0.0,
	1.25,
	1.05,
	2.2,
	21.0,
	-23.0,
	-3.0,
	122000,
	42000,
	200000,
	78000,
	82000,
	24000,
	4000,
	0.4,
	-0.015,
	0.5,
},

sensor = {
	delay = 1.0,
	op_time = 600,
	FOV = math.rad(30),
	max_w_LOS = math.rad(80),
	sens_near_dist = 100,
	sens_far_dist = 160000,
	ccm_k0 = 0.05,
	aim_sigma = 1.0,
	height_error_k = 10,
	height_error_max_vel = 150,
	height_error_max_h = 600,
	hoj = 1,
},

gimbal = {
	delay = 0,
	op_time = 600,
	pitch_max = math.rad(65),
	yaw_max = math.rad(65),
	max_tracking_rate = math.rad(80),
	tracking_gain = 50,
},

autopilot = {
	delay = 1.0,
	op_time = 600,
	Tf = 0.075,
	Knav = 4.0,
	Kd = 75.0,
	Ka = 15.0,
	T1 = 120.0,
	Tc = 0.04,
	Kx = 0.10,
	Krx = 2.5,
	gload_limit = 60.0,
	fins_limit = math.rad(22),
	fins_limit_x = math.rad(8),
	null_roll = math.rad(45),
	accel_coeffs = {0, 4.5, -0.45, -0.25, 15.0, 0.0002},
	dV0 = 220,
	loft_active = 1,
	loft_factor = 1.0,
	loft_off_range = 30000,
	loft_sin = math.rad(16),
},

actuator = {
	Tf = 0.006,
	D = 300.0,
	T1 = 0.003,
	T2 = 0.008,
	max_omega = math.rad(360),
	max_delta = math.rad(25),
	fin_stall = 1,
	sim_count = 6,
},

proximity_fuze = {
	radius = 14.0,
	arm_delay = 1.6,
},
}

declare_weapon(f14_aim152hrm)


local AIM_152HRM = {
	category = CAT_AIR_TO_AIR,
	level2 = wsType_Missile,
	name = _("AIM-152 HRM"),
	CLSID = "{F14_AIM152HRM}",
	mass = 205,
	Weight = 205,
	wsType = f14_aim152hrm.wsTypeOfWeapon,
	Cx_pil = 0.0012,
	ShapeName = "AIM-152_HRM",
	picture = "aim-152_hrm.png",
}


-------------------------------------
--Nested Rack and Adapter Functions--
-------------------------------------

aim152hrm("{1xAIM152HRM}", AIM_152HRM, true)

lau_92_aim152hrm("{LAU92_1xAIM152HRM}", AIM_152HRM, true)