-- resource actors of the same class that share one 1 m cell (floor(coord/100)): RR <= 2.2.0 tracked only one of them, 2.2.1 keys them apart
local L = LAB
local cells, n = {}, 0
for _, a in ipairs(FindAllOf("UWEWorldPopResourceBaseActor") or {}) do
    local ok, loc = pcall(L.aloc, a)
    if ok then
        n = n + 1
        local c = L.cls(a)
        local k = string.format("%s@%d,%d,%d", c, math.floor(loc.X / 100), math.floor(loc.Y / 100), math.floor(loc.Z / 100))
        local e = cells[k]
        if not e then e = { c = c, n = 0, loc = loc }; cells[k] = e end
        e.n = e.n + 1
    end
end
local by, total, extra = {}, 0, 0
for _, e in pairs(cells) do
    if e.n > 1 then
        total = total + 1; extra = extra + e.n - 1
        local b = by[e.c] or { cells = 0, extra = 0, loc = e.loc }
        b.cells = b.cells + 1; b.extra = b.extra + e.n - 1; by[e.c] = b
    end
end
for c, b in pairs(by) do
    L.out(string.format("PAIRS|%s|cells=%d|hidden=%d|e.g. (%.0f,%.0f,%.0f)", c, b.cells, b.extra, b.loc.X, b.loc.Y, b.loc.Z))
end
L.out("PAIRS actors=" .. n .. " shared cells=" .. total .. " actors RR cannot see=" .. extra)
