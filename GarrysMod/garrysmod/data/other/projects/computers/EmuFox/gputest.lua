print("GPU test\n")

GPU 	= CreateEntity("gmod_wire_gpu")

LoadAssemblyFile(GPU,"gputest.txt")
//LoadAssemblyFile(GPU,"blackfox/vcart.txt")
//DumpAssemblyFile(GPU,"blackfox/dvcart.txt")

print("===============================================================================")

function ServerThink()
	if (keypressed(' ') == 1) then
		LoadAssemblyFile(GPU,"gputest.txt")
	end
end

function ClientThink()
	GPU:RenderGPU(true)
end