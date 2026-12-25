-- Keeps teleports off ground that nobody can walk out of, see pog_teleport.lua
function barebones:OrderFilter(filter_table)
	if filter_table.order_type == DOTA_UNIT_ORDER_CAST_POSITION then
		barebones:RedirectTeleport(filter_table)
	end
	return true
end

-- Damage filter function
function barebones:DamageFilter(keys)
	--PrintTable(keys)

	local attacker
	local victim
	if keys.entindex_attacker_const and keys.entindex_victim_const then
		attacker = EntIndexToHScript(keys.entindex_attacker_const)
		victim = EntIndexToHScript(keys.entindex_victim_const)
	else
		return false
	end

	local damage_type = keys.damagetype_const
	local inflictor = keys.entindex_inflictor_const	-- keys.entindex_inflictor_const is nil if damage is not caused by an ability
	local damage_after_reductions = keys.damage 	-- keys.damage is damage after reductions without spell amplifications

	-- Damage types:
	-- DAMAGE_TYPE_NONE = 0
	-- DAMAGE_TYPE_PHYSICAL = 1
	-- DAMAGE_TYPE_MAGICAL = 2
	-- DAMAGE_TYPE_PURE = 4
	-- DAMAGE_TYPE_ALL = 7
	-- DAMAGE_TYPE_HP_REMOVAL = 8

	-- Find the ability/item that dealt the dmg, if normal attack or no ability/item it will be nil
	local damaging_ability
	if inflictor then
		damaging_ability = EntIndexToHScript(inflictor)
	else
		damaging_ability = nil
	end

	-- Lack of entities handling (illusions error fix)
	if attacker:IsNull() or victim:IsNull() then
		return false
	end

	if victim:GetUnitName() == "npc_dota_roshan" then
		barebones:roarAtKillers(victim, attacker, damage_after_reductions)
	end
	
	-- Update the gold bounty of the hero before he dies
	if USE_CUSTOM_HERO_GOLD_BOUNTY then
		if attacker:IsControllableByAnyPlayer() and victim:IsRealHero() and damage_after_reductions >= victim:GetHealth() then
			-- Get his killing streak
			local hero_streak = victim:GetStreak()
			-- Get his level
			local hero_level = victim:GetLevel()
			-- Adjust Gold bounty
			local gold_bounty
			if hero_streak > 2 then
				gold_bounty = HERO_KILL_GOLD_BASE + hero_level*HERO_KILL_GOLD_PER_LEVEL + (hero_streak-2)*HERO_KILL_GOLD_PER_STREAK
			else
				gold_bounty = HERO_KILL_GOLD_BASE + hero_level*HERO_KILL_GOLD_PER_LEVEL
			end

			victim:SetMinimumGoldBounty(gold_bounty)
			victim:SetMaximumGoldBounty(gold_bounty)
		end
	end

	return true
end

-- Experience filter function
function barebones:ExperienceFilter(keys)
	--PrintTable(keys)
	local experience = keys.experience
	local playerID = keys.player_id_const
	local reason = keys.reason_const

	-- Reasons:
	-- DOTA_ModifyXP_Unspecified = 0
	-- DOTA_ModifyXP_HeroKill = 1
	-- DOTA_ModifyXP_CreepKill = 2
	-- DOTA_ModifyXP_RoshanKill = 3
	-- DOTA_ModifyXP_TomeOfKnowledge = 4
	-- DOTA_ModifyXP_Outpost = 5
	-- DOTA_ModifyXP_MAX = 6

	DebugPrint("Got experience from reason "..reason..", this much base exp: "..experience)
	if reason == DOTA_ModifyXP_CreepKill then
		keys.experience = math.floor(keys.experience * barebones:Get_POG_CREEP_EXPERIENCE_MULTIPLIER(playerID))
	end

	return true
end

-- Bounty Rune Filter, can be used to modify Alchemist's Greevil Greed for example
function barebones:BountyRuneFilter(keys)
	--PrintTable(keys)

	local gold_bounty = keys.gold_bounty
	local playerID = keys.player_id_const
	local xp_bounty = keys.xp_bounty		-- value: 0

	keys.gold_bounty = barebones:Get_POG_BOUNTY_RUNE_GOLD_AMOUNT(playerID)

	return true
end

-- Gold filter, can be used to modify how much gold player gains/loses
function barebones:GoldFilter(keys)
	--PrintTable(keys)

	local gold = keys.gold
	local playerID = keys.player_id_const
	local reason = keys.reason_const
	local reliable = keys.reliable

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

	DebugPrint("Gold being changed, reason: "..reason)

	keys.gold = barebones:Get_POG_GOLD_WITH_REASON(keys.gold, reason, playerID)
	return true
end
