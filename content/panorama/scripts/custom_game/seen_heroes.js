// Locks the top bar portraits of enemies this team has not seen yet, see pog_vision.lua.
(function () {
	const SIDES = {
		[DOTATeam_t.DOTA_TEAM_GOODGUYS]: "Radiant",
		[DOTATeam_t.DOTA_TEAM_BADGUYS]: "Dire",
	};
	let hudRoot = $.GetContextPanel();
	while (hudRoot.GetParent()) {
		hudRoot = hudRoot.GetParent();
	}

	function UpdatePortraits() {
		const team = Players.GetTeam(Players.GetLocalPlayer());
		let locked = 0;
		if (team in SIDES) {
			for (const id of Game.GetAllPlayerIDs()) {
				const side = SIDES[Players.GetTeam(id)];
				if (!side || Players.GetTeam(id) === team) {
					continue;
				}
				const seen = !!CustomNetTables.GetTableValue("seen_heroes", String(id));
				const portrait = hudRoot.FindChildTraverse(side + "Player" + id);
				if (portrait) {
					portrait.hittestchildren = seen;
				}
				locked += seen ? 0 : 1;
			}
		}
		// The top bar is built and refilled by Dota, so keep checking while a portrait is locked
		$.Schedule(locked > 0 || !Game.GameStateIsAfter(DOTA_GameState.DOTA_GAMERULES_STATE_PRE_GAME) ? 0.5 : 5, UpdatePortraits);
	}

	UpdatePortraits();
})();
