--===============================================--
--==F-14 AIM-174B Gunslinger by 7heAngryVe7eran==--
--===============================================--


dofile("Scripts/Database/Weapons/warheads.lua")


----------------------------------------------------------------------------
--BRU-32/ADU-703 Rack----http://www.anft.net/f-14/f14-detail-rack-bomb.htm--
----------------------------------------------------------------------------

local function bru_32_aim174b(clsid,weapon_info,bottom,attach_offset)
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
	}
}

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
        ret.Elements[#ret.Elements + 1] = {ShapeName = weapon_info.ShapeName, connector_name = "WEP_BRU-34_MK84", attach_point_position = {0.50, -0.17, 0.0}}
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

local function phx_adapter_aim174b_l(clsid,nested_loadout)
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
	ret.Elements[#ret.Elements + 1] = {payload_CLSID = nested_loadout.CLSID, connector_name = "WEP_Phoenix_Connector", attach_point_position = {0.0, 0.03, 0.0}}
	ret.Count = nested_loadout.Count
	ret.Weight = phx_adapter_mass + nested_loadout.Weight
	ret.Cx_pil = 0.0001
	ret.displayName = nested_loadout.displayName
	declare_loadout(ret)
	return ret
end

local function phx_adapter_aim174b_r(clsid,nested_loadout)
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
	ret.Elements[#ret.Elements + 1] = {payload_CLSID = nested_loadout.CLSID, connector_name = "WEP_Phoenix_Connector", attach_point_position = {0.0, 0.03, 0.0}}
	ret.Count = nested_loadout.Count
	ret.Weight = phx_adapter_mass + nested_loadout.Weight
	ret.Cx_pil = 0.0001
	ret.displayName = nested_loadout.displayName
	declare_loadout(ret)
	return ret
end


-----------------------
--AIM-174B Gunslinger--
-----------------------

local f14_aim174b = {
	category = CAT_AIR_TO_AIR,
	name = "AIM174B",
	user_name = _("AIM-174B Gunslinger"),
	wsTypeOfWeapon = {wsType_Weapon,wsType_Missile,wsType_AA_Missile,WSTYPE_PLACEHOLDER},

	M = 860,
	Diam = 343,
	Head_Form = 1,
	Head_Type = 2,
	Nr_max = 25,
	Mach_max = 5.0,
	Life_Time = 600.0,
	Escort = 0,
	sigma = {5, 5, 5},
	H_max = 33000.0,
	H_min = 10,
	H_min_t = 10,
	D_max = 180000,
	D_min = 1000,
	v_min = 170,
	v_mid = 600,
	Range_max = 180000,
	Range_min = 1000,
	PN_gain = 4.0,
	supersonic_A_coef_skew = 0.01,
	t_b = 0,
	t_acc = 0,
	t_marsh = 60,
	nozzle_exit_area = 0.025,
	exhaust = {0.9, 0.9, 0.9, 0.14},
	smoke_opacity_type = 1,
	X_back = -2.6,
	Y_back = 0.0,
	Z_back = 0.0,
        Fi_start = 0.88,
        Fi_rak = 3.14152,
        Fi_excort = 1.05,
        Fi_search = 1.05,
        OmViz_max = 99.9,
	go_active_by_default = 1,
        active_radar_lock_dist = 37000,
        loft = 1,
        loft_factor = 1.0,
	rad_correction = 1,
	ccm_k0 = 0.10,
	hoj = 1,
	Reflection = 0.15,
	KillDistance = 30.0,
        warhead = warheads["SM_2"],
	warhead_air = warheads["SM_2"],

shape_table_data = {
	{
		name = "AIM174B",
		file = "rim-66m",
		life = 1,
		fire = { 0, 1},
		username = _("AIM174B"),
		index = WSTYPE_PLACEHOLDER,
	},
},

ModelData = {   
	58,
	0.092,
	0.408,
	0.808,
	0.01,
	-2.336,
	0.12,
	0.1,
	38.0,
	27.0,
	1.2,
	0.35,
	0.0,
	
	-1.0, -1.0, 60.0, 0.0, 0.0, 0.0, 1.0e9,
	0.0, 0.0, 6.41, 0.0, 0.0, 0.0, 0.0,
	0.0, 0.0, 18000, 0.0, 0.0, 0.0, 0.0,

	1.0e9,
	240.0,
	0,
	1.5,
	40000,
	30000,
	0.27925,
	50.0,
	0.0,
	1.19,
	1,
	2,
	22.6,
	-50.2,
	-2.96,
	35000,
	12000,
	75000,
	21500,
	25000,
	7500,
	4000,
	0.55,
	-0.01,
	0.5,
},

sensor = {
	delay = 1.0,
	op_time = 600,
	FOV = math.rad(30),
	max_w_LOS = math.rad(60),
	sens_near_dist = 500,
	sens_far_dist = 130000,
	ccm_k0 = 0.08,
	aim_sigma = 1.0,
	height_error_k = 10,
	height_error_max_vel = 400,
	height_error_max_h = 1500,
	hoj = 1,
},

gimbal = {
	delay = 0,
	op_time = 600,
	pitch_max = math.rad(60),
	yaw_max = math.rad(60),
	max_tracking_rate = math.rad(60),
	tracking_gain = 60,
},

autopilot = {
	delay = 1.0,
	op_time = 600,
	Tf = 0.12,
	Knav = 4.0,
	Kd = 50.0,
	Ka = 8.0,
	T1 = 120.0,
	Tc = 0.04,
	Kx = 0.10,
	Krx = 3.5,
	gload_limit = 30.0,
	fins_limit = math.rad(30),
	fins_limit_x = math.rad(10),
	null_roll = math.rad(45),
	accel_coeffs = { 0, 4.0, -0.3, -0.2, 15.0, 0.00015 },
	dV0 = 250,
	loft_active = 1,
	loft_factor = 1.0,
	loft_off_range = 30000,
	loft_sin = math.rad(16),
},

actuator = {
	Tf = 0.010,
	D = 300.0,
	T1 = 0.003,
	T2 = 0.010,
	max_omega = math.rad(300),
	max_delta = math.rad(25),
	fin_stall = 1,
	sim_count = 6,
},

proximity_fuze = {
	arm_delay = 1.6,
	radius = 30.0,
},
}

declare_weapon(f14_aim174b)


local AIM174B_Gunslinger = {
	category = CAT_AIR_TO_AIR,
	level2 = wsType_Missile,
	name = _("AIM-174B Gunslinger"),
	CLSID = "{F14_AIM174B}",
	mass = 860,
	Weight = 860,
	wsType = f14_aim174b.wsTypeOfWeapon,
	Cx_pil = 0.003,
	ShapeName = "rim-66m",
	picture = "aim54.png",
}

-------------------------------------
--Nested Rack and Adapter Functions--
-------------------------------------

bru_32_aim174b("{BRU32_1xAIM174B}", AIM174B_Gunslinger, true)

phx_adapter_aim174b_r("{PHX_1xAIM174B_R}", bru_32_aim174b("{BRU32_1xAIM174B_R}", AIM174B_Gunslinger, true) )
phx_adapter_aim174b_l("{PHX_1xAIM174B_L}", bru_32_aim174b("{BRU32_1xAIM174B_L}", AIM174B_Gunslinger, true) )
