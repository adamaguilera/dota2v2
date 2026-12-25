-- Some ledges and gaps between trees have no way out on foot. Players may still blink
-- up there, but a teleport that would end there is moved to the nearest ground that
-- is connected to the lane.

-- The lane creeps walk to this entity, so it is always on connected ground.
CONNECTED_GROUND_MARKER = "lane_mid_pathcorner_goodguys_2"
TELEPORT_BUILDINGS = { "npc_dota_tower", "npc_dota_barracks", "npc_dota_fort", "npc_dota_watch_tower", "ent_dota_fountain" }

function barebones:IsConnectedGround(position)
	local marker = Entities:FindByName(nil, CONNECTED_GROUND_MARKER)
	return GridNav:IsTraversable(position) and not GridNav:IsBlocked(position)
		and (marker == nil or GridNav:CanFindPath(position, marker:GetAbsOrigin()))
end

function barebones:RedirectTeleport(order)
	local ability = EntIndexToHScript(order.entindex_ability)
	local caster = order.units and order.units["0"] and EntIndexToHScript(order.units["0"])
	if ability == nil or caster == nil then
		return
	end
	local target = Vector(order.position_x, order.position_y, order.position_z)
	local building, range = nil, nil
	local name = ability:GetAbilityName()
	if name == "item_tpscroll" or name == "item_travel_boots" or name == "item_travel_boots_2" then
		building = barebones:NearestTeleportBuilding(target, caster:GetTeamNumber())
		range = ability:GetSpecialValueFor("maximum_distance")
		if building == nil then
			return
		end
		target = barebones:ClampToRange(target, building:GetAbsOrigin(), range)
	elseif name ~= "furion_teleportation" then
		return
	end
	if barebones:IsConnectedGround(target) then
		return
	end
	local landing = barebones:FindConnectedGround(target, building, range)
	if landing ~= nil then
		order.position_x, order.position_y, order.position_z = landing.x, landing.y, landing.z
	end
end

function barebones:NearestTeleportBuilding(position, team)
	local nearest, nearest_distance = nil, nil
	for _, class in ipairs(TELEPORT_BUILDINGS) do
		for _, building in pairs(Entities:FindAllByClassname(class)) do
			if building:GetTeamNumber() == team and building:IsAlive() then
				local distance = (building:GetAbsOrigin() - position):Length2D()
				if nearest == nil or distance < nearest_distance then
					nearest, nearest_distance = building, distance
				end
			end
		end
	end
	return nearest
end

-- Dota moves a click outside the range of the building to the edge of that range.
function barebones:ClampToRange(position, center, range)
	local offset = position - center
	offset.z = 0
	if offset:Length2D() <= range then
		return position
	end
	return GetGroundPosition(center + offset:Normalized() * range, nil)
end

-- Searches outwards in rings. A building limits the result to its teleport range.
function barebones:FindConnectedGround(origin, building, range)
	for radius = 32, 2000, 32 do
		local steps = math.max(8, math.floor(radius / 12))
		for i = 1, steps do
			local angle = 2 * math.pi * i / steps
			local point = GetGroundPosition(origin + Vector(math.cos(angle) * radius, math.sin(angle) * radius, 0), nil)
			if (building == nil or (point - building:GetAbsOrigin()):Length2D() <= range) and barebones:IsConnectedGround(point) then
				return point
			end
		end
	end
	return nil
end
