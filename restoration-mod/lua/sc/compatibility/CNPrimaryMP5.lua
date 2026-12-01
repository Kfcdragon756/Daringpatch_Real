local weapon_ids = {
	wpn_fps_smg_cn_mp5_primary = "cn_new_mp5_primary",
	wpn_fps_smg_cn_mp5_primary_npc = "cn_new_mp5_primary_npc"
}
local original_ids = {
	cn_new_mp5_primary = "new_mp5",
	cn_new_mp5_primary_npc = "mp5_npc"
}

-- Both shared models start with the secondary weapon's ID.
Hooks:PostHook(NewRaycastWeaponBase, "set_factory_data", "CNPrimaryMP5WeaponID", function(self, factory_id)
	local weapon_id = weapon_ids[factory_id] or original_ids[self._name_id]
	if weapon_id and self._name_id ~= weapon_id then
		self._name_id = weapon_id
		self._non_npc_name_id = nil
		if self._create_use_setups then
			self:_create_use_setups()
		end
	end
end)
