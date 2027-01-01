--@name Shitbait
--@author Kit
-- https://kitkatkittycat.nekoweb.org
--@server
--[[
	WHAT THIS DOES:
	   - Your bugbaits will kill players and break/delete props
	FUNCTION FACTS:
	   - Player:kill() - Killing players
	   - Entity:remove() - Removing props
	   - Entity:breakEnt() - Breaking props (functions the same as Entity:remove() for props without break animations)
	   - Entity:applyDamage() - Killing NPCs
	   - Entity:setHealth()
	QUALITY LEVEL:
	    Good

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
hook.add("EntityRemoved", "PoopThrower", function(ent) 
    if ent:getClass() ~= "npc_grenade_bugbait" or ent:entOwner() ~= owner() then return end
    local baitPos = ent:getPos()
    local playersNearby = find.inSphere(baitPos,20,function(nearby)
        if not isValid(nearby) then return end
        if nearby == owner() or nearby:getOwner() == game.getWorld() or nearby:isWeapon() or nearby:getClass() == "predicted_viewmodel" then return end
        return nearby
    end)
    for _,ent in ipairs(playersNearby) do
        if ent:isPlayer() then
            ent:kill()
            return
        elseif ent:isNPC() then
            ent:setHealth(1)
            ent:applyDamage(1)
            return
        elseif ent:isGlideVehicle() then
            ent:applyDamage(500000000000)
            return
        else
            xpcall(function()ent:breakEnt()end,function()ent:remove()end)
            return
        end
    end
end)
hook.add("Think","M2Attack",function()
    if owner():isBUILD() then return end
    local heldWep = owner():getActiveWeapon() or owner():getWeapon("weapon_physgun")
    if not isValid(heldWep) then return end
    if heldWep:getClass() ~= "weapon_bugbait" or not owner():keyDown(IN_KEY.ATTACK2) then return end
    local cringe = find.inSphere(owner():getPos(),200,function(ent)
        if (ent:isPlayer() or ent:isNPC()) and ent ~= owner() then return ent end
    end)
    for _,ply in ipairs(cringe) do
        if ply:isNPC() then
            ply:setHealth(1)
            ply:applyDamage(1)
        elseif ply:isPlayer() then
            ply:kill()
        end
    end
end)
    
