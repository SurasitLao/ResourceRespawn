-- accumulate every resource actor class seen so far (LAB.SEEN), with where one stands; prints classes new since the last run
local L = LAB
LAB.SEEN = LAB.SEEN or {}
local new = 0
for _, a in ipairs(FindAllOf("UWEWorldPopResourceBaseActor") or {}) do
    local c = L.cls(a)
    if not LAB.SEEN[c] then
        local ok, loc = pcall(L.aloc, a)
        if ok then
            LAB.SEEN[c] = { loc = loc, at = tostring(LAB.GOTO) }
            new = new + 1
            L.out(string.format("SEEN|%s|%s|%.0f|%.0f|%.0f", c, tostring(LAB.GOTO), loc.X, loc.Y, loc.Z))
        end
    end
end
local total = 0
for _ in pairs(LAB.SEEN) do total = total + 1 end
L.out("seen classes:", total, "new:", new)
