local self_ID = "F-14B AI by Heatblur Simulations"

declare_plugin(self_ID,
{
installed 	 = true,
dirName	 	 = current_mod_path,
version		 = __DCS_VERSION__,
state		 = "installed",
info		 = _("F-14B AI"),
encyclopedia_path = current_mod_path..'/Encyclopedia',
binaries     =
{
  'HeatblurCore_F14',
  'HeatblurComponents_F14',
  'HeatblurDCSBase_F14',
  'F14-AI',
},
load_immediately = true,
})

mount_vfs_model_path(current_mod_path.."/Shapes")
mount_vfs_model_path(current_mod_path.."/Shapes/Forrestal")

mount_vfs_liveries_path(current_mod_path.."/Liveries")
mount_vfs_liveries_path(current_mod_path.."/../F14_liveries/Liveries")

mount_vfs_texture_path(current_mod_path ..  "/Textures")
mount_vfs_texture_path(current_mod_path.."/Textures/LNS_F14_Exterior")
mount_vfs_texture_path(current_mod_path.."/Textures/Diffuse_RoughMet")
mount_vfs_texture_path(current_mod_path.."/Textures/Lights")
mount_vfs_texture_path(current_mod_path.."/Textures/Normals")
mount_vfs_texture_path(current_mod_path.."/Textures/Ordinance")
mount_vfs_texture_path(current_mod_path.."/Textures/Forrestal")
mount_vfs_texture_path(current_mod_path.."/Textures/LOD")
mount_vfs_texture_path(current_mod_path.."/Textures/A")
mount_vfs_texture_path(current_mod_path.."/Textures/BU")
mount_vfs_texture_path(current_mod_path.."/Textures/Pilots")

mount_vfs_texture_path  (current_mod_path .."/Textures/Rafale_M")

---------------------------------------------------------

dofile(current_mod_path.."/Entry/7heAngryVe7eranWeaponsAIM-9X.lua")
dofile(current_mod_path.."/Entry/7heAngryVe7eranWeaponsAGM-84D.lua")
dofile(current_mod_path.."/Entry/7heAngryVe7eranWeaponsAGM-88.lua")
dofile(current_mod_path.."/Entry/7heAngryVe7eranWeaponsAGM-123.lua")
dofile(current_mod_path.."/Entry/7heAngryVe7eranWeaponsAIM-23C.lua")
dofile(current_mod_path.."/Entry/7heAngryVe7eranWeaponsAIM-54C+.lua")
dofile(current_mod_path.."/Entry/7heAngryVe7eranWeaponsFakour-90.lua")
dofile(current_mod_path.."/Entry/7heAngryVe7eranWeaponsAIM-120A.lua")
dofile(current_mod_path.."/Entry/7heAngryVe7eranWeaponsAIM-120B.lua")
dofile(current_mod_path.."/Entry/7heAngryVe7eranWeaponsAIM-120C.lua")
dofile(current_mod_path.."/Entry/7heAngryVe7eranWeaponsAIM-120D.lua")
dofile(current_mod_path.."/Entry/7heAngryVe7eranWeaponsAIM-152HRM.lua")
dofile(current_mod_path.."/Entry/7heAngryVe7eranWeaponsGBU-12.lua")
dofile(current_mod_path.."/Entry/7heAngryVe7eranWeaponsGBU-16.lua")
dofile(current_mod_path.."/Entry/7heAngryVe7eranWeaponsGBU-24.lua")
dofile(current_mod_path.."/Entry/7heAngryVe7eranWeaponsCBU-97.lua")
dofile(current_mod_path.."/Entry/7heAngryVe7eranWeaponsLaserZunis.lua")
dofile(current_mod_path.."/Entry/7heAngryVe7eranWeaponsAGM-65E.lua")
dofile(current_mod_path.."/Entry/7heAngryVe7eranWeaponsMeteor.lua")
dofile(current_mod_path.."/Entry/7heAngryVe7eranWeaponsAIM-174B.lua")
dofile(current_mod_path.."/Entry/7heAngryVe7eranWeaponsB61.lua")

dofile(current_mod_path.."/Entry/7heAngryVe7eranWeaponsFunctions.lua")

dofile(current_mod_path.."/Entry/F-14B.lua")
dofile(current_mod_path.."/Entry/F-14A.lua")
dofile(current_mod_path.."/Entry/F-14BU.lua")

dofile(current_mod_path.."/Entry/Weapons.lua")
dofile(current_mod_path.."/Entry/CV-59-Equipment.lua")

---------------------------------------------------------

---------------------------------------------------------
-- CV-59 USS Forrestal
---------------------------------------------------------
local function ship_file(f)
	if dofile(f) then
		error("can't load file "..f)
		return
	end
	if(GT) then
		GT.shape_table_data = 
		{
			{
				file  	    = GT.visual.shape;
				username    = GT.Name;
				desrt       = GT.visual.shape_dstr;
			    classname 	= "lLandShip";
				positioning = "BYNORMAL";
			},
			{
				name  = GT.visual.shape_dstr;
				file  = GT.visual.shape_dstr;
			},
		}
		add_surface_unit(GT)
		GT = nil;
	else
		error("GT empty in file "..f)
	end;
end

ship_file(current_mod_path.."/Entry/CV-59-Forrestal.lua")
---------------------------------------------------------

plugin_done()
