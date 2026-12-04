--===========================================================--
--==F-14 B61 Mod 5 Tactical Nuclear Bomb by 7heAngryVe7eran==--
--===========================================================--


dofile("Scripts/Database/Weapons/warheads.lua")


------------------------------------------
--Single B61 Mod 5 Tactical Nuclear Bomb--
------------------------------------------

local function b61_single(clsid,weapon_info,connector_name)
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



----------------------------------------------------------------------------
--BRU-32/ADU-703 Rack----http://www.anft.net/f-14/f14-detail-rack-bomb.htm--
----------------------------------------------------------------------------

local function bru_32_b61(clsid,weapon_info,bottom,attach_offset)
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


----------------------------------
--Pheonix Pylon Adapters L and R--
----------------------------------

local function phx_adapter_b61_l(clsid,nested_loadout)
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
	ret.Weight = phx_adapter_mass
	ret.Cx_pil = 0.0001
	ret.displayName = nested_loadout.displayName
	declare_loadout(ret)
	return ret
end

local function phx_adapter_b61_r(clsid,nested_loadout)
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
	ret.Weight = phx_adapter_mass
	ret.Cx_pil = 0.0001
	ret.displayName = nested_loadout.displayName
	declare_loadout(ret)
	return ret
end


-----------------------------------
--B61 Mod 5 Tactical Nuclear Bomb--
-----------------------------------

local f14_b61 = {
	category = CAT_MISSILES,
	name = "B61",
	user_name = _("B61 Mod 5"),
	display_name_short = _"B61",
	scheme = "APKWS",
	class_name = "wAmmunitionLaserHoming",
	model = "GBU31_V_3B_BLU109",
	wsTypeOfWeapon = {wsType_Weapon,wsType_Missile,wsType_AS_Missile,WSTYPE_PLACEHOLDER},

	M = 260,
	Escort = 0,
	Head_Type = 4,
	sigma = {5, 5, 5},
	H_max = 40000,
	H_min = 1000,
	Diam = 338,
	D_max = 27780.0,
	D_min = 1000,
	Head_Form = 1,
	Life_Time = 200.0,
	Nr_max = 16,
	v_min = 0.0,
	v_mid = 305.0,
	Mach_max = 1.2,
	t_b = 0.0,
	t_acc = 0.0,
	t_marsh = 2.5,
	Range_max = 27780.0,
	Range_min = 1000,
	H_min_t = 0.0,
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
	KillDistance = 0,
	laser_code_changeable = false,
	reflection_limit = 0.08,

shape_table_data = {
	{
		name = "B61";
		file = "GBU31_V_3B_BLU109";
		life = 1;
		fire = { 0, 1};
		username = _("B61"),
		index = WSTYPE_PLACEHOLDER,
	},
},

warhead	= {
	caliber = 470,
	concrete_factors = { 1.4, 3.0, 0.6 },
	concrete_obj_factor = 2,
	cumulative_factor = 0,
	cumulative_thickness = 0,
	expl_mass = 29137500,
	fantom = 0,
	mass = 29137500,
	obj_factors = { 1, 1 },
	other_factors = { 1.4, 3.0, 0.6 },
	piercing_mass = 80,
},

march = {
	fuel_mass = 0.0, --65.0,
	impulse = 0.0, --450,
	boost_time = 0.0,
	work_time = 0.0, --2.5,
	boost_factor = 0.0, --1.0,
	nozzle_position = {{-1.15, 0, 0}},
	nozzle_orientationXYZ = {{0, 0, 0}},
	tail_width = 0.25,
	boost_tail = 1,
	work_tail = 1,
	smoke_color = {0.8, 0.8, 0.8},
	smoke_transparency = 0.5,
	custom_smoke_dissipation_factor = 0.2,
},

fm = {
	mass = 260,
	caliber = 0.470,
	cx_coeff = { 1.2, 0.39, 0.38, 0.236, 1.31 },
	L = 2.4,
	I = 60.0,
	Ma = 0.68,
	Mw = 1.0,
	shapeName = "GBU31_V_3B_BLU109",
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
	FOV = math.rad(45),
	max_seeker_range = 27780,
	laser_code_default = 1688,
	seek_time = 20,
	sensitivity = 2.5,
	keep_unseen_time = 1.0,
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

declare_weapon(f14_b61)


local B61_Mod_5 = {
	category = CAT_MISSILES,
	level2 = wsType_Missile,
	name = _("B61 Tactical Bomb"),
	payload_CLSID = "{F14_B61}", 
	mass = 260,
	Weight = 260,
	wsType = f14_b61.wsTypeOfWeapon,
	Cx_pil = 0.0018,
	ShapeName = "GBU31_V_3B_BLU109",
	picture = "rn28.png",
}


-------------------------------------
--Nested Rack and Adapter Functions--
-------------------------------------

b61_single("{1xB61}", B61_Mod_5, true)

bru_32_b61("{BRU32_1xF14B61}", B61_Mod_5, true)

phx_adapter_b61_r("{PHX_1xF14B61_R}", bru_32_b61("{BRU32_1xF14B61_R}", B61_Mod_5, true) )
phx_adapter_b61_l("{PHX_1xF14B61_L}", bru_32_b61("{BRU32_1xF14B61_L}", B61_Mod_5, true) )