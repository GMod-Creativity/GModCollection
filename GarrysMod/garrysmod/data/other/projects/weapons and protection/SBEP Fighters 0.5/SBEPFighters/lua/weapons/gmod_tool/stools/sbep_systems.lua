if (CLIENT and GetConVarNumber("CAF_UseTab") == 1) then 
	TOOL.Tab = "Custom Addon Framework"
	TOOL.Category		= "SBEP"	
else
	TOOL.Category		= "Construction"
end

TOOL.Name			= "#Fighter Systems" 
TOOL.Command 		= nil 
TOOL.ConfigName 	= ""

TOOL.ClientConVar["system"] = "Weapons"
TOOL.ClientConVar["weapons"] = "1"
TOOL.ClientConVar["chains"] = "1"

if SERVER then
	CreateConVar('sbox_maxsbep_systems', 2)
		
	function TOOL:LeftClick( trace )
		if not self:GetSWEP():CheckLimit("sbep_systems") then return false end
		
		local player = self:GetOwner()		
		local entity = list.Get("SBEP_Systems")[self:GetClientInfo("system")].SpawnFunction(self, trace)
		
		player:AddCount("sbep_systems", entity)
		
		undo.Create("sbep_system")
			undo.AddEntity(entity)
			undo.SetPlayer(player)
		undo.Finish()
		
		player:AddCleanup("sbep_systems", entity)
		
		return true
	end
end

if CLIENT then

	language.Add( "Tool_sbep_systems_name", "SBEP Fighter Systems" )
	language.Add( "Tool_sbep_systems_desc", "Spawns Fighter Systems" )
	language.Add( "Tool_sbep_systems_0", "Select and configure from context menu" )

	local function BuildPanel(CPanel)
		CPanel:ClearControls()
		--local self = LocalPlayer():GetWeapon()
		local Systems = list.Get("SBEP_Systems")
		CPanel:AddControl("Header", { 	
				Text = "Tool_sbep_systems_name", 
				Description = "Tool_sbep_systems_desc" 
			}
		)

		CPanel:AddControl("MaterialGallery", {
				Label = "Systems Selection",
				Description = "The Fighter Systems available to spawn",
				Options = Systems,
				Height = 100, Width = 100,
				Rows = 2
			}
		)
		Systems[LocalPlayer():GetInfo("sbep_systems_system")].PanelControls(CPanel)
	end

	function TOOL.BuildCPanel(CPanel)
		BuildPanel(CPanel)
	end

	local function UpdatePanel()
		local panel = GetControlPanel( "sbep_systems" )
		if panel then
			BuildPanel( panel )
		end
	end

	concommand.Add( "sbep_systems_setsystem", function(_,_,args)
		RunConsoleCommand("sbep_systems_system", args[1])
		timer.Simple( 0.05, UpdatePanel )
	end)
end