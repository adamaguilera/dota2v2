-- POG SETUP FUNCTIONS
function barebones:setup_map()
    if barebones:Is3v3() or barebones:Is4v4() then
        barebones:setup_jungle()
   end
    Timers:CreateTimer(PRE_GAME_TIME, function ()
        barebones:GrantBehindExperience()
        return POG_BEHIND_EXPERIENCE_DELAY
    end)
end

function barebones:setup_jungle()
    -- Timers start in the pre-game, so PRE_GAME_TIME is added to get match clock times.
    Timers:CreateTimer(PRE_GAME_TIME + POG_OUTPOST_INVULNERABLE_DURATION, function()
        for _, name in ipairs({ "npc_dota_watch_tower_top", "npc_dota_watch_tower_bottom" }) do
            local tower = Entities:FindByName(nil, name)
            if tower ~= nil then
                tower:RemoveModifierByName("modifier_invulnerable")
            end
        end
    end)
    -- The maps still contain the shrines that v3.0 removed from play.
    for _, name in ipairs({ "npc_dota_goodguys_healers", "npc_dota_badguys_healers" }) do
        local shrine = Entities:FindByName(nil, name)
        if shrine ~= nil then
            UTIL_Remove(shrine)
        end
    end
    Timers:CreateTimer(PRE_GAME_TIME + POG_OUTPOST_EXPERIENCE_DELAY, function()
        barebones:GrantWatchpostExperience("npc_dota_watch_tower_bottom")
        barebones:GrantWatchpostExperience("npc_dota_watch_tower_top")
        return POG_OUTPOST_EXPERIENCE_DELAY
    end) 
end

function barebones:GrantWatchpostExperience(watch_tower_name)
    local tower = Entities:FindByName(nil, watch_tower_name)
    if tower == nil then
        return
    end
    for playerID = 0, POG_MAX_PLAYER_COUNT do
        local hero = PlayerResource:GetSelectedHeroEntity(playerID)
        if hero ~= nil and barebones:OnTeam(playerID, tower:GetTeam()) then
            hero:AddExperience(POG_OUTPOST_EXPERIENCE, DOTA_ModifyXP_Outpost, false, true)
        end
    end
end

-- Players are compared with the highest level in the game. The levels of a team with
-- fewer players don't count for its enemies: they come from the deficit bonus, and
-- chasing them would hand most of the catch-up experience to the bigger team.
function barebones:GrantBehindExperience()
    local heroes = {}
    for playerID = 0, POG_MAX_PLAYER_COUNT do
        local hero = PlayerResource:IsValidPlayerID(playerID) and PlayerResource:GetSelectedHeroEntity(playerID)
        if hero then
            table.insert(heroes, hero)
        end
    end
    for _, hero in ipairs(heroes) do
        local maxLevel = 0
        for _, other in ipairs(heroes) do
            if other:GetTeamNumber() == hero:GetTeamNumber() or not barebones:TeamHasDeficit(other:GetTeamNumber()) then
                maxLevel = math.max(maxLevel, other:GetLevel())
            end
        end
        local difference = maxLevel - hero:GetLevel()
        if difference > 0 then
            hero:AddExperience(POG_BEHIND_EXPERIENCE_AMOUNT * difference, DOTA_ModifyXP_Unspecified, false, true)
        end
    end
end

function barebones:Is2v2()
    return GetMapName() == 'pog2v2'
  end
function barebones:Is3v3()
    return GetMapName() == 'pog3v3'
end
function barebones:Is4v4()
    return GetMapName() == 'pog4v4'
end
function barebones:GetMaxTeamSize()
    if barebones:Is2v2() then
        return 2
    elseif barebones:Is3v3() then
        return 3
    else
        return 4
    end
end