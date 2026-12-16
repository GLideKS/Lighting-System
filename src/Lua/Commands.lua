local function P_GetObjectName(name)
    local object = "MT_"..string.upper(name)

    if mobjinfo[_G[object]] then
        return _G[object]
    end

    return false
end

--Command to toggle coronas. Coronas are net safe!
COM_AddCommand("corona_toggle", function(p, arg)
    if corona_toggle then
        if not arg then
            corona_toggle = false
            print("\x85".."Coronas Disabled.")
            return
        end

        -- Object specific toggle

        local obj = P_GetObjectName(arg) -- Get the object's type

        if not obj then -- If none found, then end it here.
            print("\x85".."Object type ".."MT_"..string.upper(arg).." not found.")
            return
        end

        LoadedObjects[obj].specifichide = true -- Mark it as it's specifically hidden, until you toggle corona_toggle again.
        print("\x85".."Corona disabled for object type ".."MT_"..string.upper(arg))
    else
        corona_toggle = true
        print("\x83".."Coronas Enabled.")

        if gamestate != GS_LEVEL then return end -- Make sure we are in a map

        for mo in mobjs.iterate() do -- Enable coronas
            if not LightObjects[mo.type] then continue end
            if (mo.corona and mo.corona.valid) then continue end
            LoadedObjects[mo.type].specifichide = false
            InitCorona(mo)
        end
    end
end, COM_LOCAL)

--Same as corona_toggle but for hide_on_lite objects
COM_AddCommand("corona_litemode", function()
    if not lite_mode then
        lite_mode = true
        print("\x83".."Lite mode Enabled.")
    else
        lite_mode = false
        print("\x85".."Lite mode Disabled.")

		if not corona_toggle then return end
        if gamestate != GS_LEVEL then return end

        for mo in mobjs.iterate() do
            local cmobj = LightObjects[mo.type]
            if not (cmobj and cmobj.hide_on_lite) then continue end
            InitCorona(mo)
        end
    end
end, COM_LOCAL)

--Lite mode isn't enough? disable floorsprites in that case
COM_AddCommand("corona_floorlight", function()
    if floorsprites then
        floorsprites = false
        print("\x85".."Floor lights Disabled.")
    else
        floorsprites = true
        print("\x83".."Floor lights Enabled.")
		print("\130NOTE:\128Some Floor lights will appear again switching corona_toggle again or in the next map load")
    end
end, COM_LOCAL)

--Corona Size (acts as a multiplier)
CV_RegisterVar({
	name = "corona_size",
	defaultvalue = 1,
	PossibleValue = {MIN=0, MAX=FU*5},
    flags = CV_FLOAT|CV_CALL,
	func = function()
		if gamestate != GS_LEVEL then return end

		for mo in mobjs.iterate() do
            if not (mo.valid and (mo.type == MT_GKS_CORONA or mo.type == MT_GKS_CORONA_SPLAT)) then continue end

            if mo.floor then
                CoronaSplatScale(mo)
                continue
            end

            local t = mo.target
            mo.spritexscale, mo.spriteyscale = Corona_Scale(mo), Corona_Scale(mo) --alternative stacked scale
            mo.spriteyoffset = Corona_UpdateZOffset(mo, t)
		end
	end
})

--Corona Intensity. adjusts how bright are the coronas.
CV_RegisterVar({
	name = "corona_intensity",
	defaultvalue = 1,
	PossibleValue = {MIN=0, MAX=FU},
    flags = CV_FLOAT|CV_CALL,
    func = function()
		if gamestate != GS_LEVEL then return end

		for mo in mobjs.iterate() do
            if not (mo.valid and (mo.type == MT_GKS_CORONA or mo.type == MT_GKS_CORONA_SPLAT)) then continue end
            local tracer = mo.tracer

            mo.alpha = (mo.floor and tracer.alpha) or Corona_Alpha(mo)
		end
	end
})