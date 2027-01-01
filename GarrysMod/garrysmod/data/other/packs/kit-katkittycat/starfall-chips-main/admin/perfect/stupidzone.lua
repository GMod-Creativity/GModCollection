--@name StupidZone
--@author Kit 
--@model models/maxofs2d/hover_rings.mdl
--@shared
local radius = 1000
local active = true
local mode = "kill"
local allowAdmins = true
chip():disablePhysgun(true)
if SERVER then
    chip():setSolid(false)
    allowed = {
    }
    allowed[owner():getSteamID()] = true
    function isAllowed(ent)
        if not isValid(ent) then return end
        local sid
        if ent:isPlayer() then
            sid = ent:getSteamID()
        else
            local entowner = ent:getOwner()
            if isValid(entowner) then sid = entowner:getSteamID() else return false end
        end
        local function _() if not allowAdmins then return allowAdmins end local ply = find.playerBySteamID(sid) if not ply then return false else return ply:isAdmin() end end
        return allowed[sid] or _() or false
    end
    function specialKill(ply)
        if not isValid(ply) or not ply:isPlayer() then return end
        ply:setPos(Vector())
        ply:kill()
    end
end
local colors = {
    outline = Color(0,0,0),
    outlinemat = "models/wireframe",
    fill = Color(255,50,50,50),
    fillmat = "models/debug/debugwhite", -- You probably don't want to touch this
}
local modes = {
        kill = function(ent)
            if isAllowed(ent) then return end
            local classWhitelist = {
                ["starfall_hologram"] = true,
                ["predicted_viewmodel"] = true,
                ["physgun_beam"] = true,
                ["gmod_hands"] = true,
                ["starfall_processor"] = true,
                player_pickup = true,
                ["gmod_expression2"] = true,
                prop_vehicle_prisoner_pod = true,
                hl2mp_ragdoll = true,
            }
            if classWhitelist[ent:getClass()] or ent:isWeapon() then return end
            if ent:isPlayer() then
                specialKill(ent)
            else
                printConsole("Removing",ent)
                ent:remove()
            end
        end,
        build = function(ent)
            if not ent:isPlayer() or not ent.isBUILD then return end
            local buildweps = {
                ["gmod_tool"] = true,
                ["gmod_camera"] = true,
                ["weapon_medkit"] = true,
                ["weapon_armorkit"] = true,
                ["weapon_physgun"] = true,
                ["weapon_physcannon"] = true,
                ["laserpointer"] = true,
                ["remotecontroller"] = true,
                ["weapon_bugbait"] = true,
                ["none"] = true,
                ["weapon_petition"] = true,
                ["glide_repair"] = true,
            }
            local plyweps = ent:getWeapons()
            for _,wep in ipairs(plyweps) do
                if not isValid(wep) then continue end
                if not buildweps[wep:getClass()] then ent:stripWeapon(wep:getClass()) end
            end
        end,
        pvp = function(ent)
            if not ent:isPlayer() or not ent.isPVP then return end
            if ent:isPVP() and ent:getPVPModeEndTime() == 0xFFAAAC then return end
            local giveWhat = "weapon_fists"
            ent:giveWeapon(giveWhat)
        end,
    }

if CLIENT then -- Holos
    local basescale = radius/6
    local mdl = "models/holograms/hq_icosphere.mdl" 
    local holos = {
        wireframe = {
            styling = colors.outline, -- Use the colors table instead of modifying this directly
            mat = colors.outlinemat,
            outer = hologram.create(chip():getPos(),chip():getAngles(),mdl,Vector(basescale,basescale,basescale)),
            inner = hologram.create(chip():getPos(),chip():getAngles(),mdl,Vector(-basescale,-basescale,-basescale)),
        },
        fill = {
            styling = colors.fill,
            mat = colors.fillmat,
            outer = hologram.create(chip():getPos(),chip():getAngles(),mdl,Vector(basescale,basescale,basescale)),
            inner = hologram.create(chip():getPos(),chip():getAngles(),mdl,Vector(-basescale,-basescale,-basescale)),
        }
    }
    for _,holotable in pairs(holos) do
        if not holotable.styling or not holotable.mat then printMessage(4,"Missing defined styling for a hologram") continue end
        holotable.inner:setParent(chip())
        holotable.outer:setParent(chip())
        holotable.inner:setColor(holotable.styling)
        holotable.outer:setColor(holotable.styling)
        holotable.inner:setMaterial(holotable.mat)
        holotable.outer:setMaterial(holotable.mat)
        holotable.outer:suppressEngineLighting(true)
        holotable.inner:suppressEngineLighting(true)
    end
    net.receive("Zone_SizeUpdate",function()
        basescale = net.readUInt(16)/6
        for _,holotable in pairs(holos) do
            holotable.inner:setScale(-Vector(basescale,basescale,basescale))
            holotable.outer:setScale(Vector(basescale,basescale,basescale))
        end
    end)
    net.receive("Zone_RenderToggle",function()
        local renderHolo = net.readBool()
        for _,holotable in pairs(holos) do
            holotable.inner:setNoDraw(not renderHolo)
            holotable.outer:setNoDraw(not renderHolo)
        end
    end)
end
if SERVER then
    hook.add("PlayerSay", "Zone_AddNewPlayers", function(ply, text) 
        if ply ~= owner() then return end
        if not text:startsWith("zone") then return end
        local steamIdPattern = "(STEAM_%d:%d:%d+)"
        if text:startsWith("zone add") then
            local steamid = text:match("^zone add "..steamIdPattern)
            if not steamid then print("What the fuck are you doing? (invalid string)") return end
            allowed[steamid] = true
            print("Added",steamid)
        end
        if text:startsWith("zone remove") then
            local steamid = text:match("^zone remove "..steamIdPattern)
            if not steamid then print("What the fuck are you doing? (invalid string)") return end
            allowed[steamid] = nil
            print("Removed",steamid)
        end 
        if text:startsWith("zone mode") then
            local newmode = text:match("^zone mode (.*)")
            if not newmode or not modes[newmode] then print("Invalid mode") return end
            mode = newmode
            print("Changed mode to",newmode)
        end
        if text:startsWith("zone size") then
            local newsize = tonumber(text:match("^zone size (%d*)"))
            if not newsize then return end
            radius = newsize
            net.start("Zone_SizeUpdate") net.writeUInt(newsize,16)net.send()
        end
        if text == "zone list" then
            print("Allowed SteamIDs")
            for sid, _ in pairs(allowed) do
                print("-",sid)
            end
            print("Zone size:",radius)
            print("Current mode:",mode)
            print("Available modes:")
            for modename, _ in pairs(modes) do
                print("-",modename)
            end
        end
        if text == "zone toggle" then
            active = not active
            if active then
                print("Enabled the zone")
            else
                print("Disabled the zone")
            end
            net.start("Zone_RenderToggle") net.writeBool(active) net.send()
        end
        return true
    end)
    hook.add("StarfallUsed", "Zone_TouchToDie", function(activator) 
        specialKill(activator)
    end)
    local function enforce()
        if not active then return end
        local violators = find.inSphere(chip():getPos(),radius,function(ent)
            if ent:getOwner() == game.getWorld() or ent:entOwner() == game.getWorld() then return end
            return ent
        end)
        for _,ent in ipairs(violators) do
            if not isValid(ent) then continue end
            modes[mode](ent)
        end
    end
    timer.create("EnforceAdminZone",0.1,0,enforce)
end
