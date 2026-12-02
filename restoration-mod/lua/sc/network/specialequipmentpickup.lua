-- Mission equipment pickups are asynchronous on clients. Keep a slot reserved until
-- the corresponding grant arrives, including equipment with a shared pickup limit.
function PlayerManager:cn_pending_equipment_pickup(name)
	local pending = self._cn_equipment_pickups and self._cn_equipment_pickups[name]
	if pending then
		local session = managers.network:session()
		if session == pending.session and self:player_unit() == pending.player and Application:time() < pending.expires then
			return pending
		end
		self._cn_equipment_pickups[name] = nil
	end
end

local can_pickup_equipment = PlayerManager.can_pickup_equipment
function PlayerManager:can_pickup_equipment(name)
	if self:cn_pending_equipment_pickup(name) then
		return false, true
	end

	local equipment = tweak_data.equipments.specials[name]
	for _, shared_name in ipairs(equipment and equipment.shares_pickup_with or {}) do
		if self:cn_pending_equipment_pickup(shared_name) then
			return false, true
		end
	end

	return can_pickup_equipment(self, name)
end

function PlayerManager:cn_begin_equipment_pickup(name, interaction, is_bag)
	local session = managers.network:session()
	self._cn_equipment_pickups = self._cn_equipment_pickups or {}
	self._cn_equipment_pickup_sequence = (self._cn_equipment_pickup_sequence or 0) + 1
	local pending = {
		session = session,
		player = self:player_unit(),
		interaction = interaction,
		token = self._cn_equipment_pickup_sequence,
		is_bag = is_bag,
		expires = Application:time() + session.CONNECTION_TIMEOUT
	}
	self._cn_equipment_pickups[name] = pending
	return pending
end

function PlayerManager:cn_finish_equipment_pickup(name, pending, accepted)
	self._cn_equipment_pickups[name] = nil
	local interaction = pending.interaction
	if accepted and pending.deferred then
		if pending.ground then
			interaction:cn_apply_pickup(pending.player)
		elseif pending.is_bag then
			-- The ordinary give_equipment RPC already applied the grant.
			return
		elseif pending.give_and_take then
			self:remove_special(name)
			if alive(interaction._unit) then
				interaction:apply_item_pickup()
				interaction:sync_interacted(nil, pending.player)
			else
				self:add_special({name = name})
				interaction:_check_achievements()
			end
		elseif alive(interaction._unit) then
			interaction:apply_item_pickup()
			if interaction:can_remove_item() then
				interaction:remove_interact()
				interaction:set_active(false)
			end
			interaction:sync_interacted(nil, pending.player)
		else
			self:add_special({name = name})
			interaction:_check_achievements()
		end
	end
end

-- The host's replicated inventory can lag behind a grant it just sent.
function PlayerManager:cn_remote_equipment_room(peer, name, consumes_existing)
	local equipment = tweak_data.equipments.specials[name]
	local peer_id = peer:id()
	local held = self:get_synced_equipment_possession(peer_id) or {}
	local waiting = self._global.synced_equipment_possession_waiting[peer_id] or {}
	local capacity = equipment.max_quantity or equipment.quantity or 1

	for _, shared_name in ipairs(equipment.shares_pickup_with or {}) do
		if shared_name ~= name and (held[shared_name] or 0) + (waiting[shared_name] or 0) >= capacity then
			return 0
		end
	end

	local current = held[name] or 0
	if current == -1 then
		return 0
	end
	if consumes_existing and current > 0 and (waiting[name] or 0) == 0 then
		current = current - 1
	end
	return math.max(0, capacity - current - (waiting[name] or 0))
end

Hooks:PreHook(PlayerManager, "peer_dropped_out", "CNRestorePendingCarryOnDisconnect", function(self, peer)
	local carry = peer._cn_carry_to_approve
	if Network:is_server() and carry then
		peer._cn_carry_to_approve = nil
		-- Let the normal disconnect handler drop this bag and the Carry Stacker drop any previous bags.
		self:set_synced_carry(peer, carry.carry_id, carry.multiplier, carry.dye_initiated, carry.has_dye_pack, carry.dye_value_multiplier)
		self:set_carry_approved(peer)
	end
end)
