
// PCMod ScreenSpace Device | All Programs Menu \\

DEV.Name = "menu_allprogs"

DEV.LastTick = 0
DEV.LastFrame = 0

DEV.ShortcutHeight = 0.06

DEV.Progs = {}

DEV.Th = "basic"

function DEV:Initialize( x, y, w, h )
	//PCMod.Msg( "Printing progs..." )
	//PrintTable( self.Progs )
	for k, v in pairs( self.Progs ) do
		local ypos = y + ((k-1) * h * self.ShortcutHeight )
		self:CreateButton2( self.Th, "btn_p_" .. tostring( k ), x, ypos, w, self.ShortcutHeight*h, v[2], v[1] )
	end
	
	//self:CreateButton2( self.Th, "btn_close", x+(w*(1-self.CSize)), y, self.CSize*w, self.CSize*h, "x" )
	//self:CreateButton2( self.Th, "btn_logoff", x+(w*0.05), y+(h*0.8), w*0.425, h*0.15, "Log Off" )
	//self:CreateButton2( self.Th, "btn_shutdown", x+(w*0.525), y+(h*0.8), w*0.425, h*0.15, "Shut Down" )
	
	self.WinX = x
	self.WinY = y
	self.WinW = w
	self.WinH = h
end

function DEV:Paint( x, y, w, h )
	local c_sm = PCMod.Gui.GetThemeColour( self.Th, "StartMenuBG" )
	local c_bor = PCMod.Gui.GetThemeColour( self.Th, "Border" )
	surface.SetDrawColor( c_sm.r, c_sm.g, c_sm.b, c_sm.a )
	surface.DrawRect( x, y, w, h )
	surface.DrawOutline( x, y, w, h, c_bor )
	self:DrawButtons()
	//self:DrawTextboxes()
end

function DEV:ButtonClick( btn )
	local x, y, w, h = self.win_x, self.win_y, self.win_w, self.win_h
	for k, v in pairs( self.Progs ) do
		local bname = "btn_p_" .. tostring( k )
		if (btn == bname) then
			self:SubmitCommand( "os_command", "startmenu_close" )
			self:SubmitCommand( "os_command", v[3] )
		end
	end
end

function DEV:DoClick( x, y )
	self:ClickButtons( x, y )
	//self:ClickTextboxes( x, y )
end

function DEV:Tick()
	self.LastTick = CurTime()
	self.LastFrame = PCMod.SDraw.CFrame
end

function DEV:Kill()
	
end

function DEV:KeyPress( key, txt )
	//self:KeyPressTextboxes( key, txt )
end