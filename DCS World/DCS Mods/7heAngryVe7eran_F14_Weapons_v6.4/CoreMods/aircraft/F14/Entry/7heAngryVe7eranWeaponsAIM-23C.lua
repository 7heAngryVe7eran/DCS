--==========================================--
--==F-14 AIM-23C Sedjil by 7heAngryVe7eran==--
--==========================================--


dofile("Scripts/Database/Weapons/warheads.lua")


------------------
--Single AIM-23C--
------------------

local function aim_23c_single(clsid,weapon_info,connector_name)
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

local function phx_adapter_aim23c_l(clsid,weapon_info,bottom,attach_offset)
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
	ret.Elements[#ret.Elements + 1] = {ShapeName = weapon_info.ShapeName, connector_name = "WEP_Phoenix_Connector", attach_point_position = {0.0, -0.19, 0.0}}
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

local function phx_adapter_aim23c_r(clsid,weapon_info,bottom,attach_offset)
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
	ret.Elements[#ret.Elements + 1] = {ShapeName = weapon_info.ShapeName, connector_name = "WEP_Phoenix_Connector", attach_point_position = {0.0, -0.19, 0.0}}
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


------------------
--AIM-23C Sedjil--
------------------

local f14_aim23c = {
	category = CAT_AIR_TO_AIR,
	name = "AIM23C",
	user_name = _("AIM-23C Sedjil"),
	scheme = "missile_phoenix",
	class_name = "wAmmunitionPhoenix",
	model = "hawk-r",
	wsTypeOfWeapon = {wsType_Weapon,wsType_Missile,wsType_AA_Missile,WSTYPE_PLACEHOLDER},

	M = 470,
	Escort = 0,
	Head_Type = 2,
	sigma = {5, 5, 5},
	H_max = 20000.0,
	H_min = 1.0,
	Diam = 380,
	D_max = 90000.00,
	D_min = 1000.0,
	Head_Form = 1,
	Life_Time = 110.0,
	Nr_max = 14,
	v_min = 200.0,
	v_mid = 800.0,
	Mach_max = 4.5,
	t_b = 0.1,
	t_acc = 10.5,
	t_marsh = 18.0,
	Range_max = 95000.0,
	Range_min = 1000.0,
	H_min_t = 3.0,
	Fi_start = 0.5,
	Fi_rak = 3.14152,
	Fi_excort = 1.05,
	Fi_search = 1.05,
	OmViz_max = 0.52,
	exhaust = {1, 1, 1, 0.95},
	X_back = -1.72, 
	Y_back = 0.0,
	Z_back = 0.0,
	Reflection = 0.12,
	KillDistance = 30.0,
        PN_gain = 4,
        --active_radar_lock_dist = 20000,
        loft = 0,
	loft_factor = 1.0,
	--nozzle_exit_area = 1e-6,
	go_active_by_default = 0,
        hoj = 0,
	ccm_k0 = .10,
	supersonic_A_coef_skew = 0.295,
	Damage = 151.875,

shape_table_data = {
	{
		name = "AIM23",
		file = "hawk-r",
		life = 1,
		fire = { 0, 1},
		username = _("AIM23"),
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
	0.113,
	0.02,
	0.045,
	0.01,
	-0.3,
	0.1,
	0.06,
	1.6,
	1.3,
	1.2,
	0.35,
	0.0,

	-1.0, -1.0, 26.0, 0.0, 0.0, 0.0, 1e9,
	0.0, 0.0, 5.30, 0.0, 0.0, 0.0, 0.0,
	0.0, 0.0, 12200, 0.0, 0.0, 0.0, 0.0,
            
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
	35000.0,
	0.4,
	-0.012,
	0.7,
},

fm = {
	mass = 470,
	caliber = 0.380,
	cx_coeff = {1, 0.32, 0.34, 0.22, 1.25},
	L = 3.72,
	I = 280.0,
	Ma = 0.9,
	Mw = 1.45,
	shapeName = "hawk-r",
	wind_sigma = 0,
	wind_time = 0,
	dCydA = {0.10, 0.04},
	A = 0.120,
	Sw = 0.72,
	maxAoa = math.rad(5),
	finsTau = 0.1,
	Mx0 = 0.25,
	Ma_x = 4.0,
	Mw_x = 3.3,
	I_x = 60,
},

seeker = {
	delay = 0,
	FOV = math.rad(15),
	max_seeker_range = 40000,
	sensitivity = 1.5,
	keep_unseen_time = 0.5,
	acquire_angle_shift = math.rad(0),
},

PN_coeffs = {
	3.0,
	15000.0, 1.0,
	20000.0, 0.8,
	35000.0, 0.55,
	80000.0, 0.25,
},

gimbal = {
	delay = 0,
	op_time = 240,
	pitch_max = math.rad(50),
	yaw_max = math.rad(50),
	max_tracking_rate = math.rad(40),
	tracking_gain = 50,
},

actuator = {
	Tf = 0.004,
	D = 350.0,
	T1 = 0.002,
	T2 = 0.006,
	max_omega = math.rad(450),
	max_delta = math.rad(22),
	fin_stall = 1,
	sim_count = 6,
},

autopilot = {
	delay = 1.0,
	op_time = 240,
	Tf = 0.06,
	Knav = 5.0,
	Kd = 160.0,
	Ka = 30.0,
	T1 = 292.0,
	Tc = 0.04,
	Kx = 0.14,
	Krx = 3.0,
	gload_limit = 55.0,
	fins_limit = math.rad(20),
	fins_limit_x = math.rad(6),
	null_roll = math.rad(45),
	accel_coeffs = {0, 4.2, -0.5, -0.3, 16.0, 0.0248 * 1.0 * 0.009},
	loft_sin = math.sin(18/57.3),
	loft_off_range = 20000,
	dV0 = 500,
	loft_active = 0,
	loft_factor = 0,
	loft_off_range = 30000,
	loft_sin = math.rad(16),
},

proximity_fuze = {
	radius = 25,
	arm_delay = 1.6,
},

}

declare_weapon(f14_aim23c)


local AIM23C_SEDJIL =
	{
	category = CAT_AIR_TO_AIR,
	level2 = wsType_Missile,
	name = _("AIM-23C Sedjil"),
	CLSID = "{F14_AIM23C}",
	mass = 440,
	Weight = 440,
	wsType = f14_aim23c.wsTypeOfWeapon,
	Cx_pil = 0.002,
	ShapeName = "hawk-r",
	picture = "aim54.png",
}


-------------------------------------
--Nested Rack and Adapter Functions--
-------------------------------------

phx_adapter_aim23c_r("{PHX_1xF14AIM23C_R}", AIM23C_SEDJIL, true)
phx_adapter_aim23c_l("{PHX_1xF14AIM23C_L}", AIM23C_SEDJIL, true)

