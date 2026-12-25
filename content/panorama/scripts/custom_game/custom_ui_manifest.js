function HidePickScreen() {
	var dotaHud = $.GetContextPanel().GetParent().GetParent();
	if (Game.GameStateIsBefore(DOTA_GameState.DOTA_GAMERULES_STATE_HERO_SELECTION)) {
		dotaHud.FindChild("PreGame").visible = false;
	}
	else if (Game.GameStateIs(DOTA_GameState.DOTA_GAMERULES_STATE_HERO_SELECTION)) {
		dotaHud.FindChild("PreGame").visible = true;
	}
	else if (Game.GameStateIs(DOTA_GameState.DOTA_GAMERULES_STATE_PRE_GAME)) {
		dotaHud.FindChild("PreGame").visible = false;
	}
}
(function()
{
	GameEvents.Subscribe( "game_rules_state_change", HidePickScreen );
})();

// These lines set up the panorama colors used by each team (for game select/setup, etc)
GameUI.CustomUIConfig().team_colors = {}
GameUI.CustomUIConfig().team_colors[DOTATeam_t.DOTA_TEAM_GOODGUYS] = "#3dd296;";
GameUI.CustomUIConfig().team_colors[DOTATeam_t.DOTA_TEAM_BADGUYS ] = "#F3C909;";
