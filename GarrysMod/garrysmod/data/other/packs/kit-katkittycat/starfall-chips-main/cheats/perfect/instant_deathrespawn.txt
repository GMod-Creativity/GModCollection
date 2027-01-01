--@name Instant DeathRespawn
--@author Kit
-- https://kitkatkittycat.nekoweb.org
--@server
--[[
        WHAT THIS DOES:
        - Instantly respawns you at your death point without waiting for you to press Space.
        PRIVILEGES REQUIRED:
        - player.setPos on yourself (chip owner)
        OPTIONAL PRIVILEGES:
        - player.setEyeAngles on yourself -- Used for restoring your eye angles after respawn.
        - player.addVelocity on yourself -- Used for restoring your speed.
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
local self = owner()
local perms = {
    setPos = hasPermission("player.setPos",self),
    setAngs = hasPermission("player.setEyeAngles",self),
    addVel = hasPermission("player.addVelocity",self), -- TIP OF THE DAY: Did you know that Player:addVelocity just calls SetVelocity under the hood?
}
if not perms.setPos then print("Missing owner setpos privilege!") return end
hook.add("PlayerDeath", "InstantDeathRespawn", function(ply) 
    if ply == self then 
        local save = {
            ang = self:getEyeAngles(), -- Saving the eye angles prior to respawn
            vel = self:getVelocity(),
            pos = self:getPos(),
        }
        hook.add("Tick", "InstantDeathRespawn_Delay", function() 
            hook.remove("Tick", "InstantDeathRespawn_Delay")
            self:setPos(save.pos,true)
            if perms.setAngs then
                self:setEyeAngles(save.ang)
            end
            if perms.addVel then
                self:addVelocity(save.vel)
            end
        end)
    end
end)