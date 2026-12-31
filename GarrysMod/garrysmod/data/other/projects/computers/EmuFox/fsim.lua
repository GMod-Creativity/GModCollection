print("FSIM Research Flight Simulator\n")
SetScreenSize(800,500)

CPU 	 = CreateEntity("gmod_wire_cpu")
CSCREEN	 = CreateEntity("gmod_wire_consolescreen")
MAIN_BUS = CreateEntity("gmod_wire_addressbus")

MAIN_BUS:Setup(0,GPU,		0,	65536)
MAIN_BUS:Setup(1,CSCREEN,	65536,	65536)

//Wire it up
CPU:TriggerInput("Clk",1)
CPU:TriggerInput("Frequency",20000)

CPU.Inputs.MemBus.Src 		= MAIN_BUS

CPU.UseROM = true
LoadAssemblyFile(CPU,"fsim/fsim.txt", "fsim/")

print("===============================================================================")

function ServerThink()
	CPU:Think()

	if (keypressed('Z') == 1) then
		LoadAssemblyFile(CPU,"fsim/fsim.txt", "fsim/")
		CPU:TriggerInput("Reset",1.1)
	end
end

function ClientThink()
	CSCREEN:Draw()
end