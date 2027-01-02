
// ---------------------------------------------------------------------------------------------------------
// cl_core.lua - Revision 1
// Client-Side
// Loads PCMod on the client
// ---------------------------------------------------------------------------------------------------------

// ---------------------------------------------------------------------------------------------------------
// Define core tables
// ---------------------------------------------------------------------------------------------------------

PCMod = {} -- Main table
PCMod.Exists = true -- Internal checking
PCMod.Version = "2.0.0" -- 'Nice' version
PCMod.IntVer = "Dev R1" -- Internal version
PCMod.IsPCMod2 = true


// ---------------------------------------------------------------------------------------------------------
// Load configuration, and common functions
// ---------------------------------------------------------------------------------------------------------

PCMod.Cfg = {} -- Define config table

include( "pcmod/sh_config.lua" ) -- Configuration file
include( "pcmod/sh_common.lua" ) -- Common functions
include( "pcmod/sh_plugins.lua" ) -- Plugins file

PCMod.Msg( "PCMod Version " .. PCMod.Version .. " Installed" )
PCMod.Msg( "Loading PCMod Core..." )

include( "pcmod/sh_beam.lua" ) -- Beaming control file
include( "pcmod/sh_resources.lua" ) -- Resources file
include( "pcmod/sh_settings.lua" ) -- Settings file


// ---------------------------------------------------------------------------------------------------------
// Load main core files
// ---------------------------------------------------------------------------------------------------------

include( "pcmod/cl_gui.lua" ) -- Drawing control file
include( "pcmod/cl_2d3d.lua" ) -- 2D 3D drawing file
include( "pcmod/cl_rp.lua" ) -- RolePlay control file
include( "pcmod/cl_camera.lua" ) -- Camera control file


// ---------------------------------------------------------------------------------------------------------
// Remove bad hooks
// ---------------------------------------------------------------------------------------------------------

timer.Create( "PCMod_DestroyHooks", 5, 1, function()
	if (!PCMod.Cfg.BadHooks) then return end
	for k, v in pairs( PCMod.Cfg.BadHooks ) do
		hook.Remove( v[1], v[2] )
	end
end )

// ---------------------------------------------------------------------------------------------------------
// Call the post_load plugin hook
// ---------------------------------------------------------------------------------------------------------
PCMod.CallHook( "post_load" )