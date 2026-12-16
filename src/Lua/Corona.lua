--Corona System by GLide KS truly optimized for low end pcs
--Credits to Romoney5 for a bit more of optimization
--If you have still lag, use corona_toggle command to disable coronas

rawset(_G, "corona_toggle", true)
rawset(_G, "lite_mode", false)
rawset(_G, "floorsprites", true) --If lite_mode isn't enough, disable floorsprites lol
rawset(_G, "LoadedObjects", {}) --do NOT modify

--Localize for optimization
local insert = table.insert
local remove = table.remove
local MT_GKS_CORONA = MT_GKS_CORONA
local MT_GKS_CORONA_SPLAT = MT_GKS_CORONA_SPLAT
local corona_rf = RF_NOCOLORMAPS|RF_BRIGHTMASK
local splat_rf = RF_SLOPESPLAT|RF_NOSPLATBILLBOARD|RF_OBJECTSLOPESPLAT|RF_FLOORSPRITE
local MFE_VERTICALFLIP = MFE_VERTICALFLIP
local MF2_OBJECTFLIP = MF2_OBJECTFLIP
local Corona_Color = Corona_Color
local Corona_Alpha = Corona_Alpha
local Corona_Scale = Corona_Scale
local Corona_UpdateZOffset = Corona_UpdateZOffset
local Corona_State = Corona_State
local LoadedObjects = LoadedObjects
local LightObjects = LightObjects
local P_SpawnMobj = P_SpawnMobj
local P_SpawnMobjFromMobj = P_SpawnMobjFromMobj
local P_SetOrigin = P_SetOrigin
local P_MoveOrigin = P_MoveOrigin
local CoronaSplatScale = CoronaSplatScale

-- Softcoded version of A_CapeChase just for corona needs
local function P_SoftCapeChase(mo, t)
    local z_pos = 0 -- this will rely on flipped gravity below
    local tx = t.x
    local ty = t.y

    if (t.eflags & MFE_VERTICALFLIP) then
		mo.eflags = $|MFE_VERTICALFLIP
		mo.flags2 = $|MF2_OBJECTFLIP
        z_pos = t.z + t.height - mo.height
	else
		mo.eflags = $ & ~MFE_VERTICALFLIP
		mo.flags2 = $ & ~MF2_OBJECTFLIP
        z_pos = t.z
    end

    P_MoveOrigin(mo, tx, ty, z_pos)
end

local postthink_coronas = {}

-- v2.2.16 pretty much. If not? then probably for v2.2.17 ig
local photosensitive = CV_FindVar("photosensitive")
local photosensitive_flag = RF_PHOTOSENSITIVE or 0

--Initializes a corona/light for `mo` if it's defined on the `LightObjects` table.
---@param mo mobj_t
local function InitCorona(mo)
    if not corona_toggle then return end -- Coronas are off, don't run

    local objecttype = mo.type
    local cmobj = LightObjects[objecttype]

    if not (mo and mo.valid) then return end -- For some reason an object sometimes don't exist at spawn??? what is this game
    if (mo.corona and mo.corona.valid) then return end -- Already spawned, don't run this again

    if (cmobj.hide_on_lite and lite_mode) then return end -- Do not spawn on lite mode
    if LoadedObjects[mo.type].specifichide then return end -- If it's set to be hidden for this specific object, don't continue.

    -- Prepare corona
    local corona = P_SpawnMobjFromMobj(mo, 0, 0, 0, MT_GKS_CORONA) -- Spawn!
    corona.target = mo

    if cmobj.postthinkmove then
        insert(postthink_coronas, corona)
    end

    mo.corona = corona -- The corona belongs to the object
    P_SetOrigin(corona, mo.x, mo.y, mo.z) -- Fixes interpolation issues

    -- Set corona scale
    local corona_scale = Corona_Scale(corona) -- Localize like this so we don't have to call the function twice, which is a bit more optimized ig.
    corona.spritexscale = corona_scale
    corona.spriteyscale = corona_scale

    -- Set corona's visual properties
    local corona_color = Corona_Color(corona)
    local corona_alpha = Corona_Alpha(corona)
    local corona_zoffset = Corona_UpdateZOffset(corona)
    corona.translation = corona_color
    corona.renderflags = $|corona_rf
    corona.alpha = corona_alpha
    corona.spriteyoffset = corona_zoffset

    if cmobj.follow_spriteoffsets then -- Will the corona follow sprite offsets as well?
        corona.spritexoffset = mo.spritexoffset -- Only spritexoffset since Corona_UpdateZOffset already does the calculations for it
    end

    if cmobj.fullbright then -- Make the object fullbright if defined
        mo.renderflags = $|RF_FULLBRIGHT
    end

    if cmobj.flicker and not (photosensitive and photosensitive.value) then -- Make the object flicker if flicker is true
        corona.state = S_GKS_CORONA_FLICKER
    end

    if cmobj.photosensitive then
        corona.renderflags = $|photosensitive_flag
    end

    -- Mostly for flipped gravity
    corona.eflags = mo.eflags

    -- Will it draw on the specific state?
    if cmobj.states then
        if Corona_State(corona) then
            corona.flags2 = $ & ~MF2_DONTDRAW
        else
            corona.flags2 = $|MF2_DONTDRAW
        end
    end

    if cmobj.func_spawn then
        cmobj.func_spawn(corona, mo)
    end

    -- Will the corona spawn a floorlight as well?
    if not floorsprites then return end

    if cmobj.floorlight then
        local floorlight = P_SpawnMobj(corona.x, corona.y, corona.floorz, MT_GKS_CORONA_SPLAT)
        floorlight.target = mo -- Points to the object itself, for movement and stuff
        floorlight.tracer = corona -- Points to the corona as a reference to which scale, color and state will take from it.
        floorlight.scale = corona.scale
        floorlight.alpha = corona.alpha
		floorlight.radius = corona.radius
        floorlight.renderflags = corona.renderflags|splat_rf
        floorlight.eflags = corona.eflags
        floorlight.spritexscale = corona.spritexscale
        floorlight.spriteyscale = corona.spriteyscale
        floorlight.translation = corona.translation
        floorlight.nothink = cmobj.nothink

        if cmobj.postthinkmove then
            insert(postthink_coronas, floorlight)
        end

        -- Photosensitive
        if cmobj.photosensitive then
            floorlight.renderflags = $|photosensitive_flag
        end

        CoronaSplatScale(floorlight)
        P_SetOrigin(floorlight, corona.x, corona.y, corona.floorz) --Fixes interpolation issues
        floorlight.floor = true -- Finally mark it as a floor light
    end
end
rawset(_G, "InitCorona", InitCorona)

--Assign coronas for the defined object types in the LightObjects table

local function LoadDefinitions()
    for i = 0, #mobjinfo - 1 do
        if not LightObjects[i] then continue end
        if LoadedObjects[i] then continue end --Is already defined, skip

        addHook("MobjSpawn", InitCorona, i)
        LoadedObjects[i] = {specifichide = false}
        print("Corona added for object "..i)
    end
end
LoadDefinitions()
addHook("AddonLoaded", LoadDefinitions)

-- RSR has a special case where coronas doesn't get spawned on MobjSpawn.
-- So in the remote case where coronas aren't spawned on MobjSpawn, we have to use a MapLoad hook as well
-- mobjs.iterate, yes, but it's called once so it's ok.
addHook("MapLoad", function()
    for mo in mobjs.iterate() do
        if not LightObjects[mo.type] then continue end
        InitCorona(mo)
    end
end)

-- Hacky way to load coronas on server mid-join
local function LoadCoronaMidJoin()
    if not netgame then return end
    if not consoleplayer then return end
    if not corona_toggle then return end
    if gamestate != GS_LEVEL then return end
    if consoleplayer.NET_coronasloaded then return end

    for mo in mobjs.iterate() do
        if not LightObjects[mo.type] then continue end
        InitCorona(mo) --Finally Initialize corona
    end

    consoleplayer.NET_coronasloaded = true
end

--Corona Logic
--TODO: Add a reduced thinker as well...?
---@param mo mobj_t
local function Corona(mo)
    local t = mo.target

    if not (t and t.valid) then -- Remove if the object itself doesn't exist anymore
        P_RemoveMobj(mo)
        return
    end

    -- So we avoid looks ups often
    local objecttype = t.type
    local cmobj = LightObjects[objecttype]
    local loaded = LoadedObjects[objecttype]

    if not corona_toggle then -- Coronas are off
        P_RemoveMobj(mo)
        return
    end

    if lite_mode and cmobj.hide_on_lite then -- Remove it if lite mode is on and the object is set to be hidden on lite mode
        P_RemoveMobj(mo)
        return
    end

    if not (t.health or cmobj.stayondeath) then -- No health? remove it.
        P_RemoveMobj(mo)
        return
    end

    if loaded.specifichide then -- Remove it if the player setted that specific object to be hidden
        P_RemoveMobj(mo)
        return
    end

    if cmobj.thinker then -- Execute thinker if any
        cmobj.thinker(mo, t)
    end

    if cmobj.nothink then -- NOTHINK behavior
        if (mo.x - t.x) or (mo.y - t.y) or (mo.z - t.z) then -- Remove it if moved
            P_RemoveMobj(mo)
        end

        return
    end

    P_SoftCapeChase(mo, t)

    local zoffset = Corona_UpdateZOffset(mo)
    local alpha = Corona_Alpha(mo)
    local scale = Corona_Scale(mo)
    local color = Corona_Color(mo)

    mo.translation = color --use the translation if defined
    mo.alpha = alpha
    mo.spritexscale = scale
    mo.spriteyscale = scale
    mo.scale = t.scale
    mo.spriteyoffset = zoffset

    if cmobj.follow_spriteoffsets then
        mo.spritexoffset = t.spritexoffset
    end

    -- Bring back corona flicker if photosensitive is off
    if (photosensitive and photosensitive.value)
    and (mo.state == S_GKS_CORONA and cmobj.flicker) then
        mo.state = S_GKS_CORONA_FLICKER
    end

    --Will it draw on the specific state?
    if not cmobj.states then return end

    if Corona_State(mo) then
        mo.flags2 = $ & ~MF2_DONTDRAW
    else
        mo.flags2 = $|MF2_DONTDRAW
    end
end

--Corona floorsprite
local function CoronaSplat(mo)
    local t = mo.target -- Object
    local origin = mo.tracer -- Corona reference

    if not (origin and origin.valid) then -- As long as the corona exists
        P_RemoveMobj(mo)
        return
    end

    if not floorsprites then -- Is floorsprites enabled
        P_RemoveMobj(mo)
        return
    end

    if mo.nothink then return end -- Don't run the rest if nothink is on.

    P_MoveOrigin(mo, t.x, t.y, (P_MobjFlip(mo) == -1) and t.ceilingz or t.floorz)
    CoronaSplatScale(mo)

    --Copy everything from the main corona
	mo.translation = origin.translation
    mo.alpha = origin.alpha
    mo.flags2 = origin.flags2
    mo.eflags = origin.eflags
    mo.state = origin.state
    mo.scale = origin.scale
end

local function PostThink()
    if gamestate != GS_LEVEL then return end
    --go through all coronas
    for i = #postthink_coronas, 1, -1 do
		local mo = postthink_coronas[i]

		--make sure it exists
        if (mo and mo.valid and mo.target)
        and (mo.type == MT_GKS_CORONA or mo.type == MT_GKS_CORONA_SPLAT) then
            local t = mo.target

            if mo.floor then
                P_MoveOrigin(mo, t.x, t.y, (P_MobjFlip(t) == -1) and t.ceilingz or t.floorz)
            else
                P_SoftCapeChase(mo, t)
            end

        else
            remove(postthink_coronas, i) --otherwise it's useless, remove it
        end
    end
end

--Hook all
addHook("MobjThinker", Corona, MT_GKS_CORONA)
addHook("MobjThinker", CoronaSplat, MT_GKS_CORONA_SPLAT)
addHook("ThinkFrame", LoadCoronaMidJoin)
addHook("ThinkFrame", PostThink)
