function ENT:Initialize()
	self.Memory = {}
	self.MemStart = {}
	self.MemEnd = {}

	self.Debug = false

	for i = 1,4 do
		self.Memory[i] = nil
		self.MemStart[i] = 0
		self.MemEnd[i] = 0
	end
end

function ENT:Setup(id,ent,start,size)
	self.Memory[id] = ent
	self.MemStart[id] = start
	self.MemEnd[id] = start+size-1
end

function ENT:ReadCell(Address)
	for i = 1,#self.MemStart do
		if (Address >= self.MemStart[i]) && (Address <= self.MemEnd[i]) then
			if (self.Memory[i]) then
				if (self.Memory[i].ReadCell) then
					local val = self.Memory[i]:ReadCell(Address - self.MemStart[i])
					if (val) then
						return val
					else
						return 0
					end
				end
			else
				return 0
			end
		end
	end
	return nil
end

function ENT:WriteCell(Address, value)
	local res = false
	for i = 1,#self.MemStart do
		if (Address >= self.MemStart[i]) && (Address <= self.MemEnd[i]) then
			if (self.Memory[i]) then
				if (self.Memory[i].WriteCell) then
					if (self.Debug == true) then
						print("BUS WRITE["..Address.."] = "..value.." (memory "..i..")")
					end
					self.Memory[i]:WriteCell(Address - self.MemStart[i], value)
				end
			end
			res = true
		end
	end
	return res
end