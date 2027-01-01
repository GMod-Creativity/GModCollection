
include "Hud.lua"
include "shared.lua"
include "inputs.lua"
local InputPressed = SBEP.InputPressed
local Inputs = SBEP.Inputs

function ENT:Initialize()
	self.KeyPressed = {false,false,false,false,false,false,false,false,false,false;
		Fire=false,Toggle=false,WeapN=false,WeapP=false,ChainN=false,ChainP=false}
	self.Hud = vgui.Create( "SBEPWeaponSystem" )
	self.Hud.Ent = self
end

function ENT:OnRemove()
	if self.Vehicle then
		self.Vehicle.WeaponSystem = nil
	end
	self.Hud.Ent = nil
	self.Hud:Remove()
	self.Hud = nil
end

-- This gets run for each player whether they're in it the entity or not, needs resolving, perhaps check if in vehicle
function ENT:Think()
	if self.Hud:IsVisible() then
		if not vgui.CursorVisible() then
			local chainSelect = 0
			local weapSelect = 0
			for key=1,10 do
				if InputPressed(Inputs[Format("SELECT_%d",key)]) then
					if not self.KeyPressed[key] then
						chainSelect = key
						self.KeyPressed[key] = true
					end
				else
					if self.KeyPressed[key] then
						self.KeyPressed[key] = false
					end
				end
			end
			if InputPressed(Inputs.WEAP_SWITCH) then
				weapSelect, chainSelect = chainSelect, weapSelect
			end
			if InputPressed(Inputs.WEAPON_NEXT) then
				if not self.KeyPressed.WeapN then
					weapSelect = (self.Hud:GetCurrentWeapon() + 1)
					weapSelect = ((weapSelect-1) % self.Hud:GetWeapons())+1
					self.KeyPressed.WeapN = true
				end
			else
				if self.KeyPressed.WeapN then
					self.KeyPressed.WeapN = false
				end
			end
			if InputPressed(Inputs.WEAPON_PREV) then
				if not self.KeyPressed.WeapP then
					weapSelect = (self.Hud:GetCurrentWeapon() - 1)
					weapSelect = ((weapSelect-1) % self.Hud:GetWeapons())+1
					self.KeyPressed.WeapP = true
				end
			else
				if self.KeyPressed.WeapP then
					self.KeyPressed.WeapP = false
				end
			end
			if InputPressed(Inputs.CHAIN_NEXT) then
				if not self.KeyPressed.ChainN then
					chainSelect = (self.Hud:GetFiringChain() + 1)
					chainSelect = ((chainSelect-1) % self.Hud:GetFiringChains())+1
					self.KeyPressed.ChainN = true
				end
			else
				if self.KeyPressed.ChainN then
					self.KeyPressed.ChainN = false
				end
			end
			if InputPressed(Inputs.CHAIN_PREV) then
				if not self.KeyPressed.ChainP then
					chainSelect = (self.Hud:GetFiringChain() - 1)
					chainSelect = ((chainSelect-1) % self.Hud:GetFiringChains())+1
					self.KeyPressed.ChainP = true
				end
			else
				if self.KeyPressed.ChainP then
					self.KeyPressed.ChainP = false
				end
			end
			if weapSelect > 0 then
				self:SetCurrentWeapon(weapSelect)
			end
			if chainSelect > 0 then
				self:SetFiringChain(chainSelect)
			end
			if InputPressed(Inputs.FIRE) then
				if not self.KeyPressed.Fire then
					self:SetFiring(true)
					self.KeyPressed.Fire = true
				end
			else
				if self.KeyPressed.Fire then
					self:SetFiring(false)
					self.KeyPressed.Fire = false
				end
			end
			if InputPressed(Inputs.WEAP_TOGGLE) then
				if not self.KeyPressed.Toggle then
					self.Hud:GetLine(self.Hud:GetCurrentWeapon()
						):GetValue(self.Hud:GetFiringChain()+1):Toggle()
					self.KeyPressed.Toggle = true
				end
			else
				if self.KeyPressed.Toggle then
					self.KeyPressed.Toggle = false
				end
			end
		end
	end
end

function ENT:SetFiringChain(Chain, noReplicate)
	Chain = math.Clamp(
		Chain, 1, self.Hud:GetFiringChains() )
	self.Hud:SetFiringChain(Chain)
	if not noReplicate then
		RunConsoleCommand( "sbep_weapons_chain", Chain )
	end
end
usermessage.Hook( "sbep_weapons_chain", function( um )
	local ent = um:ReadEntity()
	if ent.SetFiringChain then
		ent:SetFiringChain(um:ReadShort(), true)
	end
end)

function ENT:SetFiringChains(Chains, noReplicate)
	Chains = math.Clamp(Chains, 1, 127)
	self.Hud:SetFiringChains(Chains)
	if not noReplicate then
		RunConsoleCommand( "sbep_weapons_chains", Chains )
	end
end
usermessage.Hook( "sbep_weapons_chains", function( um )
	local ent = um:ReadEntity()
	if ent.SetFiringChains then
		ent:SetFiringChains(um:ReadShort(), true)
	end
end)

function ENT:SetCurrentWeapon(Weapon, noReplicate)
	Weapon = math.Clamp(
		Weapon, 1, self.Hud:GetWeapons() )
	self.Hud:SetCurrentWeapon(Weapon)
	if not noReplicate then
		RunConsoleCommand( "sbep_weapons_weapon", Weapon )
	end
end
usermessage.Hook( "sbep_weapons_weapon", function( um )
	local ent = um:ReadEntity()
	if ent.SetCurrentWeapon then
		ent:SetCurrentWeapon(um:ReadShort(),true)
	end
end)

function ENT:SetWeapons(Weapons, noReplicate)
	Weapons = math.Clamp(Weapons, 1, 127)
	self.Hud:SetWeapons(Weapons)
	if not noReplicate then
		RunConsoleCommand("sbep_weapons_weapons",Weapons)
	end
end
usermessage.Hook( "sbep_weapons_weapons", function( um )
	local ent = um:ReadEntity()
	if ent.SetWeapons then
		ent:SetWeapons(um:ReadShort(), true)
	end
end)

function ENT:SetWeaponInfo( Weapon, Info, noReplicate )
	local label = self.Hud:GetWeaponInfoLabel(Weapon)
	label:SetColor(derma.GetDefaultSkin().text_normal)
	label:SetText(Info)
	local maxWidth = 0
	for row, line in pairs(self.Hud.Lines) do
		local label = line.Columns[#(line.Columns)]
		label:SizeToContents()
		local width = label:GetWide()
		if width > maxWidth then maxWidth = width end
	end
	self.Hud.Columns[#(self.Hud.Columns)]:SetWidth(maxWidth)
	self.Hud.pnlCanvas:SizeToContents()
	self.Hud:SizeToContents()
	if not noReplicate then
		RunConsoleCommand("sbep_weapons_info",Weapon,Info)
	end
end
usermessage.Hook( "sbep_weapons_info", function( um )
	local ent = um:ReadEntity()
	if ent.SetWeaponInfo then
		ent:SetWeaponInfo( um:ReadShort(),
			um:ReadString(), true )
	end
end)

function ENT:SetFiring(Bool, noReplicate)
	if not noReplicate then
		if Bool then
			RunConsoleCommand("+sbep_weapons_fire")
		else
			RunConsoleCommand("-sbep_weapons_fire")
		end
	end
	self.Firing = Bool
end
usermessage.Hook( "sbep_weapons_fire", function( um )
	local ent = um:ReadEntity()
	if ent.SetFiring then
		ent:SetFiring(um:ReadBool(), true)
	end
end)

function ENT:SetShouldFire( Chain, Weapon, Fire, noReplicate)
	Chain = math.Clamp(Chain, 1, self.Hud:GetFiringChains() )
	Weapon = math.Clamp(Weapon, 1, self.Hud:GetWeapons() )
	if type(Fire) == "number" then Fire = (Fire ~= 0) end
	self.Hud:SetShouldFire( Chain, Weapon, Fire )
	if not noReplicate then
		RunConsoleCommand("sbep_weapons_toggle",
			Chain, Weapon, Fire and "1" or "0")
	end
end
usermessage.Hook( "sbep_weapons_toggle", function( um )
	local ent = um:ReadEntity()
	if ent.SetShouldFire then
		ent:SetShouldFire( um:ReadShort(),
			um:ReadShort(),um:ReadBool(),true)
	end
end)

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
datastream.Hook("sbep_weapons_toggles",function(handler,_,_, decoded)
	local ent = decoded[1]
	local shouldFires = decoded[2]
	print(handler,ent)
	PrintTable(shouldFires)
	if ent.SetShouldFires then
		ent:SetShouldFires(decoded[2], true)
	end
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
		RunConsoleCommand("sbep_weapons_vehicle",
			Vehicle:EntIndex() )
	end
end
usermessage.Hook( "sbep_weapons_vehicle", function(um)
	local ent = um:ReadEntity()
	if ent.SetVehicle then
		ent:SetVehicle(um:ReadEntity(), true)
	end
end)

function ENT:OnEnter( vehicle )
	self.Hud:SetVisible(true)
end

function ENT:OnLeave( vehicle )
	self.Hud:SetVisible(false)
end