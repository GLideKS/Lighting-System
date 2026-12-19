local abs = abs

--Returns the color of the defined corona. if no color is found, it returns the default color.
---@param mo mobj_t
local function Corona_Color(mo)
    local t = mo.target
    local objecttype = t.type
    local corona_cmobj = LightObjects[objecttype]
    local alt = corona_cmobj.color_alt or 0
    local default_color = (corona_cmobj.color_default_translation and t.translation) or t.color or alt or SKINCOLOR_WHITE
    local color = corona_cmobj.color or default_color

    local states = corona_cmobj.states
    local s = states and states[t.state]
    if s and type(s) == "table" and s.color then
        color = s.color or default_color
    end

    local color_result
    if type(color) == "number" then
        color_result = "COLORSCALECLR" .. skincolors[color].ramp[7]
    else
        color_result = color
    end

    return color_result
end

local intensity = CV_FindVar("corona_intensity")

--Returns the alpha of the defined corona. if no alpha is found, it returns the default alpha (FRACUNIT)
---@param mo mobj_t
local function Corona_Alpha(mo)
    local t = mo.target
    local objecttype = t.type
    local corona_cmobj = LightObjects[objecttype]
    local alpha = corona_cmobj.alpha or FU
    local states = corona_cmobj.states
    local s = states and states[t.state]
    if s and type(s) == "table" and s.alpha then
        alpha = s.alpha or FU
    end

    return FixedMul(intensity.value, alpha)
end

local size = CV_FindVar("corona_size")

--Returns the scale of the defined corona. if no scale is found, it returns the default scale (FRACUNIT)
---@param mo mobj_t
local function Corona_Scale(mo)
    local t = mo.target
    local objecttype = t.type
    local corona_cmobj = LightObjects[objecttype]
    local scale = corona_cmobj.scale or FU
    local states = corona_cmobj.states
    local s = states and states[t.state]
    if s and type(s) == "table" and s.scale then
        scale = s.scale or FU
    end

    local spritescale = FixedDiv(t.spritexscale, t.spriteyscale)
    return FixedMul(size.value, FixedMul(scale, spritescale))
end

--If the corona has states defined, returns true if the object's state matches with the defined states.
---@param mo mobj_t
local function Corona_State(mo)
    local t = mo.target
    local cmobj = LightObjects[t.type]
    local states = cmobj.states
    local s = states and states[t.state]

    if type(s) == "table" then
        if s.sprite ~= nil and s.sprite ~= t.sprite then -- The sprite doesn't match
            return false
        end

        if s.frame == nil then -- No frame defined, return true anyways.
            return true
        end

        for i = 1, #s.frame do -- Otherwise, check if the frame matches.
            if s.frame[i] == t.frame then
                return true
            end
        end
    end

    return s ~= nil -- If only the state matches, show the corona.
end

--Adjust zoffset according to the object's height or object's center if centered_offset is true.
---@param corona mobj_t
local function Corona_UpdateZOffset(corona)
    local t = corona.target
    local objecttype = t.type
    local cmobj = LightObjects[objecttype]
    local corona_zoffset = cmobj.zoffset or 0
    local scale = FixedMul(t.scale, FixedDiv(t.spritexscale, t.spriteyscale))
    local height = min(t.height, FixedMul(scale, t.info.height))
    local height_offset = ((cmobj.centered_offset and height/2) or height) + (cmobj.follow_spriteoffsets and t.spriteyoffset or 0)

    return FixedDiv(corona_zoffset * FU + FixedDiv(height_offset, scale), (corona.spriteyscale or 1))
end

--Scales floorlight (Corona Splat) according to the corona z distance
---@param floorlight mobj_t
local function CoronaSplatScale(floorlight) --This is only for floorlights
    if not floorlight.floor then
        return
    end

    local t = floorlight.tracer

    --Distance checks to scale the floorsprite
    local t_scale = t.scale
    local tsx, tsy = t.spritexscale, t.spriteyscale
    local targetscale = (tsx + tsy) / 2
    local distZ = abs(floorlight.z - t.z)
    local maxDistZ = 512 * FixedMul(targetscale, t_scale)

    local scale
    if distZ >= maxDistZ then
        scale = targetscale / 2 -- minScale
    else
        local maxScale = (targetscale * 3) / 2
        local minScale = targetscale / 2
        local ratio = FixedDiv(distZ, maxDistZ)
        scale = maxScale - FixedMul(ratio, maxScale - minScale)
    end

    --Set the splat visual scale
    floorlight.spritexscale = scale
    floorlight.spriteyscale = scale
end

-- Checks if mobj_t is invisible via state, sprite or flags.
---@param mo mobj_t
local function IsObjectInvisible(mo)
    if (mo.sprite == SPR_NULL) then return true end
    if (mo.state == S_INVISIBLE) then return true end
    if not mo.alpha then return true end
    if (mo.flags2 & MF2_DONTDRAW) then return true end

    return false
end

rawset(_G, "Corona_Color", Corona_Color)
rawset(_G, "Corona_Alpha", Corona_Alpha)
rawset(_G, "Corona_Scale", Corona_Scale)
rawset(_G, "Corona_State", Corona_State)
rawset(_G, "CoronaSplatScale", CoronaSplatScale)
rawset(_G, "Corona_UpdateZOffset", Corona_UpdateZOffset)
rawset(_G, "IsObjectInvisible", IsObjectInvisible)
