function ENT:Initialize()

end

function ENT:ReadCell(Address)
	bytes_start("eeprom.bin","rb+")
	bytes_seek(Address)
	local v = bytes_read()
	bytes_end()

//	print("read "..v.." from "..Address)
	return v
end

function ENT:WriteCell(Address,value)
	bytes_start("eeprom.bin","rb+")
	bytes_seek(Address)
	bytes_write(value)
	bytes_end()

//	print("write "..value.." to "..Address)

	return true
end