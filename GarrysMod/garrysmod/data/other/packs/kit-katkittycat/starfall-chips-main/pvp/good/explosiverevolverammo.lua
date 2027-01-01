--@name Explosive Revolver Bullets
--@author Kit
-- https://kitkatkittycat.nekoweb.org
--@server
--[[ 
     This chip is licensed under the
     	MIT License

	Copyright (c) 2026 Kit (kit-katkittycat)

	Permission is hereby granted, free of charge, to any person obtaining a copy of this software and
	associated documentation files (the "Software"), to deal in the Software without restriction, including
	without limitation the rights to use, copy, modify, merge, publish, distribute, sublicense, and/or sell
	copies of the Software, and to permit persons to whom the Software is furnished to do so, subject to the
	following conditions:

	The above copyright notice and this permission notice shall be included in all copies or substantial
	portions of the Software.
	
	THE SOFTWARE IS PROVIDED "AS IS", WITHOUT WARRANTY OF ANY KIND, EXPRESS OR IMPLIED, INCLUDING BUT NOT
	LIMITED TO THE WARRANTIES OF MERCHANTABILITY, FITNESS FOR A PARTICULAR PURPOSE AND NONINFRINGEMENT. IN NO
	EVENT SHALL THE AUTHORS OR COPYRIGHT HOLDERS BE LIABLE FOR ANY CLAIM, DAMAGES OR OTHER LIABILITY, WHETHER
	IN AN ACTION OF CONTRACT, TORT OR OTHERWISE, ARISING FROM, OUT OF OR IN CONNECTION WITH THE SOFTWARE OR THE
	USE OR OTHER DEALINGS IN THE SOFTWARE.
]]
hook.add("EntityFireBullets", "Explosivebullets", function(_,data)
    local ply = data.Attacker
    if ply ~= owner() then return end
    if not isValid(data.Inflictor) then return end
    if data.Inflictor:getClass() ~= "weapon_357" then return end
    return function(ply,traceresult)
        local hitpos = traceresult.HitPos
        local didit,err = pcall(function()
            local bomb = prop.create(hitpos,owner():getEyeAngles(),"models/props_phx/mk-82.mdl",true)
            bomb:setNoDraw(true)
            bomb:setCollisionGroup(COLLISION_GROUP.IN_VEHICLE)
            bomb:breakEnt()
        end)
        if not didit then printConsole("Failed to fire explosive bullet: Got error: "..err.message or err) end
    end
end)
