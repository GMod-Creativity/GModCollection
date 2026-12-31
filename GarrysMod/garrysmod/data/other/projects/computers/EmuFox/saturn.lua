print("Saturn Game Console (C) Black Phoenix 2007-2008\n")
SetScreenSize(800,500)

CPU0 	= CreateEntity("gmod_wire_cpu")
CPU1 	= CreateEntity("gmod_wire_cpu")
CART0 	= CreateEntity("gmod_wire_cpu")
CART1 	= CreateEntity("gmod_wire_cpu")
ACPICPU	= CreateEntity("gmod_wire_cpu")
CSCREEN	= CreateEntity("gmod_wire_consolescreen")
IOBUS	= CreateEntity("gmod_wire_dataport")
MAIN_BUS  	= CreateEntity("gmod_wire_addressbus")
BIOS_BUS  	= CreateEntity("gmod_wire_addressbus")
INPUT_BUS  	= CreateEntity("gmod_wire_addressbus")
EXT_BUS  	= CreateEntity("gmod_wire_addressbus")
CART  		= CreateEntity("gmod_wire_addressbus")

CONTROLLER	= CreateEntity("gmod_wire_dataport")

//Saturn3 architecture:
MAIN_BUS:Setup(1,CSCREEN,	0,	8192)
MAIN_BUS:Setup(2,BIOS_BUS,	8192,	256)
MAIN_BUS:Setup(3,CART,		8448,	262144)
MAIN_BUS:Setup(4,EXT_BUS,	270592,	196608)

BIOS_BUS:Setup(1,INPUT_BUS,	0,	32)
BIOS_BUS:Setup(2,AUDIO_BUS,	32,	48)
BIOS_BUS:Setup(3,RESERVED,	80,	176)

INPUT_BUS:Setup(1,CONTROLLER,	0,	8)
INPUT_BUS:Setup(2,RESERVED,	8,	8)
INPUT_BUS:Setup(3,RESERVED,	16,	8)
INPUT_BUS:Setup(4,RESERVED,	24,	8)

EXT_BUS:Setup(1,EXTSLOT,	0,	131072)
EXT_BUS:Setup(2,CPU1,		131072,	65536)

CART:Setup(1,CART0,0,65536)
CART:Setup(2,CART1,65536,65536)

//Wire it up
ACPICPU:TriggerInput("Frequency",10000)
ACPICPU:TriggerInput("Clk",1)
//CPU0:TriggerInput("Clk",1)
//CPU0:TriggerInput("Frequency",10000)

CPU0.Inputs.MemBus.Src 		= MAIN_BUS
CPU1.Inputs.MemBus.Src 		= MAIN_BUS
ACPICPU.Inputs.MemBus.Src 	= MAIN_BUS
CPU0.Inputs.IOBus.Src 		= IOBUS
CPU1.Inputs.IOBus.Src 		= IOBUS
ACPICPU.Inputs.IOBus.Src 	= IOBUS

CPU0.UseROM = true
ACPICPU.UseROM = true
CART.UseROM = true
LoadAssemblyFile(CPU0,"saturn/fsaturnbios.txt")
LoadAssemblyFile(ACPICPU,"saturn/facpi.txt")

LoadAssemblyFile(CART0,"saturn/mario_c1.txt")
LoadAssemblyFile(CART1,"saturn/mario_c2.txt")

//Prepare some WireFI emulation
function Controller_Update()
	local ControllerData = {}
	ControllerData[0] = keypressed('A')
	ControllerData[1] = keypressed('D')
	ControllerData[2] = keypressed('W')
	ControllerData[3] = keypressed('S')
	ControllerData[4] = keypressed('Q')
	ControllerData[5] = keypressed('E')
	ControllerData[6] = keypressed('R')
	ControllerData[7] = 31
	return ControllerData
end

//Setup ports
IOBUS.PortCallbackWrite[0] = function(value) 
	CPU0:TriggerInput("Frequency",math.Clamp(value,5000,60000))
end
IOBUS.PortCallbackWrite[2] = function(value) 
	CPU1:TriggerInput("Frequency",math.Clamp(value,5000,60000))
end
IOBUS.PortCallbackWrite[5] = function(value)
	CPU0:TriggerInput("Clk",value)
	if (value == 0) then
		CPU0:TriggerInput("Reset",1.1)
	end
end

print("===============================================================================")
//CPU0.Debug = true
//ACPICPU.Debug = true

function ServerThink()
	CONTROLLER.PortData = Controller_Update()

	CPU0:Think()
	ACPICPU:Think()

	IOBUS.PortData[3] = keypressed('Z')
end

function ClientThink()
	CSCREEN:Draw()
end