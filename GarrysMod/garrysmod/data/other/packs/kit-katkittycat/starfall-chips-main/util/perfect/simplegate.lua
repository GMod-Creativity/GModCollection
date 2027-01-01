--@name Simple Gate
--@author Kit (MIT License)
-- https://kitkatkittycat.nekoweb.org
--@shared
--@owneronly
--[[
            USAGE:
        Commands:
        - gate sync -- Synchronizes your friends list to gate's allowlist.
        - gate add <STEAMID> -- Adds someone to your gate allowlist. You don't need to do this on your friends.
        - gate remove <STEAMID> -- Removes someone from your gate allowlist.
        - gate list -- Shows all SteamIDs that are allowed to pass through the gate.
        Other:
        - You can convert props into gates by placing the chip on the prop you want to convert. This will delete the original prop and remove its constraints!
        - The chip automatically synchronizes players from your friends list when someone joins or you tell it to manually by using gate sync.
        - Since you can convert props into gates, the Tile Build addon allows making super convenient gates out of any prop available in Tile Build.
        - This works without admin, unless you try to convert somebody else's prop, at which point prop protection might stop you.
    This chip is licensed under the
    MIT License
    
    Copyright (c) 2026 Kit
    
    Permission is hereby granted, free of charge, to any person obtaining a copy
    of this software and associated documentation files (the "Software"), to deal
    in the Software without restriction, including without limitation the rights
    to use, copy, modify, merge, publish, distribute, sublicense, and/or sell
    copies of the Software, and to permit persons to whom the Software is
    furnished to do so, subject to the following conditions:
    
    The above copyright notice and this permission notice shall be included in all
    copies or substantial portions of the Software.
    
    THE SOFTWARE IS PROVIDED "AS IS", WITHOUT WARRANTY OF ANY KIND, EXPRESS OR
    IMPLIED, INCLUDING BUT NOT LIMITED TO THE WARRANTIES OF MERCHANTABILITY,
    FITNESS FOR A PARTICULAR PURPOSE AND NONINFRINGEMENT. IN NO EVENT SHALL THE
    AUTHORS OR COPYRIGHT HOLDERS BE LIABLE FOR ANY CLAIM, DAMAGES OR OTHER
    LIABILITY, WHETHER IN AN ACTION OF CONTRACT, TORT OR OTHERWISE, ARISING FROM,
    OUT OF OR IN CONNECTION WITH THE SOFTWARE OR THE USE OR OTHER DEALINGS IN THE
    SOFTWARE.
]]
local config = {
    allowed = {
        
    },
    gate = "models/hunter/blocks/cube3x3x025.mdl", -- Can be overriden by conversion
    offset = Vector(0,0,70),
    opencolor = Color(0,255,0,20),
    closedcolor = Color(255,0,0,20),
    gatemat = "lights/white",
    syncFriends = true,
}
config.allowed[owner():getSteamID()] = true
local function wemustexisttogether(gate)
    if not isValid(gate) then
        print("Something deleted the gate!")
        chip():remove()
    end
end
local opened = false
if SERVER then
    chip():setNocollideAll(true)
    local angles = owner():getAngles()
    local overridemode = false
    local overrideent = chip():isWeldedTo()
    if overrideent then chip():setParent() constraint.breakAll(chip()) overridemode = true end
    local success,gate
    if overridemode then 
        success,gate = pcall(function() return prop.create(overrideent:getPos(),overrideent:getAngles(),overrideent:getModel(),true) end)
    else
        success,gate = pcall(function() return prop.create(chip():getPos()+config.offset,Angle(90,angles[2],angles[3]),config.gate,true) end)
    end
    if overridemode then
        overrideent:remove()
        overrideent = nil
        chip():setPos(gate:getPos())
    end
    wemustexisttogether(gate)
    gate:setMaterial(config.gatemat)
    angles = nil
    local function gateOpener(open)
        if open then
            gate:setSolid(false)
            gate:setColor(config.opencolor)
        else
            gate:setSolid(true)
            gate:setColor(config.closedcolor)
        end
    end
    
    hook.add("Think", "CheckOpened", function()
        wemustexisttogether(gate)
        local nearby = find.inSphere(gate:getPos(),gate:getModelRadius(),function(ent)
            if not isValid(ent) then return end
            if ent:isVehicle() then
                ent = ent:getDriver()
            end
            if ent:isPlayer() and config.allowed[ent:getSteamID()] then return ent end
        end)
        if #nearby > 0 then opened = true else opened = false end
        gateOpener(opened)
    end)
    hook.add("PlayerSay", "ChatControl", function(ply, text)
        wemustexisttogether(gate)
        if ply ~= owner() or not text:startsWith("gate") then return end
        text = text:lower():trim()
        local add = text:match("^gate add (steam_%d:%d:%d+)")
        local rem = text:match("^gate remove (steam_%d:%d:%d+)")
        if add then
            add = add:upper()
            config.allowed[add] = true
            print(Color(77,255,77),"Added",add,"to gate whitelist")
            return true
        elseif rem then
            rem = rem:upper()
            config.allowed[rem] = false
            print(Color(255,77,77),"Removed",rem,"from gate whitelist")
            return true
        end
        if text == "gate list" then
            print(Color(215,215,0),"SteamIDs allowed to go through:")
            for sid,_ in pairs(config.allowed) do
                print(string.format("- %s",sid))
            end
        end
        if text == "gate sync" then
            print("Synchronizing Steam friends...")
            net.start("sv_requestSync") net.send(owner())
            return true
        end
    end)
    net.receive("SyncFriends",function()
        local sync = net.readTable()
        printConsole("Received new friends from client.\n"..table.toString(sync, "Inbounds sync:", true))
        table.merge(config.allowed,sync)
    end)
elseif CLIENT and config.syncFriends then
    local function syncFriends()
        local friends = find.allPlayers(function(ent)
            if ent:getFriendStatus() == 'friend' then return ent end
        end)
        local toSync = {}
        for complete,ply in ipairs(friends) do
            toSync[ply:getSteamID()] = true
            printConsole("Sending",ply,"to server as they are your friend (SteamID: "..ply:getSteamID()..")")
            if complete == #friends then
                printConsole("Done collecting friends.\n"..table.toString(toSync,"Outbound sync:",true))
                net.start("SyncFriends")
                net.writeTable(toSync)
                net.send()
            end
        end
    end
    syncFriends()
    hook.add("PlayerConnect", "friendSynchronizer", function(networkid, name, userid) 
        if player(userid):getFriendStatus() == "friend" then
            syncFriends()
        end
    end)
    net.receive("sv_requestSync",function()
        syncFriends()
    end)
end
