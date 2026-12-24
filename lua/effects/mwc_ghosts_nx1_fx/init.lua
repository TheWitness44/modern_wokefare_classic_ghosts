AddCSLuaFile()
include("mwc_nx1_gamefx.lua")

function EFFECT:Init(data)
    local FX = NX1GameFX
    if not FX then return end

    local pos = data:GetOrigin()
    local normal = data:GetNormal()
    if normal:LengthSqr() < 0.01 then normal = Vector(0, 0, 1) end
    local flags = data:GetFlags() or 0
    local now = CurTime()
    local ax = FX.Axes(normal)

    if flags == 2 then
        local lp = LocalPlayer()
        local firstPerson = IsValid(lp) and not lp:ShouldDrawLocalPlayer() and lp:GetShootPos():DistToSqr(pos) < 48 * 48
        FX.Burst(firstPerson and FX.MUZZLE_VIEW or FX.MUZZLE_WORLD, pos, ax, now)
        return
    end

    if flags == 1 then
        FX.Burst(FX.EXP_BIG, pos, ax, now)
        return
    end

    if flags == 0 then
        FX.Burst(FX.IMP_SMALL, pos, ax, now)
        util.Decal("SmallScorch", pos + normal * 4, pos - normal * 8)
    end
end

function EFFECT:Think()
    return false
end

function EFFECT:Render()
end
