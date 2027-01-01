--@name MiniModUtil
--@author Kit
-- https://kitkatkittycat.nekoweb.org
--@server
local style = {
    white = Color(255,255,255),
    red = Color(255,100,100),
    green = Color(100,255,100),
    namecolor = Color(255,255,100),
    name = "MiniMod",
}
local cfg = {
    cmdprefix = ":",
    kill = {
        models = {
        "models/props_phx/ball.mdl",
        "models/props_phx/oildrum001_explosive.mdl",
        "models/props_phx/games/chess/black_queen.mdl",
        "models/Mechanics/gears2/gear_12t3.mdl",
        "models/maxofs2d/cube_tool.mdl",
        "models/props_combine/breendesk.mdl",
        "models/props_c17/oildrum001.mdl",
        "models/food/burger.mdl",
        "models/props_junk/garbage_plasticbottle003a.mdl",
        "models/props_c17/FurnitureWashingmachine001a.mdl",
        "models/props_junk/watermelon01.mdl",
        "models/props_c17/gravestone001a.mdl",
        "models/props_c17/statue_horse.mdl",
        "models/props/cs_assault/moneypallet.mdl",
        "models/props/cs_militia/militiarock05.mdl",
        "models/props/cs_militia/toilet.mdl",
        "models/props/de_nuke/lifepreserver.mdl",
        "models/extras/info_speech.mdl",
        "models/props_junk/gnome.mdl",
        "models/props_c17/furnituretoilet001a.mdl",
        "models/props_wasteland/prison_toilet01.mdl",
        },
        vehicleatkmodels = { -- These are for killing people in vanilla vehicles/seats, as they are protected from all prop damage. Use explosive props.
            "models/props_phx/oildrum001_explosive.mdl",
            "models/props_phx/mk-82.mdl",
            "models/props_phx/ww2bomb.mdl",
            "models/props_phx/torpedo.mdl",
            "models/props_phx/amraam.mdl",
        },
        cleanupdelay = 0.2,
        height = 110, -- Default: 110
    },
    ["goto"] = {
        howClose = 60 -- Default: 60
    },
    ["return"] = {
        logDeaths = true, -- When you die, you can :return to return to your death position
    }
}
 
local function findClosest(vec)
    -- Helper.
    -- Configuration: (hammer units).
    local dist = 60 -- Default: 60
    -- Check to x+
    if (vec + Vector(dist, 0, 0)):isInWorld() then
        return vec + Vector(dist, 0, 0)
    end
    -- Check x-
    if (vec + Vector(-dist, 0, 0)):isInWorld() then
        return vec + Vector(-dist, 0, 0)
    end
    -- Check y+
    if (vec + Vector(0, dist, 0)):isInWorld() then
        return vec + Vector(0, dist, 0)
    end
    -- Check y-
    if (vec + Vector(0, -dist, 0)):isInWorld() then
        return vec + Vector(0, -dist, 0)
    end
    -- Won't be checking z because it would be awkward to spawn on someone's head
    -- If through all that we fail then there's no place to put to
    if owner():isNoclipped() then return vec else return nil end
end                  
local function kill(ply)
    -- Shit ton of safety checks before we blast
    if not isValid(ply) then 
        print(style.namecolor,style.name,style.white,": ",style.red,"target not valid")  
        return 
    end
    if owner():isAlive() == false then 
        print(style.namecolor,style.name,style.white,": kill errored: ",style.red,"you're dead")  
        return 
    end
    if ply:isAlive() == false then
        print(style.namecolor,style.name,style.white,": kill errored: ",style.red,"target is already dead") return end
    if (owner():isBUILD() or ply:isBUILD()) and ply ~= owner() then 
        local blame -- True for owner, false for target
        if ply:isBUILD() then
            blame = false
        elseif owner():isBUILD() then
            blame = true
        end
        if blame then
            print(style.namecolor,style.name,style.white,": kill errored: ",style.red,"you're in build")
        else
            print(style.namecolor,style.name,style.white,": kill errored: ",style.red,"your target is in build")
        end
        return
    end
    local pos = ply:localToWorld(Vector(0,0,cfg.kill.height))
    local model
    if ply:inVehicle() then
        model = cfg.kill.vehicleatkmodels[math.random(#cfg.kill.vehicleatkmodels)]
    else
        model = cfg.kill.models[math.random(#cfg.kill.models)]
    end
    -- Select the random junk to throw
    if not pos:isInWorld() then print(style.namecolor,style.name,style.white,": kill errored: ",style.red,"target doesn't have enough open air above them") return end
    local success,killer = xpcall(function() return prop.create(pos,Angle(0,0,0),model,false) end, function() print(style.namecolor,style.name,style.white,": kill errored: ",style.red,"can't spawn killer") return end)
    if not success then return end
    local phys = killer:getPhysicsObject()
    -- This makes impact explosions more common if not guaranteed
    killer:setHealth(1)
    -- Woooosh- [PLAYER DEATH]
    phys:setVelocityInstantaneous(Vector(0,0,-50000))
    phys:setMass(50000)
    timer.simple(cfg.kill.cleanupdelay,function() if isValid(killer) then killer:breakEnt() end end)
    print(style.namecolor,style.name,style.green,string.format(': trying to kill "%s"',ply:getName()))
    
end

local function findPlayer(name)
    if not name then return nil end    
    local players = find.playersByName(name, false, false)
    if #players == 0 then
        local ply = find.playerBySteamID(name)
        if not isValid(ply) then 
            print(style.namecolor,style.name,style.red,": No players found!")
            return false
        end
        return ply
    elseif #players > 1 then
        print(style.namecolor,style.name,style.white,": ",style.red,string.format([[%u players match "%s"! Try using a SteamID instead!]],#players,name))
        return 
    end
    return players[1]
end
local function matchFind(text,cmd)
    local name = text:match("^"..cfg.cmdprefix..cmd.." (.+)")
    local ply = findPlayer(name)
    if not ply then return end
    return ply,ply:getName()
end
local returnstore = {
    pos = Vector(),
    vel = Vector(),
    ang = Angle(),
}
hook.add("PlayerSay", "GotoPlayer", function(ply, text) 
    if ply ~= owner() or not text:startsWith(cfg.cmdprefix) then return end
    text = text:lower()
    if text:startsWith(cfg.cmdprefix.."goto") then
        local ply,name = matchFind(text,"goto")
        if not isValid(ply) then return end
        print(style.namecolor,style.name,style.green,": "..string.format("Teleporting to %s",name))
        returnstore.pos = owner():getPos()
        returnstore.vel = owner():getVelocity()
        returnstore.ang = owner():getEyeAngles()
        owner():setPos(findClosest(ply:getPos()))
        return true
    end
    if text:startsWith(cfg.cmdprefix.."kill") then
        local ply = matchFind(text,"kill")
        kill(ply)
        return true
    end
    if text == cfg.cmdprefix.."return" then
        if returnstore.pos == Vector() then 
            print(style.namecolor,style.name,style.green,": You don't have anywhere to return to!")
            return true
        end
        owner():setPos(returnstore.pos)
        owner():setVelocity(returnstore.vel)
        if hasPermission("player.setEyeAngles",owner()) then owner():setEyeAngles(returnstore.ang) end
        print(style.namecolor,style.name,style.green,": Returned you to your previous position!")
        returnstore.pos = Vector()
        returnstore.vel = Vector()
        returnstore.ang = Angle()
        return true
    end
end)
if cfg["return"].logDeaths then
    hook.add("PlayerDeath", "ReturnToDeathpos", function(ply) 
        if ply ~= owner() then return end
        returnstore.pos = owner():getPos()
        returnstore.vel = owner():getVelocity()
        returnstore.ang = owner():getEyeAngles()
    end)
end