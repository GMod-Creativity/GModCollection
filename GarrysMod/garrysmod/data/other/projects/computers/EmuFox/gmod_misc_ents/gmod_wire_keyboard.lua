Keyboard_CaseReMap = {}
Keyboard_CaseReMap["a"] = "A"
Keyboard_CaseReMap["b"] = "B"
Keyboard_CaseReMap["c"] = "C"
Keyboard_CaseReMap["d"] = "D"
Keyboard_CaseReMap["e"] = "E"
Keyboard_CaseReMap["f"] = "F"
Keyboard_CaseReMap["g"] = "G"
Keyboard_CaseReMap["h"] = "H"
Keyboard_CaseReMap["i"] = "I"
Keyboard_CaseReMap["j"] = "J"
Keyboard_CaseReMap["k"] = "K"
Keyboard_CaseReMap["l"] = "L"
Keyboard_CaseReMap["m"] = "M"
Keyboard_CaseReMap["n"] = "N"
Keyboard_CaseReMap["o"] = "O"
Keyboard_CaseReMap["p"] = "P"
Keyboard_CaseReMap["q"] = "Q"
Keyboard_CaseReMap["r"] = "R"
Keyboard_CaseReMap["s"] = "S"
Keyboard_CaseReMap["t"] = "T"
Keyboard_CaseReMap["u"] = "U"
Keyboard_CaseReMap["v"] = "V"
Keyboard_CaseReMap["w"] = "W"
Keyboard_CaseReMap["x"] = "X"
Keyboard_CaseReMap["y"] = "Y"
Keyboard_CaseReMap["z"] = "Z"
Keyboard_CaseReMap["1"] = "!"
Keyboard_CaseReMap["2"] = "@"
Keyboard_CaseReMap["3"] = "#"
Keyboard_CaseReMap["4"] = "$"
Keyboard_CaseReMap["5"] = "%"
Keyboard_CaseReMap["6"] = "^"
Keyboard_CaseReMap["7"] = "&"
Keyboard_CaseReMap["8"] = "*"
Keyboard_CaseReMap["9"] = "("
Keyboard_CaseReMap["0"] = ")"
Keyboard_CaseReMap["-"] = "_"
Keyboard_CaseReMap["="] = "+"
Keyboard_CaseReMap["\\"] = "|"
Keyboard_CaseReMap["["] = "{"
Keyboard_CaseReMap["]"] = "}"
Keyboard_CaseReMap[";"] = ":"
Keyboard_CaseReMap["'"] = "\""
Keyboard_CaseReMap[","] = "<"
Keyboard_CaseReMap["."] = ">"
Keyboard_CaseReMap["/"] = "?"

function ENT:Initialize()
	self.On = {}
	for i = 0,223 do
		self.On[i] = 0
	end
	
	self.Buffer = {}
	for i = 0,31 do
		self.Buffer[i] = 0
	end

	self.Keys = {}
end

function ENT:ReadCell(Address)
	if (Address >= 0) && (Address < 32) then
		return self.Buffer[Address]
	elseif (Address >= 32) && (Address < 256) then
		if (self.On[Address-32]) then
			return 1
		else
			return 0
		end
	else
		return nil
	end
end

function ENT:WriteCell(Address,value)
	if (Address == 0) then
		self.Buffer[0] = 0
		return true
	elseif (Address > 0) && (Address < 256) then
		self:Switch(false,value)
		return true
	else
		return false
	end
end

function ENT:Switch(on, key)
	if (key == -1) then
		self.Buffer[0] = 0
		return true
	end

	self.On[key] = on

	if ((key != 21) && (key != 16)) then
		if (on == true) then
			self.Buffer[0] = self.Buffer[0] + 1
			self.Buffer[self.Buffer[0]] = key
		else
			for i = 1,self.Buffer[0] do
				if (self.Buffer[i] == key) then
					self.Buffer[0] = self.Buffer[0] - 1
					for j = i,self.Buffer[0] do
						self.Buffer[j] = self.Buffer[j+1]
					end
					return true
				end
			end
		end
	end

	return true
end

function ENT:KeyCheck(key,rkey,shift)
	if ((keypressed(string.char(key)) == 1) && (self.Keys[key] == nil)) then
		if (shift == 1) then
			self:Switch(true,string.byte(Keyboard_CaseReMap[string.char(rkey)]))
		else
			self:Switch(true,rkey)
		end

		self.Keys[key] = 0
	elseif ((keypressed(string.char(key)) == 0) && (self.Keys[key] ~= nil)) then
		self:Switch(false,rkey)
		if (Keyboard_CaseReMap[string.char(rkey)]) then
			self:Switch(false,string.byte(Keyboard_CaseReMap[string.char(rkey)]))
		end
		self.Keys[key] = nil
	end
end

function ENT:KeyCheck_Code(key,rkey,shift)
	if ((keypressed(key) == 1) && (self.Keys[key] == nil)) then
		//if (shift == 1) then
			//self:Switch(true,Keyboard_CaseReMap[string.char(rkey)])
		//else
			self:Switch(true,rkey)
		//end

		self.Keys[key] = 0
	elseif ((keypressed(key) == 0) && (self.Keys[key] ~= nil)) then
		self:Switch(false,rkey)
		//if (Keyboard_CaseReMap[string.char(rkey)]) then
		//	self:Switch(false,string.byte(Keyboard_CaseReMap[string.char(rkey)]))
		//end
		self.Keys[key] = nil
	end
end

function ENT:Think()
	local shift = keypressed(16)
	self:Switch(shift == 1,21) //SHIFT
	self:Switch(keypressed(17) == 1,16) //CTRL
	self:Switch(keypressed(13) == 1,13) //ENTER
//	self:Switch(keypressed(8) == 1,127) //BACKSPACE
	self:Switch(keypressed(37) == 1,19)
	self:Switch(keypressed(38) == 1,17)
	self:Switch(keypressed(39) == 1,20)
	self:Switch(keypressed(40) == 1,18)

	self:Switch(keypressed(112) == 1,163) //F1
	self:Switch(keypressed(113) == 1,164) //F2
	self:Switch(keypressed(114) == 1,165) //F3
	self:Switch(keypressed(115) == 1,166) //F4

	if (not OMFG_Debug_Preset) then
		self:Switch(keypressed(116) == 1,167) //F5
		self:Switch(keypressed(117) == 1,168) //F6
		self:Switch(keypressed(118) == 1,169) //F7
		self:Switch(keypressed(119) == 1,170) //F8
	end

	self:Switch(keypressed(120) == 1,171) //F9
	self:Switch(keypressed(121) == 1,172) //F10
	self:Switch(keypressed(122) == 1,173) //F11
	self:Switch(keypressed(123) == 1,174) //F12

	self:KeyCheck(8,127,0)
	self:KeyCheck(32,32,0)

	self:KeyCheck_Code(188,string.byte(','),shift)
	self:KeyCheck_Code(190,string.byte('.'),shift)
//	self:KeyCheck(string.byte(','),string.byte(','),shift)
//	self:KeyCheck(string.byte('.'),string.byte('.'),shift)
	self:KeyCheck(string.byte('/'),string.byte('/'),shift)
	self:KeyCheck(string.byte('\\'),string.byte('\\'),shift)
	self:KeyCheck(string.byte('['),string.byte('['),shift)
	self:KeyCheck(string.byte(']'),string.byte(']'),shift)
	self:KeyCheck(string.byte(';'),string.byte(';'),shift)
	self:KeyCheck(string.byte('\''),string.byte('\''),shift)

	for i=string.byte('0'),string.byte('9') do //ASCII SET
		self:KeyCheck(i,i,shift)
	end
	for i=string.byte('A'),string.byte('Z') do //ASCII SET
		self:KeyCheck(i,i+32,shift)
	end
end