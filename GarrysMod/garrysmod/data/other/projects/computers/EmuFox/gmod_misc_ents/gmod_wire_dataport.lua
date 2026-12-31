function ENT:Initialize()
	self.PortData = {}
	self.PortCallbackRead = {}
	self.PortCallbackWrite = {}
	for i=0,7 do
		self.PortData[i] = 0
	end
end

function ENT:ReadCell(Address)
	if (self.PortData[Address] ~= nil) then
		if (self.PortCallbackRead[Address]) then
			return self.PortCallbackRead[Address]()
		else
			return self.PortData[Address]
		end
	else
		return nil
	end
end

function ENT:SetPort(Port,value)
	self:WriteCell(Port,value)
end

function ENT:WriteCell(Address,value)
	if (self.PortData[Address] ~= nil) then
		if (self.PortCallbackWrite[Address]) then
			self.PortCallbackWrite[Address](value)
		end
		self.PortData[Address] = value
		return true
	else
		return false
	end
end
