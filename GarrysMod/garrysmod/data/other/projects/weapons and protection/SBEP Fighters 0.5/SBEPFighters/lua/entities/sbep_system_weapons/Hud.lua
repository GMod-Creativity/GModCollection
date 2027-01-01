do -- SBEPWeaponSystemListViewColumn, when clicked it changes the firing chain to its number
	local PANEL = {}

	function PANEL:DoClick()
		local chain = self:GetColumnID() - 1
		self:GetParent().Ent:SetFiringChain( chain )
		--RunConsoleCommand("sbep_weapons_chain",self:GetParent().Entity:EntIndex(),weapon)
		Msg("Chain changed to ",chain,"\n")
	end

	derma.DefineControl( "SBEPWeaponSystemListViewColumn", "", PANEL, "DListView_Column" )
end

do -- SBEPWeaponSystemWeaponSelect, when clicked it changes the weapon to its number
	local PANEL = {}

	function PANEL:DoClick()
		local weapon = self:GetParent():GetID()
		local weapSys = self:GetParent():GetParent():GetParent().Ent
		weapSys:SetCurrentWeapon( weapon )
		--RunConsoleCommand("sbep_weapons_weapon",weapSys.Entity:EntIndex(),weapon)
		Msg("Weapon changed to ",weapon,"\n")
	end

	derma.DefineControl( "SBEPWeaponSystemWeaponSelect", "", PANEL, "DButton" )
end

do -- SBEPWeaponSystem, based off the ListView
	local PANEL = {}

	function PANEL:GetWeaponButton(Weapon)
		return self:GetLine(Weapon):GetValue(1)
	end

	function PANEL:GetWeaponInfoLabel(Weapon)
		return self:GetLine(Weapon):GetValue(self:GetFiringChains()+2)
	end

	function PANEL:SetFiringChain(Chain)
		-- Gets the default skin to use with precedence for gamemode, user selection then the base default
		local skinTable = derma.GetDefaultSkin()
		self.Columns[self:GetFiringChain()+1].Header:SetColor(skinTable.text_bright)
		self.Columns[Chain+1].Header:SetColor(skinTable.text_highlight)
		self.FiringChain = Chain
	end
	function PANEL:GetFiringChain()
		self.FiringChain = self.FiringChain or 0
		return self.FiringChain
	end

	function PANEL:SetCurrentWeapon(Weapon)
		local skinTable = derma.GetDefaultSkin()
		if self:GetCurrentWeapon() ~= 0 then
			self:GetWeaponButton(
				self:GetCurrentWeapon()):SetColor(skinTable.text_bright)
		end
		self:GetWeaponButton(Weapon):SetColor(skinTable.text_highlight)
		self.CurrentWeapon = Weapon
	end
	function PANEL:GetCurrentWeapon()
		self.CurrentWeapon = self.CurrentWeapon or 0
		return self.CurrentWeapon
	end

	local function OnChange(WeaponSelect)
		RunConsoleCommand( "sbep_weapons_toggle", WeaponSelect.Chain,
			WeaponSelect.Weapon, (WeaponSelect:GetChecked() and 1 or 0) )
	end

	function PANEL:MakeCheckBox(Line,Chain,Weapon)
		local WeaponSelect = vgui.Create("DCheckBox",Line)
		WeaponSelect.WeaponSystem = self
		WeaponSelect.Chain = Chain
		WeaponSelect.Weapon = Weapon
		WeaponSelect:SetSize( 13,13 )
		WeaponSelect.OnChange = OnChange
		return WeaponSelect
	end

	function PANEL:MakeFiringChain(Chain)
		local FiringChain = vgui.Create(
			"SBEPWeaponSystemListViewColumn", self )
		FiringChain:SetName( Format("%02d",Chain) )
		FiringChain:SetZPos( 10 )
		FiringChain:SetSize( 13,13 )
		return FiringChain
	end

	function PANEL:AddFiringChain()
		local index = #(self.Columns)
		local Chain = self:GetFiringChains()+1
		self.Columns[index]:SetColumnID(index+1)
		local FiringChain = self:MakeFiringChain(Chain)
		FiringChain:SetColumnID(
			table.insert(self.Columns,index,FiringChain) )
		
		for Weapon, Line in pairs(self.Lines) do
			local CheckBox = self:MakeCheckBox(Line,Chain,Weapon)
			CheckBox.Value = CheckBox
			table.insert( Line.Columns,index, CheckBox)
		end
		self.FiringChains = self.FiringChains+1
		self:DataLayout()
		self:SizeToContents()
	end

	function PANEL:RemoveFiringChain()
		local index = #(self.Columns)-1
		local FiringChain = self.Columns[index]
		FiringChain:Remove()
		table.remove(self.Columns,index)
		
		for Weapon,Line in pairs(self.Lines) do
			Line.Columns[index]:Remove()
			table.remove(Line.Columns,index)
			Line:DataLayout(self)
		end
		self.FiringChains = self.FiringChains-1
		self:SizeToContents()
		
		if self:GetFiringChain() > self:GetFiringChains() then
			self:SetFiringChain(self:GetFiringChains())
		end
	end

	function PANEL:SetFiringChains(Chains)
		local difference = Chains - self:GetFiringChains()
		if difference > 0 then
			self.Columns[#(self.Columns)]:SetColumnID(Chains+2)
			for c=1,difference do
				self:AddFiringChain()
			end
		elseif difference < 0 then
			self.Columns[#self.Columns]:SetColumnID(Chains+2)
			for c=1,-difference do
				self:RemoveFiringChain()
			end
		end
	end
	function PANEL:GetFiringChains()
		self.FiringChains = self.FiringChains or 0
		return self.FiringChains
	end

	function PANEL:AddWeapon()
		local Weapon = self:GetWeapons()+1
		local controls = {}
		
		local WeaponSelect = vgui.Create("SBEPWeaponSystemWeaponSelect")
		WeaponSelect:SetText( Format("%02d",Weapon) )
		WeaponSelect:SetSize(13,13)
		table.insert(controls, WeaponSelect)
		
		for c=1,self:GetFiringChains() do
			table.insert(controls,self:MakeCheckBox(nil,c,Weapon))
		end
		
		local WeaponInfo = vgui.Create("DLabel")
		WeaponInfo:SetText("Info not loaded")
		WeaponInfo:SetColor(derma.GetDefaultSkin().text_highlight)
		WeaponInfo:SizeToContents()
		table.insert(controls, WeaponInfo)
		self:AddLine(unpack(controls))
		self.Weapons = Weapon
		self:SizeToContents()
	end
	function PANEL:RemoveWeapon()
		self:RemoveLine(self:GetWeapons())
		
		self.Weapons = self.Weapons-1
		self:SizeToContents()
		
		if self:GetCurrentWeapon() > self:GetWeapons() then self:SetCurrentWeapon(self:GetWeapons()) end
	end

	function PANEL:SetWeapons(Weapons)
		local difference = Weapons - self:GetWeapons()
		if difference > 0 then
			for w=1,difference do
				self:AddWeapon()
			end
		elseif difference < 0 then
			for w=1,-difference do
				self:RemoveWeapon()
			end
		end
	end
	function PANEL:GetWeapons()
		return self.Weapons
	end
	
	local nilFunc = function() end

	function PANEL:SetShouldFire(Chain, Weapon, Value, noOnChange)
		if noOnChange == nil then noOnChange = true end
		local line = self:GetLine(Weapon)
		if not line then
			ErrorNoHalt("Failed to get line: ",Weapon,"\n")
		else
			local checkBox = line:GetValue(Chain+1)
			if not checkBox then
				ErrorNoHalt(Format("Failed to get CheckBox(%d,%d)\n",Weapon,Chain))
			else
				local oldOnChange = nilFunc
				if noOnChange then
					oldOnChange, checkBox.OnChange = checkBox.OnChange, oldOnChange
				end
				checkBox:SetValue(Value)
				if noOnChange then
					checkBox.OnChange = oldOnChange
				end
			end
		end
		
	end

	function PANEL:Init()
		self:SetMultiSelect( false )
		self:SetSortable( false )
		self:SetVisible( false )
		self.FiringChains = 0
		self.Weapons = 0
		self:MakeHeaderColumns()
		self:SetFiringChains(1)
		self:SetFiringChain(1)
		self:SetWeapons(1)
		self:SetCurrentWeapon(1)
		self:SizeToContents()
	end

	function PANEL:MakeHeaderColumns()
		local pWeaponColumn = vgui.Create("DListView_ColumnPlain",self)
		pWeaponColumn:SetName("Weapon")
		pWeaponColumn:SetZPos(10)
		pWeaponColumn.Header:SizeToContents()
		pWeaponColumn:SetWidth( pWeaponColumn.Header:GetWide() )
		pWeaponColumn:SetColumnID( table.insert(self.Columns, pWeaponColumn) )
		
		local pInfoColumn = vgui.Create("DListView_ColumnPlain",self)
		pInfoColumn:SetName("Information")
		pInfoColumn:SetZPos(10)
		pInfoColumn.Header:SizeToContents()
		pInfoColumn:SetWidth( pInfoColumn.Header:GetWide() )
		pInfoColumn:SetColumnID( table.insert(self.Columns, pInfoColumn) )
		
		self:InvalidateLayout()
	end

	---[[
	function PANEL:SizeToContents()
		local width = 0
		for _,Column in pairs(self.Columns) do
			width = width + Column:GetWide()
		end
		local height = self:GetDataHeight() * #self.Lines + self:GetHeaderHeight()
		self:SetSize(width,height)
	end
	--]]

	derma.DefineControl( "SBEPWeaponSystem", "Weapons Control", PANEL, "DListView" )
end