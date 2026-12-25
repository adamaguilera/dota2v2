-- This is the entry-point to your game mode and should be used primarily to precache models/particles/sounds/etc

-- Creating a global gamemode class variable;
if barebones == nil then
	_G.barebones = class({})
else
	DebugPrint("[BAREBONES] barebones class name is already in use, change the name if this is the first time you launch the game!")
	DebugPrint("[BAREBONES] If this is not your first time, you probably used script_reload in console.")
end

require('util')
require('libraries/timers')                      -- Core lua library
require('libraries/player_resource')             -- Core lua library
require('gamemode')                              -- Core barebones file

function Precache(context)
--[[
  This function is used to precache resources/units/items/abilities that will be needed
  for sure in your game and that will not be precached by hero selection.  When a hero
  is selected from the hero selection screen, the game will precache that hero's assets,
  any equipped cosmetics, and perform the data-driven precaching defined in that hero's
  precache{} block, as well as the precache{} block for any equipped abilities.
  ]]

	DebugPrint("[BAREBONES] Performing pre-load precache")

	PrecacheResource("particle_folder", "particles/econ/items/juggernaut/jugg_fall20_immortal", context)
	PrecacheResource("particle", "particles/items/pog_black_king_bar_avatar.vpcf", context)
	PrecacheUnitByNameSync("npc_dota_pog_regen_rune", context)
end

-- Create the game mode when we activate
function Activate()
	DebugPrint("[BAREBONES] Activating ...")
	print("Your custom game is activating.")
	barebones:InitGameMode()
	SpawnEntityFromTableSynchronous("world_bounds", {Min = Vector(-6400, -6400, -512), Max = Vector(6400, 6400, 1152)})
	print("set world_bounds")
end
