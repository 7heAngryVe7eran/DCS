--==============================================--
--==F-14 GBU-24 Paveway III by 7heAngryVe7eran==--
--==============================================--


dofile("Scripts/Database/Weapons/warheads.lua")


----------------------------------------------------------------------------
--BRU-32/ADU-703 Rack----http://www.anft.net/f-14/f14-detail-rack-bomb.htm--
----------------------------------------------------------------------------

local function bru_32_gbu24(clsid,weapon_info,bottom,attach_offset)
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

local function phx_adapter_gbu24_l(clsid,nested_loadout)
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

local function phx_adapter_gbu24_r(clsid,nested_loadout)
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


----------------------
--GBU-24 Paveway III--
----------------------

local GBU24_Paveway = {
	category = CAT_BOMBS,
	level2 = wsType_Bomb,
	name = _("GBU-24"),
	payload_CLSID = "{34759BBC-AF1E-4AEE-A581-498FF7A6EBCE}",
	mass = 907,
	Weight = 907,
	wsType = {4, 5, 36, 41},
	Cx_pil = 0.0024,
	ShapeName = "gbu-24",
	picture = "GBU27.png",
	settings = Get_Combined_GUISettings_Preset("Paveway_II")
}


-------------------------------------
--Nested Rack and Adapter Functions--
-------------------------------------

phx_adapter_gbu24_r("{PHX_1xF14GBU24_R}", bru_32_gbu24("{BRU32_1xF14GBU24_R}", GBU24_Paveway, true) )
phx_adapter_gbu24_l("{PHX_1xF14GBU24_L}", bru_32_gbu24("{BRU32_1xF14GBU24_L}", GBU24_Paveway, true) )

