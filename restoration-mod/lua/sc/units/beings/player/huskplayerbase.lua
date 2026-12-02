function HuskPlayerBase:update_concealment()
	--Just in case
end

function HuskPlayerBase:pre_destroy(unit)
	UnitBase.pre_destroy(self, unit) -- if this isn't done at the start of the function, any converts with this husk player as their follow_unit can possibly crash the game, thanks Overkill!

	local movement = self._unit:movement()
	local attention = movement:attention_handler()
	if attention then
		attention:set_attention(nil)
	end
	movement:pre_destroy(unit)
	self._unit:inventory():pre_destroy(self._unit)
	managers.groupai:state():unregister_criminal(self._unit)

	if managers.network:session() then
		local peer = managers.network:session():peer_by_unit(self._unit)
		if peer then
			peer:set_unit(nil)
		end
	end
end