-- Normal Dota does not let players open the inventory of an enemy they have not met yet.
-- Custom games leave those top bar portraits clickable, so the server records which
-- heroes the enemy team has seen and seen_heroes.js locks the portraits of the rest.
function barebones:trackSeenHeroes()
	local seen = {}
	local viewers = {
		[DOTA_TEAM_GOODGUYS] = Entities:FindByName(nil, "dota_badguys_fort"),
		[DOTA_TEAM_BADGUYS] = Entities:FindByName(nil, "dota_goodguys_fort"),
	}
	Timers:CreateTimer(function()
		for playerID = 0, POG_MAX_PLAYER_COUNT do
			local hero = PlayerResource:IsValidPlayerID(playerID) and PlayerResource:GetSelectedHeroEntity(playerID)
			local viewer = hero and viewers[hero:GetTeamNumber()]
			if viewer and not viewer:IsNull() and not seen[playerID] and hero:IsAlive() and viewer:CanEntityBeSeenByMyTeam(hero) then
				seen[playerID] = true
				CustomNetTables:SetTableValue("seen_heroes", tostring(playerID), { seen = 1 })
			end
		end
		return 0.2
	end)
end
