require "glon"

SBEP = SBEP or {}

function SBEP.InputPressed(KeyTable)
	local KeyPressed = false
	local MousePressed = false
	local JoyPressed = false
	if KeyTable then
		if KeyTable.Key then
			KeyPressed = SBEP.AnyTrue(KeyTable.Key, input.IsKeyDown)
		end
		if KeyTable.Mouse then
			MousePressed = SBEP.AnyTrue(KeyTable.Mouse, input.IsMouseDown)
		end
	end
	if KeyTable.Joystick and joystick then
		JoyPressed = jcon.getRegisterByUID(KeyTable.Joystick):GetValue()
	end
	return KeyPressed or MousePressed or JoyPressed
end

function SBEP.RegisterInput(Name, Keys, Mouses, Joystick)
	SBEP.Inputs[Name] = {Key = Keys, Mouse = Mouses, Joystick = Joystick}
	table.insert(SBEP.Inputs.Order, Name)
end

function SBEP.InsertInput(Name, Value, IsMouse)
	if not SBEP.Inputs[Name] then
		ErrorNoHalt(Format("Input %s has not been registered", Name))
	end
	if IsMouse then
		SBEP.Inputs[Name].Mouse = SBEP.Inputs[Name].Mouse or {}
		if table.HasValue(SBEP.Inputs[Name].Mouse, Value) then
			ErrorNoHalt(Format("Mouse input %d already exists in %s", Value, Name))
		else
			table.insert(SBEP.Inputs[Name].Mouse, Value)
		end
	else
		SBEP.Inputs[Name].Key = SBEP.Inputs[Name].Key or {}
		if table.HasValue(SBEP.Inputs[Name].Key, Value) then
			ErrorNoHalt(Format("Key input %d already exists in %s", Value, Name))
		else
			table.insert(SBEP.Inputs[Name].Key, Value)
		end
	end
end
function SBEP.InsertKeyInput(Name, Value)
	SBEP.InsertInput(Name, Value, false)
end
function SBEP.InsertMouseInput(Name, Value)
	SBEP.InsertInput(Name, Value, true)
end

function SBEP.RemoveInput(Name, Value, IsMouse)
	if not SBEP.Inputs[Name] then
		ErrorNoHalt(Format("Input %s has not been registered", Name))
	end
	if IsMouse then
		if not SBEP.Inputs[Name].Mouse then return end
		for k,v in pairs(SBEP.Inputs[Name].Mouse) do
			if v == Value then
				table.remove(SBEP.Inputs[Name].Mouse, k)
				return
			end
		end
	else
		if not SBEP.Inputs[Name].Key then return end
		for k,v in pairs(SBEP.Inputs[Name].Key) do
			if v == Value then
				table.remove(SBEP.Inputs[Name].Key, k)
				return
			end
		end
	end
end
function SBEP.RemoveKeyInput(Name, Value)
	SBEP.RemoveInput(Name, Value, false)
end
function SBEP.RemoveMouseInput(Name, Value)
	SBEP.RemoveInput(Name, Value, true)
end

function SBEP.ReplaceInput(Name, OldValue, NewValue, IsMouse)
	if not SBEP.Inputs[Name] then
		ErrorNoHalt(Format("Input %s has not been registered", Name))
	end
	if IsMouse then
		if not SBEP.Inputs[Name].Mouse then return end
		for k,v in pairs(SBEP.Inputs[Name].Mouse) do
			if v == OldValue then
				SBEP.Inputs[Name].Mouse[k] = NewValue
				return
			end
		end
	else
		if not SBEP.Inputs[Name].Key then return end
		for k,v in pairs(SBEP.Inputs[Name].Key) do
			if v == OldValue then
				SBEP.Inputs[Name].Key[k] = NewValue
				return
			end
		end
	end
end
function SBEP.ReplaceKeyInput(Name, OldValue, NewValue)
	SBEP.ReplaceInput(Name, OldValue, NewValue, false)
end
function SBEP.ReplaceMouseInput(Name, OldValue, NewValue)
	SBEP.ReplaceInput(Name, OldValue, NewValue, true)
end

SBEP.Inputs = {}
SBEP.Inputs.Order = {}

concommand.Add( "sbep_key_config", function(pl, cmd, args)
	vgui.Create( "SBEPKeyConfig" )
end)

hook.Add( "PopulateToolMenu", "SBEPAddKeyConfig", function()
	local tab
	if GetConVarNumber("CAF_UseTab") == 1 then 
		tab = "Custom Addon Framework"
	else
		tab = "Options"
	end
	spawnmenu.AddToolMenuOption(tab,"SBEP","KeyConfig","Key Config","","",function(Panel)
		Panel:ClearControls()
		Panel:AddHeader()
		Panel:AddControl("Button",{
			Label = "Configure Keys",
			Description = "Opens the Key Configuration menu for SBEP entities",
			Text = "Configure Keys",
			Command = "sbep_key_config"}
		)
	end)
end)

if file.Exists("SBEP/keyconfig.txt") then
	SBEP.Inputs = glon.decode(file.Read("SBEP/keyconfig.txt"))
else
	SBEP.RegisterInput("FIRE",			nil,				{MOUSE_LEFT},	"sbep_weapon_fire")
	SBEP.RegisterInput("SELECT_1",		{KEY_1},			nil,			"sbep_select_1")
	SBEP.RegisterInput("SELECT_2",		{KEY_2},			nil,			"sbep_select_2")
	SBEP.RegisterInput("SELECT_3",		{KEY_3},			nil,			"sbep_select_3")
	SBEP.RegisterInput("SELECT_4",		{KEY_4},			nil,			"sbep_select_4")
	SBEP.RegisterInput("SELECT_5",		{KEY_5},			nil,			"sbep_select_5")
	SBEP.RegisterInput("SELECT_6",		{KEY_6},			nil,			"sbep_select_6")
	SBEP.RegisterInput("SELECT_7",		{KEY_7},			nil,			"sbep_select_7")
	SBEP.RegisterInput("SELECT_8",		{KEY_8},			nil,			"sbep_select_8")
	SBEP.RegisterInput("SELECT_9",		{KEY_9},			nil,			"sbep_select_9")
	SBEP.RegisterInput("SELECT_10",		{KEY_0},			nil,			"sbep_select_10")
	SBEP.RegisterInput("WEAPON_NEXT",	{KEY_END},			nil,			"sbep_weapon_next")
	SBEP.RegisterInput("WEAPON_PREV",	{KEY_HOME},			nil,			"sbep_weapon_prev")
	SBEP.RegisterInput("CHAIN_NEXT",	{KEY_PAGEDOWN},		nil,			"sbep_chain_next")
	SBEP.RegisterInput("CHAIN_PREV",	{KEY_DELETE},		nil,			"sbep_chain_prev")
	SBEP.RegisterInput("WEAP_SWITCH",	{KEY_LALT, KEY_RALT},nil,			"sbep_weapon_switch")
	SBEP.RegisterInput("WEAP_TOGGLE",	{KEY_INSERT},		nil,			"sbep_weapon_toggle")
end
hook.Add( "ShutDown", "SBEP_SaveKeys", function()
	file.Write( "SBEP/keyconfig.txt", glon.encode(SBEP.Inputs) )
end)