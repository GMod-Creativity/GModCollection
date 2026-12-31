print("BlackFOX Game Console (C) Black Phoenix 2008-2009\n")
print("Z [power]  MOUSE [movement]  Q E R [A/B/START]\n")
SetScreenSize(800,500)

CPU0 	= CreateEntity("gmod_wire_cpu")
CPU1 	= CreateEntity("gmod_wire_cpu")
ACPICPU	= CreateEntity("gmod_wire_cpu")
GPU	= CreateEntity("gmod_wire_gpu")
CART 	= CreateEntity("gmod_wire_cpu")
ABUS0  	= CreateEntity("gmod_wire_addressbus")
ABUS1  	= CreateEntity("gmod_wire_addressbus")
ABUS2  	= CreateEntity("gmod_wire_addressbus")
ABUS3  	= CreateEntity("gmod_wire_addressbus")
ABUS4	= CreateEntity("gmod_wire_addressbus")
RAM  	= CreateEntity("gmod_wire_ram")
ACPIRAM = CreateEntity("gmod_wire_ram")

RAWBUS	= CreateEntity("gmod_wire_addressbus")
RAWIO1	= CreateEntity("gmod_wire_addressbus")
RAWIO2	= CreateEntity("gmod_wire_addressbus")

RAWIO0	= CreateEntity("gmod_wire_dataport")
RAWIO1a	= CreateEntity("gmod_wire_dataport")
RAWIO1b	= CreateEntity("gmod_wire_dataport")
RAWIO1c	= CreateEntity("gmod_wire_dataport")
RAWIO1d	= CreateEntity("gmod_wire_dataport")
RAWIO2a	= CreateEntity("gmod_wire_dataport")
RAWIO2b	= CreateEntity("gmod_wire_dataport")
RAWIO2c	= CreateEntity("gmod_wire_dataport")

//BlackFOX architecture:
RAWBUS:Setup(1,RAWIO0,	0,	8)
RAWBUS:Setup(2,RAWIO1,	8,	32)
RAWBUS:Setup(3,RAWIO2,	40,	32)

RAWIO1:Setup(1,RAWIO1a,	0,	8)
RAWIO1:Setup(2,RAWIO1b,	8,	8)
RAWIO1:Setup(3,RAWIO1c,	16,	8)
RAWIO1:Setup(4,RAWIO1d,	24,	8)

RAWIO2:Setup(1,RAWIO2a,	0,	8)
RAWIO2:Setup(2,RAWIO2b,	8,	8)
RAWIO2:Setup(3,RAWIO2c,	16,	8)


ABUS0:Setup(1,ABUS1,	0,	524288)
ABUS0:Setup(2,ABUS2,	524288,	3416064)

ABUS1:Setup(1,CPU0,	0,	65536)
ABUS1:Setup(2,CPU1,	65536,	65536)
ABUS1:Setup(3,RAM,	131072, 131072)
ABUS1:Setup(4,GPU,	262144, 262144)

ABUS2:Setup(1,RESERVED,	0,	262144)
ABUS2:Setup(2,CART,	262144,	1048576)
ABUS2:Setup(3,ABUS3,	1310720,8192)
ABUS2:Setup(4,HDD,	1318912,2097152)

ABUS3:Setup(1,ACPIRAM,	0,	1024)
ABUS3:Setup(2,SOUND,	1024,	1024)
ABUS3:Setup(3,RAWBUS,	2048,	1024)
ABUS3:Setup(4,RESERVED,	3072,	5120)

ABUS4:Setup(1,CPU0,	-65536,	2^47)

//Wire it up
ACPICPU:TriggerInput("Frequency",5000)
ACPICPU:TriggerInput("Clk",1)

CPU0.Inputs.MemBus.Src = ABUS0
CPU1.Inputs.MemBus.Src = ABUS4
ACPICPU.Inputs.MemBus.Src = ABUS0

CPU0.UseROM = true
CPU1.UseROM = true
ACPICPU.UseROM = true
CART.UseROM = true

print("0: Dont load anything")
print("1: VectorBall")
print("2: NX-FX")
print("3: Pong")
print("4: TestGame")
print("5: Space Vixen")
print("6: MineSweeper")

	local choice = wait()
	if (choice == 49) then 
		LoadAssemblyFile(GPU,"blackfox/vectorball/vcart.txt")
		DumpAssemblyFile(GPU,"blackfox/vectorball/vcart_dump.txt",true)
		LoadAssemblyFile(CART,"blackfox/vectorball/fcart.txt","blackfox/vectorball/")
	end
	if (choice == 50) then 
		LoadAssemblyFile(GPU,"blackfox/nxfx/vcart.txt")
		DumpAssemblyFile(GPU,"blackfox/nxfx/vcart_dump.txt",true)
		LoadAssemblyFile(CART,"blackfox/nxfx/fcart.txt","blackfox/nxfx/")
	end
	if (choice == 51) then 
		LoadAssemblyFile(CART,"blackfox/pong/fcart.txt","blackfox/pong/")
	end
	if (choice == 52) then 
		LoadAssemblyFile(CART,"blackfox/testgame/fcart.txt","blackfox/testgame/")
	end
	if (choice == 53) then 
		LoadAssemblyFile(CART,"blackfox/spacevixen/fcart.txt","blackfox/spacevixen/")
	end
	if (choice == 54) then 
		LoadAssemblyFile(CART,"blackfox/msweep/msweep.txt","blackfox/msweep/")
	end

//Compile VideoBIOS
LoadAssemblyFile(GPU,"blackfox/bios/vbios.txt")
DumpAssemblyFile(GPU,"blackfox/bios/vbios_dump.txt",true)

//Compile FoxBIOS
LoadAssemblyFile(CPU0,"blackfox/bios/fbios.txt","blackfox/bios/")
LoadAssemblyFile(CPU1,"blackfox/bios/fcpu1.txt","blackfox/bios/")
LoadAssemblyFile(ACPICPU,"blackfox/bios/facpi.txt","blackfox/bios/")

DumpAssemblyFile(CART,"blackfox/Cartridge.txt",true)
DumpAssemblyFile(CPU0,"blackfox/FoxBIOS.txt",true)
DumpAssemblyFile(CPU1,"blackfox/FoxBIOS_CPU1.txt",true)
DumpAssemblyFile(ACPICPU,"blackfox/ACPIBIOS.txt",true)

OMFGDebug_Init(CPU0)
OMFGDebug_Init(CPU1)
OMFGDebug_Init(ACPICPU)

OMFGDump(CPU0,"blackfox/debug/fbios.ldump")
OMFGDump(CPU1,"blackfox/debug/fcpu1.ldump")
OMFGDump(ACPICPU,"blackfox/debug/facpi.ldump")
OMFGDump(CART,"blackfox/debug/fcart.ldump")

//Prepare some WireFI emulation
Controller_Channel = 5//math.floor(127*math.random())
WireFI_Gun_Channel = 3
function Controller_Update()
	local ControllerData = {}
	ControllerData[0] = 1
	//ControllerData[1] = mousex()/256 - 1
	ControllerData[1] = keypressed('A')*-1 + keypressed('D')*1
	//ControllerData[2] = -mousey()/256 + 1
	ControllerData[2] = keypressed('S')*-1 + keypressed('W')*1
	ControllerData[3] = 0 //z
	ControllerData[4] = keypressed('Q')*2 + keypressed('E')*4 + keypressed('R')*8
	ControllerData[5] = 0
	ControllerData[6] = 0
	ControllerData[7] = 0
	return ControllerData
end
function WireFI_Gun_Update()
	local ControllerData = {}
	ControllerData[0] = 3
	ControllerData[1] = 0
	ControllerData[2] = 0
	ControllerData[3] = 0
	ControllerData[4] = 0
	ControllerData[5] = 0
	ControllerData[6] = 0
	ControllerData[7] = 0
	return ControllerData
end

//Setup ports
RAWIO0.PortCallbackWrite[0] = function(value)
	if (value == Controller_Channel) then
		RAWIO1a.PortData = Controller_Update()
	elseif (value == WireFI_Gun_Channel) then
		RAWIO1a.PortData = WireFI_Gun_Update()
	else
		RAWIO1a:Initialize()
	end
end
RAWIO0.PortCallbackWrite[1] = function(value)
	if (value == Controller_Channel) then
		RAWIO1b.PortData = Controller_Update()
	elseif (value == WireFI_Gun_Channel) then
		RAWIO1b.PortData = WireFI_Gun_Update()
	else
		RAWIO1b:Initialize()
	end
end
RAWIO0.PortCallbackWrite[2] = function(value)
	if (value == Controller_Channel) then
		RAWIO1c.PortData = Controller_Update()
	elseif (value == WireFI_Gun_Channel) then
		RAWIO1c.PortData = WireFI_Gun_Update()
	else
		RAWIO1c:Initialize()
	end
end
RAWIO0.PortCallbackWrite[3] = function(value)
	if (value == Controller_Channel) then
		RAWIO1d.PortData = Controller_Update()
	elseif (value == WireFI_Gun_Channel) then
		RAWIO1d.PortData = WireFI_Gun_Update()
	elseif (value == 64) then
		RAWIO1d.PortData = WireFI_Gun_Update()
		RAWIO1d.PortData[0] = 4
	else
		RAWIO1d:Initialize()
	end
end
RAWIO2a.PortCallbackWrite[0] = function(value) 
	CPU0:TriggerInput("Frequency",math.Clamp(value,2500,60000))
end
RAWIO2a.PortCallbackWrite[1] = function(value) 
	CPU1:TriggerInput("Frequency",math.Clamp(value,2500,60000))
end
RAWIO2a.PortCallbackWrite[5] = function(value)
	CPU1:TriggerInput("NMI",value)
end
RAWIO2a.PortCallbackWrite[6] = function(value)
	CPU0:TriggerInput("Clk",value)
	CPU1:TriggerInput("Clk",value)
	if (value == 0) then
		CPU0:TriggerInput("Reset",1.1)
		CPU1:TriggerInput("Reset",1.1)
	end
end
RAWIO2c.PortCallbackWrite[5] = function(value)
	ACPIRAM.Memory = {}
end
RAWIO2c.PortCallbackWrite[6] = function(value)
	RAM.Memory = {}
end

print("===============================================================================")

function ServerThink()
	//Simulate radios
	OMFGDebug_DoDebug(CPU0,"CPU0","blackfox/debug/cpu0.ddump",'P',' ','V')
	OMFGDebug_DoDebug(CPU1,"CPU1","blackfox/debug/cpu1.ddump",'I','B','N')
//	OMFGDebug_DoDebug(ACPICPU,"ACPICPU","blackfox/debug/acpicpu.ddump",'O',' ','V')
	ACPICPU:Think()
	ACPICPU:Think()
	ACPICPU:Think()
	ACPICPU:Think()

	RAWIO2a.PortData[7] = keypressed('Z')
end

function ClientThink()
	GPU:RenderGPU(true)
end