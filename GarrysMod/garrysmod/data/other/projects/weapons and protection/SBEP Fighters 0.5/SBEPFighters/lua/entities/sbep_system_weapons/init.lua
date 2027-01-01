
AddCSLuaFile "cl_init.lua"
AddCSLuaFile "Hud.lua"
AddCSLuaFile "shared.lua"
include "shared.lua"

local function getWeaponSystem(player)
	return player:GetVehicle() and player:GetVehicle().WeaponSystem
end

local outNames = { "Chain", "Chains", "Weapon", "Weapons", "Firing" }
local inNames = { "Fire", "Weapons", "Weapon", "Chains", "Chain" }

function ENT:Initialize()
	if file.Exists("../models/Slyfo/rover1_battery.mdl") then
		self.Entity:SetModel( "models/Slyfo/rover1_battery.mdl" )
	else
		self.Entity:SetModel( "models/Items/car_battery01.mdl" )
	end
	self.Entity:SetName("Weapon Controller")
	self.Entity:PhysicsInit( SOLID_VPHYSICS )
	self.Entity:SetMoveType( MOVETYPE_VPHYSICS )
	self.Entity:SetSolid( SOLID_VPHYSICS )
	
	if WireAddon then
		local tOutNames = table.Copy(outNames)
		table.insert(tOutNames, "HP1")
		local tInNames = table.Copy(inNames)
		table.insert(tInNames, "Info1")
		local tInTypes = {[6] = "STRING"}
		
		self.Inputs = WireLib.CreateSpecialInputs( self.Entity, tInNames, tInTypes )
		self.Outputs = WireLib.CreateOutputs(self.Entity,tOutNames)
		WireLib.TriggerOutput(self,"Chain",1)
		WireLib.TriggerOutput(self,"Chains",1)
		WireLib.TriggerOutput(self,"Weapon",1)
		WireLib.TriggerOutput(self,"Weapons",1)
	end	
		
	local phys = self.Entity:GetPhysicsObject()
	if (phys:IsValid()) then
		phys:Wake()
		phys:EnableGravity(true)
		phys:EnableDrag(true)
		phys:EnableCollisions(true)
	end
    self.Entity:SetKeyValue("rendercolor", "255 255 255")
	self.PhysObj = phys
end

function ENT:SpawnFunction( ply, tr )
	if ( !tr.Hit ) then return end

	local SpawnPos = tr.HitPos + tr.HitNormal * 16 + Vector(0,0,20)

	local ent = ents.Create( "sbep_system_weapons" )
	ent:SetPos( SpawnPos )
	ent:Spawn()
	ent:Activate()
	ent.SPL = ply

	return ent
end

function ENT:TriggerInput(iname, value)
	if not iname or not value then return end
	local WireFunc = Format("Wire_%s",iname)
	if iname == "Fire" then self:SetFiring( value ~= 0 )
	elseif iname == "Weapons" then self:SetWeapons( value )
	elseif iname == "Weapon" then self:SetCurrentWeapon( value )
	elseif iname == "Chains" then self:SetFiringChains( value )
	elseif iname == "Chain" then self:SetFiringChain( value )
	else
		local SetInfo = string.match(iname, "Info(%d+)")
		if SetInfo then
			self:SetWeaponInfo( tonumber(SetInfo), value )
		end
	end
	
end

function ENT:SetFiringChain(Chain, noReplicate)
	Chain = math.Clamp(Chain, 1, self:GetFiringChains() )
	if WireAddon then
		WireLib.TriggerOutput(self,"Chain",Chain)
		for Weapon = 1, self.Weapons do
			local shouldFire = self:GetFiring()
				and self:GetShouldFire( Chain, Weapon )
			WireLib.TriggerOutput( self, Format("HP%d",Weapon), shouldFire and 1 or 0 )
		end
	end
	if not noReplicate then
		umsg.Start( "sbep_weapons_chain",
			RecipientFilter():AddAllPlayers() )
			umsg.Entity(self)
			umsg.Short(Chain)
		umsg.End()
	end
	self.FiringChain = tonumber(Chain)
end
function ENT:GetFiringChain()
	return self.FiringChain
end
concommand.Add("sbep_weapons_chain",function(player,command,args)
	print( player, command, unpack(args) )
	local ent = getWeaponSystem(player)
	if ent then
		ent:SetFiringChain( tonumber(args[1]) )
	end
end)

function ENT:SetFiringChains(Chains, noReplicate)
	Chains = math.Clamp(Chains, 1, 127 )
	if WireAddon then
		WireLib.TriggerOutput(self,"Chains",Chains)
	end
	if not noReplicate then
		umsg.Start( "sbep_weapons_chains",
			RecipientFilter():AddAllPlayers() )
			umsg.Entity(self)
			umsg.Short(Chains)
		umsg.End()
	end
	self.FiringChains = tonumber(Chains)
end
function ENT:GetFiringChains()
	return self.FiringChains
end
concommand.Add("sbep_weapons_chains",function(player,command,args)
	print( player, command, unpack(args) )
	local ent = getWeaponSystem(player)
	if ent then
		ent:SetFiringChains( tonumber(args[1]) )
	end
end)

function ENT:SetWeapon(Weapon, noReplicate)
	Weapon = math.Clamp(Weapon, 1, self:GetWeapons() )
	if WireAddon then 
		WireLib.TriggerOutput(self,"Weapon",Weapon)
	end
	if not noReplicate then
		umsg.Start( "sbep_weapons_weapon",
			RecipientFilter():AddAllPlayers() )
			umsg.Entity(self)
			umsg.Short(Weapon)
		umsg.End()
	end
	self.Weapon = tonumber(Weapon)
end
function ENT:GetWeapon()
	return self.Weapon
end
concommand.Add("sbep_weapons_weapon",function(player,command,args)
	print( player, command, unpack(args) )
	local ent = getWeaponSystem(player)
	if ent then
		ent:SetWeapon( tonumber(args[1]), true )
	end
end)

function ENT:SetWeapons(Weapons, noReplicate)
	Weapons = math.Clamp(Weapons, 1, 127 )
	if WireAddon then
		local tInNames  = table.Copy( inNames)
		local tInTypes  = {}
		local tOutNames = table.Copy(outNames)
		for Weapon = 1, Weapons do
			table.insert( tInNames,Format("Info%d",Weapon) )
			tInTypes[Weapon+5] = "STRING"
			table.insert( tOutNames, Format("HP%d",Weapon) )
		end
		WireLib.AdjustSpecialInputs( self, tInNames, tInTypes )
		WireLib.AdjustOutputs(self,tOutNames)
		
	end
	if not noReplicate then
		umsg.Start( "sbep_weapons_weapons",
			RecipientFilter():AddAllPlayers() )
			umsg.Entity(self)
			umsg.Short(Weapons)
		umsg.End()
	end
	self.Weapons = tonumber(Weapons)
end
function ENT:GetWeapons()
	return self.Weapons
end
concommand.Add("sbep_weapons_weapons",function(player,command,args)
	print( player, command, unpack(args) )
	local ent = getWeaponSystem(player)
	if ent then
		ent:SetWeapons( tonumber(args[1]), true )
	end
end)

function ENT:SetWeaponInfo( Weapon, Info, noReplicate )
	if not noReplicate then
		umsg.Start( "sbep_weapons_info",
			RecipientFilter():AddAllPlayers() )
			umsg.Entity(self)
			umsg.Short(Weapon)
			umsg.String(Info)
		umsg.End()
	end
end
concommand.Add("sbep_weapons_info", function(player,command,args)
	print( player, command, unpack(args) )
	local ent = getWeaponSystem(player)
	if ent then
		ent:SetWeaponInfo( tonumber(args[1]), args[2], true )
	end
end)

function ENT:SetFiring(Bool, noReplicate)
	if type(Bool) == "number" then Bool = Bool ~= 0 end
	if WireAddon then
		local Firing = Bool and 1 or 0
		WireLib.TriggerOutput(self, "Firing", Firing)
		for Weapon = 1, self.Weapons do
			local bShouldFire = self:GetShouldFire(self:GetFiringChain(),Weapon)
			WireLib.TriggerOutput(self, Format("HP%d",Weapon), bShouldFire and Firing or 0)
		end
	end
	if not noReplicate then
		umsg.Start( "sbep_weapons_fire",
			RecipientFilter():AddAllPlayers() )
			umsg.Entity(self)
			umsg.Bool(Bool)
		umsg.End()
	end
	self.Firing = tobool(Bool)
end
function ENT:GetFiring()
	return self.Firing
end
concommand.Add("+sbep_weapons_fire",function(player,command,args)
	print( player, command, unpack(args) )
	local ent = getWeaponSystem(player)
	if ent then
		ent:SetFiring( true, true )
	end
end)
concommand.Add( "-sbep_weapons_fire", function(player,command,args)
	print( player, command, unpack(args) )
	local ent = getWeaponSystem(player)
	if ent then
		ent:SetFiring( false, true )
	end
end)

function ENT:SetShouldFire( Chain, Weapon, Fire, noReplicate )
	Chain = math.Clamp(Chain, 1, self:GetFiringChains() )
	Weapon = math.Clamp(Weapon, 1, self:GetWeapons() )
	if type(Fire) == "number" then Fire = (Fire ~= 0) end
	self.ShouldFire = self.ShouldFire or {}
	self.ShouldFire[Chain] = self.ShouldFire[Chain] or {}
	self.ShouldFire[Chain][Weapon] = Fire
	if not noReplicate then
		umsg.Start( "sbep_weapons_toggle",
			RecipientFilter():AddAllPlayers() )
			umsg.Entity(self)
			umsg.Short(Chain)
			umsg.Short(Weapon)
			umsg.Bool(Fire)
		umsg.End()
	end
end
function ENT:GetShouldFire( Chain, Weapon )
	return self.ShouldFire and self.ShouldFire[Chain] and self.ShouldFire[Chain][Weapon]
end
concommand.Add( "sbep_weapons_toggle", function(player,command,args)
	print( player, command, unpack(args) )
	local ent = getWeaponSystem(player)
	if ent then
		ent:SetShouldFire( tonumber(args[1]),
			tonumber(args[2]), tonumber(args[3]), false)
	end
end)

-- ShouldFires is a 2d table of Sets and Weapons with the value being
-- whether it should fire
function ENT:SetShouldFires( ShouldFires, noReplicate )
	for Chain, Weapon in pairs(ShouldFires) do
		for Weapon, ShouldFire in pairs(Weapon) do
			self:SetShouldFire(Chain,Weapon,ShouldFire, true)
		end
	end
	if not noReplicate then
		datastream.StreamToClients(player.GetAll(),
			"sbep_weapons_toggles", {self, self.ShouldFire} )
	end
end
datastream.Hook("sbep_weapons_toggles", function(_, handler, _, _, decoded)
		--[[
		print(handler,decoded[1])
		PrintTable(decoded[2])
		--]]
		decoded[1]:SetShouldFires(decoded[2], true)
end)

function ENT:SetVehicle( Vehicle, noReplicate )
	if Vehicle then
		self.Vehicle = Vehicle
		Vehicle.WeaponSystem = self
	else
		self.Vehicle.WeaponSystem = nil
		self.Vehicle = nil
	end
	if not noReplicate then
		umsg.Start("sbep_weapons_vehicle",
			RecipientFilter():AddAllPlayers())
			umsg.Entity(self)
			umsg.Entity(Vehicle)
		umsg.End()
	end
end
concommand.Add( "sbep_weapons_vehicle", function(player,command,args)
	print( player, command, unpack(args) )
	local ent = getWeaponSystem(player)
	if ent then
		ent:SetVehicle( ents.GetByIndex(tonumber(args[1])), true )
	end
end)
 
hook.Add("PlayerEnteredVehicle","SBEPHudShow",function(pl,veh)
	local weaponSystem = veh.WeaponSystem
	if weaponSystem ~= nil then
		pl:SendLua(Format("ents.GetByIndex(%d):OnEnter(ents.GetByIndex(%d))",
			weaponSystem:EntIndex(),veh:EntIndex()))
	end
end)
hook.Add("PlayerLeaveVehicle","SBEPHudHide",function(pl,veh)
	local weaponSystem = veh.WeaponSystem
	if weaponSystem ~= nil then
		pl:SendLua(Format("ents.GetByIndex(%d):OnLeave(ents.GetByIndex(%d))",
			weaponSystem:EntIndex(),veh:EntIndex()))
	end
end)

function ENT:Touch( ent )
	if ent:IsVehicle() then
		self:SetVehicle( ent )
	end
end

function ENT:OnRemove()
end

---[[ Get it working first
function ENT:PreEntityCopy()
	local WeaponDupeInfo = {}
	if self.Vehicle then WeaponDupeInfo.Vehicle = self.Vehicle:EntIndex() end
	if self.FiringChains then WeaponDupeInfo.FiringChains = self.FiringChains end
	if self.FiringChain then WeaponDupeInfo.FiringChain = self.FiringChain end
	if self.Weapons then WeaponDupeInfo.Weapons = self.Weapons end
	if self.Weapon then WeaponDupeInfo.Weapon = self.Weapon end
	if self.ShouldFire then WeaponDupeInfo.ShouldFire = table.Copy(self.ShouldFire) end
	duplicator.StoreEntityModifier(self.Entity,"WeaponDupeInfo",WeaponDupeInfo)
	if WireAddon then
		duplicator.StoreEntityModifier(self.Entity,"WireDupeInfo",WireLib.BuildDupeInfo(self.Entity))
	end
end

-- Has to be delayed as the clientside entity doesn't exist yet
local function DelayedApply(self,CreatedEntities,EntMods)
	local WInfo = EntMods.WeaponDupeInfo
	if WInfo then
		if WInfo.Vehicle then self:SetVehicle(CreatedEntities[WInfo.Vehicle]) end
		if WInfo.FiringChains then self:SetFiringChains(WInfo.FiringChains) end
		if WInfo.FiringChain then self:SetFiringChain(WInfo.FiringChain) end
		if WInfo.Weapons then self:SetWeapons(WInfo.Weapons) end
		if WInfo.Weapon then self:SetWeapon(WInfo.Weapon) end
		if WInfo.ShouldFire then self:SetShouldFires(WInfo.ShouldFire) end
	end
end

function ENT:PostEntityPaste(Player,Ent,CreatedEntities)
	local EntMods = Ent.EntityMods
	if EntMods then
		---[[ Delay as Clientside entity isn't fully duped yet
		timer.Simple(1, DelayedApply,
			self, CreatedEntities,
			EntMods
		)
		--]] Wire must be applied immediately or all the connections will be lost
		local WireInfo = EntMods.WireDupeInfo
		if WireInfo and WireAddon then
			WireLib.ApplyDupeInfo(Player, Ent, WireInfo, function(id) return CreatedEntities[id] end)
		end
	end
end
--]]
