require "datastream"

ENT.Type 			= "anim"
ENT.Base 			= "base_gmodentity"
ENT.PrintName		= "Weapon Control System"
ENT.Author			= "fishface60"
ENT.Category		= "SBEP - Fighter Systems"
ENT.WireDebugName	= "Weapon Control"

ENT.Spawnable		= false
ENT.AdminSpawnable	= true
ENT.Owner			= nil
ENT.CPL				= nil

ENT.FiringChain		= 1
ENT.FiringChains	= 1
ENT.Weapon			= 1
ENT.Weapons			= 1
ENT.Firing			= false

list.Set("SBEP_Systems", "Weapons", {
	sbep_systems_setsystem = "Weapons",
	Material = "sbep/weapons",
	PanelControls = function(CPanel)
		CPanel:AddControl("Slider", {
			Command = "sbep_systems_weapons",
			Label = "Weapons",
			Description = [[
The Number of weapons available for
the weapon system to fire.]],
			Type = "Integer",
			Min = 1, Max = 127}
		)
		CPanel:AddControl("Slider", {
			Command = "sbep_systems_chains",
			Label = "Firing Chains",
			Description = [[
The Number of firing chains available
for you to switch between.]],
			Type = "Integer",
			Min = 1, Max = 127}
		)
	end,
	SpawnFunction = function(STool, tr)
		print("STool",STool,"Trace",tr)
		
		if ( !tr.Hit ) then return end

		local SpawnPos = tr.HitPos + tr.HitNormal * 16 + Vector(0,0,20)

		local ent = ents.Create( "sbep_system_weapons" )
		ent:SetPos( tr.HitPos + tr.HitNormal*16 )
		ent:Spawn()
		ent:Activate()
		local chains, weapons = STool:GetClientNumber("chains"), STool:GetClientNumber("weapons")
		
		timer.Simple(0.5, function() 
			ent:SetFiringChains( chains )
			ent:SetWeapons( weapons )
		end)
		
		return ent
		
	end}
)