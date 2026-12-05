-- every resource actor whose class contains LAB.AIMCLS within LAB.CNTR m of the player: full position, state, short id
local L = LAB
local p = L.ploc()
local rows = {}
for _, a in ipairs(FindAllOf("UWEWorldPopResourceBaseActor") or {}) do
    if L.cls(a):find(LAB.AIMCLS or "Resource") then
        local ok, loc = pcall(L.aloc, a)
        if ok and p and L.dist(p, loc) < (LAB.CNTR or 15) * 100 then
            local id = (L.try(function() return L.guidStr(a.ResourceId) end) or "?"):sub(1, 8)
            rows[#rows + 1] = string.format("NEAR|%s|(%.0f,%.0f,%.0f)|%.1fm|gathered=%s|id=%s|dormancy=" .. tostring(L.try(function() return a.NetDormancy end)), L.cls(a), loc.X, loc.Y, loc.Z,
                L.dist(p, loc) / 100, tostring(L.try(function() return a.bHasBeenGathered end)), id)
        end
    end
end
table.sort(rows)
for _, r in ipairs(rows) do L.out(r) end
L.out("NEAR count=" .. #rows)
