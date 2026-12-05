-- closest pairs of same-class resource actors among everything loaded: how near do distinct spots really get? (buckets + the 5 closest)
local L = LAB
local by = {}
for _, a in ipairs(FindAllOf("UWEWorldPopResourceBaseActor") or {}) do
    local ok, loc = pcall(L.aloc, a)
    if ok and (math.abs(loc.X) > 100 or math.abs(loc.Y) > 100) then
        local c = L.cls(a)
        by[c] = by[c] or {}
        by[c][#by[c] + 1] = loc
    end
end
local pairsFound, b = {}, { 0, 0, 0, 0, 0 }
for c, list in pairs(by) do
    for i = 1, #list do
        for j = i + 1, #list do
            local d = L.dist(list[i], list[j])
            if d < 200 then
                pairsFound[#pairsFound + 1] = { d = d, c = c, p = list[i] }
                if d < 1 then b[1] = b[1] + 1 elseif d < 10 then b[2] = b[2] + 1 elseif d < 30 then b[3] = b[3] + 1 elseif d < 100 then b[4] = b[4] + 1 else b[5] = b[5] + 1 end
            end
        end
    end
end
table.sort(pairsFound, function(x, y) return x.d < y.d end)
L.out(string.format("MIND pairs under 2 m: <1cm=%d  1-10cm=%d  10-30cm=%d  30-100cm=%d  1-2m=%d", b[1], b[2], b[3], b[4], b[5]))
for i = 1, math.min(6, #pairsFound) do
    local e = pairsFound[i]
    L.out(string.format("MIND|%.1f cm|%s|(%.0f,%.0f,%.0f)", e.d, e.c, e.p.X, e.p.Y, e.p.Z))
end
