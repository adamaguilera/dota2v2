-- GET CREEP FUNCTIONS
function barebones:getCreep(prefix, type, isRadiant, upgradesOnMelee)
	local creep = prefix
	-- local ranged = "npc_dota_creep_"
	local rangedbarracks = ""
	local meleebarracks = ""
	if isRadiant then
		creep = creep.."goodguys_"..type
		rangedbarracks = "bad_rax_range_mid"
		meleebarracks = "bad_rax_melee_mid"
	else
		creep = creep.."badguys_"..type
		rangedbarracks = "good_rax_range_mid"
		meleebarracks = "good_rax_melee_mid"
	end
	if Entities:FindByName(nil, rangedbarracks) == nil and Entities:FindByName(nil, meleebarracks) == nil then
		return creep.."_upgraded_mega"
	end
	if upgradesOnMelee and Entities:FindByName(nil, meleebarracks) == nil then
		return creep.."_upgraded"
	elseif not upgradesOnMelee and Entities:FindByName(nil, rangedbarracks) == nil then
		return creep.."_upgraded"
	else
		return creep
	end
end

function barebones:Get_POG_NEUTRAL_EXPERIENCE (playerID, creep_experience)
  local experience = POG_NEUTRAL_EXPERIENCE_BASE
  local game_time	= math.floor(GameRules:GetDOTATime(false, false) / 60)
  experience = experience + (game_time * POG_NEUTRAL_EXPERIENCE_SCALING)
  if barebones:PlayerOnDeficitTeam(playerID) then
    experience = experience + POG_DEFICIT_NEUTRAL_EXPERIENCE_ADDITIONAL
  end
  if barebones:Is4v4() then
    experience = experience * POG_4v4_NEUTRAL_EXPERIENCE_SCALING
  end
  local average = POG_NEUTRAL_AVERAGE_EXPERIENCE
  if barebones:Is3v3() or barebones:Is4v4() then
    average = POG_BIG_MAP_NEUTRAL_AVERAGE_EXPERIENCE
  end
  average = average + NEUTRAL_UPGRADE_EXPERIENCE * math.floor(game_time / NEUTRAL_UPGRADE_MINUTES)
  return math.floor(experience * creep_experience / average + 0.5)
end

function barebones:Get_POG_BOUNTY (bounty, killed_entity)
  local reason = 0
  if killed_entity:GetName() == "npc_dota_creep_lane" then
    reason = DOTA_ModifyGold_CreepKill
  elseif killed_entity:GetName() == "npc_dota_creep_neutral" then
    reason = DOTA_ModifyGold_NeutralKill
  end
  return barebones:Get_POG_GOLD_WITH_REASON(bounty, reason, nil)
end

function barebones:Get_POG_GOLD_WITH_REASON (gold, reason, playerID)
  -- Reasons:
	-- DOTA_ModifyGold_Unspecified = 0
	-- DOTA_ModifyGold_Death = 1
	-- DOTA_ModifyGold_Buyback = 2
	-- DOTA_ModifyGold_PurchaseConsumable = 3
	-- DOTA_ModifyGold_PurchaseItem = 4
	-- DOTA_ModifyGold_AbandonedRedistribute = 5
	-- DOTA_ModifyGold_SellItem = 6
	-- DOTA_ModifyGold_AbilityCost = 7
	-- DOTA_ModifyGold_CheatCommand = 8
	-- DOTA_ModifyGold_SelectionPenalty = 9
	-- DOTA_ModifyGold_GameTick = 10
	-- DOTA_ModifyGold_Building = 11
	-- DOTA_ModifyGold_HeroKill = 12
	-- DOTA_ModifyGold_CreepKill = 13
	-- DOTA_ModifyGold_NeutralKill = 14
	-- DOTA_ModifyGold_RoshanKill = 15
	-- DOTA_ModifyGold_CourierKill = 16
	-- DOTA_ModifyGold_BountyRune = 17
	-- DOTA_ModifyGold_SharedGold = 18
	-- DOTA_ModifyGold_AbilityGold = 19
	-- DOTA_ModifyGold_WardKill = 20

  if reason == DOTA_ModifyGold_SelectionPenalty then
		gold = POG_SELECTION_PENALTY_PER_TICK
	end

	if reason == DOTA_ModifyGold_HeroKill then
		gold = math.floor(gold * barebones:Get_POG_HERO_GOLD_MULTIPLIER(playerID))
	end
	
	if reason == DOTA_ModifyGold_NeutralKill or reason == DOTA_ModifyGold_CourierKill or reason == DOTA_ModifyGold_Building then
		gold = math.floor(gold * barebones:Get_POG_NEUTRAL_GOLD_MULTIPLIER(playerID))
	end

	if reason == DOTA_ModifyGold_CreepKill then
		gold = math.floor(gold * barebones:Get_POG_CREEP_GOLD_MULTIPLIER(playerID))
	end
  return gold
end

-- END GET CREEP FUNCTIONS

-- CREEP SPAWN AMOUNT FUNCTIONS
function barebones:Get_POG_RANGED_SPAWN_AMOUNT()
  local spawn_amount = POG_RANGED_SPAWN_AMOUNT
  if barebones:Is4v4() then
    spawn_amount = spawn_amount + POG_4v4_RANGED_ADDITIONAL_SPAWN
  end
  return spawn_amount
end

function barebones:Get_POG_MELEE_SPAWN_AMOUNT()
  local spawn_amount = POG_MELEE_SPAWN_AMOUNT
  if barebones:Is4v4() then
    spawn_amount = spawn_amount + POG_4v4_MELEE_ADDITIONAL_SPAWN
  end
  return spawn_amount
end

function barebones:GET_POG_SIEGE_SPAWN_AMOUNT()
  local spawn_amount = POG_SIEGE_SPAWN_AMOUNT
  if barebones:Is4v4() then
    spawn_amount = spawn_amount + POG_4v4_SIEGE_ADDITIONAL_SPAWN
  end
  return spawn_amount
end
-- END CREEP SPAWN AMOUNT

function barebones:CanSpawnSiege()
  local game_time	= math.floor(GameRules:GetDOTATime(false, false) / 60)
  return game_time >= POG_SIEGE_SPAWN_TIME
end

function barebones:spawnWave(type, amount, team, spawner, destination, isRadiant)
	Timers:CreateTimer(function()
		local point = Entities:FindByName(nil, spawner):GetAbsOrigin()
		for i = 1, amount do
      local creep_name
      if type == "siege" then
        creep_name = barebones:getCreep("npc_dota_", "siege", isRadiant, false)
        if not barebones:CanSpawnSiege() then
          return 60.0
        end
      elseif type == "ranged" then
        creep_name = barebones:getCreep("npc_dota_creep_", "ranged", isRadiant, false)
      else
        creep_name = barebones:getCreep("npc_dota_creep_", "melee", isRadiant, true)
      end
			local unit = CreateUnitByName(creep_name, point+RandomVector(RandomInt(100,200)), true, nil, nil, team)
			Timers:CreateTimer(function()
				local waypoint = Entities:FindByName(nil, destination):GetAbsOrigin() or Vector(0, 0, 0)
				local order =
				{
					UnitIndex = unit:GetEntityIndex(),
					OrderType = DOTA_UNIT_ORDER_ATTACK_MOVE,
					Position = waypoint,
					Queue = true
				}
				ExecuteOrderFromTable(order)
			end)
		end
    if type == "siege" then
      return 60.0
    end
		return 30.0
	end)
end

function barebones:startTeamWaves(spawner, destination, team, isRadiant)
  -- start melee spawn
  barebones:spawnWave("melee", barebones:Get_POG_MELEE_SPAWN_AMOUNT(), team, spawner, destination, isRadiant)
  -- start ranged spawn
  barebones:spawnWave("ranged", barebones:Get_POG_RANGED_SPAWN_AMOUNT(), team, spawner, destination, isRadiant)
  -- start siege spawn
  barebones:spawnWave("siege", barebones:GET_POG_SIEGE_SPAWN_AMOUNT(), team, spawner, destination, isRadiant)
end





-- POG ROSHAN
ROSHAN_DEATHS = 0
ROSHAN_KILLER_TEAM = nil
ROSHAN_LOCATION = nil

-- Only pog3v3 and pog4v4 have a Roshan pit, marked by this info_target.
-- Neither map has a Roshan spawner entity, so every spawn comes from here.
ROSHAN_SPAWN_MARKER = "rosh_spawn_pog"

function barebones:setupRoshan()
	local marker = Entities:FindByName(nil, ROSHAN_SPAWN_MARKER)
	if marker == nil then
		if barebones:Is3v3() or barebones:Is4v4() then
			print("[POG] No "..ROSHAN_SPAWN_MARKER.." entity on "..GetMapName()..", Roshan will not spawn")
		end
		return
	end
	ROSHAN_DEATHS = 0
	ROSHAN_KILLER_TEAM = nil
	ROSHAN_LOCATION = marker:GetAbsOrigin()
	barebones:spawnRoshan()
end

-- As in Dota, the banner drops from the second death on and the refresher shard from the
-- third. The earlier cheese, the shard and the scepter are this mod's own. The _roshan
-- variants are the consumables, the plain Aghanim's items are the passive shop versions.
function barebones:getRoshanDrops(previousDeaths)
	local drops = { "item_aegis" }
	if previousDeaths >= 1 then
		table.insert(drops, "item_cheese")
		table.insert(drops, "item_roshans_banner")
	end
	if previousDeaths >= 2 then
		table.insert(drops, "item_refresher_shard")
	end
	if previousDeaths == 1 then
		table.insert(drops, "item_aghanims_shard_roshan")
	elseif previousDeaths == 2 then
		table.insert(drops, "item_ultimate_scepter_roshan")
	end
	return drops
end

function barebones:spawnRoshan()
	local rosh = CreateUnitByName("npc_dota_roshan", ROSHAN_LOCATION, true, nil, nil, DOTA_TEAM_NEUTRALS)
	if rosh == nil then
		print("[POG] Failed to create npc_dota_roshan")
		return
	end
	barebones:leashRoshan(rosh)
	-- His inventory is the loot table: the engine drops it when he dies.
	local drops = barebones:getRoshanDrops(ROSHAN_DEATHS)
	local banner_level = ROSHAN_DEATHS
	Timers:CreateTimer(1, function()
		if rosh:IsNull() or not rosh:IsAlive() then
			return
		end
		for _, item_name in ipairs(drops) do
			local item = CreateItem(item_name, nil, nil)
			-- The banner gets stronger with every drop, starting at level 1 on the second death.
			if item_name == "item_roshans_banner" then
				item:SetLevel(math.min(banner_level, item:GetSpecialValueFor("max_level")))
			end
			rosh:AddItem(item)
		end
	end)
end

-- The item is used up once the banner stands, so its level is read from the banner's
-- health: four points for every hit it takes to destroy it.
function barebones:empowerBanner(banner)
	Timers:CreateTimer(0.1, function()
		if banner:IsNull() or not banner:IsAlive() then
			return
		end
		local radius = ROSHAN_BANNER_RADIUS[1]
		for level, hits in ipairs(ROSHAN_BANNER_HITS) do
			if banner:GetMaxHealth() >= hits * 4 then
				radius = ROSHAN_BANNER_RADIUS[level]
			end
		end
		banner:AddNewModifier(banner, nil, "modifier_pog_roshans_banner", { radius = radius })
	end)
end

-- The engine only sends Roshan home when a map spawner created him. Without this
-- he chases a target out of the pit and stays wherever he loses it.
function barebones:leashRoshan(rosh)
	local returning = false
	Timers:CreateTimer(function()
		if rosh:IsNull() or not rosh:IsAlive() then
			return
		end
		local distance = (rosh:GetAbsOrigin() - ROSHAN_LOCATION):Length2D()
		if distance <= ROSHAN_HOME_RADIUS then
			returning = false
		elseif distance > ROSHAN_LEASH_RANGE or rosh:GetAggroTarget() == nil then
			returning = true
		end
		if returning then
			rosh:MoveToPosition(ROSHAN_LOCATION)
		end
		return 0.5
	end)
end

-- The engine never casts the roar for a Roshan that a script created.
function barebones:roarAtKillers(rosh, attacker, damage)
	if ROSHAN_KILLER_TEAM == nil or attacker:GetTeamNumber() ~= ROSHAN_KILLER_TEAM then
		return
	end
	local health = rosh:GetHealth() - damage
	local roar = rosh:FindAbilityByName("roshan_revengeroar")
	if health <= 0 or health >= rosh:GetMaxHealth() * ROSHAN_ROAR_HEALTH or roar == nil or not roar:IsCooldownReady() then
		return
	end
	-- Not cast inside the damage filter, because the roar deals damage itself
	Timers:CreateTimer(0.03, function()
		if not rosh:IsNull() and rosh:IsAlive() and roar:IsCooldownReady() then
			rosh:CastAbilityNoTarget(roar, -1)
		end
	end)
end

function barebones:onRoshanDeath(killer_team)
	if ROSHAN_LOCATION == nil then
		return
	end
	ROSHAN_DEATHS = ROSHAN_DEATHS + 1
	ROSHAN_KILLER_TEAM = killer_team
	Timers:CreateTimer(RandomInt(ROSHAN_MINIMUM_RESPAWN, ROSHAN_MAXIMUM_RESPAWN), function()
		barebones:spawnRoshan()
	end)
end
