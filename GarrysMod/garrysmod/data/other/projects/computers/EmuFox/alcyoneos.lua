print("AlcyoneOS (C) Fizyk\n")
SetScreenSize(800,500)

CPU 	 = CreateEntity("gmod_wire_cpu")
RAM      = CreateEntity("gmod_wire_ram")
CSCREEN	 = CreateEntity("gmod_wire_consolescreen")
MAIN_BUS = CreateEntity("gmod_wire_addressbus")
KEYBOARD = CreateEntity("gmod_wire_keyboard")

FLOPPY 	 = CreateEntity("gmod_wire_cpu")
EEPROM   = CreateEntity("gmod_wire_hdd")

MAIN_BUS:Setup(1,RAM,		0,	1048575)
MAIN_BUS:Setup(2,CSCREEN,	1048576,2048)
MAIN_BUS:Setup(3,KEYBOARD,	1050624,288)
MAIN_BUS:Setup(4,FLOPPY,	1050912,65536)
MAIN_BUS:Setup(5,EEPROM,	1116544,4259940)

//Wire it up
CPU:TriggerInput("Frequency",10000)

CPU.Inputs.MemBus.Src 		= MAIN_BUS

LoadAssemblyFile(CPU,"alcyone/AlcyoneOS/kernel.txt","alcyone/AlcyoneOS/")
OMFGDump(CPU,"aclKERNEL.ldump")
//LoadAssemblyFile(CPU,"alcyone/AlcyoneOS/bfcart.txt","alcyone/AlcyoneOS/")
//OMFGDump(CPU,"aclBFCART.ldump")

CPU.UseROM = true
LoadAssemblyFile(CPU,"alcyone/AlcorBIOS/AlcorBIOS.txt","alcyone/AlcorBIOS/")

function LoadFloppy(index)
	if (index == 1) then
		LoadAssemblyFile(FLOPPY,"alcyone/AlcyoneOS/bfcart.txt","alcyone/AlcyoneOS/")
		DumpAssemblyFile(FLOPPY,"alcyone/AlcyoneOS/bfcart_bin.txt",true)
		LoadAssemblyFile(FLOPPY,"alcyone/AlcyoneOS/cat.txt","alcyone/AlcyoneOS/")
		DumpAssemblyFile(FLOPPY,"alcyone/AlcyoneOS/cat_bin.txt",true)

		LoadAssemblyFile(FLOPPY,"alcyone/AlcyoneOS/apps_inst.txt","alcyone/AlcyoneOS/")
		OMFGDump(FLOPPY,"alcyone/floppy_dump.txt")
	end

	if (index == 2) then
		LoadAssemblyFile(FLOPPY,"alcyone/AlcyoneOS/Applications/uZASM/uzasm.txt","alcyone/AlcyoneOS/Applications/uZASM/")
		OMFGDump(FLOPPY,"alcyone/floppy_dump.txt")
	end
end

if (EEPROM:ReadCell(0) == 0) then //OS not installed
	LoadAssemblyFile(FLOPPY,"alcyone/AlcyoneOS/alcyone_inst.txt","alcyone/AlcyoneOS/")
else
	print("0: Load no floppy")
	print("1: BFCART tools")
	print("2: uZASM")
	
	local choice = wait()
        LoadFloppy(choice-48)
end

OMFGDump(CPU,"aclBIOS.ldump")
OMFGDebug_Init(CPU)
CPU:TriggerInput("Clk",1)


print("===============================================================================")

function ServerThink()
	OMFGDebug_DoDebug(CPU,"CPU","acl.ddump")//CPU:Think()
	KEYBOARD:Think()

	if (keypressed(114) == 1) then //F3
		CPU:TriggerInput("Reset",1.1)
	end
	if (keypressed(115) == 1) then //F4
		EEPROM:WriteCell(0,0)
	end
	
	if (keypressed(112) == 1) then //F1
                LoadFloppy(1)
        end
	if (keypressed(113) == 1) then //F2
                LoadFloppy(2)
        end
end

function ClientThink()
	CSCREEN:Draw()
end
