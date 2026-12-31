CPU 	= CreateEntity("gmod_wire_cpu")

LoadAssemblyFile(CPU,"source.txt","")
DumpAssemblyFile(CPU,"source.precompiled.txt",true)

function ServerThink()
end

function ClientThink()
end