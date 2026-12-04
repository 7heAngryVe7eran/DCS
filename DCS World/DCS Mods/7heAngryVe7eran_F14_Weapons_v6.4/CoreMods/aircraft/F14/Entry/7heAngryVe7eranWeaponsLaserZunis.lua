--======================================--
--==F-14 Laser Zuni by 7heAngryVe7eran==--
--======================================--


dofile("Scripts/Database/Weapons/warheads.lua")


-----------------------
--BRU-42s Triple Rack--
-----------------------

local function bru_42_lau_10(clsid, weapon_info, left, right, bottom, attach_offset)
	local bru_42_mass = 60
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
	ret.ejectVelocity =	weapon_info.ejectVelocity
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

	ret.Elements[#ret.Elements + 1] = {ShapeName = "HB_F14_EXT_BRU42", IsAdapter = true}
	local sz = 0
	if left then
	sz = sz + 1
	ret.Elements[#ret.Elements + 1] = {payload_CLSID = weapon_info.payload_CLSID, connector_name = "BRU-42_LEFT"}
	if (attach_offset ~= nil) then
	ret.Elements[#ret.Elements].attach_point_position = attach_offset
end
end

	if right then
	sz = sz + 1
	ret.Elements[#ret.Elements + 1] = {payload_CLSID = weapon_info.payload_CLSID, connector_name = "BRU-42_RIGHT"}
	if (attach_offset ~= nil) then
	ret.Elements[#ret.Elements].attach_point_position = attach_offset
end
end

	if bottom then
	sz = sz + 1
	ret.Elements[#ret.Elements + 1] = {payload_CLSID = weapon_info.payload_CLSID, connector_name = "BRU-42_LOWER"}
	if (attach_offset ~= nil) then
	ret.Elements[#ret.Elements].attach_point_position = attach_offset
end
end

	ret.Count = sz
	ret.Weight = bru_42_mass +  sz * weapon_info.Weight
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

local function bru_32_laser_zunis(clsid,nested_loadout)
	local bru_32_mass = 60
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
	},
	settings = nested_loadout.settings
}

	if nested_loadout.ejectVelocity then
	ret.ejectVelocity = nested_loadout.ejectVelocity
end

	if nested_loadout.ejectDirection then
	ret.ejectDirection = nested_loadout.ejectDirection
end

	if nested_loadout.ejectPitchRate then
	ret.ejectPitchRate = nested_loadout.ejectPitchRate
end

	if nested_loadout.wsTypeOfWeapon ~= nil then
	ret.wsTypeOfWeapon = nested_loadout.wsTypeOfWeapon
end

	ret.Elements[#ret.Elements + 1] = {ShapeName = "HB_F14_EXT_BRU34", IsAdapter = true}
	ret.Elements[#ret.Elements + 1] = {payload_CLSID = nested_loadout.CLSID, connector_name = "WEP_BRU-34_BRU-42"}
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

local function phx_adapter_laser_zunis_l(clsid,nested_loadout)
	local phx_adapter_mass = 0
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

local function phx_adapter_laser_zunis_r(clsid,nested_loadout)
	local phx_adapter_mass = 0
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


---------------
--Laser Zunis--
---------------

local Laser_Zunis = {
	category = CAT_MISSILES,
	name = "LGZ",
	user_name = _("Laser Guided Zuni"),
	scheme = "APKWS",
	class_name = "wAmmunitionLaserHoming",
	model = "zuni",
	wsTypeOfWeapon = {wsType_Weapon,wsType_Missile,wsType_AS_Missile,WSTYPE_PLACEHOLDER},

	M = 57.8,
	Escort = 1,
	Head_Type = 4,
	sigma = {1, 1, 1},
	H_max = 5000.0,
	H_min = 1.0,
	Diam = 127.0,
	D_max = 16093.0,
	D_min = 500.0,
	Head_Form = 1,
	Life_Time = 90.0,
	Nr_max = 25,
	v_min = 140.0,
	v_mid = 500.0,
	Mach_max = 3.0,
	t_b = 0.0,
	t_acc = 0.0,
	t_marsh = 1.8,
	Range_max = 16093.0,
	Range_min = 500.0,
	H_min_t = 15.0,
	Fi_start = 0.5,
	Fi_rak = 3.14152,
	Fi_excort = 1.05,
	Fi_search = 99.9,
	OmViz_max = 99.9,
	exhaust = {0.78, 0.78, 0.78, 0.3},
	X_back = -2.0,
	Y_back = -0.0,
	Z_back = 0.0,
	Reflection = 0.04,
	KillDistance = 0.0,
	laser_code_changeable = false,
	reflection_limit = 0.04,

shape_table_data = {
	{
		name = "LGZ";
		file = "zuni";
		life = 1;
		fire = { 0, 1};
		username = _("LGZ"),
		index = WSTYPE_PLACEHOLDER,
	},
},

warhead	= {
	caliber = 0.127,
	concrete_factors = { 1.0, 1.0, 1.0 },
	concrete_obj_factor = 0,
	cumulative_factor = 0,
	cumulative_thickness = 0.4572,
	expl_mass = 6.8,
	fantom = 0,
	mass = 20.7,
	obj_factors = { 1.0, 1.0 },
	other_factors = { 1.0, 1.0, 1.0 },
	piercing_mass = 4.34,
},

march = {
	fuel_mass = 10,
	impulse = 480,
	boost_time = 0,
	work_time = 1.8,
	boost_factor = 1,
	nozzle_position = {{-1, 0, 0}},
	nozzle_orientationXYZ = {{0, 0, 0}},
	tail_width = 0.13,
	boost_tail = 1,
	work_tail = 1,
	smoke_color = {0.9, 0.9, 0.9},
	smoke_transparency = 0.1,
	custom_smoke_dissipation_factor	= 0.2,		
},

fm = {
	mass = 48.5,  
	caliber = 0.127, 
	cx_coeff = { 1, 0.75, 0.35, 0.45, 1.30 },
	L = 2.05,
	I = 23.28,
	Ma = 0.50,
	Mw = 1.5,
	shapeName = "zuni",
	wind_sigma = 10.0,
	wind_time = 2.0,
	dCydA = {0.10, 0.10},
	A = 0.0127,
	Sw = 0.035,
	maxAoa = math.rad(18),		
	finsTau = 0.1,
	Mx0 = 0.2,
	Ma_x = 1.8,
	Mw_x = 1.0,
	I_x = 1.0,
},

seeker = {
	delay = 1.0,
	FOV = math.rad(30),
	max_seeker_range = 16093,
	laser_code_default = 1688,
	seek_time = 20,
	sensitivity = 2.5,
	keep_unseen_time = 1.2,
	acquire_angle_shift = math.rad(0),
},

autopilot = {
	delay = 0.5,
	op_time = 90,
	dV_dt = 30,
	Knav = 20,
	Tf = 0.12,
	Kd = 140,
	Kdx = 0.22,
	Kix = 0.9,
	gload_limit = 55,
	fins_limit = math.rad(20),
	fins_limit_x = math.rad(6),
	finsTau = 0.1,
	guidance = "semi_active_laser",
},
}

declare_weapon(Laser_Zunis)


local lau10_laser_zunis = {
	category = CAT_MISSILES,
	level2 = wsType_Missile,
	name = _("LAU-10 - 4x Laser Guided Zuni"),
	payload_CLSID = "{LAU10_LASER_ZUNIS}",
	mass = 62,
	Weight = 62,
	wsType = Laser_Zunis.wsTypeOfWeapon,
	Cx_pil = 0.001,
	ShapeName = "zuni",
	picture = "LAU10.png",
}

local weapon_info = lau10_laser_zunis


declare_loadout({
	category = CAT_MISSILES,
	CLSID = "{LAU10_LASER_ZUNIS}",
	Picture = "LAU10.png",
	Cx_pil = 0.003,
	displayName = _("LAU-10 - 4x Laser Guided Zuni MK 71"),
	Count = 4,
	mass = 278,
	Weight = 278,
	wsTypeOfWeapon = Laser_Zunis.wsTypeOfWeapon,
	attribute = {4,	4, 32, WSTYPE_PLACEHOLDER},
	Elements = {
	{ ShapeName = "LAU-10", IsAdapter = false},
	{ ShapeName = "zuni", connector_name = "tube_01"},
	{ ShapeName = "zuni", connector_name = "tube_02"},
	{ ShapeName = "zuni", connector_name = "tube_03"},
	{ ShapeName = "zuni", connector_name = "tube_04"},
},
})


-------------------------------------
--Nested Rack and Adapter Functions--
-------------------------------------

bru_32_laser_zunis("{BRU32_LASER_ZUNIS_S}", bru_42_lau_10("{BRU42_LASER_ZUNIS_S}", lau10_laser_zunis, false, true, false) )
bru_32_laser_zunis("{BRU32_LASER_ZUNIS_L}", bru_42_lau_10("{BRU42_LASER_ZUNIS_L}", lau10_laser_zunis, true, false, true) )
bru_32_laser_zunis("{BRU32_LASER_ZUNIS_R}", bru_42_lau_10("{BRU42_LASER_ZUNIS_R}", lau10_laser_zunis, true, true, false) )

phx_adapter_laser_zunis_r("{PHX_1xLASER_ZUNIS_R}", bru_32_laser_zunis("{BRU32_1xLASER_ZUNIS_R}", bru_42_lau_10("{BRU42_1xLASER_ZUNIS_R}", lau10_laser_zunis, false, false, true) ) )
phx_adapter_laser_zunis_l("{PHX_1xLASER_ZUNIS_L}", bru_32_laser_zunis("{BRU32_1xLASER_ZUNIS_L}", bru_42_lau_10("{BRU42_1xLASER_ZUNIS_L}", lau10_laser_zunis, false, false, true) ) )

phx_adapter_laser_zunis_r("{PHX_2xLASER_ZUNIS_R}", bru_32_laser_zunis("{BRU32_2xLASER_ZUNIS_R}", bru_42_lau_10("{BRU42_2xLASER_ZUNIS_R}", lau10_laser_zunis, false, true, true) ) )
phx_adapter_laser_zunis_l("{PHX_2xLASER_ZUNIS_L}", bru_32_laser_zunis("{BRU32_2xLASER_ZUNIS_L}", bru_42_lau_10("{BRU42_2xLASER_ZUNIS_L}", lau10_laser_zunis, true, false, true) ) )

phx_adapter_laser_zunis_r("{PHX_3xLASER_ZUNIS_R}", bru_32_laser_zunis("{BRU32_3xLASER_ZUNIS_R}", bru_42_lau_10("{BRU42_3xLASER_ZUNIS_R}", lau10_laser_zunis, true, true, true) ) )
phx_adapter_laser_zunis_l("{PHX_3xLASER_ZUNIS_L}", bru_32_laser_zunis("{BRU32_3xLASER_ZUNIS_L}", bru_42_lau_10("{BRU42_3xLASER_ZUNIS_L}", lau10_laser_zunis, true, true, true) ) )