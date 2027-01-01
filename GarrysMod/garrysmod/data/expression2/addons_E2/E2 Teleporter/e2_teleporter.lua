print("===========================================")
print("====== NEXUS E2 Func: Teleporter 1.0 ======")
print("===========================================")

local ReUseList = {}

__e2setcost(50)
e2function number entity:teleport(vector pos)
    local Owner = self.player
    local Pass = false
    local Accept = false
    if not validEntity(this) then return -1 end 
    local isPlayer = this:IsPlayer()
    
    if not ReUseList[Owner:EntIndex()] then
        ReUseList[Owner:EntIndex()] = -1
    end
    
    if ReUseList[Owner:EntIndex()] == -1 then
        Pass = true
    elseif CurTime() > ReUseList[Owner:EntIndex()] then 
        Pass = true
    end
    
    if Pass then
        ReUseList[Owner:EntIndex()] = CurTime() + 5
        if not isOwner(self, this) then
            local friends = this:CPPIGetFriends()
            if type( friends ) != "table" then return -9 end
            for _,friend in pairs(friends) do
                if Owner == friend then Accept = true end
            end
        else
            Accept = true
        end
        
        if Accept then
            if isPlayer then
                if this:InVehicle() then this:ExitVehicle() end  
            end
            this:SetPos(Vector(pos[1], pos[2], pos[3]))
            return 1
        else
            return 0
        end
    else
        return -2
    end
end

__e2setcost(25)
e2function number entity:superTeleport(vector pos)
    local Pass = false
    if not validEntity(this) then return -1 end 
    if not self.player:IsAdmin() then return -5 end
    if this:IsPlayer() then
        if this:InVehicle() then this:ExitVehicle() end
    end
    this:SetPos(Vector(pos[1], pos[2], pos[3]))
    return 1
end

__e2setcost(nil)