-- The game's SN2GotoLocation assets (name + world location). The cheat manager's own Goto is
-- disabled in shipping builds, so this loads the assets and moves the pawn itself.
--   LAB.GOTO = "<name or asset name>"  -> teleport there
--   LAB.GOTO = nil                      -> list them (LAB.GOTOFILTER = lower-case substring)
local L = LAB
local names = dofile(L.DIR .. "gotolist.lua")
local n, shown = 0, 0
for _, an in ipairs(names) do
    local want = LAB.GOTO
    local filt = LAB.GOTOFILTER
    if (want and an:lower():find(want:lower(), 1, true)) or (not want and (not filt or an:lower():find(filt, 1, true))) then
        local o = L.try(function() return LoadAsset("/Game/Data/GotoLocations/" .. an .. "." .. an) end)
        if o and L.valid(o) then
            n = n + 1
            local nm = L.try(function() return o.Name:ToString() end) or an
            local v = L.try(function() return o.Location end)
            if v then
                if want then
                    L.pc().Pawn:K2_SetActorLocation({ X = v.X, Y = v.Y, Z = v.Z }, false, {}, true)
                    L.out(string.format("went to %s (%.0f,%.0f,%.0f)", nm, v.X, v.Y, v.Z))
                    return
                end
                shown = shown + 1
                L.out(string.format("GOTO|%s|%s|%.0f|%.0f|%.0f", an, nm, v.X, v.Y, v.Z))
            end
        else
            L.out("could not load", an)
        end
    end
end
L.out("goto assets:", #names, "loaded:", n, "listed:", shown)
