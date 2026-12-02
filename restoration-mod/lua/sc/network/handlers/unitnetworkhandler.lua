-- Extends the UnitNetworkHandler class to add our own unit network calls
-- For function modifications use the original function name it will be prefixed later
-- RestorationMod__UnitNetworkHandler = RestorationMod__UnitNetworkHandler or class(UnitNetworkHandler)

-- Will add a prefix of `RestorationMod__` to all functions our definitions use
-- Required to maintain compatibility with normal lobbies.
-- restoration:rename_handler_funcs(RestorationMod__UnitNetworkHandler)

local orig_sync_player = UnitNetworkHandler.sync_player_movement_state
function UnitNetworkHandler:sync_player_movement_state(unit, state, down_time, unit_id_str,...) --i can't reverse engineer RPC stuff and make my own unitnetworkhandler functions so... guess i'll die
--instead, hijack this function. use "unit", since i can't/don't know how to pass a unit through BLT Lua Networking, and argument "state" as string of my choice, and the other fields i don't care about.
--todo see if i can pass the current time for better repair sync?
	if not self._verify_gamestate(self._gamestate_filter.any_ingame) then
		return
	end
--	Utils.PrintTable({unit,state,down_time,unit_id_str})
	if alive(unit) then --receive repair update status from host
		if state == "start_repair_eq_sentry" then --repair start/finish are controlled by host only, naturally
			unit:base():start_repairmode()
			return
		elseif state == "finish_repair_eq_sentry" then
			unit:base():finish_repairmode()
			return
		end
	end
	return orig_sync_player(self,unit,state,down_time,unit_id_str,...)
end

function UnitNetworkHandler:picked_up_sentry_gun(unit, rpc)
	local peer = self._verify_sender(rpc)

	if not self._verify_gamestate(self._gamestate_filter.any_ingame) or not peer then
		return
	end

	if alive(unit) then --receive client interaction request as host
		if unit:character_damage():dead() then --on received sentry interaction request -> repair
			local sentry_type = unit:base():get_type()
			local sentry_type_index = sentry_type == "sentry_gun" and 1 or sentry_type == "sentry_gun_silent" and 2

			unit:base():start_repairmode()
		else --on received sentry interaction request -> pick up
			local sentry_type = unit:base():get_type()
			local sentry_type_index = sentry_type == "sentry_gun" and 1 or sentry_type == "sentry_gun_silent" and 2

			managers.network:session():send_to_peer(peer, "picked_up_sentry_gun_response", unit:id(), unit:weapon():ammo_total(), unit:weapon():ammo_max(), sentry_type_index)
			unit:base():remove()
		end
	end
end

-- function UnitNetworkHandler:place_grenade_crate(pos, rot, rpc)
-- 	local peer = self._verify_sender(rpc)

-- 	if not self._verify_gamestate(self._gamestate_filter.any_ingame) or not peer then
-- 		return
-- 	end

-- 	if not managers.player:verify_equipment(peer:id(), "grenade_crate") then
-- 		return
-- 	end

-- 	local unit = GrenadeCrateBase.spawn(pos, rot, peer:id())

-- 	if unit then
-- 		unit:base():set_server_information(peer:id())
-- 	end
-- end

--[[
function UnitNetworkHandler:sync_medic_heal(unit, sender)
	if not self._verify_gamestate(self._gamestate_filter.any_ingame) or not self._verify_sender(sender) then
		return
	end

	MedicActionHeal:check_achievements()

	if self._verify_character(unit) then
		unit:character_damage()._heal_cooldown_t = Application:time()

		if unit:contour() then
			unit:contour():add("medic_show")
			unit:contour():flash("medic_show", 0.2)
		end

		if unit:movement():chk_action_forbidden("action") then
			unit:sound():say("heal")
		else
			local action_data = {
				body_part = 3,
				type = "heal",
				client_interrupt = Network:is_client()
			}

			unit:movement():action_request(action_data)
		end
	end
end
]]--

--Function clients invoke just tells host to do above.
function UnitNetworkHandler:sync_spawn_extra_ammo(position, rotation)
    managers.player:spawn_extra_ammo(position, rotation)
end

--Syncs to match whatever captain type the host has active in skirmish.
function UnitNetworkHandler:sync_skm_captain(name)
	tweak_data.skirmish.captain = name
end

function UnitNetworkHandler:sync_explosion_to_client(unit, position, normal, damage, range, curve_pow, sender)
	if not self._verify_gamestate(self._gamestate_filter.any_ingame) or not self._verify_sender(sender) then
		return
	end

	managers.explosion:give_local_player_dmg(position, range, damage, unit, curve_pow)
	managers.explosion:explode_on_client(position, normal, unit, damage, range, curve_pow)
end


function UnitNetworkHandler:sync_body_damage_melee(body, attacker, normal, position, direction, damage, object_damage, sender)
	if not self._verify_gamestate(self._gamestate_filter.any_ingame) or not self._verify_sender(sender) then
		return
	end

	if not alive(body) then
		return
	end

	if not body:extension() then
		print("[UnitNetworkHandler:sync_body_damage_melee] body has no extension", body:name(), body:unit():name())

		return
	end

	if not body:extension().damage then
		print("[UnitNetworkHandler:sync_body_damage_melee] body has no damage extension", body:name(), body:unit():name())

		return
	end

	if not body:extension().damage.damage_melee then
		print("[UnitNetworkHandler:sync_body_damage_melee] body has no damage damage_melee function", body:name(), body:unit():name())

		return
	end

	if object_damage then
		body:extension().damage:damage_damage(attacker, normal, position, direction, object_damage)
	end
	body:extension().damage:damage_melee(attacker, normal, position, direction, damage)
end


--TEMP

function UnitNetworkHandler:sync_vehicle_driving(action, unit, player)
	Application:debug("[DRIVING_NET] sync_vehicle_driving " .. action)

	if not alive(unit) then
		return
	end

	local ext = unit:npc_vehicle_driving()
	ext = ext or unit:vehicle_driving()

	if action == "start" then
		ext:sync_start(player)
	elseif action == "stop" then
		ext:sync_stop()
	end
end

function UnitNetworkHandler:sync_vehicle_set_input(unit, accelerate, steer, brake, handbrake, gear_up, gear_down, forced_gear)
	if not alive(unit) then
		return
	end

	unit:vehicle_driving():sync_set_input(accelerate, steer, brake, handbrake, gear_up, gear_down, forced_gear)
end

function UnitNetworkHandler:sync_vehicle_state(unit, position, rotation, velocity)
	if not alive(unit) then
		return
	end

	unit:vehicle_driving():sync_state(position, rotation, velocity)
end

function UnitNetworkHandler:sync_enter_vehicle_host(vehicle_unit, seat_name, sender_rpc)
	if not self._verify_gamestate(self._gamestate_filter.any_ingame) then
		return
	end

	local peer = self._verify_sender(sender_rpc)

	if not peer or not alive(peer:unit()) or peer:unit():id() == -1 then
		return
	end

	if not alive(vehicle_unit) or not vehicle_unit:vehicle_driving() then
		return
	end

	managers.player:server_enter_vehicle(vehicle_unit, peer:id(), peer:unit(), seat_name)
end

function UnitNetworkHandler:sync_vehicle_player(action, vehicle, peer_id, player, seat_name)
	Application:debug("[DRIVING_NET] sync_vehicle_player " .. action)

	if action == "enter" then
		managers.player:sync_enter_vehicle(vehicle, peer_id, player, seat_name)
	elseif action == "exit" then
		managers.player:sync_exit_vehicle(peer_id, player)
	end
end

function UnitNetworkHandler:sync_vehicle_data(vehicle, state_name, occupant_driver, occupant_left, occupant_back_left, occupant_back_right, is_trunk_open, manual_exit_disabled)
	Application:debug("[DRIVING_NET] sync_vehicles_data")

	if not alive(vehicle) then
		return
	end

	managers.vehicle:sync_vehicle_data(vehicle, state_name, occupant_driver, occupant_left, occupant_back_left, occupant_back_right, is_trunk_open, manual_exit_disabled)
end

function UnitNetworkHandler:sync_npc_vehicle_data(vehicle, state_name, target_unit)
	Application:debug("[DRIVING_NET] sync_npc_vehicle_data", vehicle, state_name)

	if not alive(vehicle) then
		return
	end

	managers.vehicle:sync_npc_vehicle_data(vehicle, state_name, target_unit)
end

function UnitNetworkHandler:sync_vehicle_loot(vehicle, carry_id1, multiplier1, carry_id2, multiplier2, carry_id3, multiplier3)
	Application:debug("[DRIVING_NET] sync_vehicle_loot")

	if not alive(vehicle) then
		return
	end

	managers.vehicle:sync_vehicle_loot(vehicle, carry_id1, multiplier1, carry_id2, multiplier2, carry_id3, multiplier3)
end

function UnitNetworkHandler:sync_ai_vehicle_action(action, vehicle, data, unit)
	Application:debug("[DRIVING_NET] sync_ai_vehicle_action: ", action, data)

	if not alive(vehicle) then
		return
	end

	if action == "health" then
		vehicle:character_damage():sync_vehicle_health(data)
	elseif action == "revive" then
		vehicle:character_damage():sync_vehicle_revive(data)
	elseif action == "state" then
		vehicle:vehicle_driving():sync_vehicle_state(data)
	else
		if not alive(unit) then
			return
		end

		vehicle:vehicle_driving():sync_ai_vehicle_action(action, data, unit)
	end
end

function UnitNetworkHandler:server_store_loot_in_vehicle(vehicle, loot_bag)
	Application:debug("[DRIVING_NET] server_store_loot_in_vehicle")

	if not alive(vehicle) or not alive(loot_bag) then
		return
	end

	vehicle:vehicle_driving():server_store_loot_in_vehicle(loot_bag)
end

function UnitNetworkHandler:sync_vehicle_change_stance(shooting_unit, stance)
	Application:debug("[DRIVING_NET] sync_vehicle_change_stance")

	if not alive(shooting_unit) then
		return
	end

	shooting_unit:movement():sync_vehicle_change_stance(stance)
end

function UnitNetworkHandler:sync_store_loot_in_vehicle(vehicle, loot_bag, carry_id, multiplier)
	Application:debug("[DRIVING_NET] sync_store_loot_in_vehicle")

	if not alive(vehicle) or not alive(loot_bag) then
		return
	end

	vehicle:vehicle_driving():sync_store_loot_in_vehicle(loot_bag, carry_id, multiplier)
end

-- Vehicle loot pickup uses the current game handlers, which resolve the requesting peer from sender_rpc.
function UnitNetworkHandler:sync_vehicle_interact_trunk(vehicle_unit, sender_rpc)
	if not self._verify_gamestate(self._gamestate_filter.any_ingame) or not self._verify_sender(sender_rpc) then
		return
	end

	local driving_ext = alive(vehicle_unit) and vehicle_unit:vehicle_driving()

	if driving_ext and driving_ext._interact_trunk then
		driving_ext:_interact_trunk()
	end
end

--- The sync_remove_carry equivalent for the carry stack.
--- You're better off checking out the CarryStacker stuff in PlayerManager for more info.
function UnitNetworkHandler:sync_remove_carry_stacker(sender)
	local peer = self._verify_sender(sender)

	if not self._verify_gamestate(self._gamestate_filter.any_ingame) or not peer then
		return
	end

	managers.player:remove_synced_carry_stacker(peer)
end

function UnitNetworkHandler:sync_camera_rotation(cam_unit, end_yaw, duration)
	if not alive(cam_unit) or not self._verify_gamestate(self._gamestate_filter.any_ingame) then
		return
	end

	local target_yaw = (360 * (end_yaw / 255)) - 180

	cam_unit:base():set_target_yaw(target_yaw, duration)
end

function UnitNetworkHandler:camera_set_attention(cam_unit, target_unit)
	if not alive(cam_unit) or not self._verify_gamestate(self._gamestate_filter.any_ingame) then
		return
	end

	if not alive(target_unit) then
		cam_unit:base():set_target_attention(nil)
		return
	end

	local handler = target_unit:attention()
		or target_unit:brain() and target_unit:brain().attention_handler and target_unit:brain():attention_handler()
		or target_unit:movement() and target_unit:movement().attention_handler and target_unit:movement():attention_handler()
		or target_unit:base() and target_unit:base().attention_handler and target_unit:base():attention_handler()

	cam_unit:base():set_target_attention({
		unit = target_unit,
		u_key = target_unit:key(),
		handler = handler
	})
end

function UnitNetworkHandler:camera_set_attention_pos(cam_unit, pos)
	if not alive(cam_unit) or not self._verify_gamestate(self._gamestate_filter.any_ingame) then
		return
	end

	cam_unit:base():set_target_attention({ pos = pos })
end

LuaNetworking:AddReceiveHook("sync_intimidated_guard_data", "SyncIntimidatedGuardDataHook", function(unit_id, time, sender)
	if managers.enemy then
		managers.enemy:decode_intimidated_guard_units(unit_id, time)
	end
end)

LuaNetworking:AddReceiveHook("sync_intimidated_guard_data_delete", "SyncIntimidatedGuardDataDeleteHook", function(unit_id, sender)
	if managers.enemy then
		managers.enemy:unregister_intimidated_guard(unit_id)
	end
end)

-- CN special equipment pickup
local pickup_rpc_prefix = "cn_equipment_pickup:"

local function grant_equipment_bag(unit, interaction, peer, player, amount_wanted)
	if not interaction or not interaction.cn_equipment_bag or not interaction:active() or interaction:disabled() or
			not alive(player) or amount_wanted <= 0 then
		return false
	end

	local name = interaction._special_equipment or "c4"
	local equipment = tweak_data.equipments.specials[name]
	local room = managers.player:cn_remote_equipment_room(peer, name)
	local available = interaction._current_quantity or equipment.quantity or 1
	local amount = math.min(amount_wanted, room, available)
	if amount <= 0 then
		return false
	end

	managers.player:_set_equipment_waiting_for_response(peer:id(), name, amount)
	interaction:sync_interacted(peer, player, amount)
	return true
end

local sync_interacted = UnitNetworkHandler.sync_interacted
function UnitNetworkHandler:sync_interacted(unit, unit_id, tweak_setting, status, sender)
	local token, requested_tweak
	if tweak_setting then
		token, requested_tweak = tweak_setting:match("^" .. pickup_rpc_prefix .. "(%d+):(.+)$")
	end
	local interaction = alive(unit) and unit:interaction()
	local name = interaction and interaction.apply_item_pickup and interaction._special_equipment
	local equipment = name and tweak_data.equipments.specials[name]
	if not requested_tweak and (not equipment or unit:id() == -1) then
		return sync_interacted(self, unit, unit_id, tweak_setting, status, sender)
	end

	if not self._verify_gamestate(self._gamestate_filter.any_ingame) then
		return
	end
	local peer = self._verify_sender(sender)
	if not peer then
		return
	end
	local player = managers.criminals:character_unit_by_peer_id(peer:id())
	if not Network:is_server() then
		if not requested_tweak and interaction then
			return interaction:sync_interacted(peer, player, status)
		end
		return
	end

	local session = managers.network:session()
	if requested_tweak == "ground" then
		local pickup = alive(unit) and unit:base()
		local name = pickup and pickup.cn_apply_pickup and pickup._special
		local amount = name and (pickup._amount or tweak_data.equipments.specials[name].quantity or 1)
		local room = name and managers.player:cn_remote_equipment_room(peer, name) or 0
		local accepted = pickup and pickup._active and alive(player) and room > 0 and unit:id() ~= -1
		if accepted then
			managers.player:_set_equipment_waiting_for_response(peer:id(), name, math.min(amount, room))
			pickup:set_active(false)
		end
		session:send_to_peer(peer, "give_equipment", pickup_rpc_prefix .. token, accepted and 1 or 0, false)
		if accepted then
			pickup:consume()
		end
		return
	end

	local bag_tweak = requested_tweak and requested_tweak:match("^bag:(.+)$")
	if bag_tweak then
		if not interaction or interaction.tweak_data ~= bag_tweak or not grant_equipment_bag(unit, interaction, peer, player, status) then
			session:send_to_peer(peer, "give_equipment", pickup_rpc_prefix .. token, 0, false)
		end
		return
	end
	local give_and_take_tweak = requested_tweak and requested_tweak:match("^give:(.+)$")

	local accepts = equipment and not interaction._cn_equipment_taken and interaction:active() and not interaction:disabled() and alive(player) and
		interaction.tweak_data == (give_and_take_tweak or requested_tweak or tweak_setting)
	if accepts and requested_tweak then
		if give_and_take_tweak then
			accepts = interaction._tweak_data and interaction._tweak_data.equipment_consume and unit:id() ~= -1
		else
			accepts = unit:id() ~= -1
		end
	end

	-- These two kinds use player-specific capacity. Keep the vanilla grant for them.
	local dynamic_capacity = equipment and (equipment.extra_quantity or name == "cable_tie")
	if accepts and not dynamic_capacity then
		local consumes_existing = give_and_take_tweak and interaction._tweak_data.equipment_consume
		local room = managers.player:cn_remote_equipment_room(peer, name, consumes_existing)
		accepts = room > 0
		if accepts then
			managers.player:_set_equipment_waiting_for_response(peer:id(), name, math.min(room, equipment.quantity or 1))
		end
	end

	if accepts and interaction:can_remove_item() then
		interaction._cn_equipment_taken = true
	end
	if requested_tweak then
		-- Keep the result independent of the world unit, which may already have despawned.
		session:send_to_peer(peer, "give_equipment", pickup_rpc_prefix .. token, accepts and 1 or 0, false)
	elseif accepts then
		session:send_to_peer(peer, "special_eq_response", unit)
	end
	if accepts then
		if requested_tweak then
			session:send_to_peers_synched_except(peer:id(), "sync_interacted", unit, -2, requested_tweak, status)
		end
		interaction:sync_interacted(peer, player, status)
	end
end

local function from_equipment_host(handler, sender)
	local session = managers.network:session()
	local host = session and session:server_peer()
	return Network:is_client() and host and handler._verify_sender(sender) == host
end

local special_eq_response = UnitNetworkHandler.special_eq_response
function UnitNetworkHandler:special_eq_response(unit, sender)
	if not from_equipment_host(self, sender) then
		return
	end
	local interaction = alive(unit) and unit:interaction()
	local name = interaction and interaction.apply_item_pickup and interaction._special_equipment
	if not name or unit:id() == -1 then
		return special_eq_response(self, unit, sender)
	end
	local pending = managers.player:cn_pending_equipment_pickup(name)
	if not pending or pending.interaction ~= interaction then
		return special_eq_response(self, unit, sender)
	end
	if pending.deferred then
		managers.player:cn_finish_equipment_pickup(name, pending, true)
		return
	end
	special_eq_response(self, unit, sender)
	managers.player:cn_finish_equipment_pickup(name, pending, true)
end

local give_equipment = UnitNetworkHandler.give_equipment
function UnitNetworkHandler:give_equipment(name, amount, transfer, sender)
	local pickup_token = tonumber(name:match("^" .. pickup_rpc_prefix .. "(%d+)$"))
	if pickup_token then
		if from_equipment_host(self, sender) and self._verify_gamestate(self._gamestate_filter.any_ingame) then
			for equipment_name in pairs(managers.player._cn_equipment_pickups or {}) do
				local pending = managers.player:cn_pending_equipment_pickup(equipment_name)
				if pending and pending.deferred and pending.token == pickup_token then
					managers.player:cn_finish_equipment_pickup(equipment_name, pending, amount == 1)
					break
				end
			end
		end
		return
	end

	local result = give_equipment(self, name, amount, transfer, sender)
	if amount and amount > 0 and not transfer and from_equipment_host(self, sender) and
			self._verify_gamestate(self._gamestate_filter.any_ingame) then
		local pending = managers.player:cn_pending_equipment_pickup(name)
		if pending and pending.is_bag then
			managers.player:cn_finish_equipment_pickup(name, pending, true)
		end
	end
	return result
end

local sync_multiple_equipment_bag_interacted = UnitNetworkHandler.sync_multiple_equipment_bag_interacted
function UnitNetworkHandler:sync_multiple_equipment_bag_interacted(unit, amount_wanted, sender)
	if not Network:is_server() then
		return sync_multiple_equipment_bag_interacted(self, unit, amount_wanted, sender)
	end
	local peer = self._verify_sender(sender)
	local interaction = alive(unit) and unit:interaction()
	if not peer or not self._verify_gamestate(self._gamestate_filter.any_ingame) then
		return
	end
	if interaction and not interaction.cn_equipment_bag then
		return sync_multiple_equipment_bag_interacted(self, unit, amount_wanted, sender)
	end
	grant_equipment_bag(unit, interaction, peer, managers.criminals:character_unit_by_peer_id(peer:id()), amount_wanted)
end

-- New clients wait for the host's verdict before adding a carry to their stack.
local pickup_support = "cn_pickup_v1"
local carry_pickup_prefix = "cn_carry_pickup:"

Hooks:Add("restoration_on_synced_peer", "CNAdvertiseCarryPickup", function(peer, peer_id)
	if Network:is_server() then
		LuaNetworking:SendToPeer(peer_id, pickup_support, "1")
	end
end)

LuaNetworking:AddReceiveHook(pickup_support, "CNReceiveCarryPickupSupport", function(_, sender)
	local session = managers.network:session()
	local host = session and session:server_peer()
	if Network:is_client() and host and host:id() == sender then
		session._cn_pickup_supported = true
	end
end)

local carry_interaction_reply = UnitNetworkHandler.carry_interaction_reply
function UnitNetworkHandler:carry_interaction_reply(accepted, carry_id, sender)
	local token = carry_id and tonumber(carry_id:match("^" .. carry_pickup_prefix .. "(%d+)$"))
	if not token then
		return carry_interaction_reply(self, accepted, carry_id)
	end
	if from_equipment_host(self, sender) and self._verify_gamestate(self._gamestate_filter.any_ingame) then
		local pending = managers.network:session()._cn_carry_pickup
		if pending and pending.token == token then
			pending.finish(accepted)
		end
	end
end

local sync_carry_interacted = UnitNetworkHandler.sync_carry_interacted
function UnitNetworkHandler:sync_carry_interacted(unit, unit_id, tweak_id, carry_id, sender)
	local token, requested_tweak
	if tweak_id then
		token, requested_tweak = tweak_id:match("^" .. carry_pickup_prefix .. "(%d+):(.+)$")
	end
	if not Network:is_server() or not token and unit_id == -2 then
		return sync_carry_interacted(self, unit, unit_id, tweak_id, carry_id, sender)
	end
	if not self._verify_gamestate(self._gamestate_filter.any_ingame) then
		return
	end
	local peer = self._verify_sender(sender)
	if not peer then
		return
	end

	local interaction = alive(unit) and unit:interaction()
	local carry = interaction and unit:carry_data()
	local accepted = carry and interaction.active and interaction:active() and not interaction:disabled() and alive(peer:unit()) and
		interaction.tweak_data == (requested_tweak or tweak_id) and carry:carry_id() == carry_id and not carry:is_attached_to_zipline_unit()
	if accepted and token and peer._cn_carry_to_approve then
		accepted = false
	end
	local pickup
	if accepted and token then
		local dye_initiated, has_dye_pack, dye_value_multiplier = carry:dye_pack_data()
		pickup = {
			carry_id = carry_id,
			multiplier = carry:multiplier(),
			dye_initiated = dye_initiated,
			has_dye_pack = has_dye_pack,
			dye_value_multiplier = dye_value_multiplier
		}
	end
	if accepted then
		accepted = interaction:sync_interacted(peer, nil, nil, nil, token ~= nil) == true
	end

	if token then
		if accepted then
			peer._cn_carry_to_approve = pickup
		elseif carry and alive(unit) and tweak_data.carry[carry_id] and tweak_data.carry[carry_id].expire_t then
			carry:set_expire_paused(false)
		end
		sender:carry_interaction_reply(not not accepted, carry_pickup_prefix .. token)
	else
		sender:carry_interaction_reply(not not accepted, carry_id)
	end
end

local sync_carry = UnitNetworkHandler.sync_carry
function UnitNetworkHandler:sync_carry(carry_id, multiplier, dye_initiated, has_dye_pack, dye_value_multiplier, sender)
	local result = sync_carry(self, carry_id, multiplier, dye_initiated, has_dye_pack, dye_value_multiplier, sender)
	if Network:is_server() and self._verify_gamestate(self._gamestate_filter.any_ingame) then
		local peer = self._verify_sender(sender)
		local pending = peer and peer._cn_carry_to_approve
		if pending and pending.carry_id == carry_id and managers.player:get_synced_carry(peer:id()) then
			peer._cn_carry_to_approve = nil
			managers.player:set_carry_approved(peer)
		end
	end
	return result
end
