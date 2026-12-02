local pickup = SpecialEquipmentPickup._pickup
function SpecialEquipmentPickup:_pickup(player)
	local session = managers.network:session()
	if not Network:is_client() or not session or not session._cn_pickup_supported or self._unit:id() == -1 then
		return pickup(self, player)
	end

	local player_manager = managers.player
	if not self._active or player:character_damage():dead() or not player:equipment() or
			not player_manager:can_pickup_equipment(self._special) then
		return false
	end

	local pending = player_manager:cn_begin_equipment_pickup(self._special, self, false)
	pending.deferred = true
	pending.ground = true
	session:send_to_host("sync_interacted", self._unit, -2, "cn_equipment_pickup:" .. pending.token .. ":ground", 1)
	return true
end

function SpecialEquipmentPickup:cn_apply_pickup(player)
	managers.player:add_special({name = self._special, amount = self._amount})
	if self._global_event then
		managers.mission:call_global_event(self._global_event, player)
	end
	player:sound():play("pickup_ammo", nil, true)
	if alive(self._unit) then
		self:consume()
	end
end
