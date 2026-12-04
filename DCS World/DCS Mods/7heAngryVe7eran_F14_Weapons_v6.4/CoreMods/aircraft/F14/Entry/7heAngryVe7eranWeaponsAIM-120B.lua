--=======================================--
--==AIM-120B AMRAAM by 7heAngryVe7eran==--
--=======================================--


dofile("Scripts/Database/Weapons/warheads.lua")


-------------------
--Single AIM-120B--
-------------------

local function aim120b_single(clsid,weapon_info,connector_name)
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

local function lau_92_aim120b(clsid,weapon_info,bottom,attach_offset)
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
	ret.Elements[#ret.Elements + 1] = {ShapeName = weapon_info.ShapeName, connector_name = "WEP_Sparrow_Connector", attach_point_position = {0, 0, 0}, Rotation = {0, 0, 0}}
	if (attach_offset ~= nil) then
	ret.Elements[#ret.Elements].attach_point_position = attach_offset
end
end

	ret.Count = sz
	ret.Weight = lau_92_mass + sz * weapon_info.mass
	ret.Cx_pil = 0.0001
	if sz > 1 then
	ret.displayName = "LAU-92 " .. sz.." "..weapon_info.name
	else
	ret.displayName = "LAU-92 " .. weapon_info.name
end

	declare_loadout(ret)
	return ret
end


----------------
--LAU-127 Rack--
----------------

local function lau_127_aim120b(clsid,weapon_info,bottom,attach_offset)
	local lau_127_mass = 90
	local lvl2 = weapon_info.level2
	if type(weapon_info.wsType)=="table" then
	lvl2 = weapon_info.wsType[2]
end

	local lau_127_mass = 0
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

	ret.Elements[#ret.Elements + 1] = {ShapeName = "F14_LAU_127", IsAdapter = true}
	local sz = 0

	if bottom then
	sz = sz + 1
	ret.Elements[#ret.Elements + 1] = {ShapeName = weapon_info.ShapeName, connector_name = "Point01"}
	if (attach_offset ~= nil) then
	ret.Elements[#ret.Elements].attach_point_position = attach_offset
end
end

	ret.Count = sz
	ret.Weight = lau_127_mass + sz * weapon_info.mass
	ret.Cx_pil = 0.0001
	if sz > 1 then
	ret.displayName = "LAU-127 " .. sz .. " " .. weapon_info.name
	else
	ret.displayName = "LAU-127 " .. weapon_info.name
end

	declare_loadout(ret)
	return ret
end


-------------------
--AIM-120B AMRAAM--
-------------------

local f14_aim120b = {
	category = CAT_AIR_TO_AIR,
	name = "AIM120B",
	user_name = _("AIM-120B AMRAAM"),
	wsTypeOfWeapon = {wsType_Weapon,wsType_Missile,wsType_AA_Missile,WSTYPE_PLACEHOLDER},

	M = 158.0,
	Diam = 169.0,
	Head_Form = 1,
	Head_Type = 2,
	Nr_max = 30,
	Mach_max = 4.0,
	Life_Time = 90.0,
	Escort = 0,
	sigma = {5.0, 5.0, 5.0},
	H_max = 20000.0,
	H_min = 1.0,
	H_min_t = 3.0,		
	D_max = 14000.0,
	D_min = 700.0,
	v_min = 140.0,
	v_mid = 700.0,
	Range_max = 57000,
	Range_min = 1000,
	PN_gain = 4.0,
	supersonic_A_coef_skew = 0.1,
	t_acc = 1.9,
	t_b = 0.45,
	t_marsh = 6.2,
	nozzle_exit_area = 0.0132,
	exhaust	= {0.9, 0.9, 0.9, 0.18},
	smoke_opacity_type = 1,
	X_back = -2.00,
	Y_back = 0.00,
	Z_back = 0.00,
	Fi_start = 0.88,
	Fi_rak = 3.14152,
	Fi_excort = 1.05,
	Fi_search = 1.05,
	OmViz_max = math.rad(30),
	go_active_by_default = 1,
	active_radar_lock_dist = 18500,
	loft = 1,
	loft_factor = 1.0,
	rad_correction = 1,
	ccm_k0 = 0.20,
	hoj = 1,
	Reflection = 0.07,
	KillDistance = 15.0,

shape_table_data = {
	{
		name = "AIM120B",
		file = "aim-120b",
		life = 1,
		fire = {0, 1},
		username = _("AIM120B"),
		index = WSTYPE_PLACEHOLDER,
	},
},

warhead = {
	caliber = 169,
	mass = 18.7,
	expl_mass = 18.7,
	piercing_mass = 3.74,
	concrete_factors = { 1.0, 1.0, 1.0 },
	concrete_obj_factor = 0.0,
 	cumulative_factor = 0.0,
	cumulative_thickness = 0.0,
	obj_factors = { 1.0, 1.0 },
	other_factors = { 1.0, 1.0, 1.0 },
	fantom = 0,
},

warhead_air = {
	caliber = 169,
	mass = 18.7,
	expl_mass = 18.7,
	piercing_mass = 3.74,
	concrete_factors = { 1.0, 1.0, 1.0 },
	concrete_obj_factor = 0.0,
 	cumulative_factor = 0.0,
	cumulative_thickness = 0.0,
	obj_factors = { 1.0, 1.0 },
	other_factors = { 1.0, 1.0, 1.0 },
	fantom = 0,
},

ModelData = {
	58,
	0.5,
	0.026,
	0.053,
	0.01,
	-0.245,
	0.075,
	0.7,
	1.5,
	0.6,
	1.2,
	0.5,
	0.0,

	-1.0, -1.0, 4.0, 4.0, 0.0, 0.0, 1.0e9,
	0.0, 0.0, 7.69, 3.94, 0.0, 0.0, 0.0,
	0.0, 0.0, 19600.0, 10045.0, 0.0, 0.0, 0.0,

	1.0e9,
	80.0,
	0,
	1.0,
	25000,
	15000,
	0.52356,
	50.0,
	0.0,
	1.19,
	1.0,
	2.0,
	21.0,
	-25.0,
	-3.0,
	35000,
	12000,
	75000,
	21500,
	25000,
	7500,
	4000,
	0.4,
	-0.015,
	0.5,
},

sensor = {
	delay = 1.5,
	op_time = 80,
	FOV = math.rad(15),
	max_w_LOS = math.rad(35),
	sens_near_dist = 100,
	sens_far_dist = 25000,
	ccm_k0 = 0.20,
	aim_sigma = 2.5,
	height_error_k = 25,
	height_error_max_vel = 60,
	height_error_max_h = 300,
	hoj = 1,
},

gimbal = {
	delay = 0,
	op_time = 95,
	pitch_max = math.rad(60),
	yaw_max = math.rad(60),
	max_tracking_rate = math.rad(30),
	tracking_gain = 50,
},

autopilot = {
	delay = 0.2,
	op_time = 80,
	Tf = 0.1,
	Knav = 4.0,
	Kd = 140.0,
	Ka = 22.0,
	T1 = 292.0,
	Tc = 0.04,
	Kx = 0.1,
	Krx = 2.0,
	gload_limit = 28.0,
	fins_limit = math.rad(18),
	fins_limit_x = math.rad(5),
	null_roll = math.rad(45),
	accel_coeffs = { 0, 10.8, -1.25, -0.28, 22.5, 0.00019 },
	dV0 = 347,
	loft_active = 1,
	loft_factor = 1.0,
	loft_off_range = 15000,
	loft_sin = math.rad(30),
},

actuator = {
	Tf = 0.005,
	D = 250.0,
	T1 = 0.002,
	T2 = 0.006,
	max_omega = math.rad(400),
	max_delta = math.rad(20),
	fin_stall = 1,
	sim_count = 4,
},

proximity_fuze = {
	arm_delay = 1.6,
	radius = 15.0,
},
}

declare_weapon(f14_aim120b)


local AIM120B_AMRAAM = {
	category = CAT_AIR_TO_AIR,
	level2 = wsType_Missile,
	name = _("AIM-120B AMRAAM"),
	CLSID = "{F14_AIM120B}",
	mass = 158,
	Weight = 158,
	wsType = f14_aim120b.wsTypeOfWeapon,
	Cx_pil = 0.001,
	ShapeName = "aim-120b",
	picture = "us_AIM-120A.png",
}


-------------------------------------
--Nested Rack and Adapter Functions--
-------------------------------------

aim120b_single("{1xF14AIM120B}", AIM120B_AMRAAM, true)

lau_92_aim120b("{LAU92_1xF14AIM120B}", AIM120B_AMRAAM, true)

lau_127_aim120b("{LAU127_1xF14AIM120B}", AIM120B_AMRAAM, true)