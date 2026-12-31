print("Saturn Game Console (C) Black Phoenix 2007-2008\n")
SetScreenSize(800,500)

CPU 	 = CreateEntity("gmod_wire_cpu")
CSCREEN	 = CreateEntity("gmod_wire_consolescreen")
MAIN_BUS = CreateEntity("gmod_wire_addressbus")
KEYBOARD = CreateEntity("gmod_wire_keyboard")

CONSTANT = CreateEntity("gmod_wire_ram")
CONSTANT:WriteCell(0,2)
CONSTANT.WriteCell = nullfunc //Emulate constant value

MAIN_BUS:Setup(1,RAM,		0,	1048576)
MAIN_BUS:Setup(2,CSCREEN,	1048576,8192)
MAIN_BUS:Setup(3,CONSTANT,	1056768,1)
MAIN_BUS:Setup(4,KEYBOARD,	1056769,4095)

//Wire it up
CPU:TriggerInput("Clk",1)
CPU:TriggerInput("Frequency",10000)

CPU.Inputs.MemBus.Src 		= MAIN_BUS

CPU.UseROM = true
LoadAssemblyFile(CPU,"wireos.txt")

print("===============================================================================")

function ServerThink()
	CPU:Think()
	KEYBOARD:Think()
end

function ClientThink()
	CSCREEN:Draw()
end