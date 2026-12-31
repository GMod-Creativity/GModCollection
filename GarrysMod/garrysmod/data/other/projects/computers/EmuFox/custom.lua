print("Custom architecture test\n")
SetScreenSize(800,500)

CPU 	= CreateEntity("gmod_wire_cpu")
CSCREEN	= CreateEntity("gmod_wire_consolescreen")

CSCREEN:WriteCell(2047,1)

//DONT TRIGGER CLK
//CPU:TriggerInput("Clk",1)
CPU.Inputs.MemBus.Src = CSCREEN

CPU.UseROM = true
LoadAssemblyFile(CPU,"helloworld.txt")
//DumpAssemblyFile(CPU,"hdump.txt")

//LDUMP for debugging
OMFGDump(CPU,"helloworld.ldump")

print("===============================================================================")
CPU.Debug = true //Turn on debug mode

DebugCPU = false

function ServerThink()
	OMFGDebug_DoDebug(CPU,"CPU","helloworld.ddump")
end

function ClientThink()
	CSCREEN:Draw()
end