TOOL.Category	= "Constraints"
TOOL.Name		= "#Super Parent Multi"
TOOL.Command	= nil
TOOL.ConfigName = ""

TOOL.SelectedProps = {}
TOOL.Props = {}
TOOL.ClientConVar["phys"] = 0

if(CLIENT) then
	language.Add("Tool_superparentmulti_name", "Super Parent Multi")
	language.Add("Tool_superparentmulti_desc", "Super Parent Props multi")
	language.Add("Tool_superparentmulti_0", "Left click - selects/deselects props. Right click - Apply.")
	language.Add("Tool_superparentmulti_1", "Left click - selects/deselects props. Right click - Apply.")
	language.Add("Undone_superparentmulti", "Undone Parent Multi")
	language.Add("Cleanup_superparentmulti", "Parent Multi")
end


function TOOL:SelectEnt(ent)
	local Col = table.Count(self.SelectedProps)
	local Prop = {}
	Prop.ent = ent
	Prop.r, Prop.g, Prop.b, Prop.a = ent:GetColor()
	table.insert(self.SelectedProps, Prop)
	table.insert(self.Props, ent)
	if ( Col == 0 ) then
		ent:SetColor(0, 255, 0, 255)
	else
		ent:SetColor(170, 0, 255, 255)
	end
end

function TOOL:UnSelectEnt(ent)
	for k, Prop in pairs(self.SelectedProps) do
		if(Prop.ent == ent) then
			Prop.ent:SetColor(Prop.r, Prop.g, Prop.b, Prop.a)
			table.remove(self.SelectedProps, k)
			table.remove(self.Props, k)
		end
	end
end

function TOOL:Parent()
	local Num = table.Count(self.SelectedProps)
	local Ent1 = self.Props[1]
	local Ent2 = self.Props[Num]
	local physic = self:GetClientNumber("phys")
	if(table.Count(self.SelectedProps) > 1) then
		for k, v in pairs(self.SelectedProps) do
			if(v.ent:IsValid()) then
				v.ent:SetColor(v.r, v.g, v.b, v.a)
			end
		end
		Ent2:SetParent( Ent1 );
		if( physic == 1 ) then
		constraint.Weld(Ent1, Ent2, 0, 0, 0)
		end
		table.remove(self.SelectedProps, Num)
		table.remove(self.Props, Num)
		self:Parent()
		return true
	else
		self:ClearSelectedProps()
		self:GetOwner():PrintMessage(HUD_PRINTTALK, "Parenting finish.")
		return false
	end
end

function TOOL:ClearSelectedProps()
	if(table.Count(self.SelectedProps) > 0) then
		for k, v in pairs(self.SelectedProps) do
			if(v.ent:IsValid()) then
				v.ent:SetColor(v.r, v.g, v.b, v.a)
			end
		end
		self.SelectedProps = {}
		self.Props = {}
		return true
	else
		return false
	end
end



function TOOL:CheckEnt(ent)
	local FoundIt = false
	if(table.Count(self.SelectedProps) == 0) then
		return false
	end
	for k, Prop in pairs(self.SelectedProps) do
		if(Prop.ent == ent) then
			FoundIt = true
		end
	end
	if(FoundIt == true) then
		return true
	else
		return false
	end
end


function TOOL:LeftClick(tr)
		if(CLIENT) then return true end
			local state = self:GetStage()
			local ent = tr.Entity
			if ( state == 0 ) then
				self:SetStage(1)
				self:GetOwner():PrintMessage(HUD_PRINTTALK, "Parent selected..select more props to link with the parent")
			end

			if(self:CheckEnt(ent)) then
				self:UnSelectEnt(ent)
				else
				self:SelectEnt(ent)
				
			end
		
	return true
end

function TOOL:RightClick(tr)
	if(CLIENT) then return true end
	self:Parent()

end

function TOOL:Reload(tr)
	if(CLIENT) then return true end
	self:ClearSelectedProps()
end


function TOOL.BuildCPanel(CPanel)
	CPanel:AddControl( "Label", { Text = "The first prop you select, is the parent, all other props will be linked to the first prop. Right click to finish the operation. to add more props, start a new operation, select the same parent prop as before and add further ones.", Description  = "Text" }  )
	CPanel:AddControl( "Label", { Text = "", Description	= "space" }  )
	CPanel:AddControl("CheckBox", {Label = "Superparent mode", Command = "superparentmulti_phys"} )
	CPanel:AddControl( "Label", { Text = "Superparent mode, parenting with some kind of physical proberties", Description	= "How to 1" }  )
end