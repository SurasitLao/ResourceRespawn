-- SIMULATED break of specific resource actors chosen by position: LAB.TWIN = { {X=,Y=,Z=}, ... } (match within 30 cm).
-- LAB.TWINSTEP = 1 flags them gathered, 2 destroys the flagged ones (what the game does a few seconds after a real break).
local L = LAB
local hit = 0
for _, a in ipairs(FindAllOf("UWEWorldPopResourceBaseActor") or {}) do
    local ok, loc = pcall(L.aloc, a)
    if ok then
        for _, t in ipairs(LAB.TWIN or {}) do
            if L.dist(loc, t) < 30 then
                local g = L.try(function() return a.bHasBeenGathered end)
                local at = string.format("(%.0f,%.0f,%.0f)", loc.X, loc.Y, loc.Z)
                if LAB.TWINSTEP == 2 then
                    if g then L.out("destroy", L.cls(a), at, pcall(function() a:K2_DestroyActor() end)); hit = hit + 1 end
                elseif not g then
                    a.bHasBeenGathered = true
                    L.out("flag", L.cls(a), at); hit = hit + 1
                end
            end
        end
    end
end
L.out("TWIN step " .. tostring(LAB.TWINSTEP or 1) .. " hits=" .. hit)
