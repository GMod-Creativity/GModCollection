print("EmuFox ZCPU Emulation Environment (C) 2007-2009 Black Phoenix")
print("===============================================================================")
include("_omfgdebug_.lua")

SetScreenSize(512,512)

EmuFox				= 0
nullfunc			= function() end
Wire_CreateInputs 		= function(ent,inputs)
					local itable = {}
					local iterator = function(k,v)
						itable[v] = {}
					end
					table.foreach(inputs,iterator)
					return itable
				  end
Wire_CreateOutputs 		= nullfunc
Wire_TriggerOutput		= function(ent,iname,value) 
					//print(ent.Name.."["..iname.."] = "..value)
				  end
SinglePlayer			= function() return true end
math.Clamp			= function(x,l,h) return math.max(l,math.min(h,x)) end
math.Round			= function(x) if (x - math.floor(x) > 0.5) then 
					return math.floor(x)+1 else return math.floor(x) end end
table.Copy			= function(t) 
					local copy = {}
					local copyfunc = function(k,v)
						copy[k] = v
					end
					table.foreach(t,copyfunc)
					return copy
				  end
PLAYER 				= {}
PLAYER.PrintMessage		= function(mode,msg) print(msg) end
PLAYER.ConCommand		= nullfunc

Material			= nullfunc
ScrW				= nullfunc
ScrH				= nullfunc
usermessage			= {}
usermessage.Hook		= nullfunc
render				= {}
render.GetRenderTarget		= nullfunc
render.SetRenderTarget		= nullfunc
render.SetViewPort		= nullfunc
surface.SetTexture		= nullfunc
surface.DrawPoly		= function(poly)
		for i=2,#poly do
			j = i+1
			if (j > #poly) then
				j = 2
			end
			surface.DrawTri(poly[1].x,poly[1].y,
					poly[i].x,poly[i].y,
					poly[j].x,poly[j].y)
		end
				  end
surface.Fonts			= {}
surface.CreateFont		= function(name,size,a,b,c,fontname)
					if (not surface.Fonts[fontname]) then
						surface.Fonts[fontname] = surface.GenFont(name,size)
					end
				  end
draw				= {}
draw.DrawText			= function(str,fontname,x,y,color,align)
					if (surface.Fonts[fontname]) then
						surface.SetDrawColor(color.r,color.g,color.b,color.a)
						surface.DrawFont(surface.Fonts[fontname],tostring(str),x,y,color,align)
					end
				  end
Color				= function(rc,gc,bc,ac)
					return {r = rc, g = gc, b = bc, a = ac}
				  end
WireGPU_Monitors		= {}
WireGPU_NeedRenderTarget	= nullfunc
WireGPU_GetMyRenderTarget	= nullfunc
WireGPU_matScreen		= {}
WireGPU_matScreen.GetMaterialTexture = nullfunc
WireGPU_matScreen.SetMaterialTexture = nullfunc
CreateClientConVar		= function(name)
					local convar
					convar = {}
					convar.GetFloat	= nullfunc
					convar.GetBool	= nullfunc
				  end

Vector				= function(tx,ty,tz)
					return {x = tx, y = ty, z = tz}
				  end
//-----------------------------------------------------------------------------
CreateEntity			= function(name)
					if (Entities[name]) then
						return Entities[name]()
					end
				  end
LoadEntity			= function(fname)
					ENT = CreateEntity("gmod_base_entity")
					include(fname)
					local _ENT = ENT ENT = nil
					_ENT:Initialize()
					return _ENT
				  end
Entities			= {}
Entities["gmod_base_entity"]	= function()
	local ENT_BASE 			= {}
	ENT_BASE.Entity 		= {}
	ENT_BASE.Entity.GetModel	= function() return "no model" end
	ENT_BASE.Entity.DrawModel	= nullfunc
	ENT_BASE.Entity.PhysicsInit 	= nullfunc
	ENT_BASE.Entity.SetMoveType 	= nullfunc
	ENT_BASE.Entity.SetSolid	= nullfunc
	ENT_BASE.Entity.NextTime	= CurTime()
	ENT_BASE.Entity.NextThink	= function(time)
						ENT_BASE.Entity.NextTime = time
					  end
	ENT_BASE.SetOverlayText 	= nullfunc
	ENT_BASE.EntIndex		= function() return 0 end

	return ENT_BASE
end
Entities["gmod_wire_cpu"]		= function()
	return LoadEntity("gmod_wire_cpu/init.lua") 
end
Entities["gmod_wire_gpu"]		= function()
	ENT = CreateEntity("gmod_base_entity")
	include("gmod_wire_gpu/cl_init.lua")
	include("gmod_wire_gpu/emufox_init.lua")
	local _ENT = ENT ENT = nil
	_ENT:ServerInitialize()
	return _ENT
end
Entities["gmod_wire_ram"]		= function()
	return LoadEntity("gmod_misc_ents/gmod_wire_ram.lua")
end
Entities["gmod_wire_hdd"]		= function()
	return LoadEntity("gmod_misc_ents/gmod_wire_hdd.lua")
end
Entities["gmod_wire_addressbus"]	= function()
	return LoadEntity("gmod_misc_ents/gmod_wire_addressbus.lua")
end
Entities["gmod_wire_dataport"]	= function()
	return LoadEntity("gmod_misc_ents/gmod_wire_dataport.lua")
end
Entities["gmod_wire_consolescreen"]	= function()
	ENT = CreateEntity("gmod_base_entity")
	include("gmod_wire_consolescreen/cl_init.lua")
	local _ENT = ENT ENT = nil
	_ENT:Initialize()
	return _ENT
end
Entities["gmod_wire_keyboard"]	= function()
	return LoadEntity("gmod_misc_ents/gmod_wire_keyboard.lua")
end

surface.CreateFont("Lucida Console", 20, 400, true, false, "WireGPU_ConsoleFont") 
//-----------------------------------------------------------------------------
function LoadAssemblyStr(ent,str,searchpath)
	local fullprogram = ""
	local Compile = function()
		local program = str
		local line = 1
		while (program ~= "") do
			local pos = string.find(program,"\n")
			local ln = ""
			if (pos) then
				ln = string.sub(program,1,pos-2)
				program = string.sub(program,pos+1)
			else
				ln = program
				program = ""
			end

			if (string.sub(ln,1,12) == "##include## ") then
				local fn = string.sub(ln,13)
				local prog2 = readfile(searchpath..fn)
				if (prog2) then
					program = "asmfile "..fn.."\r\n"..prog2.."\r\nasmend;"..program
				else
					print("file not found: "..searchpath..fn)
				end
			else
				ent:ParseProgram_ASM(ln,line)
				if (ent.FatalError) then
					return
				end
				fullprogram = fullprogram..ln.."\n"
				line = line + 1
			end
		end
	end

	print("-> ZyeliosASM: ZASM2/EmuFox environment special edition")
	print("-> ZyeliosASM: Compiling...")

	ent:Compiler_Stage0(PLAYER)

	print("-> ZyeliosASM: Pass 1")
	ent:Compiler_Stage1()
	Compile()
	ent.SourceCode = fullprogram
	if (ent.FatalError == false) then
		print("-> ZyeliosASM: Pass 2")
		ent:Compiler_Stage2()
		Compile()
		print("-> ZyeliosASM: Compile succeded! "..ent.WIP.." bytes.")
	else
		print("-> ZyeliosASM: Compile aborted: fatal error has occured")
	end
end
function LoadAssemblyFile(ent,filename,searchpath)
	LoadAssemblyStr(ent,readfile(filename),searchpath or "")
end
function DumpAssemblyFile(ent,filename,noldump)
	if (not ent.WIP) then return end

	print("ZyeliosASM: Dumping data")
	local codedump = "db "
	for i = 0,ent.WIP do
		if (not ent.Memory[i]) then
			ent.Memory[i] = 0
		end

		if (i % 32 == 31) then
				codedump = codedump..ent.Memory[i].."\ndb "
		else
			if (ent.Memory[i]) then
				codedump = codedump..ent.Memory[i]..","
			end
		end
	end
	writefile(filename,codedump)
	if (noldump == nil) then
		writefile(filename..".ld.txt",ent.Dump)
	end
	print("ZyeliosASM: Dumped!")
end
function SaveBytes(ent,filename)
	bytes_start(filename,"w+")
	bytes_write(ent.WIP)
	for i=0,65535 do
		if (not ent.Memory[i]) then
			ent.Memory[i] = 0
		end
		bytes_write(ent.Memory[i])
	end
	bytes_end()
	print("["..filename.."] Saved "..ent.WIP.." bytes")
end
function LoadBytes(ent,filename)
	bytes_start(filename,"r")
	ent.WIP = bytes_read()
	for i=0,65535 do
		ent.Memory[i] = bytes_read()
	end
	bytes_end()
	print("["..filename.."] Loaded "..ent.WIP.." bytes")
end

print("Enter 1 in console to load BlackFOX")
print("Enter 2 in console to load Saturn")
print("Enter 3 in console to load custom architecture")
print("Enter 4 in console to load just the GPU program")
print("Enter 5 in console to load WireOS 4")
print("Enter 6 in console to load FSIM Research Flight Simulator")
print("Enter 7 in console to load AlcyoneOS")
//print("Enter 6 in console to load IonOS")
print("Enter C in console to precompile whatever is in SOURCE.TXT")

local choice = wait()
print("===============================================================================")
if (choice == 49) then include('blackfox.lua') end
if (choice == 50) then include('saturn.lua') end
if (choice == 51) then include('custom.lua') end
if (choice == 52) then include('gputest.lua') end
if (choice == 53) then include('wireos.lua') end
if (choice == 54) then include('fsim.lua') end
if (choice == 55) then include('alcyoneos.lua') end
//if (choice == 54) then include('ionos.lua') end
if (choice == 99) then include('precompile.lua') end
