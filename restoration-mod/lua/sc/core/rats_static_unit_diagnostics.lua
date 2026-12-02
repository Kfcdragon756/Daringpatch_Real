core:module("CoreWorldDefinition")

local unit_type = Idstring("unit")

Hooks:PostHook(WorldDefinition, "init", "CNEnableRatsStaticUnitDiagnostics", function(self)
    local level = Global.level_data
    if not level or level.level_id ~= "alex_1_res" or not Network:is_client() or not restoration.Options:GetValue("LogRatsStaticUnits") then
        return
    end

    self._cn_rats_missing_units = {}

    -- Register after the ordinary preload hooks, so only units still unavailable are reported.
    Hooks:PreHook(WorldDefinition, "make_unit", "CNLogMissingRatsStaticUnit", function(world, data)
        local logged = world._cn_rats_missing_units
        local original_name = data and data.name
        if not logged or not original_name or world._ignore_spawn_list[Idstring(original_name):key()] then
            return
        end

        local name = world._replace_names[original_name] or original_name
        local name_id = name:id()
        local key = name_id:key()
        if logged[key] or PackageManager:unit_data(name_id) then
            return
        end

        logged[key] = true
        log(string.format("[CN Rats Static] level=alex_1_res unit=%s original=%s editor_id=%s continent=%s db=%s package=%s",
            tostring(name), tostring(original_name), tostring(data.unit_id), tostring(data.continent),
            tostring(DB:has(unit_type, name_id)), tostring(PackageManager:has(unit_type, name_id))))
    end)
end)
