-- one line: standing / flagged resource actors of class LAB.AIMCLS within LAB.CNTR m of the player (ids shortened)
local L = LAB
local p = L.ploc()
local st, fl = {}, {}
for _, a in ipairs(FindAllOf("UWEWorldPopResourceBaseActor") or {}) do
    if L.cls(a):find(LAB.AIMCLS or "ResourceDeposit") then
        local ok, loc = pcall(L.aloc, a)
        if ok and p and L.dist(p, loc) < (LAB.CNTR or 40) * 100 then
            local id = (L.try(function() return L.guidStr(a.ResourceId) end) or "?"):sub(1, 8)
            local tag = string.format("%s@%.0f,%.0f", id, loc.X, loc.Y)
            if L.try(function() return a.bHasBeenGathered end) or L.try(function() return a.bActorIsBeingDestroyed end) then fl[#fl + 1] = tag else st[#st + 1] = tag end
        end
    end
end
table.sort(st); table.sort(fl)
L.out("CNT standing=" .. #st .. " flagged=" .. #fl .. " | " .. table.concat(st, " ") .. " | F: " .. table.concat(fl, " "))
