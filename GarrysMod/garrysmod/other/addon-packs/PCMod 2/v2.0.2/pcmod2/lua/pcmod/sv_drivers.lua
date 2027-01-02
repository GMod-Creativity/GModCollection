
// ---------------------------------------------------------------------------------------------------------
// sv_drivers.lua - Revision 1
// Server-Side
// Loads drivers
// ---------------------------------------------------------------------------------------------------------

// ---------------------------------------------------------------------------------------------------------
// Define our library
// ---------------------------------------------------------------------------------------------------------

PCMod.Drivers = {}
PCMod.Msg( "Loading all drivers...", true )


// ---------------------------------------------------------------------------------------------------------
// Get driver file list
// ---------------------------------------------------------------------------------------------------------

local files = file.FindInLua( "pcmod/drivers/drv_*" )
if ((!files) || (table.Count( files ) == 0)) then
	PCMod.Error( "No drivers to load!" )
	return
end


// ---------------------------------------------------------------------------------------------------------
// Add the base file
// ---------------------------------------------------------------------------------------------------------

DRV = {}
include( "pcmod/drivers/drv_base.lua" )
PCMod.Drivers[ "base" ] = DRV

function PCMod.DeriveDriver( dname )
	local tmp = PCMod.Drivers[ dname ]
	if (!tmp) then tmp = {} end
	return table.Copy( tmp )
end


// ---------------------------------------------------------------------------------------------------------
// Load all other files
// ---------------------------------------------------------------------------------------------------------

for k, v in pairs( files ) do

	DRV = {}
	DRV.Name = ""
	local fn = "pcmod/drivers/" .. v
	DRV.FileName = fn
	
	include( fn )
	
	PCMod.Drivers[ DRV.Name ] = table.Copy( DRV )
	
	PCMod.Msg( "Loading driver '" .. DRV.Name .. "'", true )

end