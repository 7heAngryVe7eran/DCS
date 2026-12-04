--=============================--
--==AIM-9X by 7heAngryVe7eran==--
--=============================--


dofile("Scripts/Database/Weapons/warheads.lua")


------------------
--LAU-138 AIM-9X--
------------------

local function lau138_aim9x(clsid,weapon_info,connector_name)
	local ret = {
        	category = weapon_info.category,
        	CLSID = clsid,
        	Picture = weapon_info.picture,
        	attribute = weapon_info.wsType,
        	Cx_pil = weapon_info.Cx_pil,
        	Count = 1,
        	Weight = weapon_info.mass,
        	displayName = "LAU-138 " .. weapon_info.name,
        	Elements = {
	},
	wsTypeOfWeapon = weapon_info.wsType
}

	ret.Elements[#ret.Elements + 1] = {ShapeName = weapon_info.ShapeName, connector_name = connector_name}

	declare_loadout(ret)
	return ret
end


----------------
--LAU-7 AIM-9X--
----------------

local function lau7_aim9x(clsid,weapon_info,bottom,attach_offset)
	local lau_7_mass = 90
	local lvl2 = weapon_info.level2
	if type(weapon_info.wsType)=="table" then
	lvl2 = weapon_info.wsType[2]
end

	local ret = {
		category = weapon_info.category,
		CLSID =	clsid,
		Picture = weapon_info.picture,
		attribute = {wsType_Weapon, lvl2, wsType_Container, WSTYPE_PLACEHOLDER},
		Cx_pil = 0.005,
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

	ret.Elements[#ret.Elements + 1] = {ShapeName = "HB_F14_EXT_LAU-7", IsAdapter = false}
	local sz = 0

	if bottom then
	sz = sz + 1
	ret.Elements[#ret.Elements + 1] = {ShapeName = weapon_info.ShapeName, connector_name = "WEP_Sidewinder_Extra"}
	if (attach_offset ~= nil) then
	ret.Elements[#ret.Elements].attach_point_position = attach_offset
end
end

	ret.Count = sz
	ret.Weight = lau_7_mass + sz * weapon_info.Weight
	ret.Cx_pil = 0.005
	if sz > 1 then
	ret.displayName = sz .. "x LAU-7 " .. weapon_info.name
	else
	ret.displayName = "LAU-7 " .. weapon_info.name
end

	declare_loadout(ret)
	return ret
end


---------------------
--AIM-9X Sidewinder--
---------------------


local F14_AIM9X = {
	category = CAT_AIR_TO_AIR,
	level2 = wsType_Missile,
	name = "AIM-9X",
	payload_CLSID = "{5CE2FF2A-645A-4197-B48D-8720AC69394F}",
	mass = 186,
	Weight = 186,
	wsType = {wsType_Weapon,wsType_Missile,wsType_AA_Missile,AIM_9X},
	Cx_pil = 0.05,
	ShapeName = "aim-9x",
	picture = "us_AIM-9X.png"
}


-------------------------------------
--Nested Rack and Adapter Functions--
-------------------------------------

lau138_aim9x("{LAU138_1xAIM9X}", F14_AIM9X, true)
lau7_aim9x("{LAU7_1xAIM9X}", F14_AIM9X, true)