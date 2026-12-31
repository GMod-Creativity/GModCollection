function ENT:Initialize()
	self.Memory = {}
end

function ENT:ReadCell(Address)
	if (self.Memory[Address] == nil) then
		return 0
	else
		return self.Memory[Address]
	end
end

function ENT:WriteCell(Address,value)
	self.Memory[Address] = value
	return true
end