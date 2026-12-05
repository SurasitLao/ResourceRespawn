-- network settings of one sample actor per resource class among everything loaded (co-op lead: are in-place pickups net-dormant?)
local L = LAB
local seen, rows = {}, {}
for _, a in ipairs(FindAllOf("UWEWorldPopResourceBaseActor") or {}) do
    local c = L.cls(a)
    if not seen[c] then
        seen[c] = true
        local function g(f) local ok, v = pcall(f) if ok then return tostring(v) end return "?" end
        rows[#rows + 1] = string.format("NET|%s|dormancy=%s|replicates=%s|alwaysRelevant=%s|netLoadOnClient=%s|netStartup=%s|cull2=%s|role=%s|remote=%s",
            c, g(function() return a.NetDormancy end), g(function() return a.bReplicates end),
            g(function() return a.bAlwaysRelevant end), g(function() return a.bNetLoadOnClient end),
            g(function() return a.bNetStartup end), g(function() return a.NetCullDistanceSquared end),
            g(function() return a.Role end), g(function() return a.RemoteRole end))
    end
end
table.sort(rows)
for _, r in ipairs(rows) do L.out(r) end
L.out("NET classes=" .. #rows)
