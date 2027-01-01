SBEP = SBEP or {}

local function fMakeButton(text, doClick, doRightClick, enum, value, Container)
	local pButton = vgui.Create( "DButton" )
	pButton:SetText(text)
	pButton.DoClick = doClick
	pButton.DoRightClick = doRightClick
	pButton.Enum = enum
	pButton.Container = Container
	pButton.Value = value
	
	-- Layout KeyLabel
	pButton:SizeToContents()
	return pButton
end

local fKeyButtonLClick, fKeyButtonRClick, fAddKeyButtonClick
local fMouseButtonLClick, fMouseButtonRClick, fAddMouseButtonClick

-- When left clicked prompt for reselect key
fKeyButtonLClick = function( self )
	pKeySelect = vgui.Create( "SBEPKeySelect" )
	pKeySelect.KeyFunc = input.IsKeyDown
	pKeySelect.KeyTable = SBEP.KeyEnums
	pKeySelect.OnKeyPressed = function(KeySel, Key)
		SBEP.ReplaceKeyInput(self.Enum, self.Value, Key)
		pKeySelect:Remove()
		vgui.Create( "SBEPKeyConfig" )
	end
end

-- When right clicked remove key
fKeyButtonRClick = function( self )
	SBEP.RemoveKeyInput( self.Enum, self.Value )
	vgui.Create( "SBEPKeyConfig" )
end

-- When left clicked prompt for add key
fAddKeyButtonClick = function( self )
	pKeySelect = vgui.Create( "SBEPKeySelect" )
	pKeySelect.KeyFunc = input.IsKeyDown
	pKeySelect.KeyTable = SBEP.KeyEnums
	pKeySelect.OnKeyPressed = function(KeySel, Key)
		SBEP.InsertKeyInput(self.Enum, Key)
		pKeySelect:Remove()
		vgui.Create( "SBEPKeyConfig" )
	end
end

-- When left clicked prompt for reselect key
fMouseButtonLClick = function( self )
	pMouseSelect = vgui.Create( "SBEPKeySelect" )
	pMouseSelect.KeyFunc = input.IsMouseDown
	pMouseSelect.KeyTable = SBEP.MouseEnums
	pMouseSelect.OnKeyPressed = function(MouseSel, Mouse)
		SBEP.ReplaceMouseInput(self.Enum, self.Value, Mouse)
		pMouseSelect:Remove()
		vgui.Create( "SBEPKeyConfig" )
	end
end

-- When right clicked remove key
fMouseButtonRClick = function( self )
	SBEP.RemoveMouseInput( self.Enum, self.Value )
	vgui.Create( "SBEPKeyConfig" )
end

-- When left clicked prompt for add key
fAddMouseButtonClick = function( self )
	pMouseSelect = vgui.Create( "SBEPKeySelect" )
	pMouseSelect.KeyFunc = input.IsMouseDown
	pMouseSelect.KeyTable = SBEP.MouseEnums
	pMouseSelect.OnKeyPressed = function(MouseSel, Mouse)
		SBEP.InsertMouseInput(self.Enum, Mouse)
		pMouseSelect:Remove()
		vgui.Create( "SBEPKeyConfig" )
	end
end

do
	local PANEL = {}

	function PANEL:Init()
		local pFrame = vgui.Create( "DFrame", self )
		self.Frame = pFrame
		local pLabel = vgui.Create( "DLabel", pFrame )
		pLabel:SetText( "Press a Key" )
		pLabel:SizeToContents()
		pLabel:SetPos(2, 24)
		pFrame:SetTitle( "" )
		pFrame:SetSize( pLabel:GetWide()+4, pLabel:GetTall()+26 )
		pFrame:ShowCloseButton(false)
		pFrame:Center()
		pFrame:MakePopup()
	end

	function PANEL:Think()
		local KeyPressed = self:GetKeyPressed()
		if KeyPressed then
			self:OnKeyPressed(KeyPressed)
		end
	end

	function PANEL:GetKeyPressed()
		for enum, key in pairs(self.KeyTable) do
			if self.KeyFunc(key) then
				return key
			end
		end
	end

	derma.DefineControl( "SBEPKeySelect", "", PANEL )
end

local PANEL = {}

function PANEL:Init()
	local pFrame = vgui.Create( "DFrame", self )
	self.Frame = pFrame
	local pContents = vgui.Create( "DPanelList", pFrame )
	self.Contents = pContents
	local tCollapsibles = {}
	self.Collapsibles = tCollapsibles
	for _, Enum in ipairs(SBEP.Inputs.Order) do
		local Values = SBEP.Inputs[Enum]
		local pCollapsible = vgui.Create( "DCollapsibleCategory" )
		tCollapsibles[Enum] = pCollapsible
		local pData = vgui.Create( "DPanelList" )
		pData:SetAutoSize( true )
		pCollapsible.Data = pData
		
		if Values.Key then
			for _, Key in ipairs(Values.Key) do
				pData:AddItem( fMakeButton(SBEP.KeyToEnum[Key], fKeyButtonLClick, fKeyButtonRClick, Enum, Key, pData) )
			end
		end
		pData:AddItem( fMakeButton("Add Key", fAddKeyButtonClick, nil, Enum, nil, pData) )
		
		if Values.Mouse then
			for _, Mouse in ipairs(Values.Mouse) do
				pData:AddItem( fMakeButton(SBEP.MouseToEnum[Mouse], fMouseButtonLClick, fMouseButtonRClick, Enum, Mouse, pData) )
			end
		end
		pData:AddItem( fMakeButton("Add Mouse", fAddMouseButtonClick, nil, Enum, nil, pData) )
		
		-- Layout Data
		pData:SizeToContents()
		-- Layout Collapsible
		pCollapsible:SetContents( pData )
		pCollapsible:SetLabel( Enum )
		pCollapsible:SetExpanded( 0 )
		pCollapsible:SizeToContents()
		pContents:AddItem( pCollapsible )
	end
	-- Layout Contents
	pContents:EnableVerticalScrollbar( true )
	pContents:SetPos(1,23)
	pContents:SetSize(198,376)
	-- Layout Frame
	pFrame:SetTitle("Key Configuration")
	pFrame:SetSize(200,400)
	pFrame:Center()
	pFrame:MakePopup()
	if SBEP.KeyConfig then SBEP.KeyConfig:Remove() end
	SBEP.KeyConfig = self
end

derma.DefineControl( "SBEPKeyConfig", "", PANEL )
