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
local Corona_Color = Corona_Color
local Corona_Alpha = Corona_Alpha
local Corona_Scale = Corona_Scale
local Corona_UpdateZOffset = Corona_UpdateZOffset
local Corona_State = Corona_State
local RemoveCorona = RemoveCorona
local LoadedObjects = LoadedObjects
local LightObjects = LightObjects
local P_SpawnMobj = P_SpawnMobj
local P_SpawnMobjFromMobj = P_SpawnMobjFromMobj
local P_SetOrigin = P_SetOrigin
local P_MoveOrigin = P_MoveOrigin
local CoronaSplatScale = CoronaSplatScale

local postthink_coronas = {}

local drawdist = CV_FindVar("drawdist")
local maxdrawdist = 8192 * FU
local far_updaterate = TICRATE/2

-- v2.2.16 pretty much. If not? then probably for v2.2.17 ig
local photosensitive = CV_FindVar("photosensitive")
local photosensitive_flag = RF_PHOTOSENSITIVE or 0

-- Is the corona closer to the camera?
-- TODO for 2.2.16: Rely on camera_t only since camera_t userdata doesn't update on first person on .15
local function IsCloserToCam(mo)
    local source = camera.chase and camera or (displayplayer and displayplayer.realmo)

    if not source then return end
    if not drawdist.value then return true end
    local dist = P_AproxDistance(mo.x - source.x, mo.y - source.y)

    return dist < drawdist.value * FU
end

--Initializes a corona/light for `mo` if it's defined on the `LightObjects` table.
---@param mo mobj_t
local function InitCorona(mo)
    if not corona_toggle then return end -- Coronas are off, don't run

    local cmobj = LightObjects[mo.type]

    if not (mo and mo.valid) then return end -- For some reason an object sometimes don't exist at spawn??? what is this game
    if mo.coronaspawned then return end -- Already spawned, don't run this again

    if (cmobj.hide_on_lite and lite_mode) then return end -- Do not spawn on lite mode
    if LoadedObjects[mo.type].specifichide then return end -- If it's set to be hidden for this specific object, don't continue.

    -- Prepare corona
    local corona = P_SpawnMobjFromMobj(mo, 0, 0, 0, MT_GKS_CORONA) -- Spawn!
    corona.target = mo
    corona.cmobj = cmobj
    local corona_cmobj = corona.cmobj

    if corona_cmobj.postthinkmove then
        insert(postthink_coronas, corona)
    end

    mo.coronaspawned = true -- Tell the assigned object that it's corona spawned. to be used when you get a resynch
    P_SetOrigin(corona, mo.x, mo.y, mo.z) -- Fixes interpolation issues

    -- Set corona scale
    local corona_scale = Corona_Scale(corona) -- Localize like this so we don't have to call the function twice, which is a bit more optimized ig.
    corona.spritexscale = corona_scale
    corona.spriteyscale = corona_scale

    -- Set corona's visual properties
    local corona_color = Corona_Color(corona)
    local corona_alpha = Corona_Alpha(corona)
    local corona_zoffset = Corona_UpdateZOffset(corona, mo)
    corona.translation = corona_color
    corona.renderflags = $|corona_rf
    corona.alpha = corona_alpha
    corona.spriteyoffset = corona_zoffset

    if corona_cmobj.follow_spriteoffsets then -- Will the corona follow sprite offsets as well?
        corona.spritexoffset = mo.spritexoffset -- Only spritexoffset since Corona_UpdateZOffset already does the calculations for it
    end

    if corona_cmobj.fullbright then -- Make the object fullbright if defined
        mo.renderflags = $|RF_FULLBRIGHT
    end

    if corona_cmobj.flicker and not (photosensitive and photosensitive.value) then -- Make the object flicker if flicker is true
        corona.state = S_GKS_CORONA_FLICKER
    end

    if corona_cmobj.photosensitive then
        corona.renderflags = $|photosensitive_flag
    end

    -- Mostly for flipped gravity
    corona.eflags = mo.eflags
    corona.height = mo.height

    -- Will it draw on the specific state?
    if corona_cmobj.states then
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
    if corona_cmobj.floorlight then
        if corona_cmobj.states --Don't even spawn the floorlight if state/sprite doesn't match
        and corona_cmobj.nothink
        and not Corona_State(corona) then
            return
        end

        local floorlight = P_SpawnMobj(corona.x, corona.y, corona.floorz, MT_GKS_CORONA_SPLAT)
        floorlight.floor = true -- Mark it as a floor light
        floorlight.scale = corona.scale
        floorlight.coronaorigin = corona
        floorlight.target = mo
        floorlight.alpha = corona.alpha
		floorlight.radius = corona.radius
        floorlight.renderflags = $|corona_rf|splat_rf
        floorlight.spritexscale = corona.spritexscale
        floorlight.spriteyscale = corona.spriteyscale
        floorlight.translation = corona.translation

        if corona_cmobj.postthinkmove then
            insert(postthink_coronas, floorlight)
        end

        -- Photosensitive
        if corona_cmobj.photosensitive then
            floorlight.renderflags = $|photosensitive_flag
        end

        CoronaSplatScale(floorlight)
        P_SetOrigin(floorlight, corona.x, corona.y, corona.floorz) --Fixes interpolation issues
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
        if not LightObjects[mo.type] then return end
        InitCorona(mo)
    end
end)

-- Hacky way to load coronas on server mid-join
local function LoadCoronaMidJoin()
    if isdedicatedserver then return end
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
    if not (mo and mo.valid) then return end --This game is dumb
    local t = mo.target

    if not (t and t.valid) then
        P_RemoveMobj(mo)
        return
    end

    local cmobj = LightObjects[t.type]
    local corona_cmobj = mo.cmobj
    local loaded = LoadedObjects[t.type]
    if not corona_toggle then RemoveCorona(mo) return end -- Coronas are off
    if (corona_cmobj.hide_on_lite and lite_mode) then RemoveCorona(mo) return end -- Defined to be hidden on lite mode
    if not (t.health or corona_cmobj.stayondeath) then RemoveCorona(mo) return end
    if loaded.specifichide then RemoveCorona(mo) return end -- The object assigned is removed

    if not IsCloserToCam(mo) then return end -- Don't update if it's too far from the camera
    if P_AproxDistance(mo.x - camera.x, mo.y - camera.y) > maxdrawdist and not (leveltime % far_updaterate == 0) then return end

    if cmobj.thinker then
        cmobj.thinker(mo, t)
    end

    if corona_cmobj.nothink then --Is the corona defined to have a reduced thinker?
        if (mo.x != t.x) then RemoveCorona(mo) return end -- Remove when it's moving
        if (mo.y != t.y) then RemoveCorona(mo) return end
        if (mo.z != t.z) then RemoveCorona(mo) return end
        if (corona_cmobj.states and not Corona_State(mo)) then RemoveCorona(mo) return end -- When the state or sprite doesn't match
        return
    end

    local zoffset = Corona_UpdateZOffset(mo, t)
    local alpha = Corona_Alpha(mo)
    local scale = Corona_Scale(mo)
    local color = Corona_Color(mo)

    mo.translation = color --use the translation if defined
    mo.alpha = alpha
    mo.spritexscale = scale
    mo.spriteyscale = scale
    mo.scale = t.scale
    mo.height = t.height
    mo.spriteyoffset = zoffset

    if corona_cmobj.follow_spriteoffsets then
        mo.spritexoffset = t.spritexoffset
    end

    if not corona_cmobj.postthinkmove then
        P_MoveOrigin(mo, t.x, t.y, t.z)
    end

    -- Bring back corona flicker if photosensitive is off
    if (photosensitive and photosensitive.value)
    and (mo.state == S_GKS_CORONA and corona_cmobj.flicker) then
        mo.state = S_GKS_CORONA_FLICKER
    end

    mo.eflags = t.eflags --Adapt to flipped gravity

    --Will it draw on the specific state?
    if not corona_cmobj.states then return end

    if Corona_State(mo) then
        mo.flags2 = $ & ~MF2_DONTDRAW
    else
        mo.flags2 = $|MF2_DONTDRAW
    end
end

--Corona floorsprite
local function CoronaSplat(mo)
    local t = mo.target
    local origin = mo.coronaorigin

    if not (origin and origin.valid) then -- As long as the corona exists
        RemoveCorona(mo)
        return
    end

    if not floorsprites then -- Is floorsprites enabled
        RemoveCorona(mo)
        return
    end

    if not IsCloserToCam(mo) then return end
    if P_AproxDistance(mo.x - camera.x, mo.y - camera.y) > maxdrawdist and not (leveltime % far_updaterate == 0) then return end

    P_MoveOrigin(mo, t.x, t.y, (P_MobjFlip(t) == -1) and t.ceilingz or t.floorz)
    CoronaSplatScale(mo)

    if origin.cmobj.nothink then return end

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
                P_MoveOrigin(mo, t.x, t.y, t.z)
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
