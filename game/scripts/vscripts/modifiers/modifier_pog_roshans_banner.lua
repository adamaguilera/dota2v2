-- Dota's own banner aura skips the creeps that this mod spawns, so these two give the
-- same bonus with the item's numbers. The first one is the aura on the banner itself.
modifier_pog_roshans_banner = modifier_pog_roshans_banner or class({})

function modifier_pog_roshans_banner:IsHidden() return true end
function modifier_pog_roshans_banner:IsPurgable() return false end
function modifier_pog_roshans_banner:IsAura() return true end
function modifier_pog_roshans_banner:GetModifierAura() return "modifier_pog_roshans_banner_effect" end
function modifier_pog_roshans_banner:GetAuraRadius() return self.radius or 0 end
function modifier_pog_roshans_banner:GetAuraDuration() return 0.1 end
function modifier_pog_roshans_banner:GetAuraSearchTeam() return DOTA_UNIT_TARGET_TEAM_FRIENDLY end
function modifier_pog_roshans_banner:GetAuraSearchType() return DOTA_UNIT_TARGET_BASIC end
function modifier_pog_roshans_banner:GetAuraSearchFlags() return DOTA_UNIT_TARGET_FLAG_MAGIC_IMMUNE_ENEMIES end

function modifier_pog_roshans_banner:GetAuraEntityReject(entity)
	local class = entity:GetClassname()
	return class ~= "npc_dota_creep_lane" and class ~= "npc_dota_creep_siege"
end

function modifier_pog_roshans_banner:OnCreated(keys)
	self.radius = keys.radius
end

modifier_pog_roshans_banner_effect = modifier_pog_roshans_banner_effect or class({})

function modifier_pog_roshans_banner_effect:IsPurgable() return false end
function modifier_pog_roshans_banner_effect:GetTexture() return "item_roshans_banner" end

function modifier_pog_roshans_banner_effect:DeclareFunctions()
	return {
		MODIFIER_PROPERTY_EXTRA_HEALTH_PERCENTAGE,
		MODIFIER_PROPERTY_DAMAGEOUTGOING_PERCENTAGE,
		MODIFIER_PROPERTY_MODEL_SCALE,
	}
end

function modifier_pog_roshans_banner_effect:GetModifierExtraHealthPercentage() return ROSHAN_BANNER_HEALTH_PERCENT end
function modifier_pog_roshans_banner_effect:GetModifierDamageOutgoing_Percentage() return ROSHAN_BANNER_DAMAGE_PERCENT end
function modifier_pog_roshans_banner_effect:GetModifierModelScale() return ROSHAN_BANNER_MODEL_SCALE end
