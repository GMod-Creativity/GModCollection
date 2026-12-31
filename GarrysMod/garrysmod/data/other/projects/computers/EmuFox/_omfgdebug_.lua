DebugStepKeyState = 0

function OMFGDebug(CPU,Filename)
	local ddump = ""

	if (CPU.PrevXEIP) then
		if (CPU.PrevXEIP == CPU.XEIP) then
			return
		end
	end

	CPU.PrevXEIP = CPU.XEIP

	for i=0,127 do
		if (CPU.CPUVariable[i]) then
			ddump = ddump .. "["..i.."] "
			ddump = ddump..CPU.CPUVariable[i].." = "
			ddump = ddump..CPU[CPU.CPUVariable[i]].."\n"
		end
	end

	writefile(Filename,ddump)

	CPU.Clk = 0
end

function OMFGDebug_Init(CPU)
	CPU.DebugKeyState = 0
	CPU.StepKeyState = 0
	CPU.DebugMode = false
end

function OMFGDebug_DoDebug(CPU,cpuname,ddname,debugkey,stepkey,fastforwardkey)
	if (not debugkey) then
		debugkey = 116
		fastforwardkey = 117
		stepkey = 119
		OMFG_Debug_Preset = 1
	end

	CPU.CPUName = cpuname

	if ((CPU.DebugKeyState == 0) and (keypressed(debugkey) == 1)) then
		CPU.DebugMode = not CPU.DebugMode
		if (CPU.DebugMode == true) then
			print(cpuname..": DEBUG ACTIVE")
			CPU.Debug = true
		else
			print(cpuname..": DEBUG INACTIVE")
			CPU.Debug = false
		end
		CPU.DebugKeyState = 1
	else
		if (keypressed(debugkey) == 0) then
			CPU.DebugKeyState = 0
		end
	end

	if (keypressed(fastforwardkey) == 1) then CPU.Clk = 1 end

	if ((CPU.StepKeyState == 0) and (keypressed(stepkey) == 1)) then
		CPU.StepKeyState = 1 
		CPU.Clk = 1
	else
		if (keypressed(stepkey) == 0) then
			CPU.StepKeyState = 0
		end
	end

	if (CPU.DebugMode == false) then
		CPU:Think()
	else
		CPU:SingleThink()
		OMFGDebug(CPU,ddname)
	end
end

function OMFGDump(ent,filename)
	writefile(filename,ent.Dump)
	writefile(filename..".src",ent.SourceCode)
end
