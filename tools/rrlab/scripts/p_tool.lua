-- list the pawn's toolbar slots; equip the one whose tool class contains LAB.TOOL (e.g. "Resonator")
-- (number keys sent by computer-use do not reach the game)
local L = LAB
local pawn = L.pc().Pawn
local paddr = pawn:GetAddress()
local tb
for _, c in ipairs(FindAllOf("UWEToolbarComponent") or {}) do
    local o = L.try(function() return c:GetOwner() end)
    if o and L.try(function() return o:GetAddress() end) == paddr then tb = c end
end
if not tb then L.out("no toolbar on the pawn; components:", #(FindAllOf("UWEToolbarComponent") or {})); return end
local n = L.try(function() return tb.NumSlots end) or 10
L.out("toolbar slots:", n, "equipped:", tostring(L.try(function() return tb:GetEquippedSlot() end)))
for i = 0, n do
    local a = L.try(function() return tb:GetActorInSlot(i) end)
    if a and L.valid(a) then
        local c = L.cls(a)
        L.out("  slot", i, c)
        if LAB.TOOL and c:find(LAB.TOOL) then
            L.out("  equipping slot", i, pcall(function() tb:EquipFromSlot(i) end))
        end
    end
end
