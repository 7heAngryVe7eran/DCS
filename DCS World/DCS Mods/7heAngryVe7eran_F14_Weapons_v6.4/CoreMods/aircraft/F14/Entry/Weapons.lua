-- for warhead functions and default warheads map (for warheads["AIM_65"])
dofile("Scripts/Database/Weapons/warheads.lua")
dofile("Scripts/Database/generated_wstypes.lua")

-- Store drag index -> DCS Cx. Index 12 matches the original AIM-54 station value (5/4096).
-- Cx_pil = drag of the whole loaded station, Cx_item = per-item delta subtracted on release.
local function drag_index_to_Cx(index)
    return (index / 12.0) * (5.0 / 4096.0)
end


local function bru_42_3x_weapon(clsid,weapon_info,left,right,bottom,attach_offset)

    local bru_42_mass = 128
    local lvl2 = weapon_info.level2
    if type(weapon_info.wsType)=="table" then
      lvl2 = weapon_info.wsType[2]
    end
	local ret = {
		category			=	weapon_info.category,
		CLSID				=	clsid,
		Picture				=	weapon_info.picture,
		attribute			=	{wsType_Weapon,	lvl2,	wsType_Container, WSTYPE_PLACEHOLDER},
		Cx_pil				=	0.0005,
		Elements 			= { },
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
    ret.Elements[#ret.Elements + 1] = { ShapeName	= "HB_F14_EXT_BRU42",IsAdapter  =   true}
    local sz = 0
	if left then
        sz = sz + 1
        ret.Elements[#ret.Elements + 1] = {payload_CLSID = weapon_info.payload_CLSID, connector_name =	"BRU-42_LEFT"}
		if (attach_offset ~= nil) then
		  ret.Elements[#ret.Elements].attach_point_position = attach_offset
		end
    end
	if right then
        sz = sz + 1
        ret.Elements[#ret.Elements + 1] = {payload_CLSID = weapon_info.payload_CLSID, connector_name =	"BRU-42_RIGHT"}
		if (attach_offset ~= nil) then
		  ret.Elements[#ret.Elements].attach_point_position = attach_offset
		end
    end
	if bottom then
        sz = sz + 1
        ret.Elements[#ret.Elements + 1] = {payload_CLSID = weapon_info.payload_CLSID, connector_name =	"BRU-42_LOWER"}
		if (attach_offset ~= nil) then
		  ret.Elements[#ret.Elements].attach_point_position = attach_offset
		end
    end

	ret.Count  = sz
	ret.Weight = bru_42_mass +  sz * weapon_info.mass

	ret.Cx_pil = ret.Cx_pil + sz * weapon_info.Cx

    if sz > 1 then
        ret.displayName =	sz.." "..weapon_info.name
    else
        ret.displayName =	weapon_info.name
    end
	declare_loadout(ret)
    return ret
end

local function bru_42_3x_bomb(clsid,weapon_info,left,right,bottom,attach_offset)

    local bru_42_mass = 128
    local lvl2 = weapon_info.level2
    if type(weapon_info.wsType)=="table" then
      lvl2 = weapon_info.wsType[2]
    end
	local ret = {
		category			=	weapon_info.category,
		CLSID				=	clsid,
		Picture				=	weapon_info.picture,
		attribute			=	{wsType_Weapon,	lvl2,	wsType_Container, WSTYPE_PLACEHOLDER},
		Cx_pil				=	0.0005,
		Elements 			= { },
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
    ret.Elements[#ret.Elements + 1] = { ShapeName	= "HB_F14_EXT_BRU42",IsAdapter  =   true}
    local sz = 0
	if left then
        sz = sz + 1
        ret.Elements[#ret.Elements + 1] = {ShapeName = weapon_info.ShapeName, connector_name =	"BRU-42_LEFT"}
		if (attach_offset ~= nil) then
		  ret.Elements[#ret.Elements].attach_point_position = attach_offset
		end
    end
	if right then
        sz = sz + 1
        ret.Elements[#ret.Elements + 1] = {ShapeName = weapon_info.ShapeName, connector_name =	"BRU-42_RIGHT"}
		if (attach_offset ~= nil) then
		  ret.Elements[#ret.Elements].attach_point_position = attach_offset
		end
    end
	if bottom then
        sz = sz + 1
        ret.Elements[#ret.Elements + 1] = {ShapeName = weapon_info.ShapeName, connector_name =	"BRU-42_LOWER"}
		if (attach_offset ~= nil) then
		  ret.Elements[#ret.Elements].attach_point_position = attach_offset
		end
    end

	ret.Count  = sz
	ret.Weight = bru_42_mass +  sz * weapon_info.mass

	ret.Cx_pil = ret.Cx_pil + sz * weapon_info.Cx

    if sz > 1 then
        ret.displayName =	sz.." "..weapon_info.name
    else
        ret.displayName =	weapon_info.name
    end
	declare_loadout(ret)
    return ret
end

local function mak79_4x_weapon(clsid,weapon_info,clampvariant,frontleft,frontright,rearleft,rearright,attach_offset)
    --[[
	clampvariants:
	1: outer pairs of clamps on pallet
	rear |-- *----* --> front
	         *----*
	2: inner pairs of clamps on pallet
	         -*--*-
	         -*--*-
	3: front outer rear inner clamps
	         -*---*
	         -*---*
	4: front inner rear outer clamps
	         *---*-
	         *---*-
	--]]
    local mak_79_mass = 10 -- TODO: find good value for this adapter
	local ret = {
		category			=	weapon_info.category,
		CLSID				=	clsid,
		Picture				=	weapon_info.picture,
		attribute			=	{wsType_Weapon,	weapon_info.level2,	wsType_Container, WSTYPE_PLACEHOLDER},
		Cx_pil				=	0.00001, -- TODO: what is reasonable?
		Elements 			= { },
		settings = weapon_info.settings
	}

    if type(weapon_info.wsType)=="table" and weapon_info.wsType[4] ~= nil then
        ret.wsTypeOfWeapon = weapon_info.wsType
    end
    if type(weapon_info.wsType)=="string" then
        ret.wsTypeOfWeapon = weapon_info.wsType
    end
    ret.Elements[#ret.Elements + 1] = { ShapeName	= "MAK-79_VAR_"..clampvariant, IsAdapter  =   true  }
    local sz = 0
	if frontleft then
        sz = sz + 1
        ret.Elements[#ret.Elements + 1] = {payload_CLSID = weapon_info.payload_CLSID, connector_name = "F_L", use_full_connector_position = true}
		if (attach_offset ~= nil) then
		  ret.Elements[#ret.Elements].attach_point_position = attach_offset
		end
    end
	if frontright then
        sz = sz + 1
        ret.Elements[#ret.Elements + 1] = {payload_CLSID = weapon_info.payload_CLSID, connector_name = "F_R", use_full_connector_position = true}
		if (attach_offset ~= nil) then
		  ret.Elements[#ret.Elements].attach_point_position = attach_offset
		end
    end
	if rearleft then
        sz = sz + 1
        ret.Elements[#ret.Elements + 1] = {payload_CLSID = weapon_info.payload_CLSID, connector_name = "R_L", use_full_connector_position = true}
		if (attach_offset ~= nil) then
		  ret.Elements[#ret.Elements].attach_point_position = attach_offset
		end
    end
	if rearright then
        sz = sz + 1
        ret.Elements[#ret.Elements + 1] = {payload_CLSID = weapon_info.payload_CLSID, connector_name = "R_R", use_full_connector_position = true}
		if (attach_offset ~= nil) then
		  ret.Elements[#ret.Elements].attach_point_position = attach_offset
		end
    end

	ret.Count  = sz
	ret.Weight = sz * mak_79_mass +  sz * weapon_info.mass

	ret.Cx_pil = ret.Cx_pil + sz * weapon_info.Cx

    if sz > 1 then
        ret.displayName =	"MAK79 "..sz.." "..weapon_info.name
    else
        ret.displayName =	"MAK79 "..weapon_info.name
    end
	declare_loadout(ret)
    return ret
end

local function bru_32_nested(clsid,nested_loadout)
    local adu_703_bru_32_mass = 57.38

    local lvl2 = wsType_Missile
    if type(nested_loadout.attribute)=="table" then
      lvl2 = nested_loadout.attribute[2]
    end
	local ret = {
		category			=	nested_loadout.category,
		CLSID				=	clsid,
		Picture				=	nested_loadout.Picture,
		attribute			=	{wsType_Weapon,	lvl2,	wsType_Container,	WSTYPE_PLACEHOLDER},
		Cx_pil				=	0.00002, -- TODO: what is reasonable?
   		JettisonSubmunitionOnly = true,
		Elements 			= { },
		settings = nested_loadout.settings
	}
	if nested_loadout.ejectVelocity then
		ret.ejectVelocity =	nested_loadout.ejectVelocity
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
    ret.Elements[#ret.Elements + 1] = { ShapeName	= "HB_F14_EXT_BRU34", IsAdapter  =   true  }
    ret.Elements[#ret.Elements + 1] = {payload_CLSID = nested_loadout.CLSID, connector_name = "WEP_BRU-34_BRU-42"}
	ret.Count  = nested_loadout.Count
	ret.Weight = adu_703_bru_32_mass + nested_loadout.Weight

	ret.Cx_pil = ret.Cx_pil + nested_loadout.Cx_pil

	--ret.displayName =	_("BRU-32 ")..nested_loadout.displayName
	ret.displayName =	nested_loadout.displayName
	declare_loadout(ret)
    return ret
end

local function phx_adapter_nested(clsid,nested_loadout)
    local phx_adapter_mass = 0 -- TODO
	local ret = {
		category			=	nested_loadout.category,
		CLSID				=	clsid,
		Picture				=	nested_loadout.Picture,
		attribute			=	{wsType_Weapon,	nested_loadout.attribute[2],	wsType_Container,	WSTYPE_PLACEHOLDER},
		Cx_pil				=	0.0001, -- TODO: what is reasonable?
   		JettisonSubmunitionOnly = true,
		Elements 			= {
        },
		settings = nested_loadout.settings
	}
    if nested_loadout.wsTypeOfWeapon ~= nil then
        ret.wsTypeOfWeapon		=	nested_loadout.wsTypeOfWeapon
    end
    ret.Elements[#ret.Elements + 1] = { ShapeName	= "HB_F14_EXT_SHOULDER_PHX_L", IsAdapter  =   true  }
    ret.Elements[#ret.Elements + 1] = {payload_CLSID = nested_loadout.CLSID, connector_name = "WEP_Phoenix_Connector"}
	ret.Count  = nested_loadout.Count
	ret.Weight = phx_adapter_mass + nested_loadout.Weight


	ret.Cx_pil = ret.Cx_pil + nested_loadout.Cx_pil

	--ret.displayName =	_("PHX ")..nested_loadout.displayName
	ret.displayName =	nested_loadout.displayName
	declare_loadout(ret)
    return ret
end

--------- MISSILES ---------
----------------------------------------------

function make_aim_54(missile, motor, smokey)

	local shape_name = "AIM-54"..missile.name.."_"..motor.name
	local username = "AIM-54"..missile.name.."-"..motor.name

	-- accounts for the mk47 mod0 or mod1
	local smoke = {1, 1, 1, 1}
	if smokey ~= nil and smokey == false then
		smoke = {0.8, 0.8, 0.8, 0.05 }
	end

	local weapon = {
    category		= CAT_AIR_TO_AIR,
    name			= "AIM_54".. missile.name .."_"..motor.name,
    user_name		= _(username),
    wsTypeOfWeapon 	= {wsType_Weapon,wsType_Missile,wsType_AA_Missile,WSTYPE_PLACEHOLDER},
    --class_name	= "wAmmunitionPhoenix",
    shape_table_data =
    {
        {
            name	 = shape_name;
            file  = missile.model_name;
            life  = 1;
            fire  = { 0, 1};
            username = username;
            index = WSTYPE_PLACEHOLDER,
        },
    },


        Escort = 0,
        Head_Type = 2,
        sigma = {5, 5, 5},
        M = missile.mass + motor.propellant_mass,
        H_max = 25000.0,
        H_min = 1.0,
        Diam = 380.0,
        Cx_pil = 5,
        D_max = 14000.0,
        D_min = 700.0,
        Head_Form = 1,
        Life_Time = 200.0,
        Nr_max = 22,
        v_min = 140.0,
        v_mid = 700.0,
        Mach_max = 4.0,
        t_b = 0.0,
        t_acc = motor.burn_time,
        t_marsh = 0.0,
        Range_max = 180000.0,

        H_min_t = 3.0,
        Fi_start = 0.5,
        Fi_rak = 3.14152,
        Fi_excort = 1.05,
        Fi_search = 1.05,
        OmViz_max = 0.52,
        warhead = warheads["AIM_54"],
        exhaust = smoke,
        X_back = -1.72,
        Y_back = 0.0,
        Z_back = 0.0,
        Reflection = 0.12,
        KillDistance = 15.0,
		ccm_k0 = missile.ccm_k0,
        loft = 1,
        hoj = missile.hoj,
        go_active_by_default = missile.go_active_by_default,
        active_radar_lock_dist = 18520,
        MEM_time = 20.0,
        PN_gain = missile.PN_gain,
        loft_factor = missile.loft_factor,
        supersonic_A_coef_skew = 0.05,
		nozzle_exit_area = 1e-6, -- площадь выходного сечения сопла
		smoke_opacity_type = 1,

        PN_coeffs = {
            4,
            15000.0 ,1.0,
            25000.0, 0.85,
            40000.0, 0.65,
            100000.0, 0.3,
        };

        ModelData = {   58,  -- model params count
                        1.1,   -- characteristic square (характеристическая площадь)

                        -- параметры зависимости Сx
                        0.037, -- 0.028 , -- Cx_k0 планка Сx0 на дозвуке ( M << 1)
                        0.065, -- 0.070 , -- Cx_k1 высота пика волнового кризиса

                        0.01, -- 0.015 , -- Cx_k2 крутизна фронта на подходе к волновому кризису
                        -0.1, -- -0.1, -- Cx_k3 планка Cx0 на сверхзвуке ( M >> 1)
                        0.12, -- 0.22 , -- Cx_k4 крутизна спада за волновым кризисом
                        0.18, -- 0.45 , -- коэффициент отвала поляры (пропорционально sqrt (M^2-1))

                        -- параметры зависимости Cy
                        1.6 , -- Cy_k0 планка Сy0 на дозвуке ( M << 1)
                        1.3	, -- Cy_k1 планка Cy0 на сверхзвуке ( M >> 1)
                        1.2 , -- Cy_k2 крутизна спада(фронта) за волновым кризисом

                        0.35, -- 7 Alfa_max  максимальный балансировачный угол, радианы
                        0.0, --угловая скорость создаваймая моментом газовых рулей


                    -- Engine data. Time, fuel flow, thrust.
                    --  t_statr     t_b     t_accel     t_march     t_inertial      t_break     t_end           -- Stage
                    --12
                        0.27,       -1.0,   motor.burn_time,       0.1,        0.0,            0.0,        1.0e9,         -- time of stage, sec
                    --19
                        0.0,       0.0,     motor.propellant_mass / motor.burn_time,       0.0,        0.0,            0.0,        0.0,           -- fuel flow rate in second, kg/sec(секундный расход массы топлива кг/сек)
                    --26
                        0.0,       0.0,     motor.thrust,    0.0,        0.0,            0.0,        0.0,           -- thrust, newtons

                        1.0e9, -- таймер самоликвидации, сек
                        220.0, -- время работы энергосистемы, сек
                        0, -- абсолютная высота самоликвидации, м
                        2.5, -- время задержки включения управления (маневр отлета, безопасности), сек
                        30000.0, -- дальность до цели в момент пуска, при превышении которой ракета выполняется маневр "горка", м
                        20000.0, -- дальность до цели, при которой маневр "горка" завершается и ракета переходит на чистую пропорциональную навигацию (должен быть больше или равен предыдущему параметру), м
                        missile.loft_angle,  -- синус угла возвышения траектории набора горки
                        30.0, -- продольное ускорения взведения взрывателя
                        0.0, -- модуль скорости сообщаймый катапультным устройством, вышибным зарядом и тд
                        missile.guidance.k0, -- характеристика системы САУ-РАКЕТА,  коэф фильтра второго порядка K0
                        missile.guidance.k1, -- характеристика системы САУ-РАКЕТА,  коэф фильтра второго порядка K1
                        missile.guidance.w_cutoff, -- характеристика системы САУ-РАКЕТА,  полоса пропускания контура управления

                        -- DLZ data. Use numbers below for your implemetation. --From Denis Alekseev
                        -- ЗРП. Данные для рассчета дальностей пуска (индикация на прицеле)
                        50.0, -- производная дальности по скорости носителя на высоте 1км, ППС
                        -45.0, -- производная дальности по скорости цели на высоте 1км, ЗПС
                        -7.2, -- производная по высоте производной дальности по скорости цели, ЗПС
                        72000.0, -- дальность ракурс 180 град(навстречу), Н=5000м, V=900км/ч, м
                        28000.0, -- дальность ракурс 180(в догон) град, Н=5000м, V=900км/ч, м
                        120000.0, -- дальность ракурс 180(навстречу) град, Н=10000м, V=900км/ч, м
                        46000.0, -- дальность ракурс 0(в догон) град, Н=10000м, V=900км/ч, м
                        44000.0, -- дальность ракурс 180 град, Н=1000м, V=900км/ч, м
                        20000.0, -- дальность ракурс 180(в догон) град, Н=1000м, V=900км/ч, м
                        3500.0, -- Вертикальная плоскость. Наклон кривой разрешенной дальности пуска в нижнюю полусферу. Уменьшение дальности при стрельбе вниз.
                        0.4, -- Вертикальная плоскость. Наклон кривой разрешенной дальности пуска в верхнюю полусферу. Увеличение дальности при стрельбе вверх.
                        -0.012, -- Вертикальная плоскость. Угол перегиба кривой разрешенной дальности, верхняя - нижняя полусфера.
                        0.7, -- Изменение коэффициентов наклона кривой в верхнюю и нижнюю полусферы от высоты носителя
        },
    }

	return weapon
end
-- Common missile properties
local AIM_54A_missile_properties = {
	name = "A",
	model_name = "HB_F14_EXT_AIM54_A",
	mass = 281.0,
	PN_gain = 4,
	loft_factor = 21.0,
	loft_angle = 0.17, --this is sin(loft_angle)
	go_active_by_default = 0,
	hoj = 1,
	ccm_k0 = 1.0,
	guidance = {
		k0 = 36.0,
		k1 = 7.8,
		w_cutoff = 1.0,
	},
}

local AIM_54C_missile_properties = {
	name = "C",
	model_name = "HB_F14_EXT_AIM54",
	mass = 291.0,
	PN_gain = 4,
	loft_factor = 21.0,
	loft_angle = 0.17, --this is sin(loft_angle)
	go_active_by_default = 1,
	hoj = 1,
	ccm_k0 = 0.2,
	guidance = {
		k0 = 36.0,
		k1 = 7.8,
		w_cutoff = 1.0,
	},
}

local MK47_motor_properties = {
	name = "Mk47",
	propellant_mass = 163.0,
	burn_time = 27.0,
	thrust = 13800,
}

local MK47_Mod1_motor_properties = {
	name = "Mk47",
	propellant_mass = 163.0,
	burn_time = 27.0,
	thrust = 14500,
}

local MK60_motor_properties = {
	name = "Mk60",  -- Functionality equivalent.
	propellant_mass = 163.0,
	burn_time = 27.0,
	thrust = 13800.0,
}


local AIM_54A_Mk47 = make_aim_54(AIM_54A_missile_properties, MK47_motor_properties)
local AIM_54A_Mk60 = make_aim_54(AIM_54A_missile_properties, MK60_motor_properties)

local AIM_54C_Mk47 = make_aim_54(AIM_54C_missile_properties, MK47_Mod1_motor_properties, false)
local AIM_54C_Mk60 = make_aim_54(AIM_54C_missile_properties, MK60_motor_properties)

declare_weapon(AIM_54A_Mk47)
declare_weapon(AIM_54A_Mk60)
declare_weapon(AIM_54C_Mk47)
declare_weapon(AIM_54C_Mk60)

declare_loadout({	-- AIM-54A Mk47
    category		=	CAT_AIR_TO_AIR,
    CLSID			= 	"{AIM_54A_Mk47}",
    Picture			=	"aim54.png",
    --wsTypeOfWeapon	=	AIM_54A_Mk47.wsTypeOfWeapon,
    displayName		=	AIM_54A_Mk47.user_name,
    --attribute		=	{wsType_Weapon, wsType_Missile, wsType_Container, WSTYPE_PLACEHOLDER},
    attribute	=	AIM_54A_Mk47.wsTypeOfWeapon,
    Cx_pil			=	drag_index_to_Cx(10), -- drag index 12 on sta 3/6, 8 on 4/5, averaged
    Cx_item = drag_index_to_Cx(10), -- entire station drag leaves with the missile
    Count			=	1,
    Weight			=	AIM_54A_Mk47.M,
    Elements	=
    {
		--{	ShapeName	=	"HB_F14_EXT_PHX_ALU"  ,	IsAdapter  	   =   true  },
        {
            DrawArgs	=
            {
                [1]	=	{1,	1},
                [2]	=	{2,	1},
            }, -- end of DrawArgs
            --Position	=	{0,	0,	0},
            --connector_name = "WEP_Phoenix_FrontPallette_L_ALU",
            ShapeName	=	"AIM-54A_Mk47",
        },
    }, -- end of Elements
})

declare_loadout({	-- AIM-54A Mk60
    category		=	CAT_AIR_TO_AIR,
    CLSID			= 	"{AIM_54A_Mk60}",
    Picture			=	"aim54.png",
    --wsTypeOfWeapon	=	AIM_54A_Mk60.wsTypeOfWeapon,
    displayName		=	AIM_54A_Mk60.user_name,
    --attribute		=	{wsType_Weapon, wsType_Missile, wsType_Container, WSTYPE_PLACEHOLDER},
    attribute	=	AIM_54A_Mk60.wsTypeOfWeapon,
    Cx_pil			=	drag_index_to_Cx(10), -- see AIM-54A Mk47 above
    Cx_item = drag_index_to_Cx(10),
    Count			=	1,
    Weight			=	AIM_54A_Mk60.M,
    Elements	=
    {
		--{	ShapeName	=	"HB_F14_EXT_PHX_ALU"  ,	IsAdapter  	   =   true  },
        {
            DrawArgs	=
            {
                [1]	=	{1,	1},
                [2]	=	{2,	1},
            }, -- end of DrawArgs
            --Position	=	{0,	0,	0},
            --connector_name = "WEP_Phoenix_FrontPallette_L_ALU",
            ShapeName	=	"AIM-54A_M60",
        },
    }, -- end of Elements
})

declare_loadout({	-- AIM-54C Mk47
    category		=	CAT_AIR_TO_AIR,
    CLSID			= 	"{AIM_54C_Mk47}",
    Picture			=	"aim54.png",
    --wsTypeOfWeapon	=	AIM_54C_Mk47.wsTypeOfWeapon,
    displayName		=	AIM_54C_Mk47.user_name,
    --attribute		=	{wsType_Weapon, wsType_Missile, wsType_Container, WSTYPE_PLACEHOLDER},
    attribute	=	AIM_54C_Mk47.wsTypeOfWeapon,
    Cx_pil			=	drag_index_to_Cx(10), -- see AIM-54A Mk47 above
    Cx_item = drag_index_to_Cx(10),
    Count			=	1,
    Weight			=	AIM_54C_Mk47.M,
    Elements	=
    {
		--{	ShapeName	=	"HB_F14_EXT_PHX_ALU"  ,	IsAdapter  	   =   true  },
        {
            DrawArgs	=
            {
                [1]	=	{1,	1},
                [2]	=	{2,	1},
            }, -- end of DrawArgs
            --Position	=	{0,	-0.5,	0},
            --connector_name = "WEP_Phoenix_FrontPallette_L_ALU",
            ShapeName	=	"AIM-54C_M47",
        },
    }, -- end of Elements
})

declare_loadout({	-- AIM-54C Mk47
    category		=	CAT_AIR_TO_AIR,
    CLSID			= 	"{AIM_54C_Mk60}",
    Picture			=	"aim54.png",
    --wsTypeOfWeapon	=	AIM_54C_Mk47.wsTypeOfWeapon,
    displayName		=	AIM_54C_Mk60.user_name,
    --attribute		=	{wsType_Weapon, wsType_Missile, wsType_Container, WSTYPE_PLACEHOLDER},
    attribute	=	AIM_54C_Mk60.wsTypeOfWeapon,
    Cx_pil			=	drag_index_to_Cx(10), -- see AIM-54A Mk47 above
    Cx_item = drag_index_to_Cx(10),
    Count			=	1,
    Weight			=	AIM_54C_Mk60.M,
    Elements	=
    {
		--{	ShapeName	=	"HB_F14_EXT_PHX_ALU"  ,	IsAdapter  	   =   true  },
        {
            DrawArgs	=
            {
                [1]	=	{1,	1},
                [2]	=	{2,	1},
            }, -- end of DrawArgs
            --Position	=	{0,	-0.5,	0},
            --connector_name = "WEP_Phoenix_FrontPallette_L_ALU",
            ShapeName	=	"AIM-54C_M60",
        },
    }, -- end of Elements
})

local function shoulder_aim_54(clsid, element, elem_CLSID, side)  -- side L or R
	local ret = {
		category			=	CAT_AIR_TO_AIR,
		CLSID				=	clsid,
		Picture				=	"aim54.png",
		wsTypeOfWeapon		=	element.wsTypeOfWeapon,
		attribute			=	{4,	4,	32,	WSTYPE_PLACEHOLDER},
		Cx_pil				=	drag_index_to_Cx(15),
								-- per F-14 perf manual:
								-- shoulder AIM54 drag index = 12
								-- AIM54 shoulder adapter index = 3
								-- total drag index = 15; adapter (3) stays on launch
		Cx_item				=	drag_index_to_Cx(12),
		Count				=	1,
		Weight				=	element.M + 45.36,  --100lbs for LAU-93
		JettisonSubmunitionOnly = true,
		Elements			=
		{
			{	ShapeName	=	"HB_F14_EXT_SHOULDER_PHX_"..side  ,	IsAdapter  	   =   true  },
			{	payload_CLSID = elem_CLSID , connector_name = "WEP_Phoenix_Connector"}
		}-- end of Elements
	}
    -- actually a LAU-93 adapter, the LAU-93 is internal to the adapter (and the rails also have LAU-93)
	--ret.displayName =	_("LAU-93 ").." "..element.name
	--ret.displayName =	element.name
    ret.displayName = element.user_name
	declare_loadout(ret)
end

-- shoulder phoenix stations
shoulder_aim_54("{SHOULDER AIM_54C_Mk60 L}", AIM_54C_Mk60, "{AIM_54C_Mk60}", "L")
shoulder_aim_54("{SHOULDER AIM_54C_Mk60 R}", AIM_54C_Mk60, "{AIM_54C_Mk60}", "R")
shoulder_aim_54("{SHOULDER AIM_54C_Mk47 L}", AIM_54C_Mk47, "{AIM_54C_Mk47}", "L")
shoulder_aim_54("{SHOULDER AIM_54C_Mk47 R}", AIM_54C_Mk47, "{AIM_54C_Mk47}", "R")
shoulder_aim_54("{SHOULDER AIM_54A_Mk60 L}", AIM_54A_Mk60, "{AIM_54A_Mk60}", "L")
shoulder_aim_54("{SHOULDER AIM_54A_Mk60 R}", AIM_54A_Mk60, "{AIM_54A_Mk60}", "R")
shoulder_aim_54("{SHOULDER AIM_54A_Mk47 L}", AIM_54A_Mk47, "{AIM_54A_Mk47}", "L")
shoulder_aim_54("{SHOULDER AIM_54A_Mk47 R}", AIM_54A_Mk47, "{AIM_54A_Mk47}", "R")

----- sidewinders
-- from aim9_family.lua


local aim9_variants =
{
	["AIM-9"]  		= {picture = "us_AIM-9L.png", display_name = _("AIM-9M")	  	 			,wstype = {4,	4,	7	, AIM_9 },	    category = CAT_AIR_TO_AIR, mass = 85.73, settings = Get_Visuals_GUISettings_Preset("MDRN_M_A_AIM9")	},
	["AIM-9P"] 		= {picture = "us_AIM-9P.png", display_name = _("AIM-9P")	  	 			,wstype = {4,	4,	7	, AIM_9P},	    category = CAT_AIR_TO_AIR, mass = 74.84	},
	["AIM-9P3"]		= {picture = "us_AIM-9P.png", display_name = _("AIM-9P3")	  	 			,wstype = "weapons.missiles.AIM-9P3",	category = CAT_AIR_TO_AIR, mass = 80.7	},
	["AIM-9P5"]		= {picture = "us_AIM-9P-5.png", display_name = _("AIM-9P5")	  	 		,wstype = "weapons.missiles.AIM-9P5",	category = CAT_AIR_TO_AIR, mass = 80.7	},
	["AIM-9J"]		= {picture = "us_AIM-9P.png", display_name = _("AIM-9J")	  	 			,wstype = "weapons.missiles.AIM-9J",	category = CAT_AIR_TO_AIR, mass = 76.93	},
	["AIM-9L"]		= {picture = "us_AIM-9L.png", display_name = _("AIM-9L")                    ,wstype = "weapons.missiles.AIM-9L",	category = CAT_AIR_TO_AIR, mass = 85.73, settings = Get_Visuals_GUISettings_Preset("MDRN_M_A_AIM9")   },
    ["CATM-9M"]		= {picture = "us_CATM-9.png", display_name = _("Captive AIM-9M for ACM")    ,wstype = { 4, 4, 100, CATM_9 },	    category = CAT_AIR_TO_AIR, mass = 85.73 },
    ["ais-pod-t50_l"] = {picture = "ais-pod-t50_l.png", display_name = _("AN/ASQ-T50 TCTS Pod - ACMI Pod")	,wstype = {4,	15,	47	,	 108},	category = CAT_PODS,       mass = 62.6  },
    ["ais-pod-t50_r"] = {picture = "ais-pod-t50_r.png", display_name = _("AN/ASQ-T50 TCTS Pod - ACMI Pod")	,wstype = {4,	15,	47	,	 108},	category = CAT_PODS,       mass = 62.6  },
    ["ais-pod-t50_d"] = {picture = "ais-pod-t50_d.png", display_name = _("AN/ASQ-T50 TCTS Pod - ACMI Pod")	,wstype = {4,	15,	47	,	 108},	category = CAT_PODS,       mass = 62.6  },
}

local function aim_9_with_adapter(CLSID,aim_9_variant)
	local var 	   = aim9_variants[aim_9_variant] or aim9_variants["AIM-9"]
	local var_mass = var.mass or 85.5
    local name_prefix = "LAU-7 "
    local pic = var.picture or "aim9p.png"
	declare_loadout({
		category			= var.category,
		CLSID 				= CLSID,
		Picture				=	pic,
		displayName			=	name_prefix..var.display_name,
		wsTypeOfWeapon		=   var.wstype,
		attribute			=	{4,	4,	32,	111},
		Cx_pil				=	1.125*(2.58 / 4096.0),  -- 2.58 from AIM_9L.Cx_pil
								-- per F-14 perf manual:
								-- shoulder AIM9 drag index = 8
								-- AIM9 shoulder adapter index = 1
								-- total drag index = 9, add 12.5% (1/8) more drag to shoulder AIM9
		Count				=	1,
		Weight				=	15 + var_mass,
		JettisonSubmunitionOnly = true,
		Elements			=
		{
			{	ShapeName	=	"HB_F14_EXT_LAU-7"	   	  ,	IsAdapter  	   =   true},
			{	ShapeName	=	aim_9_variant	  ,	connector_name =  "WEP_Sidewinder_Extra"},
		},-- end of Elements
        settings			=	var.settings
	})
end

local function aim_9_without_adapter(CLSID,aim_9_variant,name_prefix)
	local var = aim9_variants[aim_9_variant] or aim9_variants["AIM-9"]
	local var_mass = var.mass or 85.5
    local pic = var.picture or "aim9p.png"
	declare_loadout({
		category			= 	var.category,
		CLSID 				= 	CLSID,
		Picture				=	pic,
		displayName			=	name_prefix..var.display_name,
		attribute			=	var.wstype,
		Cx_pil				=	2.58 / 4096.0,  -- 2.58 from AIM_9L.Cx_pil
		Count				=	1,
		Weight				=	var_mass,
		Elements			=  {{ShapeName = aim_9_variant}},-- end of Elements
        settings			=	var.settings
	})
end

--for i,v in ipairs({"L","R"}) do
--end
aim_9_with_adapter("{LAU-7 - AIM-9M}","AIM-9")
aim_9_with_adapter("{LAU-7 - AIM-9L}","AIM-9L")
aim_9_with_adapter("{LAU-7 - AIM-9J}","AIM-9J")
aim_9_with_adapter("{LAU-7 - AIM-9P}","AIM-9P")
aim_9_with_adapter("{LAU-7 - AIM-9P3}","AIM-9P3")
aim_9_with_adapter("{LAU-7 - AIM-9P5}","AIM-9P5")
aim_9_with_adapter("{LAU-7 - TCTS}","ais-pod-t50_d")

-- wingtip sidewinders use "adapter" built into the external model
aim_9_without_adapter("{LAU-7 wtip - AIM-9M}","AIM-9","LAU-7 ")
aim_9_without_adapter("{LAU-7 wtip - AIM-9L}","AIM-9L","LAU-7 ")
aim_9_without_adapter("{LAU-7 wtip - AIM-9J}","AIM-9J","LAU-7 ")
aim_9_without_adapter("{LAU-7 wtip - AIM-9P}","AIM-9P","LAU-7 ")
aim_9_without_adapter("{LAU-7 wtip - AIM-9P3}","AIM-9P3","LAU-7 ")
aim_9_without_adapter("{LAU-7 wtip - AIM-9P5}","AIM-9P5","LAU-7 ")
aim_9_without_adapter("{LAU-7 wtip - TCTS L}","ais-pod-t50_l","LAU-7 ")
aim_9_without_adapter("{LAU-7 wtip - TCTS R}","ais-pod-t50_r","LAU-7 ")
aim_9_without_adapter("{LAU-7 wtip - CATM-9M}","CATM-9M","LAU-7 ")
aim_9_without_adapter("{LAU-138 wtip - AIM-9M}","AIM-9","LAU-138 ")
aim_9_without_adapter("{LAU-138 wtip - AIM-9L}","AIM-9L","LAU-138 ")
aim_9_without_adapter("{LAU-138 wtip - AIM-9J}","AIM-9J","LAU-138 ")
aim_9_without_adapter("{LAU-138 wtip - AIM-9P}","AIM-9P","LAU-138 ")
aim_9_without_adapter("{LAU-138 wtip - AIM-9P3}","AIM-9P3","LAU-138 ")
aim_9_without_adapter("{LAU-138 wtip - AIM-9P5}","AIM-9P5","LAU-138 ")
aim_9_without_adapter("{LAU-138 wtip - TCTS L}","ais-pod-t50_l","LAU-138 ")
aim_9_without_adapter("{LAU-138 wtip - TCTS R}","ais-pod-t50_r","LAU-138 ")
aim_9_without_adapter("{LAU-138 wtip - CATM-9M}","CATM-9M","LAU-138 ")

----- sparrows
local function f14_shoulder_aim_7(clsid, missilename, wstype, mass)
	local ret = {
		category			=	CAT_AIR_TO_AIR,
		CLSID				=	clsid,
		Picture				=	"aim7_r.png",
        wsTypeOfWeapon		=   wstype, -- {4,	4,	7,	21},
		attribute			=	{4,	4,	32,	WSTYPE_PLACEHOLDER},
		Cx_pil				=	1.33 * (2.21 / 4096.0),  -- 2.21 from AIM-7 definition
								-- per F-14 perf manual:
								-- shoulder AIM7 drag index = 6
								-- AIM7 shoulder adapter index = 2
								-- total drag index = 8, add 33% (2/6) more drag to shoulder AIM7
		Count				=	1,
        Weight				=	54.4 + mass,
		JettisonSubmunitionOnly = true,
		Elements			=
		{
			{	ShapeName	=	"HB_F14_EXT_SPARROW_PYLON" ,IsAdapter  =   true  },
			{	ShapeName	=	"HB_F14_EXT_AIM-7" , connector_name =  "WEP_Sparrow_Connector", use_full_connector_position = true}
		}-- end of Elements
	}
    -- actually LAU-92 adapter, the LAU-92 is internal to the adapter and also internal in the F-14 belly sparrow slots
	--ret.displayName =	_("LAU-92").." "..missilename
    ret.displayName =	missilename
	declare_loadout(ret)
end

local function f14_belly_aim_7(clsid, missilename, wstype, mass)
	local ret = {
        category			=	CAT_AIR_TO_AIR,
        CLSID				=	clsid,
        Picture				=	"aim7_r.png",
        Count			    =	1,
        Weight			    =	mass,
        Weight_Empty		=	0,
        attribute		    =   wstype, --{4,	4,	7,	21},
        Cx_pil				=	(2.21 / 4096.0),--0.001959765625,
        -- AKO this value is almost 4x higher than 2.21/4096!
        -- note: cannot reduce belly AIM7 drag here without affecting missile flyout performance
        Elements			=
        {
            {	ShapeName	=	"HB_F14_EXT_AIM-7"}
		}-- end of Elements
	}
    -- actually LAU-92 adapter, the LAU-92 is internal to the adapter and also internal in the F-14 belly sparrow slots
	--ret.displayName =	_("LAU-92").." "..missilename
    ret.displayName =	missilename

	declare_loadout(ret)
end

f14_shoulder_aim_7("{SHOULDER AIM-7M}", "AIM-7M", {4, 4,  7,  21}, 231)
f14_belly_aim_7("{BELLY AIM-7M}", "AIM-7M", {4, 4,  7,  21}, 231)
f14_shoulder_aim_7("{SHOULDER AIM-7E}", "AIM-7E", "weapons.missiles.AIM-7E", 206.4)
f14_belly_aim_7("{BELLY AIM-7E}", "AIM-7E", "weapons.missiles.AIM-7E", 206.4)
f14_shoulder_aim_7("{SHOULDER AIM-7F}", "AIM-7F", "weapons.missiles.AIM-7F", 231)
f14_belly_aim_7("{BELLY AIM-7F}", "AIM-7F", "weapons.missiles.AIM-7F", 231)
f14_shoulder_aim_7("{SHOULDER AIM-7MH}", "AIM-7MH", "weapons.missiles.AIM-7MH", 231)
f14_belly_aim_7("{BELLY AIM-7MH}", "AIM-7MH", "weapons.missiles.AIM-7MH", 231)
f14_shoulder_aim_7("{SHOULDER AIM-7P}", "AIM-7P", "weapons.missiles.AIM-7P", 231)
f14_belly_aim_7("{BELLY AIM-7P}", "AIM-7P", "weapons.missiles.AIM-7P", 231)

----- fuel tanks
local GALLON_TO_KG = 3.785 * 0.8
declare_loadout(
{
    category		= CAT_FUEL_TANKS,
    CLSID			= "{F14-300gal-empty}",
    attribute		=  {wsType_Air,wsType_Free_Fall,wsType_FuelTank,WSTYPE_PLACEHOLDER},
    Picture	=	"PTB.png",
    Weight_Empty	= 50,
    Weight			= 70, --20 eunusable or something
    Capacity = 300*GALLON_TO_KG,
    --attribute	=	{1,	3,	43,	12},
    shape_table_data =
    {
        {
            name	= "HB_F14_EXT_DROPTANK_EMPTY";
            file	= "HB_F14_EXT_DROPTANK";
            life	= 1;
            fire	= { 0, 1};
            username	= "Fuel tank 300 gal";
            index	= WSTYPE_PLACEHOLDER;
        },
    },
    Elements	=
    {
        [1]	=
        {
            Position	=	{0,	0,	0},
            ShapeName	=	"HB_F14_EXT_DROPTANK_EMPTY",
        },
    }, -- end of Elements
    displayName	=	_("Fuel tank 300 gal (empty)"),
    Cx_pil = 0.0011,
})

declare_loadout(
{
    category		= CAT_FUEL_TANKS,
    CLSID			= "{F14-300gal}",
    attribute		=  {wsType_Air,wsType_Free_Fall,wsType_FuelTank,WSTYPE_PLACEHOLDER},
    Picture	=	"PTB.png",
    Weight_Empty	= 50,
    Weight			= 50 + 300 * GALLON_TO_KG,
    Capacity = 300*GALLON_TO_KG,
    --attribute	=	{1,	3,	43,	12},
    shape_table_data =
    {
        {
            name	= "HB_F14_EXT_DROPTANK";
            file	= "HB_F14_EXT_DROPTANK";
            life	= 1;
            fire	= { 0, 1};
            username	= "Fuel tank 300 gal";
            index	= WSTYPE_PLACEHOLDER;
        },
    },
    Elements	=
    {
        [1]	=
        {
            Position	=	{0,	0,	0},
            ShapeName	=	"HB_F14_EXT_DROPTANK",
        },
    }, -- end of Elements
    displayName	=	_("Fuel tank 300 gal"),
    Cx_pil = 0.0011,
})


-- LANTIRN
declare_loadout(
{
    category		= CAT_PODS,
    CLSID			= "{F14-LANTIRN-TP}",
    attribute		= {wsType_Weapon, wsType_GContainer, wsType_Control_Cont, WSTYPE_PLACEHOLDER},
    Picture	=	"LantirnTP.png",
    Weight			= 342,
    shape_table_data =
    {
        {
            name	= "HB_F14_EXT_LANTIRN_PYLON";
            --file	= "HB_F14_EXT_LANTIRN_PYLON";
            life	= 1;
            fire	= { 0, 1};
            username	= "HB_F14_EXT_LANTIRN_PYLON";
            index	= WSTYPE_PLACEHOLDER;
        },
    },
    Elements	=
    {
    }, -- end of Elements
	Sensors	 = 
	{
		OPTIC  = {"LANTIRN AAQ-14 FLIR"}
	},
    displayName	=	_("LANTIRN Targeting Pod"),
    Cx_pil = 0.002,
	laserRanger = true,
    laserDesignator = true,
})

-- SPECIAL
--[[
-- failed experiment

declare_loadout(
{
    category		= CAT_SERVICE,
    CLSID			= "{F14-CLEAN-RAIL}",
    Picture			=	"Weaponx.png",
    PictureBlendColor = { r = 112/255,g = 140/255,b = 170/255,a = 1},
    Weight_Empty	=	0,
    Weight			=	0,
    Cx_pil			=	0,
    attribute		=	{0,0,0,0},
    displayName	=	_("Clean Phoenix Pallet"),
    Elements = { {} },
})
--]]

-- F14AAA-75:  TALD vehicles are loaded on improved Triple Ejector Racks (BRU-42)

-- CNU-188/A External Baggage Container is a modified fuel tank, hangs on BRU-32 (F14AAA-75 Fig 3-10)

-- BOMBS
--[[
Mk_81       = 30;  -- Mk-81
Mk_82       = 31;  -- Mk-82
Mk_83       = 32;  -- Mk-83
Mk_84       = 33;  -- Mk-84
GBU_10      = 36;  -- GBU-10
GBU_11      = 37;  -- GBU-11
GBU_12      = 38;  -- GBU-12
GBU_16      = 39;  -- GBU-16

" The (BRU-42) TER provides
vertical separation from the fuselage at stations 3
and 6 for LAU-10/A rocket launchers and at stations
4 and 5 for SUU-44A flare dispensers"

           station 1  2  3  4  5  6  7  8
           ------------------------------
rockets LAU10/A:   2     2        1     2
mk-81 (lo&hi):     2     4  3  3  4     2
mk-82 (lo&hi):     2     4  3  3  4     2
mk-83 (lo):        1     3  1  1  3     1
mk-84 (lo):              1  1  1  1

MAK-79 clamps directly on the sides of the rails can be used instead of TER to mount
multiple bombs on each rail. 2 clamps can be connected to each side of the rail (4 total),
in one of two positions each (8 positions total)
--]]

declare_loadout(
{
    category = CAT_BOMBS,
    CLSID	=	"{BRU-32 MK-84}",
    Picture	=	"mk84.png",
    displayName	=	_("Mk-84"),
    Weight_Empty = 57.38,   -- 100lbs+26.5lbs
    Weight	= 57.38 + 894, -- see db_weapons_data.lua
    --wsTypeOfWeapon	=	{4,	5,	9,	33},
    wsTypeOfWeapon	= {wsType_Weapon, wsType_Bomb, wsType_Bomb_A, Mk_84},
    attribute      = {wsType_Weapon,wsType_Bomb,wsType_Container,WSTYPE_PLACEHOLDER},
    Count = 1,
    Cx_pil = drag_index_to_Cx(10), -- drag index 11 on sta 3/6, 9 on 4/5, averaged
    Cx_item = drag_index_to_Cx(8), -- BRU-32 + ADU-703 (index 2) stays after release
	settings = Get_Combined_GUISettings_Preset("MDRN_B_A_GPLD"),

    Elements	=
    {
        { ShapeName	= "HB_F14_EXT_BRU34" ,IsAdapter  =   true  },  -- combination ADU-703 & BRU-32
        {
            ShapeName	=	"MK-84",
            connector_name =  "WEP_BRU-34_MK84",
            --use_full_connector_position = true,
            DrawArgs	=
            {
                {19, 0.0}, -- fusing wire visible
                {56, 0.0}, -- fusing scheme
                {57, 1.0} -- gator skin
            }, -- end of DrawArgs
        },
    }, -- end of Elements
})

declare_loadout(
{
    category = CAT_BOMBS,
    CLSID	=	"{BRU-32 MK-83}",
    Picture	=	"mk83.png",
    displayName	=	_("Mk-83"),
    Weight_Empty = 57.38,   -- 100lbs+26.5lbs
    Weight	= 57.38 + 447,  -- see db_weapons_data.lua
    --wsTypeOfWeapon	=	{4,	5,	9,	32},
    wsTypeOfWeapon	= {wsType_Weapon, wsType_Bomb, wsType_Bomb_A, Mk_83},
    attribute      = {wsType_Weapon,wsType_Bomb,wsType_Container,WSTYPE_PLACEHOLDER},
    Count = 1,
    Cx_pil = drag_index_to_Cx(7), -- est. (Mk-84 = 10)
    Cx_item = drag_index_to_Cx(5),
	settings = Get_Combined_GUISettings_Preset("MDRN_B_A_GPLD"),

    Elements	=
    {
        { ShapeName	= "HB_F14_EXT_BRU34" ,IsAdapter  =   true  },  -- combination ADU-703 & BRU-32
        {
            ShapeName	=	"MK-83",
            connector_name =  "WEP_BRU-34_MK84",
            --use_full_connector_position = true,
            DrawArgs	=
            {
                {19, 0.0}, -- fusing wire visible
                {56, 0.0}, -- fusing scheme
                {57, 0.12} -- gator skin
            }, -- end of DrawArgs
        },
    }, -- end of Elements
})

declare_loadout(
{
    category = CAT_BOMBS,
    CLSID	=	"{BRU-32 MK-83AIR}",
    Picture	=	"mk83.png",
    displayName	=	_("Mk-83 AIR"),
    Weight_Empty = 57.38,   -- 100lbs+26.5lbs
    Weight	= 57.38 + 476,  -- Mk_83AIR is 476.3kg, see common_bombs.lua
    wsTypeOfWeapon	= "weapons.bombs.Mk_83AIR",
    attribute      = {wsType_Weapon,wsType_Bomb,wsType_Container,WSTYPE_PLACEHOLDER},
    Count = 1,
    Cx_pil = drag_index_to_Cx(7), -- est. (Mk-84 = 10)
    Cx_item = drag_index_to_Cx(5),
	settings = Get_Combined_GUISettings_Preset("MDRN_B_A_GPHD"),

    Elements	=
    {
        { ShapeName	= "HB_F14_EXT_BRU34" ,IsAdapter  =   true  },  -- combination ADU-703 & BRU-32
        {
            ShapeName	=	"Mk_83AIR",
            connector_name =  "WEP_BRU-34_MK84",
            --use_full_connector_position = true,
            DrawArgs	=
            {
                {19, 0.0}, -- fusing wire visible
                {56, 0.0}, -- fusing scheme
                {57, 0.12} -- gator skin
            }, -- end of DrawArgs
        },
    }, -- end of Elements
})

declare_loadout(
{
    category = CAT_BOMBS,
    CLSID	=	"{BRU-32 BDU-45B}",
    Picture	=	"mk82.png",
    displayName	=	_("BDU-45B"),
    Weight_Empty = 57.38,
    Weight	= 57.38 + 241,
    --wsTypeOfWeapon	=	{4,	5,	9,	31},
    --wsTypeOfWeapon	= {wsType_Weapon, wsType_Bomb, wsType_Bomb_A, BDU_45B},
    wsTypeOfWeapon	= "weapons.bombs.BDU_45B",
    attribute      = {wsType_Weapon,wsType_Bomb,wsType_Container,WSTYPE_PLACEHOLDER},
    Count = 1,
    Cx_pil = drag_index_to_Cx(6), -- est., as Mk-82
    Cx_item = drag_index_to_Cx(4),
	settings = Get_Fuze_GUISettings_Preset("MDRN_B_A_TPLD"),

    Elements	=
    {
        { ShapeName	= "HB_F14_EXT_BRU34" ,IsAdapter  =   true  },  -- combination ADU-703 & BRU-32
        {
            ShapeName	=	"BDU_45B",
            connector_name =  "WEP_BRU-34_MK82",
            --use_full_connector_position = true,
            DrawArgs	=
            {
                {19, 0.0}, -- fusing wire visible
                {56, 0.0}, -- fusing scheme
                {57, 0.12} -- gator skin
            }, -- end of DrawArgs
        },
    }, -- end of Elements
})

declare_loadout(
{
    category = CAT_BOMBS,
    CLSID	=	"{BRU-32 BDU-45}",
    Picture	=	"mk82AIR.png",
    displayName	=	_("BDU-45"),
    Weight_Empty = 57.38,
    Weight	= 57.38 + 241,
    --wsTypeOfWeapon	=	{4,	5,	9,	31},
    --wsTypeOfWeapon	= {wsType_Weapon, wsType_Bomb, wsType_Bomb_A, BDU_45},
    wsTypeOfWeapon	= "weapons.bombs.BDU_45",
    attribute      = {wsType_Weapon,wsType_Bomb,wsType_Container,WSTYPE_PLACEHOLDER},
    Count = 1,
    Cx_pil = drag_index_to_Cx(7), -- est., as Mk-82 Snakeye
    Cx_item = drag_index_to_Cx(5),
	settings = Get_Fuze_GUISettings_Preset("MDRN_B_A_TPLD"),

    Elements	=
    {
        { ShapeName	= "HB_F14_EXT_BRU34" ,IsAdapter  =   true  },  -- combination ADU-703 & BRU-32
        {
            ShapeName	=	"mk-82_snakeye_inert",
            connector_name =  "WEP_BRU-34_MK82",
            --use_full_connector_position = true,
            DrawArgs	=
            {
                {19, 0.0}, -- fusing wire visible
                {56, 0.0}, -- fusing scheme
                {57, 0.12} -- gator skin
            }, -- end of DrawArgs
        },
    }, -- end of Elements
})

declare_loadout(
{
    category = CAT_BOMBS,
    CLSID	=	"{BRU-32 MK-82}",
    Picture	=	"mk82.png",
    displayName	=	_("Mk-82"),
    Weight_Empty = 57.38,   -- 100lbs+26.5lbs
    Weight	= 57.38 + 241,  -- see db_weapons_data.lua
    --wsTypeOfWeapon	=	{4,	5,	9,	31},
    wsTypeOfWeapon	= {wsType_Weapon, wsType_Bomb, wsType_Bomb_A, Mk_82},
    attribute      = {wsType_Weapon,wsType_Bomb,wsType_Container,WSTYPE_PLACEHOLDER},
    Count = 1,
    Cx_pil = drag_index_to_Cx(6), -- est. (Mk-84 = 10)
    Cx_item = drag_index_to_Cx(4),
	settings = Get_Combined_GUISettings_Preset("MDRN_B_A_GPLD"),
    Elements	=
    {
        { ShapeName	= "HB_F14_EXT_BRU34" ,IsAdapter  =   true  },  -- combination ADU-703 & BRU-32
        {
            ShapeName	=	"MK-82",
            connector_name =  "WEP_BRU-34_MK82",
            --use_full_connector_position = true,
            DrawArgs	=
            {
                {19, 0.0}, -- fusing wire visible
                {56, 0.0}, -- fusing scheme
                {57, 0.12} -- gator skin
            }, -- end of DrawArgs
        },
    }, -- end of Elements
})

declare_loadout(
{
    category = CAT_BOMBS,
    CLSID	=	"{BRU-32 MK-82AIR}",
    Picture	=	"mk82AIR.png",
    displayName	=	_("Mk-82AIR"),
    Weight_Empty = 57.38,   -- 100lbs+26.5lbs
    Weight	= 57.38 + 241,  -- see db_weapons_data.lua
    --wsTypeOfWeapon	=	{4,	5,	9,	75},
    wsTypeOfWeapon	= {wsType_Weapon, wsType_Bomb, wsType_Bomb_A, MK_82AIR},
    attribute      = {wsType_Weapon,wsType_Bomb,wsType_Container,WSTYPE_PLACEHOLDER},
    Count = 1,
    Cx_pil = drag_index_to_Cx(7), -- est. (Mk-82 = 6 + retarder)
    Cx_item = drag_index_to_Cx(5),
	settings = Get_Combined_GUISettings_Preset("MDRN_B_A_GPHD"),

    Elements	=
    {
        { ShapeName	= "HB_F14_EXT_BRU34" ,IsAdapter  =   true  },  -- combination ADU-703 & BRU-32
        {
            ShapeName	=	"Mk-82AIR",
            connector_name =  "WEP_BRU-34_MK82",
            --use_full_connector_position = true,
            DrawArgs	=
            {
                {19, 0.0}, -- fusing wire visible
                {56, 0.0}, -- fusing scheme
                {57, 0.12} -- gator skin
            }, -- end of DrawArgs
        },
    }, -- end of Elements
})

declare_loadout(
{
    category = CAT_BOMBS,
    CLSID	=	"{BRU-32 MK-82SE}",
    Picture	=	"mk82AIR.png",
    displayName	=	_("Mk-82 SnakeEye"),
    Weight_Empty = 57.38,   -- 100lbs+26.5lbs
    Weight	= 57.38 + 241,  -- see db_weapons_data.lua
    --wsTypeOfWeapon	=	{4,	5,	9,	75},
    wsTypeOfWeapon	= {wsType_Weapon, wsType_Bomb, wsType_Bomb_A, MK_82SNAKEYE},
    attribute      = {wsType_Weapon,wsType_Bomb,wsType_Container,WSTYPE_PLACEHOLDER},
    Count = 1,
    Cx_pil = drag_index_to_Cx(7), -- est. (Mk-82 = 6 + retarder)
    Cx_item = drag_index_to_Cx(5),
	settings = Get_Combined_GUISettings_Preset("MDRN_B_A_GPHD"),

    Elements	=
    {
        { ShapeName	= "HB_F14_EXT_BRU34" ,IsAdapter  =   true  },  -- combination ADU-703 & BRU-32
        {
            ShapeName	=	"MK-82_Snakeye",
            connector_name =  "WEP_BRU-34_MK82",
            --use_full_connector_position = true,
            DrawArgs	=
            {
                {19, 0.0}, -- fusing wire visible
                {56, 0.0}, -- fusing scheme
                {57, 0.12} -- gator skin
            }, -- end of DrawArgs
        },
    }, -- end of Elements
})

declare_loadout(
{
    category = CAT_BOMBS,
    CLSID	=	"{BRU-32 MK-20}",
    Picture	=	"Mk20.png",
    displayName	=	_("Mk-20"),
    Weight_Empty = 57.38,   -- 100lbs+26.5lbs
    Weight	= 57.38 + 222,  -- see db_weapons_data.lua
    --wsTypeOfWeapon	=	{4,	5,	9,	75},
    wsTypeOfWeapon	= {wsType_Weapon, wsType_Bomb, wsType_Bomb_Cluster, ROCKEYE},
    attribute      = {wsType_Weapon,wsType_Bomb,wsType_Container,WSTYPE_PLACEHOLDER},
    Count = 1,
    Cx_pil = drag_index_to_Cx(8), -- est. (Mk-84 = 10)
    Cx_item = drag_index_to_Cx(6),
	settings = Get_Fuze_GUISettings_Preset("MDRN_CC_A_Mk20"),

    Elements	=
    {
        { ShapeName	= "HB_F14_EXT_BRU34" ,IsAdapter  =   true  },  -- combination ADU-703 & BRU-32
        {
            ShapeName	=	"ROCKEYE",
            connector_name =  "WEP_BRU-34_MK82",
            --use_full_connector_position = true,
            DrawArgs	=
            {
                {19, 0.0}, -- fusing wire visible
                {56, 0.0}, -- fusing scheme
                {57, 0.12} -- gator skin
            }, -- end of DrawArgs
        },
    }, -- end of Elements
})

declare_loadout(
{
    category = CAT_BOMBS,
    CLSID	=	"{BRU-32 CBU-99}",
    Picture	=	"Mk20.png",
    displayName	=	_("CBU-99"),
    Weight_Empty = 57.38,   -- 100lbs+26.5lbs
    Weight	= 57.38 + 222,  -- see db_weapons_data.lua, cluster_bombs.lua
    wsTypeOfWeapon	=	"weapons.bombs.CBU_99",
    attribute      = {wsType_Weapon,wsType_Bomb,wsType_Container,WSTYPE_PLACEHOLDER},
    Count = 1,
    Cx_pil = drag_index_to_Cx(8), -- est. (Mk-84 = 10)
    Cx_item = drag_index_to_Cx(6),
	settings = Get_Fuze_GUISettings_Preset("MDRN_CC_A_CBU199"),

    Elements	=
    {
        { ShapeName	= "HB_F14_EXT_BRU34" ,IsAdapter  =   true  },  -- combination ADU-703 & BRU-32
        {
            ShapeName	=	"CBU_99",
            connector_name =  "WEP_BRU-34_MK82",
            --use_full_connector_position = true,
            DrawArgs	=
            {
                {19, 0.0}, -- fusing wire visible
                {56, 0.0}, -- fusing scheme
                {57, 0.12} -- gator skin
            }, -- end of DrawArgs
        },
    }, -- end of Elements
})

declare_loadout(
{
    category = CAT_BOMBS,
    CLSID	=	"{BRU-32 GBU-10}",
    Picture	=	"GBU10.png",
    displayName	=	_("GBU-10"),
    Weight_Empty = 57.38,   -- 100lbs+26.5lbs
    Weight	= 57.38 + 940,  -- 940kg from wikipedia, db_weapons_data.lua says 1162 though
    wsTypeOfWeapon	= {wsType_Weapon, wsType_Bomb, wsType_Bomb_Guided, GBU_10},
    attribute      = {wsType_Weapon,wsType_Bomb,wsType_Container,WSTYPE_PLACEHOLDER},
    Count = 1,
    Cx_pil = drag_index_to_Cx(15), -- drag index 16 on sta 3/6, est. 14 on 4/5, averaged
    Cx_item = drag_index_to_Cx(13), -- BRU-32 + ADU-703 (index 2) stays after release
	settings = Get_Combined_GUISettings_Preset("Paveway_II"),

    Elements	=
    {
        { ShapeName	= "HB_F14_EXT_BRU34" ,IsAdapter  =   true  },  -- combination ADU-703 & BRU-32
        {
            ShapeName	=	"GBU-10",
            connector_name =  "WEP_BRU-34_MK84",
            --use_full_connector_position = true,
        },
    }, -- end of Elements
})

declare_loadout(
{
    category = CAT_BOMBS,
    CLSID	=	"{BRU-32 GBU-12}",
    Picture	=	"GBU12.png",
    displayName	=	_("GBU-12"),
    Weight_Empty = 57.38,   -- 100lbs+26.5lbs
    Weight	= 57.38 + 275,  -- see db_weapons_data.lua
    wsTypeOfWeapon	= {wsType_Weapon, wsType_Bomb, wsType_Bomb_Guided, GBU_12},
    attribute      = {wsType_Weapon,wsType_Bomb,wsType_Container,WSTYPE_PLACEHOLDER},
    Count = 1,
    Cx_pil = drag_index_to_Cx(8), -- est. (Mk-82 = 6 + Paveway II kit)
    Cx_item = drag_index_to_Cx(6),
	settings = Get_Combined_GUISettings_Preset("Paveway_II"),

    Elements	=
    {
        { ShapeName	= "HB_F14_EXT_BRU34" ,IsAdapter  =   true  },  -- combination ADU-703 & BRU-32
        {
            ShapeName	=	"GBU-12",
            connector_name =  "WEP_BRU-34_MK82",
            --use_full_connector_position = true,
        },
    }, -- end of Elements
})

declare_loadout(
{
    category = CAT_BOMBS,
    CLSID	=	"{BRU-32 GBU-16}",
    Picture	=	"GBU16.png",
    displayName	=	_("GBU-16"),
    Weight_Empty = 57.38,   -- 100lbs+26.5lbs
    Weight	= 57.38 + 564,  -- see db_weapons_data.lua
    wsTypeOfWeapon	= {wsType_Weapon, wsType_Bomb, wsType_Bomb_Guided, GBU_16},
    attribute      = {wsType_Weapon,wsType_Bomb,wsType_Container,WSTYPE_PLACEHOLDER},
    Count = 1,
    Cx_pil = drag_index_to_Cx(9), -- est. (Mk-83 = 7 + Paveway II kit)
    Cx_item = drag_index_to_Cx(7),
	settings = Get_Combined_GUISettings_Preset("Paveway_II"),

    Elements	=
    {
        { ShapeName	= "HB_F14_EXT_BRU34" ,IsAdapter  =   true  },  -- combination ADU-703 & BRU-32
        {
            ShapeName	=	"GBU-16",
            connector_name =  "WEP_BRU-34_MK84",
            --use_full_connector_position = true,
        },
    }, -- end of Elements
})

declare_loadout(
{
    category = CAT_BOMBS,
    CLSID	=	"{BRU-32 GBU-24}",
    Picture	=	"GBU27.png", -- TODO: need GBU24.png ?
    displayName	=	_("GBU-24"),
    Weight_Empty = 57.38,   -- 100lbs+26.5lbs
    Weight	= 57.38 + 1050,  -- 1050kg from wikipedia, 900 from db_weapons_data.lua though
    wsTypeOfWeapon	= {wsType_Weapon, wsType_Bomb, wsType_Bomb_Guided, GBU_24},
    attribute      = {wsType_Weapon,wsType_Bomb,wsType_Container,WSTYPE_PLACEHOLDER},
    Count = 1,
    Cx_pil = drag_index_to_Cx(16), -- est., Paveway III wings (>= GBU-10 at 15)
    Cx_item = drag_index_to_Cx(14),
	settings = Get_Combined_GUISettings_Preset("Paveway_III_HTP_USN"),

    Elements	=
    {
        { ShapeName	= "HB_F14_EXT_BRU34" ,IsAdapter  =   true  },  -- combination ADU-703 & BRU-32
        {
            ShapeName	=	"GBU-24",
            connector_name =  "WEP_BRU-34_MK84",
            --use_full_connector_position = true,
        },
    }, -- end of Elements
})

-- ============================================================================
-- GBU-24E/B Enhanced Paveway III (GPS + SAL dual-mode) for the F-14B(U).
-- ============================================================================
local GBU_24E =
{
    category        = CAT_BOMBS,
    wsTypeOfWeapon    = {wsType_Weapon, wsType_Bomb, wsType_Bomb_Guided, WSTYPE_PLACEHOLDER},
    type    = 4,
    mass    = 934.0,        -- unguided ballistic-preview mass (BLU-109 body), keep from 24
    hMin    = 1000.0,
    hMax    = 40000.0,
    Cx      = 0.00051,
    VyHold  = -100.0,
    Ag      = -2.0,

    name            = "GBU_24E",
    model            = "GBU-24",                          -- reuse 24 model
    user_name        = _("GBU-24E/B Enhanced Paveway III"),
    display_name_short = "GBU-24E",
    scheme            = "bomb_jdam_laser",                 -- the real dual-mode switch
    class_name        = "wAmmunitionLaserHoming",          -- same class as both 24 and 54

    Reflection        = 0.035,

    shape_table_data =
    {
        {
            name        = "GBU_24E",
            file        = "GBU-24",
            life        = 1,
            fire        = {0, 1},
            username    = _("GBU-24E/B Enhanced Paveway III"),
            index        = WSTYPE_PLACEHOLDER,
        },
    },

    -- GPS/INS "seeker" (accuracy model, NOT an optical seeker) -- from 54 pattern
    seeker = {
        CEP                        = 5.0,
        coalition                = 2,
        coalition_rnd_coeff        = 5.0,
    },

    -- SAL terminal seeker -- this is the 24's original seeker, relocated
    laser_seeker = {
        delay                = 6.5,
        FOV                    = math.rad(90),
        max_seeker_range    = 22500,
        max_dist_to_emitter    = 49000,
    },

    fm =
    {
        ideal_fins        = 1,
        mass            = 1087.0,
        wind_time        = 1000.0,
        wind_sigma        = 0,
        A                = 0.025,
        maxAoa            = math.rad(25),
        finsTau            = 0.1,
        dCydA            = {0.4, 0.22},
        caliber            = 0.457,
        cx_coeff        = {1.037, 0.91, 0.9, 0.382, 1.34},
        table_scale        = 0.2,
        Cx0                = {0.319, 0.319, 0.319, 0.319, 0.36, 1, 1.122, 1.1, 1.04, 0.95, 0.85}, -- cfd
        L               = 4.368,
        I                = 1 / 12 * 934.0 * 4.368 * 4.368,
        Sm                = 0.152,
        Sw                = 0.152,
        Ma                = 0.85,
        Mw                = 4.55,
        Ma_x            = 0.9,
        Ma_z            = 0.5,
        Mw_x            = 2.0,
        model_roll         = math.rad(45),
        draw_fins_conv    = {math.rad(90), 2.86, 2.86},
    },


    autopilot = {
        delay                = 1.0,                  -- JDAM-class (GBU-31); the 24 used 2.0
        op_time                = 9000,                 -- effectively unlimited, like all JDAMs (GPS toss)
        Tf                    = 0.05,                 -- JDAM filter time
        Knav                = 3.0,
        Kd                    = 890.0,                -- ~half GBU-31's 890: 24 is softer & ~2.3x lower bandwidth
        Ka                    = 12.0,                  -- ~half GBU-31's 12.0; Kd/Ka ratio held (sets damping)
        Tc                    = 0.1,
        Kx                    = 0.4,                  -- GBU-31 2000lb-class
        Krx                    = 4.0,
        gload_limit            = 3.0,                  -- GBU-31 value;
        fins_limit            = math.rad(35),         -- 24 airframe (Paveway fins); GBU-31 uses rad(35)
        fins_limit_x        = math.rad(10),         -- 24 airframe
        null_roll            = math.rad(45),         -- 24 orientation
        KD0                    = 0.07 / 1087,         -- Sw/mass  (cf. GBU-31 V3: 0.1/961)
        KDI                    = 0.6 * 1087 / 0.5,     -- 2000lb-class denom 0.5 (laser-500 uses 0.3)
        KLM                    = 1.3 * 0.152 / 1087,   -- 2000lb-class coeff 1.3 (laser-500 uses 0.7)
    },

    targeting_data =
    {
        char_time        = 20.33,
    },

    SAD = { first_dev_index = 1, },
    ED  = { first_dev_index = 1, },

    warhead = predefined_warhead("BLU_109"),

    -- Launch-envelope / TOF grids: keep the 24's (tuned to its airframe).
    LaunchDistData =
    {
        15,        10,

                100,    150,    200,    250,    300,    350,    400,    450,    500,    550,
        1000,    0,        0,        0,        6400,    8750,    10800,    12300,    13200,    14050,    15300,
        2000,    2750,    4500,    6600,    9100,    11750,    14100,    15750,    16600,    17450,    18950,
        3000,    3850,    5800,    8550,    11450,    14450,    17000,    18650,    19500,    20700,    22150,
        4000,    5050,    7300,    10200,    13550,    16900,    19700,    21350,    22200,    23750,    25700,
        5000,    6400,    9200,    12100,    15400,    19000,    21800,    23700,    25100,    26300,    27600,
        6000,    8300,    11000,    13800,    17500,    21300,    24000,    25200,    26400,    27800,    29100,
        7000,    10200,    12800,    15600,    19400,    23300,    25300,    26500,    27800,    29000,    30600,
        8000,    11900,    14600,    17400,    21200,    24800,    26400,    27600,    28900,    30300,    31900,
        9000,    13400,    16400,    19200,    23200,    25800,    27200,    28600,    29800,    31400,    33200,
        10000,    15200,    18000,    21200,    24600,    26600,    28000,    29200,    30800,    32600,    34800,
        11000,    16800,    19800,    23000,    25200,    27200,    28600,    30000,    31800,    34000,    36200,
        12000,    18500,    20500,    23500,    25500,    27500,    29000,    30500,    32500,    34500,    37000,
        13000,    19500,    21500,    24000,    26000,    28000,    29500,    31500,    33500,    36000,    38500,
        14000,    20000,    22500,    24500,    26500,    29000,    30500,    32000,    34500,    37500,    40000,
        15000,    20500,    22500,    25000,    27500,    29500,    31000,    33000,    35500,    38500,    41000,
    },

    MinLaunchDistData =
    {
        15,        10,

                100,    150,    200,    250,    300,    350,    400,    450,    500,    550,
        1000,    0,        0,        0,        5050,    5450,    5900,    6200,    7500,    7850,    8300,
        2000,    1850,    3550,    4600,    5300,    5900,    6400,    7450,    7850,    8200,    8700,
        3000,    2750,    3800,    4550,    5300,    5900,    6500,    7750,    8050,    8450,    8900,
        4000,    2850,    3600,    4400,    5250,    6000,    6600,    7100,    7600,    8550,    9000,
        5000,    1800,    3100,    4300,    5400,    6400,    7200,    8000,    8900,    9200,    9500,
        6000,    1600,    3000,    4300,    5800,    7000,    8000,    8900,    9600,    10000,    10400,
        7000,    1400,    2800,    4500,    6100,    7600,    8600,    9600,    10400,    10800,    11300,
        8000,    1500,    2800,    4600,    6300,    7900,    9100,    10200,    11100,    11500,    12000,
        9000,    1600,    2600,    4600,    6600,    8200,    9400,    10600,    11600,    12400,    12800,
        10000,    1600,    2600,    4800,    6800,    8400,    9800,    10800,    12200,    13200,    13600,
        11000,    1600,    2600,    4800,    6800,    8600,    10000,    11200,    12800,    13800,    14400,
        12000,    1500,    2000,    4500,    6500,    8500,    10000,    11500,    13500,    14500,    15000,
        13000,    1500,    2500,    5000,    7000,    9000,    10500,    12500,    14000,    15500,    16000,
        14000,    1500,    2000,    5000,    7500,    9500,    11000,    12500,    14500,    16000,    16500,
        15000,    1500,    2000,    5000,    7500,    9500,    11500,    13000,    15000,    16500,    17500,
    },

    AspectDistData =
    {
        10,        10,

                100,    150,    200,    250,    300,    350,    400,    450,    500,    550,
        1000,    0,        0,        0,        4,        13,        16,        18,        19,        20,        23,
        2000,    4,        5,        10,        17,        21,        25,        26,        27,        28,        30,
        3000,    7,        10,        17,        23,        29,        30,        30,        30,        30,        30,
        4000,    11,        15,        22,        29,        30,        30,        30,        30,        30,        30,
        5000,    17,        19,        24,        30,        30,        30,        30,        30,        30,        30,
        6000,    20,        24,        29,        30,        30,        30,        30,        30,        30,        30,
        7000,    23,        29,        30,        30,        30,        30,        30,        30,        30,        30,
        8000,    27,        30,        30,        30,        30,        30,        30,        30,        30,        30,
        9000,    30,        30,        30,        30,        30,        30,        30,        30,        30,        30,
        10000,    30,        30,        30,        30,        30,        30,        30,        30,        30,        30,
    },

    MaxTOF =
    {
        15,        10,

                100,    150,    200,    250,    300,    350,    400,    450,    500,    550,
        1000,    0,        0,        0,        30.3,    36.6,    41,        44.1,    46.2,    47.9,    49.6,
        2000,    26.3,    32.6,    37.9,    44.1,    50.1,    54.8,    58.1,    59.9,    61,        62.9,
        3000,    34.3,    40.8,    49.8,    56,        62.1,    66.7,    69.6,    71.3,    72.8,    74.2,
        4000,    41.7,    49.4,    59.5,    66.5,    72.6,    77.5,    80.3,    81.4,    83.5,    87.3,
        5000,    48.4,    57.8,    65.6,    72.5,    80.2,    84.9,    89.3,    92.4,    91,        90.7,
        6000,    58.9,    67.1,    73.7,    82.2,    89.5,    92.7,    93.1,    94.1,    94.4,    93.6,
        7000,    69.1,    75.8,    82.7,    90.3,    96.6,    95.1,    96.4,    97.4,    96.3,    96.7,
        8000,    77.3,    83.9,    91.2,    97.7,    98.2,    97.4,    99.1,    99.6,    99.1,    98.6,
        9000,    83.4,    91.5,    98.1,    103.6,    99,        98.7,    101.8,    100.8,    100.6,    100.3,
        10000,    91.4,    96.9,    106,    102.4,    100.5,    100.8,    102.5,    102.8,    102.6,    103.6,
        11000,    97.5,    103.6,    108.1,    101.2,    101.7,    102.3,    103.9,    104.8,    105.5,    105.3,
        12000,    104,    102.4,    103.4,    100.2,    101.3,    102.1,    103.8,    104.6,    102.5,    103.2,
        13000,    105.7,    103.1,    102.5,    101.3,    102.1,    102.8,    106.9,    105.8,    105.3,    105.3,
        14000,    105.1,    105.9,    103.5,    102.8,    106.5,    106.6,    106.7,    106.5,    108.1,    107.4,
        15000,    106.1,    104.1,    105.3,    107.2,    107.7,    107.3,    109.1,    107.2,    108.1,    106.8,
    },

    MinTOF =
    {
        15,        10,

                100,    150,    200,    250,    300,    350,    400,    450,    500,    550,
        1000,    0,        0,        0,        22.7,    21,        20.3,    19.8,    23,        23.1,    22.6,
        2000,    22.4,    25.5,    25.7,    24.8,    23.9,    23.3,    24.5,    24.9,    24.9,    24,
        3000,    28.4,    29.1,    28.1,    27.3,    26.5,    25.9,    26.9,    27.1,    26.6,    25.6,
        4000,    32.3,    32.1,    31.4,    30.4,    29.4,    28.7,    28.5,    28.8,    28.5,    27.5,
        5000,    33.8,    33.1,    32.3,    31.9,    31.4,    31.2,    31.9,    33.1,    31.6,    30.3,
        6000,    37.7,    37.2,    36.3,    34.8,    34.4,    34.3,    35.3,    35.8,    34.3,    33.3,
        7000,    41.5,    41,        39.5,    38,        37.4,    37.3,    38.5,    38.5,    37.1,    36.2,
        8000,    43.9,    43.9,    42.5,    41.2,    40.1,    40.2,    41.6,    41.1,    39.8,    38.8,
        9000,    46.2,    47.1,    45.7,    43.9,    43,        42.9,    44.6,    43.5,    42.7,    41.5,
        10000,    48.8,    49.7,    48.1,    46.8,    46.1,    45.9,    47.3,    46,        45.4,    44,
        11000,    51.3,    52.2,    50.9,    49.9,    49.3,    49.6,    49.9,    48.5,    47.7,    46.3,
        12000,    53.9,    56.1,    54,        53.4,    52.5,    52.9,    52.4,    51.1,    50,        48.2,
        13000,    56.3,    57.4,    55.9,    55.3,    54.7,    55.2,    54.1,    53.5,    52.4,    50.2,
        14000,    58.7,    60.7,    58.5,    57.4,    57.1,    57.5,    57.1,    55.8,    54.2,    51.7,
        15000,    61.1,    63.2,    61.1,    60.2,    60,        59.6,    59.2,    57.9,    55.8,    53.5,
    },

    MidTOF =
    {
        15,        10,

                100,    150,    200,    250,    300,    350,    400,    450,    500,    550,
        1000,    0,        0,        0,        26.4,    28,        29.4,    30.4,    33.3,    34.1,    34.5,
        2000,    23.4,    28.5,    30.7,    32.6,    34.4,    35.9,    38.4,    39.4,    39.9,    40.3,
        3000,    30.9,    33.4,    35.4,    37.3,    39.2,    40.8,    43.5,    44.2,    44.8,    45,
        4000,    35.8,    37.5,    39.1,    41.4,    43.5,    45.2,    46.6,    47.6,    49.1,    50.1,
        5000,    36.2,    38.7,    41.3,    44.1,    47.1,    49.4,    52.1,    54.5,    53.7,    53,
        6000,    41,        42.8,    44.9,    48.6,    51.9,    54.4,    56.1,    57.3,    56.8,    55.9,
        7000,    45.6,    46.6,    48.9,    52.5,    56.2,    57.5,    59.5,    60.3,    59.3,    58.6,
        8000,    50.2,    50.6,    52.6,    56,        59.3,    60.3,    62.5,    62.8,    61.7,    60.5,
        9000,    54.2,    54.1,    56.1,    60.1,    61.7,    62.4,    65,        64.6,    64,        62.4,
        10000,    58.2,    57.7,    60.2,    63,        63.7,    64.8,    66.3,    66.7,    66,        64.4,
        11000,    61.6,    61.5,    63.5,    64.5,    65.6,    66.8,    68.2,    68.6,    67.8,    65.7,
        12000,    64.9,    62.7,    64.4,    65.1,    66.6,    68,        69.5,    70.1,    68,        65.8,
        13000,    67.3,    66.1,    66.7,    67.3,    68.7,    70,        72.1,    71.4,    69.7,    67,
        14000,    69.1,    68.2,    68.5,    69.4,    71.4,    72.2,    72.8,    72.1,    70.5,    67.6,
        15000,    71,        69.6,    70.4,    71.7,    73,        74,        74.5,    72.5,    70.7,    68.3,
    },
}

declare_weapon(GBU_24E)

declare_loadout(
{
    category = CAT_BOMBS,
    CLSID	=	"{BRU-32 GBU-24E}",
    Picture	=	"GBU27.png", -- TODO: need GBU24E.png ?
    displayName	=	_("GBU-24E/B Enhanced Paveway III - 2000lb GPS/Laser Guided Bomb"),
    Weight_Empty = 57.38,   -- 100lbs+26.5lbs
    Weight	= 57.38 + 1050,  -- same airframe as GBU-24
    wsTypeOfWeapon	= GBU_24E.wsTypeOfWeapon,
    attribute      = {wsType_Weapon,wsType_Bomb,wsType_Container,WSTYPE_PLACEHOLDER},
    Count = 1,
    Cx_pil = drag_index_to_Cx(16), -- est., as GBU-24
    Cx_item = drag_index_to_Cx(14),
	settings = Get_Combined_GUISettings_Preset("LJDAM"),  -- GPS targeting UI + laser-code entry

    Elements	=
    {
        { ShapeName	= "HB_F14_EXT_BRU34" ,IsAdapter  =   true  },  -- combination ADU-703 & BRU-32
        {
            ShapeName	=	"GBU-24",
            connector_name =  "WEP_BRU-34_MK84",
            --use_full_connector_position = true,
        },
    }, -- end of Elements
})

declare_loadout(
{
    category = CAT_BOMBS,
    CLSID	=	"{BRU-32 GBU-38}",
    Picture	=	"GBU38.png",
	displayName		= _("GBU-38(V)1/B - JDAM, 500lb GPS Guided Bomb"),
    Weight_Empty = 57.38,   -- 100lbs+26.5lbs
    Weight	= 57.38 + 241,  -- see jdam.lua
    wsTypeOfWeapon	= {wsType_Weapon, wsType_Bomb, wsType_Bomb_Guided, GBU_38},
    attribute      = {wsType_Weapon,wsType_Bomb,wsType_Container,WSTYPE_PLACEHOLDER},
    Count = 1,
    Cx_pil = drag_index_to_Cx(7), -- est. (Mk-82 = 6 + JDAM kit)
    Cx_item = drag_index_to_Cx(5),
	settings		= Get_Combined_GUISettings_Preset("MDRN_B_A_PGM_TWINWELL"),

    Elements	=
    {
        { ShapeName	= "HB_F14_EXT_BRU34" ,IsAdapter  =   true  },  -- combination ADU-703 & BRU-32
        {
            ShapeName	=	"GBU-38",
            connector_name =  "WEP_BRU-34_MK82",
            --use_full_connector_position = true,
        },
    }, -- end of Elements
})

declare_loadout(
{
    category = CAT_BOMBS,
    CLSID	=	"{BRU-32 GBU_31_V_2B}",
    Picture	=	"GBU31.png",
	displayName		= _("GBU-31(V)2/B - JDAM, 2000lb GPS Guided Bomb"),
    Weight_Empty = 57.38,   -- 100lbs+26.5lbs
    Weight	= 57.38 + 934,  -- see jdam.lua
    -- wsTypeOfWeapon    = {wsType_Weapon, wsType_Bomb, wsType_Bomb_Guided, GBU_31},
    wsTypeOfWeapon = "weapons.bombs.GBU_31_V_2B",
    attribute      = {wsType_Weapon,wsType_Bomb,wsType_Container,WSTYPE_PLACEHOLDER},
    Count = 1,
    Cx_pil = drag_index_to_Cx(12), -- est. (Mk-84 = 10 + JDAM kit, below GBU-10 = 15)
    Cx_item = drag_index_to_Cx(10),

	settings		= Get_Combined_GUISettings_Preset("MDRN_B_A_PGM_TWINWELL_USN"),

    Elements	=
    {
        { ShapeName	= "HB_F14_EXT_BRU34" ,IsAdapter  =   true  },  -- combination ADU-703 & BRU-32
        {
            ShapeName	=	"GBU-31",
            connector_name =  "WEP_BRU-34_MK84",
            --use_full_connector_position = true,
        },
    }, -- end of Elements
})

declare_loadout(
{
    category = CAT_BOMBS,
    CLSID	=	"{BRU-32 GBU_31_V_4B}",
    Picture	=	"GBU-31V3B.png",
	displayName		= _("GBU-31(V)4/B - JDAM, 2000lb GPS Guided Penetrator Bomb"),
    Weight_Empty = 57.38,   -- 100lbs+26.5lbs
    Weight	= 57.38 + 970,  -- see jdam.lua
    -- wsTypeOfWeapon    = {wsType_Weapon, wsType_Bomb, wsType_Bomb_Guided, 92},
    wsTypeOfWeapon = "weapons.bombs.GBU_31_V_4B",
    attribute      = {wsType_Weapon,wsType_Bomb,wsType_Container,WSTYPE_PLACEHOLDER},
    Count = 1,
    Cx_pil = drag_index_to_Cx(12), -- est., as GBU-31(V)2/B
    Cx_item = drag_index_to_Cx(10),
	settings		= Get_Combined_GUISettings_Preset("MDRN_B_A_PGM_HTP_USN"),

    Elements	=
    {
        { ShapeName	= "HB_F14_EXT_BRU34" ,IsAdapter  =   true  },  -- combination ADU-703 & BRU-32
        {
            ShapeName	=	"GBU31_V_3B_BLU109",
            connector_name =  "WEP_BRU-34_MK84",
            --use_full_connector_position = true,
        },
    }, -- end of Elements
})

local mk81_bomb = {
    category = CAT_BOMBS,
	level2 = wsType_Bomb,
    name = "Mk-81",
    payload_CLSID = "{90321C8E-7ED1-47D4-A160-E074D5ABD902}",
    mass = 118, -- db_weapons_data.lua
    wsType = {wsType_Weapon, wsType_Bomb, wsType_Bomb_A, Mk_81},
    Cx = 0.00018, -- bombs_data.lua
    ShapeName = "MK-81",
    picture = "FAB100.png", -- mk81.png?
	settings = Get_Combined_GUISettings_Preset("MDRN_B_A_GPLD")
}

local mk82_bomb = {
    category = CAT_BOMBS,
	level2 = wsType_Bomb,
    name = "Mk-82",
    payload_CLSID = "{BCE4E030-38E9-423E-98ED-24BE3DA87C32}",
    mass = 241, -- db_weapons_data.lua
    wsType = {wsType_Weapon, wsType_Bomb, wsType_Bomb_A, Mk_82},
    Cx = 0.00025, -- bombs_data.lua
    ShapeName = "MK-82",
    picture = "mk82.png",
	settings = Get_Combined_GUISettings_Preset("MDRN_B_A_GPLD")
}

local mk83_bomb = {
    category = CAT_BOMBS,
	level2 = wsType_Bomb,
    name = "Mk-83",
    payload_CLSID = "{7A44FF09-527C-4B7E-B42B-3F111CFE50FB}",
    mass = 447, -- db_weapons_data.lua
    wsType = {wsType_Weapon, wsType_Bomb, wsType_Bomb_A, Mk_83},
    Cx = 0.00035, -- bombs_data.lua
    ShapeName = "MK-83",
    picture = "mk83.png",
	settings = Get_Combined_GUISettings_Preset("MDRN_B_A_GPLD")
}

local mk83air_bomb = {
    category = CAT_BOMBS,
	level2 = wsType_Bomb,
    name = "Mk-83AIR",
    payload_CLSID = "{Mk_83AIR}",
    mass = 476, -- Mk_83AIR is 476.3kg, see common_bombs.lua
    wsType = "weapons.bombs.Mk_83AIR",
    Cx = 0.00035, -- bombs_data.lua
    ShapeName = "Mk_83AIR",
    picture = "mk82AIR.png",
	settings = Get_Combined_GUISettings_Preset("MDRN_B_A_GPHD")
}

local bdu33_bomb = {
    category = CAT_BOMBS,
	level2 = wsType_Bomb,
    name = "BDU-33",
    payload_CLSID	=	"{BDU-33}",
    mass	=	11, -- db_weapons_data
    wsType	=	{wsType_Weapon,	wsType_Bomb,	wsType_Bomb_A,	BDU_33},
    Cx = 0.00025, -- bombs_data.lua
    ShapeName = "BDU-33",
    picture	=	"bdu-33.png"
}

local bdu45_bomb = {
    category = CAT_BOMBS,
	level2 = wsType_Bomb,
    name = "BDU-45",
    payload_CLSID	=	"{BDU_45}",
    mass	=	232, -- common_bombs.lua
    wsType	=	"weapons.bombs.BDU_45",
    --wsType	=	{wsType_Weapon,	wsType_Bomb,	wsType_Bomb_A,	BDU_45},
    Cx = 0.00035, -- common_bombs.lua
    ShapeName = "mk-82_snakeye_inert",
    picture	=	"mk82AIR.png",
	settings = Get_Fuze_GUISettings_Preset("MDRN_B_A_TPLD")
}

local bdu45b_bomb = {
    category = CAT_BOMBS,
	level2 = wsType_Bomb,
    name = "BDU-45B",
    payload_CLSID	=	"{BDU_45B}",
    mass	=	232, -- common_bombs.lua
    wsType	=	"weapons.bombs.BDU_45B",
    --wsType	=	{wsType_Weapon,	wsType_Bomb,	wsType_Bomb_A,	BDU_45B},
    Cx = 0.00025, -- common_bombs.lua
    ShapeName = "BDU_45B",
    picture	=	"mk82.png",
	settings = Get_Fuze_GUISettings_Preset("MDRN_B_A_TPLD")
}

local mk82air_bomb = {
    category = CAT_BOMBS,
	level2 = wsType_Bomb,
    name = "Mk-82AIR",
    payload_CLSID	=	"{Mk82AIR}",
    mass	=	241, -- bombs_data.lua  (db_weapons_data.lua has 232...)
    wsType	=	{wsType_Weapon,	wsType_Bomb,	wsType_Bomb_A,	MK_82AIR},
    Cx = 0.00025, -- bombs_data.lua
    ShapeName	=	"Mk-82AIR",
    picture	=	"mk82AIR.png",
	settings = Get_Combined_GUISettings_Preset("MDRN_B_A_GPHD")
}

local mk82se_bomb = {
    category = CAT_BOMBS,
	level2 = wsType_Bomb,
    name = "Mk-82 SnakeEye",
    payload_CLSID	=	"{Mk82SNAKEYE}",
    mass	=	241, -- bombs_data.lua  (db_weapons_data.lua has 232...)
    wsType	=	{wsType_Weapon,	wsType_Bomb,	wsType_Bomb_A,	MK_82SNAKEYE},
    Cx = 0.00025, -- bombs_data.lua
    ShapeName	=	"MK-82_Snakeye",
    picture	=	"mk82AIR.png",
	settings = Get_Combined_GUISettings_Preset("MDRN_B_A_GPHD")
}

local mk20_bomb = {
    category = CAT_BOMBS,
	level2 = wsType_Bomb,
    name = "MK-20",
    payload_CLSID	=	"{ADD3FAE1-EBF6-4EF9-8EFC-B36B5DDF1E6B}",
    mass	=	222, -- bombs_data.lua
    wsType	=	{wsType_Weapon,	wsType_Bomb, wsType_Bomb_Cluster, ROCKEYE},
    Cx = 0.000413, -- cluster_bombs.lua
    ShapeName	=	"ROCKEYE",
    picture	=	"Mk20.png",
	settings = Get_Fuze_GUISettings_Preset("MDRN_CC_A_Mk20")
}

local cbu99_bomb = {
    category = CAT_BOMBS,
	level2 = wsType_Bomb,
    name = "CBU-99",
    payload_CLSID	=	"{CBU_99}",
    mass	=	222, -- cluster_bombs.lua
    --wsType	=	{wsType_Weapon,	wsType_Bomb, wsType_Bomb_Cluster, ROCKEYE},
    wsType	=	"weapons.bombs.CBU_99",

    Cx = 0.000413, -- cluster_bombs.lua
    ShapeName	=	"CBU_99",
    picture	=	"Mk20.png",
	settings = Get_Fuze_GUISettings_Preset("MDRN_CC_A_CBU199")
}


local adm_141a_tald =
{
	category		= CAT_MISSILES,
	level2 = wsType_Missile,
	name			= "ADM_141A",
    payload_CLSID = "{ADM_141A}",
	mass			= 180,
	wsType	= "weapons.missiles.ADM_141A",
	Cx			= 8.0/4096.0, --8 in tactical_decoys.lua
	picture			= "agm154.png"
}

phx_adapter_nested("{PHXBRU3242_2*MK81 RS}", bru_32_nested("{BRU3242_2*MK81 RS}", bru_42_3x_bomb("{BRU42_2*MK81 RS}", mk81_bomb, false, true, true) ) )
phx_adapter_nested("{PHXBRU3242_2*MK81 LS}", bru_32_nested("{BRU3242_2*MK81 LS}", bru_42_3x_bomb("{BRU42_2*MK81 LS}", mk81_bomb, true, false, true) ) )

phx_adapter_nested("{PHXBRU3242_2*MK82 RS}", bru_32_nested("{BRU3242_2*MK82 RS}", bru_42_3x_bomb("{BRU42_2*MK82 RS}", mk82_bomb, false, true, true) ) )
phx_adapter_nested("{PHXBRU3242_2*MK82 LS}", bru_32_nested("{BRU3242_2*MK82 LS}", bru_42_3x_bomb("{BRU42_2*MK82 LS}", mk82_bomb, true, false, true) ) )
phx_adapter_nested("{PHXBRU3242_2*BDU45 RS}", bru_32_nested("{BRU3242_2*BDU45 RS}", bru_42_3x_bomb("{BRU42_2*BDU45 RS}", bdu45_bomb, false, true, true) ) )
phx_adapter_nested("{PHXBRU3242_2*BDU45 LS}", bru_32_nested("{BRU3242_2*BDU45 LS}", bru_42_3x_bomb("{BRU42_2*BDU45 LS}", bdu45_bomb, true, false, true) ) )
phx_adapter_nested("{PHXBRU3242_2*BDU45B RS}", bru_32_nested("{BRU3242_2*BDU45B RS}", bru_42_3x_bomb("{BRU42_2*BDU45B RS}", bdu45b_bomb, false, true, true) ) )
phx_adapter_nested("{PHXBRU3242_2*BDU45B LS}", bru_32_nested("{BRU3242_2*BDU45B LS}", bru_42_3x_bomb("{BRU42_2*BDU45B LS}", bdu45b_bomb, true, false, true) ) )
phx_adapter_nested("{PHXBRU3242_2*MK82AIR RS}", bru_32_nested("{BRU3242_2*MK82AIR RS}", bru_42_3x_bomb("{BRU42_2*MK82AIR RS}", mk82air_bomb, false, true, true) ) )
phx_adapter_nested("{PHXBRU3242_2*MK82AIR LS}", bru_32_nested("{BRU3242_2*MK82AIR LS}", bru_42_3x_bomb("{BRU42_2*MK82AIR LS}", mk82air_bomb, true, false, true) ) )
phx_adapter_nested("{PHXBRU3242_2*MK82SE RS}", bru_32_nested("{BRU3242_2*MK82SE RS}", bru_42_3x_bomb("{BRU42_2*MK82SE RS}", mk82se_bomb, false, true, true) ) )
phx_adapter_nested("{PHXBRU3242_2*MK82SE LS}", bru_32_nested("{BRU3242_2*MK82SE LS}", bru_42_3x_bomb("{BRU42_2*MK82SE LS}", mk82se_bomb, true, false, true) ) )
phx_adapter_nested("{PHXBRU3242_2*MK20 RS}", bru_32_nested("{BRU3242_2*MK20 RS}", bru_42_3x_bomb("{BRU42_2*MK20 RS}", mk20_bomb, false, true, true) ) )
phx_adapter_nested("{PHXBRU3242_2*MK20 LS}", bru_32_nested("{BRU3242_2*MK20 LS}", bru_42_3x_bomb("{BRU42_2*MK20 LS}", mk20_bomb, true, false, true) ) )
phx_adapter_nested("{PHXBRU3242_2*CBU99 RS}", bru_32_nested("{BRU3242_2*CBU99 RS}", bru_42_3x_bomb("{BRU42_2*CBU99 RS}", cbu99_bomb, false, true, true) ) )
phx_adapter_nested("{PHXBRU3242_2*CBU99 LS}", bru_32_nested("{BRU3242_2*CBU99 LS}", bru_42_3x_bomb("{BRU42_2*CBU99 LS}", cbu99_bomb, true, false, true) ) )
--phx_adapter_nested("{PHXBRU3242_2*MK82 RS}", bru_32_nested("{BRU3242_2*MK82 RS}", bru_42_3x_weapon("{BRU42_2*MK82 RS}", mk82_bomb, false, true, true) ) )
--phx_adapter_nested("{PHXBRU3242_2*MK82 LS}", bru_32_nested("{BRU3242_2*MK82 LS}", bru_42_3x_weapon("{BRU42_2*MK82 LS}", mk82_bomb, true, false, true) ) )

phx_adapter_nested("{PHXBRU3242_MK83 RS}", bru_32_nested("{BRU3242_MK83 RS}", bru_42_3x_bomb("{BRU42_MK83 RS}", mk83_bomb, false, false, true) ) )
phx_adapter_nested("{PHXBRU3242_MK83 LS}", bru_32_nested("{BRU3242_MK83 LS}", bru_42_3x_bomb("{BRU42_MK83 LS}", mk83_bomb, false, false, true) ) )

phx_adapter_nested("{PHXBRU3242_MK83AIR RS}", bru_32_nested("{BRU3242_MK83AIR RS}", bru_42_3x_bomb("{BRU42_MK83AIR RS}", mk83air_bomb, false, false, true) ) )
phx_adapter_nested("{PHXBRU3242_MK83AIR LS}", bru_32_nested("{BRU3242_MK83AIR LS}", bru_42_3x_bomb("{BRU42_MK83AIR LS}", mk83air_bomb, false, false, true) ) )


bru_32_nested("{BRU3242_3*BDU33}", bru_42_3x_bomb("{BRU42_3*BDU33}", bdu33_bomb, true, true, true, {0.18, 0.01, 0.0}) )

phx_adapter_nested("{PHXBRU3242_BDU33}", bru_32_nested("{BRU3242_3*BDU33_N}", bru_42_3x_bomb("{BRU42_3*BDU33_N}", bdu33_bomb, true, true, true, {0.18, 0.01, 0.0}) ) )

mak79_4x_weapon("{MAK79_MK81 4}",mk81_bomb,3,true,true,true,true)
mak79_4x_weapon("{MAK79_MK81 3L}",mk81_bomb,4,true,true,true,false)
mak79_4x_weapon("{MAK79_MK81 3R}",mk81_bomb,4,true,true,false,true)
mak79_4x_weapon("{MAK79_MK82 4}",mk82_bomb,3,true,true,true,true)
mak79_4x_weapon("{MAK79_MK82 3L}",mk82_bomb,4,true,true,true,false)
mak79_4x_weapon("{MAK79_MK82 3R}",mk82_bomb,4,true,true,false,true)
mak79_4x_weapon("{MAK79_BDU45 4}",bdu45_bomb,3,true,true,true,true)
mak79_4x_weapon("{MAK79_BDU45 3L}",bdu45_bomb,4,true,true,true,false)
mak79_4x_weapon("{MAK79_BDU45 3R}",bdu45_bomb,4,true,true,false,true)
mak79_4x_weapon("{MAK79_BDU45B 4}",bdu45b_bomb,3,true,true,true,true)
mak79_4x_weapon("{MAK79_BDU45B 3L}",bdu45b_bomb,4,true,true,true,false)
mak79_4x_weapon("{MAK79_BDU45B 3R}",bdu45b_bomb,4,true,true,false,true)
mak79_4x_weapon("{MAK79_BDU33 4}",bdu33_bomb,2,true,true,true,true, { 0.19, -0.01, 0.0})
mak79_4x_weapon("{MAK79_BDU33 3L}",bdu33_bomb,2,true,true,true,false, { 0.19, -0.01, 0.0})
mak79_4x_weapon("{MAK79_BDU33 3R}",bdu33_bomb,2,true,true,false,true, { 0.19, -0.01, 0.0})
mak79_4x_weapon("{MAK79_MK82AIR 4}",mk82air_bomb,3,true,true,true,true)
mak79_4x_weapon("{MAK79_MK82AIR 3L}",mk82air_bomb,4,true,true,true,false)
mak79_4x_weapon("{MAK79_MK82AIR 3R}",mk82air_bomb,4,true,true,false,true)
mak79_4x_weapon("{MAK79_MK82SE 4}",mk82se_bomb,3,true,true,true,true)
mak79_4x_weapon("{MAK79_MK82SE 3L}",mk82se_bomb,4,true,true,true,false)
mak79_4x_weapon("{MAK79_MK82SE 3R}",mk82se_bomb,4,true,true,false,true)

mak79_4x_weapon("{MAK79_MK83 3L}",mk83_bomb,1,false,true,true,true)
mak79_4x_weapon("{MAK79_MK83 3R}",mk83_bomb,1,true,false,true,true)
mak79_4x_weapon("{MAK79_MK83 1R}",mk83_bomb,2,false,false,false,true)
mak79_4x_weapon("{MAK79_MK83 1L}",mk83_bomb,2,false,false,true,false)

mak79_4x_weapon("{MAK79_MK83AIR 3L}",mk83air_bomb,1,false,true,true,true)
mak79_4x_weapon("{MAK79_MK83AIR 3R}",mk83air_bomb,1,true,false,true,true)
mak79_4x_weapon("{MAK79_MK83AIR 1R}",mk83air_bomb,2,false,false,false,true)
mak79_4x_weapon("{MAK79_MK83AIR 1L}",mk83air_bomb,2,false,false,true,false)

mak79_4x_weapon("{MAK79_MK20 2L}",mk20_bomb,4,true,false,true,false)
mak79_4x_weapon("{MAK79_MK20 2R}",mk20_bomb,4,false,true,false,true)
mak79_4x_weapon("{MAK79_MK20 1R}",mk20_bomb,2,false,false,false,true)
mak79_4x_weapon("{MAK79_MK20 1L}",mk20_bomb,2,false,false,true,false)

mak79_4x_weapon("{MAK79_CBU99 2L}",cbu99_bomb,4,true,false,true,false)
mak79_4x_weapon("{MAK79_CBU99 2R}",cbu99_bomb,4,false,true,false,true)
mak79_4x_weapon("{MAK79_CBU99 1R}",cbu99_bomb,2,false,false,false,true)
mak79_4x_weapon("{MAK79_CBU99 1L}",cbu99_bomb,2,false,false,true,false)

bru_32_nested("{BRU3242_ADM141}", bru_42_3x_weapon("{BRU42_ADM141}", adm_141a_tald, false, false, true) )

-- ROCKETS

local lau10_zuni = {
    category = CAT_ROCKETS,
    name = "LAU-10 - 4 ZUNI MK 71",
    payload_CLSID = "{F3EFE0AB-E91A-42D8-9CA2-B63C91ED570A}",
    mass = 288.9,
    mass_empty = 61.7,
    --wsType = {4, 7, 33, 37},
    wsType = { wsType_Weapon, wsType_NURS, wsType_Rocket, Zuni_127 },
    Cx = 0.001708984375,
    picture = "LAU10.png"
}

bru_32_nested("{BRU3242_LAU10}", bru_42_3x_weapon("{BRU42_LAU10}", lau10_zuni, false, true, false) )
bru_32_nested("{BRU3242_2*LAU10 L}", bru_42_3x_weapon("{BRU42_2*LAU10 L}", lau10_zuni, true, false, true) )
bru_32_nested("{BRU3242_2*LAU10 R}", bru_42_3x_weapon("{BRU42_2*LAU10 R}", lau10_zuni, true, true, false) )

phx_adapter_nested("{PHXBRU3242_2*LAU10 RS}", bru_32_nested("{BRU3242_2*LAU10 RS}", bru_42_3x_weapon("{BRU42_2*LAU10 RS}", lau10_zuni, false, true, true) ) )
phx_adapter_nested("{PHXBRU3242_2*LAU10 LS}", bru_32_nested("{BRU3242_2*LAU10 LS}", bru_42_3x_weapon("{BRU42_2*LAU10 LS}", lau10_zuni, true, false, true) ) )

-- TODO: SUU-44 instead of SUU-25?  (seems only older F-14 docs refer to SUU-44 though, newer ones refer to SUU-25)
-- Differences: SUU-25 can launch 8 LUU-2B/B individually, SUU-44 always launches an entire tube at a time (2 LUU-2B/B at a time)
--              SUU-25 looks a bit different (more aerodynamic nosecone for instance)
-- http://www.tpub.com/aviord321/105.htm
local suu25_flare = {
    category = CAT_BOMBS,
    name = "SUU-25 * 8 LUU-2",
    payload_CLSID = "{CAE48299-A294-4bad-8EE6-89EFC5DCDF00}",
    mass = 130,
    wsType = { wsType_Weapon, wsType_Bomb, wsType_Bomb_Lighter, LUU_2B },
    Cx = 0.001,
    picture = "L005.png",
	ejectVelocity = 15,
	ejectDirection = {-1, 0, 0}
}

bru_32_nested("{BRU3242_SUU25}", bru_42_3x_weapon("{BRU42_SUU25}", suu25_flare, false, true, false, {0.05, 0.00, 0.0}) )
bru_32_nested("{BRU3242_2*SUU25 L}", bru_42_3x_weapon("{BRU42_2*SUU25 L}", suu25_flare, true, false, true, {0.05, 0.00, 0.0}) )
bru_32_nested("{BRU3242_2*SUU25 R}", bru_42_3x_weapon("{BRU42_2*SUU25 R}", suu25_flare, true, true, false, {0.05, 0.00, 0.0}) )

local luu2_flare = {
    category = CAT_BOMBS,
    name = "LUU-2",
    mass = 13.6, -- db_weapons_data.lua
    wsType = { wsType_Weapon, wsType_Bomb, wsType_Bomb_Lighter, LUU_2B },
    Cx = 0.0001, -- bombs_data.lua
    ShapeName = "luu-2",
    picture = "mk82.png", ---XXX replace with icon of luu-2
	ejectVelocity = 15,
	ejectDirection = {-1, 0, 0}
}

-- XXX these appear mounted on aircraft already shining (firefly!), so don't use for now
bru_32_nested("{BRU3242_2*LUU2 R}", bru_42_3x_bomb("{BRU42_2*LUU2 R}", luu2_flare, true, false, true) )
bru_32_nested("{BRU3242_2*LUU2 L}", bru_42_3x_bomb("{BRU42_2*LUU2 L}", luu2_flare, false, true, true) )

-- ECA
declare_loadout(
{
    category           = CAT_PODS,
    CLSID                      = "{F14-TARPS}",
    attribute          = {wsType_Weapon, wsType_GContainer, wsType_Control_Cont, WSTYPE_PLACEHOLDER},
    Picture    =       "TARPS.png",
    Weight                     = 839, -- 1850lbs
    shape_table_data =
    {
        {
            name       = "HB_F14_EXT_TARPS";
            file       = "HB_F14_EXT_TARPS";
            life       = 1;
            fire       = { 0, 1};
            username   = "TARPS";
            index      = WSTYPE_PLACEHOLDER;
        },
    },
    Elements   =
    {
        [1]    =
        {
            Position   =       {0,     0,      0},
            ShapeName  =       "HB_F14_EXT_TARPS",
        },
    }, -- end of Elements
    displayName        =       _("Tactical Airborne Reconnaissance Pod System"),
    Cx_pil = 0.004, --TBD
})

-- ECA
declare_loadout(
{
    category           = CAT_PODS,
    CLSID              = "{F14-ECA}",
    attribute          = {wsType_Weapon, wsType_GContainer, wsType_Control_Cont, WSTYPE_PLACEHOLDER},
    Picture    =       "ECA.png",
    Weight             = 25, -- TBD
    shape_table_data =
    {
        {
            name       = "HB_F14_EXT_ECA";
            file       = "HB_F14_EXT_ECA";
            life       = 1;
            fire       = { 0, 1};
            username   = "ECA";
            index      = WSTYPE_PLACEHOLDER;
        },
    },
    Elements   =
    {
        [1]    =
        {
            Position   =       {0,     0,      0},
            ShapeName  =       "HB_F14_EXT_ECA",
        },
    }, -- end of Elements
    displayName        =       _("Expanded Chaff Adapter"),
    Cx_pil = 0.000004, --TBD
})

-- ALQ-167
alq167_loadout = {
     category           = CAT_PODS,
     CLSID              = "{F14-ALQ167-POD}",
     attribute		 = {wsType_Weapon, wsType_GContainer, wsType_Jam_Cont, WSTYPE_PLACEHOLDER},
     Picture    =       "ALQ167.png",
     Weight             = 107, -- 236lbs
     shape_table_data =
     {
         {
             name       = "HB_F14_EXT_AN_APQ-167";
             file       = "HB_F14_EXT_AN_APQ-167";
             life       = 1;
             fire       = { 0, 1};
             username   = "ALQ167";
             index      = WSTYPE_PLACEHOLDER;
         },
     },
     Elements   =
     {
         {
             ShapeName  =       "HB_F14_EXT_AN_APQ-167",
         },
     }, -- end of Elements
     displayName        =       _("ALQ-167 pod"),
     Cx_pil = 0.00004, --TBD
 }

declare_loadout(alq167_loadout)

local alq167 = {
	CLSID	=	alq167_loadout.CLSID,
	Picture	=	"ALQ167.png",
	displayName	=	_("ALQ-167 (non-functional)"),
	Weight	=	alq167_loadout.Weight,
	Cx_pil	=	alq167_loadout.Cx_pil,
	attribute	=	alq167_loadout.attribute,
	Elements	=
	{
		[1]	=
		{
			ShapeName	=	"HB_F14_EXT_AN_APQ-167",
		},
	}, -- end of Elements
}

function bru32_adapter(equipment, clsid)
    local adu_703_bru_32_mass = 57.38

	local adapter = {
		category = CAT_PODS,
		CLSID = clsid,
		attribute = {wsType_Weapon, wsType_NURS, wsType_Container, WSTYPE_PLACEHOLDER},
		Picture = equipment.Picture,
		Count = 1,
		displayName = equipment.displayName,
		wsTypeOfWeapon = equipment.attribute,
		Weight = equipment.Weight + adu_703_bru_32_mass,
		Cx_pil = equipment.Cx_pil,
		Elements = {
			{
				Position	=	{0,	0,	0},
				ShapeName	=	"HB_F14_EXT_BRU34",
				IsAdapter   =   true,
			},
			{
				ShapeName = equipment.Elements[1].ShapeName,
				payload_CLSID = equipment.CLSID,
				connector_name = "WEP_BRU-34_MK82",
			}
		},
	}
	return adapter
end

declare_loadout(bru32_adapter(alq167, "{F14-ALQ167}"))

-- Empty pylons by DSplayer
local LBS_TO_KG = 0.45359237



-- Maybe TODO as the masses used don't actually match the IRL masses from the manual. Uncommented ones used below are based on previous masses used above. -DSplayer
local pylon_data = {
	["LAU-7 with Adapter"]				= {	mass = 15 --[[(90 + 23) * LBS_TO_KG]],	    shape_name = "HB_F14_EXT_LAU-7",			Cx = drag_index_to_Cx(1),	connector_name = "WEP_Sidewinder_Extra" }, -- Drag of LAU-7 + Adapter is 1, SW drag index is 8
	["Phoenix Adapter with LAU-93B/A"]	= {	mass = 45.36 --[[(100 + 92) * LBS_TO_KG]],	shape_name = "HB_F14_EXT_SHOULDER_PHX_R",	Cx = drag_index_to_Cx(3),	connector_name = "WEP_Phoenix_Connector" }, -- Drag of Phoenix Adapter with LAU-93 is 3, shape_name defaults to right side just in case
	["LAU-92 Adapter"]					= {	mass = 54.4 --[[(54 + 58) * LBS_TO_KG]],	shape_name = "HB_F14_EXT_SPARROW_PYLON",	Cx = drag_index_to_Cx(2),	connector_name = "WEP_Sparrow_Connector" },-- Drag of Phoenix Adapter with LAU-93 is 2
}

local function declare_empty_pylon(display_name, CLSID, pylon_name, side)
    local pylon = pylon_data[pylon_name]
    local shape_name = pylon.shape_name

	if pylon_name == "Phoenix Adapter with LAU-93B/A" and side ~= nil then
        -- for the Phoenix Adapter with LAU-93, there are separate left and right versions of the pylon model, so adjust the shape name accordingly
        shape_name = "HB_F14_EXT_SHOULDER_PHX_" .. side
	end

	if pylon ~= nil then
		local tbl = {}

		tbl.category				= CAT_AIR_TO_AIR
		tbl.CLSID					= CLSID
		tbl.displayName				= display_name
		tbl.Picture					= "Weaponx.png"
		tbl.wsTypeOfWeapon			= { wsType_Weapon, wsType_Missile, wsType_AA_Missile, 0 }
		tbl.attribute				= { wsType_Weapon, wsType_Missile, wsType_Container, WSTYPE_PLACEHOLDER }
		tbl.Count					= 0
		tbl.Weight_Empty			= pylon.mass
		tbl.Weight					= pylon.mass
		tbl.JettisonSubmunitionOnly	= true
		tbl.Cx_pil					= pylon.Cx

		tbl.Elements				=
		{
			{ ShapeName = shape_name, IsAdapter = true, },
		}

		declare_loadout(tbl)
	end
end

declare_empty_pylon(_("Empty LAU-7 Pylon with Adapter"), 	"{HB_F14_EMPTY_LAU-7_WITH_ADAPTER}", 	"LAU-7 with Adapter")
declare_empty_pylon(_("Empty Phoenix Adapter Pylon"), 		"{HB_F14_EMPTY_PHOENIX_ADAPTER_L}", 	"Phoenix Adapter with LAU-93B/A", "L")
declare_empty_pylon(_("Empty Phoenix Adapter Pylon"), 		"{HB_F14_EMPTY_PHOENIX_ADAPTER_R}", 	"Phoenix Adapter with LAU-93B/A", "R")
declare_empty_pylon(_("Empty LAU-92 Adapter Pylon"), 		"{HB_F14_EMPTY_LAU-92_ADAPTER}", 		"LAU-92 Adapter")