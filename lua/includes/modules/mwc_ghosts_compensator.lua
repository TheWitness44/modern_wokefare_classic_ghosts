AddCSLuaFile()
module("mwc_ghosts_compensator", package.seeall)

MAX_KILLS = 4
REDUCTION_PER_KILL = 0.03
local KILLS_KEY = "mwc_l115_life_kills"

function Kills(ply)
    if not IsValid(ply) or not ply:IsPlayer() then return 0 end
    return math.Clamp(ply:GetNW2Int(KILLS_KEY, 0), 0, MAX_KILLS)
end

function IsReducing(weapon)
    if not IsValid(weapon) then return false end
    local config = weapon.RecoilCompensator
    if not config or not weapon.GetAttachmentInUseForSlot or not weapon.m_CustomizationInUse then return false end
    local sight = weapon:GetAttachmentInUseForSlot(config.Slot or 1)
    return sight ~= nil and config.Sights[sight.ClassName] == true
end

function Scale(weapon)
    if not IsReducing(weapon) then return 1 end
    return 1 - Kills(weapon:GetOwner()) * REDUCTION_PER_KILL
end
