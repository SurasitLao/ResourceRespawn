-- every UWEWorldPopResourceDA: display name, native respawn time, and the actor class it places
local L = LAB
local ksl = require("UEHelpers").GetKismetSystemLibrary()
local das = FindAllOf("UWEWorldPopResourceDA") or {}
L.out("DAs loaded:", #das)
for _, da in ipairs(das) do
    local t = L.try(function() return da.TimeToRespawnSeconds end)
    local dn = L.try(function() return da.DisplayName:ToString() end)
    local cp = L.try(function() return ksl:Conv_SoftClassReferenceToString(da.ActorToPlace):ToString() end)
    L.out(string.format("DA2|%s|%s|%s|%s", L.name(da), tostring(dn), tostring(t), tostring(cp)))
end
