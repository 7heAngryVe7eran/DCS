--============================================--
--==F-14 AGM-65E Maverick by 7heAngryVe7eran==--
--============================================--


dofile("Scripts/Database/Weapons/warheads.lua")


-----------------------
--LAU-117 Single Rack--
-----------------------

local function lau_117_agm65e(clsid,weapon_info,bottom,attach_offset)
	local lau_117_mass = 54.4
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

	ret.Elements[#ret.Elements + 1] = {ShapeName = "lau-117", IsAdapter = false}
	local sz = 0

	if bottom then
	sz = sz + 1
	ret.Elements[#ret.Elements + 1] = {ShapeName = weapon_info.ShapeName, connector_name = "Point01"}
	if (attach_offset ~= nil) then
	ret.Elements[#ret.Elements].attach_point_position = attach_offset
end
end

	ret.Count = sz
	ret.Weight = lau_117_mass + sz * weapon_info.Weight
	ret.Cx_pil = 0.0001
	if sz > 1 then
	ret.displayName = sz.." "..weapon_info.name
	else
	ret.displayName = weapon_info.name
end

	declare_loadout(ret)
	return ret
end


------------------------------------------------
--LAU-88 Triple Rack with 3x AGM-65E Mavericks--
------------------------------------------------

local function lau_88_agm65e(clsid, weapon_info, left, right, bottom, attach_offset)
	local lau_88_mass = 212.76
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

	ret.Elements[#ret.Elements + 1] = {ShapeName = "HB_ORD_LAU-88", IsAdapter = false}
	local sz = 0
	if left then
	sz = sz + 1
	ret.Elements[#ret.Elements + 1] = {ShapeName = weapon_info.ShapeName, attach_point_position = {0.12, -0.425, 0.11}, Rotation = {90, 0, 0}}
	if (attach_offset ~= nil) then
	ret.Elements[#ret.Elements].attach_point_position = attach_offset
end
end

	if right then
	sz = sz + 1
	ret.Elements[#ret.Elements + 1] = {ShapeName = weapon_info.ShapeName, attach_point_position = {0.12, -0.425, -0.11}, Rotation = {-90, 0, 0}}
	if (attach_offset ~= nil) then
	ret.Elements[#ret.Elements].attach_point_position = attach_offset
end
end

	if bottom then
	sz = sz + 1
	ret.Elements[#ret.Elements + 1] = {ShapeName = weapon_info.ShapeName, attach_point_position = {0.12, -0.495, 0.0}, Rotation = {0, 0, 0}}
	if (attach_offset ~= nil) then
	ret.Elements[#ret.Elements].attach_point_position = attach_offset
end
end

	ret.Count = sz
	ret.Weight = lau_88_mass + sz * weapon_info.Weight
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

local function bru_32_agm65e(clsid,nested_loadout)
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

local function phx_adapter_agm65e_l(clsid,nested_loadout)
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
	ret.Elements[#ret.Elements + 1] = {payload_CLSID = nested_loadout.CLSID, connector_name = "WEP_Phoenix_Connector"}
	ret.Count = nested_loadout.Count
	ret.Weight = phx_adapter_mass + nested_loadout.Weight
	ret.Cx_pil = 0.0001
	ret.displayName = nested_loadout.displayName
	declare_loadout(ret)
	return ret
end

local function phx_adapter_agm65e_r(clsid,nested_loadout)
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
	ret.Elements[#ret.Elements + 1] = {payload_CLSID = nested_loadout.CLSID, connector_name = "WEP_Phoenix_Connector"}
	ret.Count = nested_loadout.Count
	ret.Weight = phx_adapter_mass + nested_loadout.Weight
	ret.Cx_pil = 0.0001
	ret.displayName = nested_loadout.displayName
	declare_loadout(ret)
	return ret
end


--------------------
--AGM-65E Maverick--
--------------------

local f14_agm65e = {
	category = CAT_MISSILES,
	name = "AGM65E",
	user_name = _("AGM-65E Maverick"),
	scheme = "APKWS",
	class_name = "wAmmunitionLaserHoming",
	model = "agm-65e",
	wsTypeOfWeapon = {wsType_Weapon,wsType_Missile,wsType_AS_Missile,WSTYPE_PLACEHOLDER},

	M = 286,
	Escort = 1,
	Head_Type = 4,
	sigma = {1, 1, 1},
	H_max = 10000,
	H_min = -1,
	Diam = 305,
	D_max = 20372.0,
	D_min = 1000.0,
	Head_Form = 0,
	Life_Time = 110.0,
	Nr_max = 16,
	v_min = 215.0,
	v_mid = 320.0,
	Mach_max = 1.2,
	t_b = 0.0,
	t_acc = 4.0,
	t_marsh = 0.0,
	Range_max = 20372.0,
	Range_min = 1000.0,
	H_min_t = 0,
	Fi_start = 0.5,
	Fi_rak = 3.14152,
	Fi_excort = 1.05,
	Fi_search = 99.9,
	OmViz_max = 99.9,
	exhaust = {0.75, 0.75, 0.75, 0.1},
	X_back = -0.879,
	Y_back = -0.155,
	Z_back = 0.0,
	Reflection = 0.08,
	KillDistance = 0.0,
	laser_code_changeable = false,
	reflection_limit = 0.05,

shape_table_data = {
	{
		name = "AGM65E",
		file = "agm-65e",
		life = 1,
		fire = { 0, 1},
		username = _("AGM65E"),
		index = WSTYPE_PLACEHOLDER,
	},
},

warhead	= {
	caliber = 305,
	concrete_factors = { 1, 1, 1 },
	concrete_obj_factor = 2.0,
	cumulative_factor = 0,
	cumulative_thickness = 0,
	expl_mass = 90,
	fantom = 0,
	mass = 135,
	obj_factors = { 1, 1 },
	other_factors = { 0.5, 0.5, 0.5 },
	piercing_mass = 27,
},

warhead_air = {
	caliber = 305,
	concrete_factors = { 1, 1, 1 },
	concrete_obj_factor = 2.0,
	cumulative_factor = 0,
	cumulative_thickness = 0,
	expl_mass = 90,
	fantom = 0,
	mass = 135,
	obj_factors = { 1, 1 },
	other_factors = { 0.5, 0.5, 0.5 },
	piercing_mass = 27,
},

march = {
	fuel_mass = 25.0,
	impulse = 800,
	boost_time = 2.5,
	work_time = 11.5,
	boost_factor = 1,
	nozzle_position = {{-1, 0, 0}},
	nozzle_orientationXYZ = {{0, 0, 0}},
	tail_width = 0.13,
	boost_tail = 1,
	work_tail = 1,
	smoke_color = {0.8, 0.8, 0.8},
	smoke_transparency = 0.7,
	custom_smoke_dissipation_factor	= 0.2,
},

fm = {
	mass = 286,
	caliber = 0.305,
	cx_coeff = { 1, 0.39, 0.38, 0.236, 1.31 },
	L = 2.49,
	I = 108.0,
	Ma = 0.68,
	Mw = 1.116,
	shapeName = "agm-65e",
	wind_sigma = 0,
	wind_time = 0,
	dCydA = {0.07, 0.036},
	A = 0.36,
	Sw = 0.55,
	maxAoa = math.rad(8),
	finsTau = 0.1,
	Mx0 = 0.2,
	Ma_x = 3,
	Mw_x = 3.3,
	I_x = 40,
},

seeker = {
	delay = 1.0,
	FOV = math.rad(32),
	max_seeker_range = 20372,
	laser_code_default = 1688,
	seek_time = 20,
	sensitivity = 2.5,
	keep_unseen_time = 1.2,
	acquire_angle_shift = math.rad(0),
},

autopilot = {
	delay = 0.5,
	op_time = 300,
	dV_dt = 20,
	Knav = 40,
	Tf = 0.14,
	Kd = 140,
	Kdx = 0.22,
	Kix = 0.9,
	gload_limit = 55,
	fins_limit = math.rad(30),
	fins_limit_x = math.rad(20),
	finsTau = 0.1,
	guidance = "semi_active_laser",
},
}

declare_weapon(f14_agm65e)


local AGM65E_Maverick = {
	category = CAT_MISSILES,
	level2 = wsType_Missile,
	name = _("AGM-65E Laser Guided Maverick"),
	CLSID = "{F14_AGM65E}",
	mass = 286,
	Weight = 286,
	wsType = f14_agm65e.wsTypeOfWeapon,
	Cx_pil = 0.0014,
	ShapeName = "agm-65e",
	picture = "agm65.png",
}


-------------------------------------
--Nested Rack and Adapter Functions--
-------------------------------------

bru_32_agm65e("{BRU32_1xF14AGM65E}", lau_117_agm65e("{1xLAU117_F14AGM65E}", AGM65E_Maverick, true) )

phx_adapter_agm65e_r("{PHX_1xF14AGM65E_R}", bru_32_agm65e("{BRU32_1xF14AGM65E_R}", lau_117_agm65e("{1xLAU117_F14AGM65E_R}", AGM65E_Maverick, true) ) )
phx_adapter_agm65e_l("{PHX_1xF14AGM65E_L}", bru_32_agm65e("{BRU32_1xF14AGM65E_L}", lau_117_agm65e("{1xLAU117_F14AGM65E_L}", AGM65E_Maverick, true) ) )

phx_adapter_agm65e_r("{PHX_3xF14AGM65E_R}", bru_32_agm65e("{BRU32_3xF14AGM65E_R}", lau_88_agm65e("{1xLAU88_F14AGM65E_R}", AGM65E_Maverick, true, true, true) ) )
phx_adapter_agm65e_l("{PHX_3xF14AGM65E_L}", bru_32_agm65e("{BRU32_3xF14AGM65E_L}", lau_88_agm65e("{1xLAU88_F14AGM65E_L}", AGM65E_Maverick, true, true, true) ) )



