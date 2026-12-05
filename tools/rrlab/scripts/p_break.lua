-- SIMULATED harvest of a deposit that needs the Sonic Resonator (computer-use cannot hold LMB for the charge).
-- Step 1 (LAB.BREAKSTEP = 1): flag the nearest standing actor of class LAB.AIMCLS as gathered.
-- Step 2 (LAB.BREAKSTEP = 2): destroy that actor (by ResourceId), like the game does a few seconds after a break.
-- This exercises RR's detection + respawn, not the game's own gather path.
local L = LAB
local p = L.ploc()
if LAB.BREAKSTEP == 2 then
    for _, a in ipairs(FindAllOf("UWEWorldPopResourceBaseActor") or {}) do
        if L.try(function() return L.guidStr(a.ResourceId) end) == LAB.BREAK_ID and L.try(function() return a.bHasBeenGathered end) then
            L.out("destroying", L.cls(a), LAB.BREAK_ID, pcall(function() a:K2_DestroyActor() end))
            return
        end
    end
    L.out("flagged actor not found", tostring(LAB.BREAK_ID))
    return
end
local best, bd
for _, a in ipairs(FindAllOf("UWEWorldPopResourceBaseActor") or {}) do
    if L.cls(a):find(LAB.AIMCLS or "ResourceDeposit") then
        local ok, loc = pcall(L.aloc, a)
        if ok and not L.try(function() return a.bHasBeenGathered end) then
            local d = L.dist(p, loc)
            if d < 3000 and (not bd or d < bd) then best, bd = { a = a, loc = loc }, d end
        end
    end
end
if not best then L.out("nothing to break"); return end
LAB.BREAK_ID = L.guidStr(best.a.ResourceId)
best.a.bHasBeenGathered = true
L.out(string.format("flagged %s id=%s d=%.1fm at (%.0f,%.0f,%.0f)", L.cls(best.a), LAB.BREAK_ID, bd / 100, best.loc.X, best.loc.Y, best.loc.Z))
