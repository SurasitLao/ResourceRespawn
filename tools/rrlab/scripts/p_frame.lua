-- frame a screenshot: stand LAB.FRAME (offset in cm, default 5m back / 2m up) from the nearest standing
-- resource of class LAB.AIMCLS and look at it. Run p_look again a moment later if the pawn drifted.
local L = LAB
local pc = L.pc()
local p = L.ploc()
local best, bd
for _, a in ipairs(FindAllOf("UWEWorldPopResourceBaseActor") or {}) do
    if L.cls(a):find(LAB.AIMCLS or "ResourceNode") then
        local ok, loc = pcall(L.aloc, a)
        if ok and not L.try(function() return a.bHasBeenGathered end) then
            local d = L.dist(p, loc)
            if d < (LAB.FRAMER or 150) * 100 and (not bd or d < bd) then best, bd = { a = a, loc = loc }, d end
        end
    end
end
if not best then L.out("nothing to frame"); return end
local o = LAB.FRAME or { X = 0, Y = 500, Z = 200 }
local t = { X = best.loc.X + o.X, Y = best.loc.Y + o.Y, Z = best.loc.Z + o.Z }
pc.Pawn:K2_SetActorLocation(t, false, {}, true)
local dx, dy, dz = best.loc.X - t.X, best.loc.Y - t.Y, best.loc.Z + (LAB.AIMZ or 0) - (t.Z + 60)
pc:SetControlRotation({ Pitch = math.deg(math.atan(dz, math.sqrt(dx * dx + dy * dy))), Yaw = math.deg(math.atan(dy, dx)), Roll = 0 })
L.out(string.format("framed %s at (%.0f,%.0f,%.0f) from %.1fm", L.cls(best.a), best.loc.X, best.loc.Y, best.loc.Z, math.sqrt(o.X * o.X + o.Y * o.Y + o.Z * o.Z) / 100))
