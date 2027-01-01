hook.Add("JoystickInitialize","sbep_weapons",function()
	if joystick then
		local orderTable = {}
		jcon.register{
			uid = "sbep_weapon_fire",
			type= "digital",
			description = "Fire",
			category = "SBEP Weapons"
		}
		table.insert(orderTable, "Fire")
		jcon.register{
			uid = "sbep_weapon_toggle",
			type= "digital",
			description = "Select Toggle",
			category = "SBEP Weapons"
		}
		table.insert(orderTable, "Select Toggle")
		jcon.register{
			uid = "sbep_chain_next",
			type= "digital",
			description = "Chain Next",
			category = "SBEP Weapons"
		}
		table.insert(orderTable, "Chain Next")
		jcon.register{
			uid = "sbep_chain_prev",
			type= "digital",
			description = "Chain Previous",
			category = "SBEP Weapons"
		}
		table.insert(orderTable, "Chain Previous")
		jcon.register{
			uid = "sbep_weapon_next",
			type= "digital",
			description = "Weapon Next",
			category = "SBEP Weapons"
		}
		table.insert(orderTable, "Weapon Next")
		jcon.register{
			uid = "sbep_weapon_prev",
			type= "digital",
			description = "Weapon Previous",
			category = "SBEP Weapons"
		}
		table.insert(orderTable, "Weapon Previous")
		jcon.register{
			uid = "sbep_weapon_switch",
			type= "digital",
			description = "Select Switch",
			category = "SBEP Weapons"
		}
		table.insert(orderTable, "Select Switch")
		for num=1,10 do
			local description = Format("Select %d",num)
			jcon.register{
				uid = Format("sbep_select_%d",num),
				type= "digital",
				description = description,
				category = "SBEP Weapons"
			}
			table.insert(orderTable, description)
		end
		timer.Simple(10,function()
			SBEP.JoystickReorder("SBEP Weapons", {
			"Fire", "Select Toggle", "Select Switch";
			"Chain Next","Chain Previous";
			"Weapon Next","Weapon Previous";
			"Select 1", "Select 2", "Select 3", "Select 4",
			"Select 5", "Select 6", "Select 7", "Select 8",
			"Select 9", "Select 10"
			})
		end)
	end
end)

