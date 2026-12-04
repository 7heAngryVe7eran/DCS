--=====================================--
--==F-14 Fakour-90 by 7heAngryVe7eran==--
--=====================================--


dofile("Scripts/Database/Weapons/warheads.lua")


--------------------
--Single Fakour-90--
--------------------

local function fakour90_single(clsid,weapon_info,connector_name)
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

--------------------------------------------------
--F14 Pheonix Pylon Adapters Left and Right Side--
--------------------------------------------------

local function phx_adapter_fakour90_l(clsid,weapon_info,bottom,attach_offset)
	local phx_adapter_mass = 90
	local lvl2 = weapon_info.level2
	if type(weapon_info.wsType)=="table" then
	lvl2 = weapon_info.wsType[2]
end

	local phx_adapter_mass = 0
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

	ret.Elements[#ret.Elements + 1] = {ShapeName = "HB_F14_EXT_SHOULDER_PHX_L", IsAdapter = true}
	local sz = 0

	if bottom then
	sz = sz + 1
	ret.Elements[#ret.Elements + 1] = {ShapeName = weapon_info.ShapeName, connector_name = "WEP_Phoenix_Connector"}
	if (attach_offset ~= nil) then
	ret.Elements[#ret.Elements].attach_point_position = attach_offset
end
end

	ret.Count = sz
	ret.Weight = phx_adapter_mass + sz * weapon_info.mass
	ret.Cx_pil = 0.0001
	if sz > 1 then
	ret.displayName = sz.." "..weapon_info.name
	else
	ret.displayName = weapon_info.name
end

	declare_loadout(ret)
	return ret
end

local function phx_adapter_fakour90_r(clsid,weapon_info,bottom,attach_offset)
	local phx_adapter_mass = 90
	local lvl2 = weapon_info.level2
	if type(weapon_info.wsType)=="table" then
	lvl2 = weapon_info.wsType[2]
end

	local phx_adapter_mass = 0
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

	ret.Elements[#ret.Elements + 1] = {ShapeName = "HB_F14_EXT_SHOULDER_PHX_R", IsAdapter = true}
	local sz = 0

	if bottom then
	sz = sz + 1
	ret.Elements[#ret.Elements + 1] = {ShapeName = weapon_info.ShapeName, connector_name = "WEP_Phoenix_Connector"}
	if (attach_offset ~= nil) then
	ret.Elements[#ret.Elements].attach_point_position = attach_offset
end
end

	ret.Count = sz
	ret.Weight = phx_adapter_mass + sz * weapon_info.Weight
	ret.Cx_pil = 0.0001
	if sz > 1 then
	ret.displayName = sz.." "..weapon_info.name
	else
	ret.displayName = weapon_info.name
end

	declare_loadout(ret)
	return ret
end


-------------
--Fakour-90--
-------------

local f14_fakour90 = {
	category = CAT_AIR_TO_AIR,
	name = "FAKOUR90",
	user_name = _("FAKOUR-90"),
	scheme = "missile_phoenix",
	class_name = "wAmmunitionPhoenix",
	model = "HB_F14_EXT_AIM54",
	wsTypeOfWeapon = {wsType_Weapon,wsType_Missile,wsType_AA_Missile,WSTYPE_PLACEHOLDER},

	M = 440,
	Diam = 380,
	Head_Form = 1,
	Head_Type = 2,
	Nr_max = 25,
	Mach_max = 5.0,
	Life_Time = 140.0,
	Escort = 0,
	sigma = {5, 5, 5},
	H_max = 20000.0,
	H_min = 1.0,
	H_min_t = 3.0,
	D_max = 60000.0,
	D_min = 1000.0,
	v_min = 140.0,
	v_mid = 700.0,
	Range_max = 180000.0,
	Range_min = 1000.0,
        PN_gain = 4.2,
	supersonic_A_coef_skew = 0.295,
	t_acc = 0.0,
	t_b = 0.0,
	t_marsh = 28.0,
	--nozzle_exit_area = 1e-6,
	exhaust = {0.9, 0.9, 0.9, 0.15},
	X_back = -1.72,
	Y_back = 0.0,
	Z_back = 0.0,
	Fi_start = 0.45,
	Fi_rak = 3.14152,
	Fi_excort = 1.05,
	Fi_search = 1.05,
	OmViz_max = math.rad(30),
	go_active_by_default = 0,
        active_radar_lock_dist = 22200,
        loft = 1,
	loft_factor = 1.0,
	ccm_k0 = .08,
        hoj = 1,
	Reflection = 0.10,
	KillDistance = 30.0,
	Damage = 151.875,

shape_table_data = {
	{
		name = "FAKOUR90",
		file = "HB_F14_EXT_AIM54",
		life = 1,
		fire = { 0, 1},
		username = _("FAKOUR90"),
		index = WSTYPE_PLACEHOLDER,
	},
},

warhead	= {
	caliber = 380,
	concrete_factors = { 1, 1, 1 },
	concrete_obj_factor = 0,
	cumulative_factor = 0,
	cumulative_thickness = 0,
	expl_mass = 60.75,
	fantom = 0,
	mass = 60.75,
	obj_factors = { 1, 1 },
	other_factors = { 1, 1, 1 },
	piercing_mass = 12.15,
},

ModelData = {
	58,
	0.50,
	0.030,
	0.060,
	0.01,
	-0.28,
	0.09,
	0.60,
	1.6,
	0.9,
	1.2,
	0.40,
	0.0,

	-1.0, -1.0, 27.0, 0.0, 0.0, 0.0, 1e9,
	0.0,  0.0, 5.55, 0.0, 0.0, 0.0, 0.0,
	0.0,  0.0, 14000, 0.0, 0.0, 0.0, 0.0,
            
	1.0e9,
	240.0,
	0,
	2.5,
	40000.0,
	30000.0,
	0.27925,
	30.0,
	0.0,
	1.25,
	1.05,
	2.2,
	50.0,
	-45.0,
	-7.2,
	72000.0,
	28000.0,
	120000.0,
	46000.0,
	44000.0,
	20000.0,
	3500.0,
	0.4,
	-0.012,
	0.7,
},

fm = {
	mass = 440,
	caliber = 0.380,
	cx_coeff = {1, 0.35, 0.39, 0.21, 1.22},
	L = 3.72,
	I = 280.0,
	Ma = 0.9,
	Mw = 1.45,
	shapeName = "HB_F14_EXT_AIM54",
	wind_sigma = 0,
	wind_time = 0,
	dCydA = {0.10, 0.04},
	A = 0.115,
	Sw = 0.66,
	maxAoa = math.rad(7),
	finsTau = 0.09,
	Mx0 = 0.28,
	Ma_x = 4.3,
	Mw_x = 3.5,
	I_x = 62,
},

seeker = {
	delay = 1.2,
	FOV = math.rad(32),
	max_seeker_range = 55000,
	sensitivity = 2.8,
	keep_unseen_time = 1.4,
	acquire_angle_shift = math.rad(0),
},

PN_coeffs = {
	4.2,
	15000.0, 1.0,
	30000.0, 0.9,
	60000.0, 0.7,
	120000.0, 0.35,
},

gimbal = {
	delay = 0,
	op_time = 260,
	pitch_max = math.rad(55),
	yaw_max = math.rad(55),
	max_tracking_rate = math.rad(45),
	tracking_gain = 55,
},

actuator = {
	Tf = 0.004,
	D = 360.0,
	T1 = 0.002,
	T2 = 0.006,
	max_omega = math.rad(480),
	max_delta = math.rad(24),
	fin_stall = 1,
	sim_count = 6,
},

autopilot = {
	delay = 0.9,
	op_time = 260,
	Tf = 0.055,
	Knav = 5.4,
	Kd = 165.0,
	Ka = 34.0,
	T1 = 285.0,
	Tc = 0.35,
	Kx = 0.16,
	Krx = 3.4,
	gload_limit = 40.0,
	fins_limit = math.rad(22),
	fins_limit_x = math.rad(7),
	null_roll = math.rad(40),
	accel_coeffs = {0, 4.4, -0.45, -0.28, 16.5, 0.0248 * 1.05 * 0.009},
	dV0 = 520,
	loft_active = 1,
	loft_factor = 1.0,
	loft_off_range = 30000,
	loft_sin = math.rad(16),
},

proximity_fuze = {
	radius = 26,
	arm_delay = 1.5,
},

}

declare_weapon(f14_fakour90)


local FAKOUR90 =
	{
	category = CAT_AIR_TO_AIR,
	level2 = wsType_Missile,
	name = _("Fakour-90"),
	CLSID = "{F14_FAKOUR90}",
	mass = 440,
	Weight = 440,
	wsType = f14_fakour90.wsTypeOfWeapon,
	Cx_pil = 0.002,
	ShapeName = "HB_F14_EXT_AIM54",
	picture = "aim54.png",
}


-------------------------------------
--Nested Rack and Adapter Functions--
-------------------------------------

phx_adapter_fakour90_r("{PHX_1xF14FAKOUR90_R}", FAKOUR90, true)
phx_adapter_fakour90_l("{PHX_1xF14FAKOUR90_L}", FAKOUR90, true)

fakour90_single("{F14FAKOUR90_FL}", FAKOUR90, "WEP_Phoenix_FrontPallette_L")
fakour90_single("{F14FAKOUR90_FR}", FAKOUR90, "WEP_Phoenix_FrontPallette_R")
fakour90_single("{F14FAKOUR90_RL}", FAKOUR90, "WEP_Phoenix_RearPallette_L")
fakour90_single("{F14FAKOUR90_RR}", FAKOUR90, "WEP_Phoenix_RearPallette_R")

