require('util')
TEAM_COUNT = {}
CURRENT_MAX_TEAM_COUNT = 0
-- Sets team count so we can easily get how many players are on team X
function barebones:SetTeamCounts() 
  CURRENT_MAX_TEAM_COUNT = 0
  TEAM_COUNT = {}
  for id = 0, POG_MAX_PLAYER_COUNT do
    DebugPrint("Checking playerID: "..id..", connection state: "..PlayerResource:GetConnectionState(id))
    if PlayerResource:IsValidPlayerID(id) and PlayerResource:GetConnectionState(id) == DOTA_CONNECTION_STATE_CONNECTED then
      -- DebugPrint("id: "..id.." is valid")
      local team_id = PlayerResource:GetTeam(id)
      -- DebugPrint("matching team is "..team_id)
      if TEAM_COUNT[team_id] == nil then
        TEAM_COUNT[team_id] = 0
      end
      TEAM_COUNT[team_id] = TEAM_COUNT[team_id] + 1
      -- DebugPrint("their team count is now "..TEAM_COUNT[team_id])
      if TEAM_COUNT[team_id] > CURRENT_MAX_TEAM_COUNT then
        CURRENT_MAX_TEAM_COUNT = TEAM_COUNT[team_id]
        -- DebugPrint("Max team count is now "..CURRENT_MAX_TEAM_COUNT)
      end
    end
  end
  for id = 0, POG_MAX_PLAYER_COUNT do
    barebones:ApplyPogDeficit(id)
  end
end

function barebones:ApplyPogDeficit(playerID)
  if PlayerResource:IsValidPlayerID(playerID) then
    local hero = PlayerResource:GetSelectedHeroEntity(playerID)
    if hero ~= nil then
      if barebones:PlayerOnDeficitTeam(playerID) then
        hero:AddNewModifier(hero, nil, "modifier_player_deficit", {})
        hero:SetModifierStackCount("modifier_player_deficit", hero, barebones:DeficitStackCount(playerID))
      elseif hero:HasModifier("modifier_player_deficit") then
        hero:RemoveModifierByName("modifier_player_deficit")
      end
    end
  end
end

-- returns true if player is on a team with less than team with max number of players
function barebones:PlayerOnDeficitTeam(player_id) 
  if POG_DYNAMIC_CALCULATIONS then
    barebones:SetTeamCounts()
  end
  return player_id ~= nil and PlayerResource:IsValidPlayer(player_id) and barebones:TeamHasDeficit(PlayerResource:GetTeam(player_id))
end

function barebones:DeficitStackCount(player_id) 
  if player_id ~= nil and PlayerResource:IsValidPlayer(player_id) then
    local team = PlayerResource:GetTeam(player_id)
    if TEAM_COUNT[team] ~= nil and TEAM_COUNT[team] < CURRENT_MAX_TEAM_COUNT then
      return CURRENT_MAX_TEAM_COUNT - TEAM_COUNT[team]
    end
  end
  return 0
end

function barebones:EnemyTeam(team_id)
  if team_id == DOTA_TEAM_GOODGUYS then
    return DOTA_TEAM_BADGUYS
  end
  return DOTA_TEAM_GOODGUYS
end

-- returns true if team has less players than team with max number of players
function barebones:TeamHasDeficit(team_id)
  return TEAM_COUNT[team_id] ~= nil and TEAM_COUNT[team_id] < CURRENT_MAX_TEAM_COUNT
end

-- Asks PlayerResource instead of the player entity, which no longer exists after a disconnect.
function barebones:OnTeam (player_id, team_id)
  if player_id == nil or team_id == nil or not PlayerResource:IsValidPlayerID(player_id) then
    return false
  end
  return PlayerResource:GetTeam(player_id) == team_id
end


-- POG GG Feature
PLAYER_GG = {}

function barebones:OnGG (player_id)
  PLAYER_GG[player_id] = not PLAYER_GG[player_id]
  local hero = PlayerResource:GetSelectedHeroEntity(player_id)
  if hero ~= nil then
    if PLAYER_GG[player_id] then
      hero:AddNewModifier(hero, nil, "modifier_pog_gg", {})
    else
      hero:RemoveModifierByName("modifier_pog_gg")
    end
  end
  barebones:CheckGG()
end

function barebones:IsGG(player_id)
  return PLAYER_GG[player_id]
end

-- A team concedes once every player still connected has voted. Votes of players who left don't count.
function barebones:CheckGG()
  if GameRules:State_Get() ~= DOTA_GAMERULES_STATE_GAME_IN_PROGRESS then
    return
  end
  for _, team in ipairs({ DOTA_TEAM_GOODGUYS, DOTA_TEAM_BADGUYS }) do
    local connected, votes = 0, 0
    for id = 0, POG_MAX_PLAYER_COUNT do
      if barebones:OnTeam(id, team) and PlayerResource:GetConnectionState(id) == DOTA_CONNECTION_STATE_CONNECTED then
        connected = connected + 1
        if PLAYER_GG[id] then
          votes = votes + 1
        end
      end
    end
    if connected > 0 and votes == connected then
      barebones:Concede(team)
      return
    end
  end
end

function barebones:Concede(team)
  local winner, fort = DOTA_TEAM_BADGUYS, "dota_goodguys_fort"
  if team == DOTA_TEAM_BADGUYS then
    winner, fort = DOTA_TEAM_GOODGUYS, "dota_badguys_fort"
  end
  GameRules:SetGameWinner(winner)
  local ancient = Entities:FindByName(nil, fort)
  if ancient ~= nil then
    ancient:SetInvulnCount(0)
    ancient:ForceKill(false)
  end
end

-- POG Variable Getter Functions
function barebones:Get_POG_DEFICIT_GOLD_MULTIPLIER(player_id)
  local bonus = POG_DEFICIT_GOLD_MULTIPLIER - 1
  if TEAM_COUNT[PlayerResource:GetTeam(player_id)] == 1 then
    bonus = POG_DEFICIT_SOLO_GOLD_MULTIPLIER - 1
  end
  return 1 + bonus * barebones:DeficitStackCount(player_id)
end

function barebones:Get_POG_SHARE_MULTIPLIER(team_id)
  local by_enemies = POG_UNEVEN_SHARE_MULTIPLIER[TEAM_COUNT[team_id]]
  return by_enemies and by_enemies[TEAM_COUNT[barebones:EnemyTeam(team_id)]] or 1
end

function barebones:Get_POG_HERO_GOLD_MULTIPLIER(player_id)
  local gold_multiplier = POG_HERO_GOLD_MULTIPLIER
  if player_id ~= nil and barebones:PlayerOnDeficitTeam(player_id) then
    gold_multiplier = gold_multiplier * barebones:Get_POG_DEFICIT_GOLD_MULTIPLIER(player_id)
  end
  return gold_multiplier
end

function barebones:Get_POG_NEUTRAL_GOLD_MULTIPLIER(player_id)
  local gold_multiplier = POG_NEUTRAL_GOLD_MULTIPLIER
  if player_id ~= nil and barebones:PlayerOnDeficitTeam(player_id) then
    gold_multiplier = gold_multiplier * barebones:Get_POG_DEFICIT_GOLD_MULTIPLIER(player_id)
  end
  return gold_multiplier
end

function barebones:Get_POG_CREEP_GOLD_MULTIPLIER(player_id)
  local gold_multiplier = POG_CREEP_GOLD_MULTIPLIER
  if player_id ~= nil and barebones:PlayerOnDeficitTeam(player_id) then
    DebugPrint("gold before: "..gold_multiplier)
    gold_multiplier = gold_multiplier * barebones:Get_POG_DEFICIT_GOLD_MULTIPLIER(player_id)
    DebugPrint("gold after: "..gold_multiplier)
  end
  return gold_multiplier
end

function barebones:Get_POG_CREEP_EXPERIENCE_MULTIPLIER(player_id)
  local xp_multipler = POG_CREEP_EXPERIENCE_MULTIPLIER
  if player_id ~= nil and barebones:PlayerOnDeficitTeam(player_id) then
    xp_multipler = xp_multipler * (1 + (POG_DEFICIT_EXPERIENCE_MULTIPLIER - 1) * barebones:DeficitStackCount(player_id))
  end
  return xp_multipler
end

-- CREEP SCALING
function barebones:Get_POG_CREEP_DAMAGE_SCALING(team_id, is_upgraded, is_mega)
  local additional_damage = POG_CREEP_DAMAGE_SCALING
  if barebones:Is4v4() then
    additional_damage = additional_damage + POG_4v4_CREEP_DAMAGE_SCALING_ADD
  end
  if barebones:TeamHasDeficit(team_id) then
    additional_damage = additional_damage + POG_DEFICIT_CREEP_DAMAGE_SCALING_ADD
  end
  if is_upgraded then
    additional_damage = additional_damage + POG_UPGRADED_DAMAGE_ADD
  end
  if is_mega then
    additional_damage = additional_damage + POG_MEGA_DAMAGE_ADD
  end
  return additional_damage
end

function barebones:Get_POG_CREEP_HEALTH_SCALING(team_id, is_upgraded, is_mega)
  local additional_health = POG_CREEP_HEALTH_SCALING
  if barebones:Is4v4() then
    additional_health = additional_health + POG_4v4_CREEP_HEALTH_SCALING_ADD
  end
  if barebones:TeamHasDeficit(team_id) then
    additional_health = additional_health + POG_DEFICIT_CREEP_HEALTH_SCALING_ADD
  end
  if is_upgraded then
    additional_health = additional_health + POG_UPGRADED_HEALTH_ADD
  end
  if is_mega then
    additional_health = additional_health + POG_MEGA_HEALTH_ADD
  end
  return additional_health
end



-- END CREEP SCALING

-- POG RUNE MODIFIERS

function barebones:Get_POG_BOUNTY_RUNE_GOLD_AMOUNT(playerID)
  local bounty_amount = POG_BOUNTY_RUNE_BASE
  local game_time	= math.floor(GameRules:GetDOTATime(false, false) / 60)
  bounty_amount = bounty_amount * (1 + game_time * POG_BOUNTY_RUNE_SCALING)
  if barebones:PlayerOnDeficitTeam(playerID) then
    bounty_amount = bounty_amount * POG_DEFICIT_BOUNTY_MULTIPLIER
  end
  return math.floor(bounty_amount)
end

-- END POG RUNE MODIFIERS
