local diagnostics = rawget(_G, "CNEffectCleanupDiagnostics")

if not diagnostics then
	diagnostics = {
		_hooked = {}
	}
	rawset(_G, "CNEffectCleanupDiagnostics", diagnostics)
end

function diagnostics:is_enabled()
	return restoration and restoration.Options and restoration.Options:GetValue("LogEffectCleanup") and true or false
end

function diagnostics:log(event, details)
	if not self:is_enabled() then
		return
	end

	local role = Network:is_server() and "host" or "client"
	local level = Global.level_data and Global.level_data.level_id or "unknown"
	local time = TimerManager:game():time()

	log(string.format("[CN Effect Cleanup] event=%s level=%s role=%s t=%.2f %s", event, tostring(level), role, time, details or ""))
end

local function unit_key(unit)
	if unit and alive(unit) then
		return tostring(unit:key())
	end

	return "none"
end

local function install_hook(class, method, hook_id, is_pre_hook, clbk)
	if not class or not class[method] or diagnostics._hooked[hook_id] then
		return
	end

	diagnostics._hooked[hook_id] = true

	if is_pre_hook then
		Hooks:PreHook(class, method, hook_id, clbk)
	else
		Hooks:PostHook(class, method, hook_id, clbk)
	end
end

local function corpse_counts(enemy_manager)
	local corpses = enemy_manager._enemy_data and enemy_manager._enemy_data.corpses or {}
	local eligible = 0

	for _, corpse in pairs(corpses) do
		if not corpse.no_disposal then
			eligible = eligible + 1
		end
	end

	return enemy_manager._enemy_data and enemy_manager._enemy_data.nr_corpses or 0, eligible
end

local function pending_poison_cleanup_count(enemy_manager)
	local count = 0

	for _, callback_data in ipairs(enemy_manager._delayed_clbks or {}) do
		if tostring(callback_data[1]):find("PoisonGasEffect", 1, true) == 1 then
			count = count + 1
		end
	end

	return count
end

local function effect_summary(effects)
	local count, shortest_timer = 0, nil

	for _, effect in ipairs(effects or {}) do
		count = count + 1

		if type(effect._timer) == "number" then
			shortest_timer = shortest_timer and math.min(shortest_timer, effect._timer) or effect._timer
		end
	end

	return count, shortest_timer and string.format("%.2f", shortest_timer) or "none"
end

install_hook(EnemyManager, "on_enemy_died", "CNEffectCleanupEnemyDeath", false, function(self, unit)
	if not diagnostics:is_enabled() then
		return
	end

	local corpse = self._enemy_data.corpses[unit:key()]
	local count, eligible = corpse_counts(self)
	diagnostics:log("enemy_corpse_registered", string.format("unit=%s disposal=%s corpses=%d eligible=%d limit=%d enabled=%s next=%s",
		unit_key(unit), tostring(corpse and not corpse.no_disposal), count, eligible, self:corpse_limit(),
		tostring(self:is_corpse_disposal_enabled()), tostring(self._corpse_disposal_t)))
end)

install_hook(EnemyManager, "on_civilian_died", "CNEffectCleanupCivilianDeath", false, function(self, unit)
	if not diagnostics:is_enabled() then
		return
	end

	local corpse = self._enemy_data.corpses[unit:key()]
	local count, eligible = corpse_counts(self)
	diagnostics:log("civilian_corpse_registered", string.format("unit=%s disposal=%s corpses=%d eligible=%d limit=%d enabled=%s next=%s",
		unit_key(unit), tostring(corpse and not corpse.no_disposal), count, eligible, self:corpse_limit(),
		tostring(self:is_corpse_disposal_enabled()), tostring(self._corpse_disposal_t)))
end)

install_hook(EnemyManager, "set_corpse_disposal_enabled", "CNEffectCleanupDisposalEnabled", false, function(self, state)
	if diagnostics:is_enabled() then
		local count = corpse_counts(self)
		diagnostics:log("corpse_disposal_enabled", string.format("requested=%s enabled=%s corpses=%d limit=%d next=%s",
			tostring(state), tostring(self:is_corpse_disposal_enabled()), count, self:corpse_limit(), tostring(self._corpse_disposal_t)))
	end
end)

install_hook(EnemyManager, "_upd_corpse_disposal", "CNEffectCleanupDisposalBegin", true, function(self, t)
	if diagnostics:is_enabled() then
		local count, eligible = corpse_counts(self)
		local has_camera = managers.viewport and managers.viewport:get_current_camera_rotation() ~= nil
		diagnostics:log("corpse_disposal_begin", string.format("t=%.2f corpses=%d eligible=%d limit=%d enabled=%s camera=%s stopping=%s",
			t, count, eligible, self:corpse_limit(), tostring(self:is_corpse_disposal_enabled()),
			tostring(has_camera), tostring(self._stopping)))
	end
end)

install_hook(EnemyManager, "_upd_corpse_disposal", "CNEffectCleanupDisposalEnd", false, function(self, t)
	if diagnostics:is_enabled() then
		local count, eligible = corpse_counts(self)
		diagnostics:log("corpse_disposal_end", string.format("t=%.2f corpses=%d eligible=%d limit=%d next=%s",
			t, count, eligible, self:corpse_limit(), tostring(self._corpse_disposal_t)))
	end
end)

install_hook(EnemyManager, "on_enemy_destroyed", "CNEffectCleanupEnemyRemoved", true, function(self, unit)
	if diagnostics:is_enabled() and self._enemy_data.corpses[unit:key()] then
		diagnostics:log("enemy_corpse_destroyed", string.format("unit=%s", unit_key(unit)))
	end
end)

install_hook(EnemyManager, "on_civilian_destroyed", "CNEffectCleanupCivilianRemoved", true, function(self, unit)
	if diagnostics:is_enabled() and self._enemy_data.corpses[unit:key()] then
		diagnostics:log("civilian_corpse_destroyed", string.format("unit=%s", unit_key(unit)))
	end
end)

install_hook(EnemyManager, "update", "CNEffectCleanupEnemyManagerSample", false, function(self, t)
	if not diagnostics:is_enabled() or (self._cn_effect_cleanup_sample_t and t < self._cn_effect_cleanup_sample_t) then
		return
	end

	self._cn_effect_cleanup_sample_t = t + 15

	local count, eligible = corpse_counts(self)
	local limit = self:corpse_limit()

	if count > limit or self._corpse_disposal_t or self._stopping then
		diagnostics:log("corpse_manager_sample", string.format("corpses=%d eligible=%d limit=%d enabled=%s next=%s stopping=%s poison_callbacks=%d",
			count, eligible, limit, tostring(self:is_corpse_disposal_enabled()), tostring(self._corpse_disposal_t),
			tostring(self._stopping), pending_poison_cleanup_count(self)))
	end
end)

install_hook(GroupAIStateBase, "detonate_world_smoke_grenade", "CNEffectCleanupAISmokeSpawn", false, function(self, id)
	if not diagnostics:is_enabled() then
		return
	end

	local data = self._smoke_grenades and self._smoke_grenades[id]
	if data and not data.flashbang then
		diagnostics:log("ai_smoke_spawned", string.format("id=%s unit=%s duration=%s remove_t=%s position=%s",
			tostring(id), unit_key(data.grenade), tostring(data.duration),
			tostring(data.grenade and data.grenade:base()._remove_t), tostring(data.detonate_pos)))
	end
end)

install_hook(PlayerManager, "spawn_smoke_screen", "CNEffectCleanupSmokeScreenSpawn", false, function(self, position, normal, grenade_unit)
	if diagnostics:is_enabled() then
		diagnostics:log("smoke_screen_spawned", string.format("grenade=%s position=%s active=%d",
			unit_key(grenade_unit), tostring(position), #self._smoke_screen_effects))
	end
end)

install_hook(PlayerManager, "spawn_poison_gas", "CNEffectCleanupPoisonGasSpawn", false, function(self, position, normal, projectile_tweak, grenade_unit)
	if diagnostics:is_enabled() then
		diagnostics:log("poison_gas_spawned", string.format("grenade=%s duration=%s position=%s active=%d",
			unit_key(grenade_unit), tostring(projectile_tweak.poison_gas_duration), tostring(position), #self._poison_gas_effects))
	end
end)

install_hook(PlayerManager, "update", "CNEffectCleanupPlayerManagerSample", false, function(self, t)
	if not diagnostics:is_enabled() or (self._cn_effect_cleanup_sample_t and t < self._cn_effect_cleanup_sample_t) then
		return
	end

	self._cn_effect_cleanup_sample_t = t + 15

	local smoke_count, smoke_timer = effect_summary(self._smoke_screen_effects)
	local gas_count, gas_timer = effect_summary(self._poison_gas_effects)

	if smoke_count > 0 or gas_count > 0 then
		diagnostics:log("player_effect_sample", string.format("smoke_count=%d smoke_shortest_timer=%s gas_count=%d gas_shortest_timer=%s",
			smoke_count, smoke_timer, gas_count, gas_timer))
	end
end)

install_hook(SmokeScreenEffect, "update", "CNEffectCleanupSmokeScreenUpdate", false, function(self)
	if not diagnostics:is_enabled() then
		return
	end

	if self._timer and self._timer <= self.START_KILL_TIME and not self._cn_cleanup_fade_logged then
		self._cn_cleanup_fade_logged = true
		diagnostics:log("smoke_screen_fade_started", string.format("grenade=%s remaining=%.2f effect=%s",
			unit_key(self._grenade_unit), self._timer, tostring(self._effect)))
	elseif not self._timer and not self._cn_cleanup_expiry_logged then
		self._cn_cleanup_expiry_logged = true
		diagnostics:log("smoke_screen_expired", string.format("grenade=%s", unit_key(self._grenade_unit)))
	end
end)

install_hook(SmokeScreenEffect, "destroy", "CNEffectCleanupSmokeScreenDestroy", true, function(self)
	if diagnostics:is_enabled() then
		diagnostics:log("smoke_screen_destroy", string.format("grenade=%s effect=%s", unit_key(self._grenade_unit), tostring(self._effect)))
	end
end)

-- Vanilla binds the delayed cleanup to the class table, so the callback cannot find this grenade.
install_hook(PoisonGasEffect, "update", "CNEffectCleanupPoisonGasUpdate", false, function(self)
	if self._timer then
		if diagnostics:is_enabled() and self._timer <= self._fade_time and not self._cn_cleanup_fade_logged then
			self._cn_cleanup_fade_logged = true
			diagnostics:log("poison_gas_fade_started", string.format("grenade=%s remaining=%.2f effect=%s",
				unit_key(self._grenade_unit), self._timer, tostring(self._effect)))
		end

		return
	end

	if self._cn_cleanup_expiry_handled then
		return
	end

	self._cn_cleanup_expiry_handled = true
	local grenade = self._grenade_unit

	if alive(grenade) and (Network:is_server() or grenade:id() == -1) then
		local callback_id = "PoisonGasEffect" .. tostring(grenade:key())
		local delay = self._dot_data.dot_length + 1
		local execute_t = TimerManager:game():time() + delay

		managers.enemy:remove_delayed_clbk(callback_id)
		managers.enemy:add_delayed_clbk(callback_id, callback(self, self, "remove_grenade_unit"), execute_t)

		if diagnostics:is_enabled() then
			diagnostics:log("poison_projectile_cleanup_scheduled", string.format("grenade=%s callback_bound_to=effect_instance due=%.2f delay=%.2f",
				unit_key(grenade), execute_t, delay))
		end
	else
		if diagnostics:is_enabled() then
			diagnostics:log("poison_gas_expired", string.format("grenade=%s cleanup_callback=not_required", unit_key(grenade)))
		end
	end
end)

install_hook(PoisonGasEffect, "remove_grenade_unit", "CNEffectCleanupPoisonProjectileRemoved", true, function(self)
	if diagnostics:is_enabled() then
		diagnostics:log("poison_projectile_cleanup", string.format("grenade=%s alive=%s",
			unit_key(self._grenade_unit), tostring(alive(self._grenade_unit))))
	end
end)

install_hook(PoisonGasEffect, "destroy", "CNEffectCleanupPoisonGasDestroy", true, function(self)
	if diagnostics:is_enabled() then
		diagnostics:log("poison_gas_destroy", string.format("grenade=%s effect=%s",
			unit_key(self._grenade_unit), tostring(self._effect)))
	end
end)

install_hook(QuickSmokeGrenade, "detonate", "CNEffectCleanupAISmokeDetonate", false, function(self)
	if diagnostics:is_enabled() then
		diagnostics:log("ai_smoke_detonated", string.format("unit=%s duration=%s remove_t=%s",
			unit_key(self._unit), tostring(self._duration), tostring(self._remove_t)))
	end
end)

install_hook(QuickSmokeGrenade, "update", "CNEffectCleanupAISmokeExpire", true, function(self, unit, t)
	if diagnostics:is_enabled() and self._remove_t and t > self._remove_t and not self._cn_cleanup_expiry_logged then
		self._cn_cleanup_expiry_logged = true
		diagnostics:log("ai_smoke_expired", string.format("unit=%s scheduled=%s now=%.2f",
			unit_key(self._unit), tostring(self._remove_t), t))
	end
end)

install_hook(QuickSmokeGrenade, "destroy", "CNEffectCleanupAISmokeDestroy", true, function(self)
	if diagnostics:is_enabled() then
		diagnostics:log("ai_smoke_destroy", string.format("unit=%s effect=%s",
			unit_key(self._unit), tostring(self._smoke_effect)))
	end
end)

install_hook(QuickSmokeGrenade, "preemptive_kill", "CNEffectCleanupAISmokePreemptiveKill", true, function(self)
	if diagnostics:is_enabled() then
		diagnostics:log("ai_smoke_preemptive_kill", string.format("unit=%s state=%s remove_t=%s",
			unit_key(self._unit), tostring(self._state), tostring(self._remove_t)))
	end
end)

install_hook(TearGasGrenade, "detonate", "CNEffectCleanupTearGasDetonate", false, function(self)
	if diagnostics:is_enabled() then
		diagnostics:log("tear_gas_detonated", string.format("unit=%s duration=%s radius=%s remove_t=%s",
			unit_key(self._unit), tostring(self.duration), tostring(self.radius), tostring(self._remove_t)))
	end
end)

install_hook(TearGasGrenade, "update", "CNEffectCleanupTearGasExpire", true, function(self, unit, t)
	if diagnostics:is_enabled() and self._remove_t and t > self._remove_t and not self._cn_cleanup_expiry_logged then
		self._cn_cleanup_expiry_logged = true
		diagnostics:log("tear_gas_expired", string.format("unit=%s scheduled=%s now=%.2f",
			unit_key(self._unit), tostring(self._remove_t), t))
	end
end)

install_hook(TearGasGrenade, "_handle_hiding_and_destroying", "CNEffectCleanupTearGasRemoved", true, function(self)
	if diagnostics:is_enabled() then
		diagnostics:log("tear_gas_cleanup", string.format("unit=%s detonated=%s remove_t=%s effect=%s",
			unit_key(self._unit), tostring(self._detonated), tostring(self._remove_t), tostring(self._smoke_effect)))
	end
end)
