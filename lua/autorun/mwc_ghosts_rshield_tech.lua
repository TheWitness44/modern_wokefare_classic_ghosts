AddCSLuaFile()

local FRIENDLY_MSG = "mwc_ghosts_rshield_friendly"
local NW_SCRAMBLER = "MWC_Ghosts_ShieldScrambler"
local RADAR_RANGE = 1200
local SCRAMBLER_RANGE = 800
local MAX_FRIENDLIES = 255

if SERVER then
    util.AddNetworkString(FRIENDLY_MSG)

    hook.Add("Think", "MWC_Ghosts_RShieldScrambler", function()
        for _, ply in player.Iterator() do
            local wep = ply:Alive() and ply:GetActiveWeapon() or nil
            local active = IsValid(wep) and wep.GhostsRShieldScrambler == true
            if ply:GetNW2Bool(NW_SCRAMBLER, false) ~= active then
                ply:SetNW2Bool(NW_SCRAMBLER, active)
            end
        end
    end)

    timer.Create("mwc_ghosts_rshield_friendly", 0.5, 0, function()
        for _, ply in player.Iterator() do
            local wep = ply:Alive() and ply:GetActiveWeapon() or nil
            if IsValid(wep) and wep.GhostsRShieldRadar then
                local friendly = {}
                for _, ent in ipairs(ents.FindInSphere(ply:GetPos(), RADAR_RANGE + 200)) do
                    if ent:IsNPC() and ent:Disposition(ply) == D_LI then
                        friendly[#friendly + 1] = ent:EntIndex()
                        if #friendly >= MAX_FRIENDLIES then break end
                    end
                end
                net.Start(FRIENDLY_MSG)
                net.WriteUInt(#friendly, 8)
                for _, idx in ipairs(friendly) do
                    net.WriteUInt(idx, MAX_EDICT_BITS)
                end
                net.Send(ply)
            end
        end
    end)
    return
end

require("mwc_perks")

local MAT_BG = Material("mwc/ghosts_radar/minimap_background.png", "smooth")
local MAT_SCANLINES = Material("mwc/ghosts_radar/minimap_scanlines.png", "smooth")
local MAT_SWEEP = Material("mwc/ghosts_radar/compassping_portable_radar_sweep.png", "smooth")
local MAT_PLAYER = Material("mwc/ghosts_radar/compassping_player.png", "smooth")
local MAT_ENEMY = Material("mwc/ghosts_radar/compassping_enemyfiring.png", "smooth")
local MAT_ENEMY_ABOVE = Material("mwc/ghosts_radar/compassping_enemyfiring_above.png", "smooth")
local MAT_ENEMY_BELOW = Material("mwc/ghosts_radar/compassping_enemyfiring_below.png", "smooth")
local MAT_FRIENDLY = Material("mwc/ghosts_radar/compassping_friendly_mp.png", "smooth")
local MAT_SCRAMBLER_RING = Material("mwc/ghosts_radar/compassping_scrambler.png", "smooth")
local MAT_STATIC = Material("mwc/ghosts_radar/overlay_static.png", "smooth")
local MAT_SCRAMBLER_ICON = Material("mwc/ghosts_radar/weapon_sheildscrambler_sm.png", "smooth")

local friendlyNpcs = {}
net.Receive(FRIENDLY_MSG, function()
    local set = {}
    for _ = 1, net.ReadUInt(8) do
        set[net.ReadUInt(MAX_EDICT_BITS)] = true
    end
    friendlyNpcs = set
end)

local SWEEP_PERIOD = 2.5
local PING_FADE = 2.4
local ELEVATION_THRESHOLD = 72
local CANDIDATE_REFRESH = 0.25

local candidates = {}
local candidatesTime = 0
local blips = {}
local lastSweepIndex = -1

local function isAlive(ent)
    if ent:IsPlayer() then return ent:Alive() end
    return ent:Health() > 0
end

local function isFriendly(owner, ent)
    if ent:IsNPC() then return friendlyNpcs[ent:EntIndex()] == true end
    if not ent:IsPlayer() or not GAMEMODE.TeamBased then return false end
    local t = owner:Team()
    return t == ent:Team() and t ~= TEAM_UNASSIGNED and t ~= TEAM_SPECTATOR
end

local function refreshCandidates(owner)
    local now = CurTime()
    if now - candidatesTime < CANDIDATE_REFRESH and now >= candidatesTime then return end
    candidatesTime = now
    candidates = {}
    for _, ent in ents.Iterator() do
        if ent ~= owner and (ent:IsPlayer() or ent:IsNPC() or ent:IsNextBot()) then
            candidates[#candidates + 1] = ent
        end
    end
end

local function isJammedByScrambler(owner)
    local myPos = owner:GetPos()
    local rangeSqr = SCRAMBLER_RANGE * SCRAMBLER_RANGE
    for _, ply in player.Iterator() do
        if ply ~= owner and ply:Alive() and ply:GetNW2Bool(NW_SCRAMBLER, false)
            and not isFriendly(owner, ply) and ply:GetPos():DistToSqr(myPos) <= rangeSqr then
            return true
        end
    end
    return false
end

hook.Add("HUDPaint", "MWC_Ghosts_RShieldTech", function()
    local ply = LocalPlayer()
    if not IsValid(ply) or not ply:Alive() then return end
    local wep = ply:GetActiveWeapon()
    if not IsValid(wep) then return end

    local now = CurTime()

    if wep.GhostsRShieldScrambler then
        local size = 160
        local x, y = 24, 24
        local cx, cy = x + size * 0.5, y + size * 0.5
        local frame = math.floor(now * 12) % 4
        local u0, u1 = frame * 0.25, (frame + 1) * 0.25

        surface.SetMaterial(MAT_BG)
        surface.SetDrawColor(255, 255, 255, 220)
        surface.DrawTexturedRect(x, y, size, size)

        surface.SetMaterial(MAT_SCRAMBLER_RING)
        surface.SetDrawColor(160, 220, 255, 195)
        surface.DrawTexturedRectUV(x + 12, y + 12, size - 24, size - 24, u0, 0, u1, 1)

        surface.SetMaterial(MAT_SCANLINES)
        surface.SetDrawColor(255, 255, 255, 90)
        surface.DrawTexturedRect(x, y, size, size)

        surface.SetMaterial(MAT_SCRAMBLER_ICON)
        surface.SetDrawColor(255, 255, 255, 235)
        surface.DrawTexturedRect(cx - 24, cy - 24, 48, 48)
    end

    if not wep.GhostsRShieldRadar then return end

    local size = 168
    local x, y = 24, 24
    local half = size * 0.5
    local cx, cy = x + half, y + half
    local jammed = isJammedByScrambler(ply)

    surface.SetMaterial(MAT_BG)
    surface.SetDrawColor(255, 255, 255, 235)
    surface.DrawTexturedRect(x, y, size, size)

    if jammed then
        local uOff = (now * 3.7) % 1
        local vOff = (now * 5.3) % 1
        surface.SetMaterial(MAT_STATIC)
        surface.SetDrawColor(255, 255, 255, 190)
        surface.DrawTexturedRectUV(x + 4, y + 4, size - 8, size - 8, uOff, vOff, uOff + 0.5, vOff + 0.5)

        local frame = math.floor(now * 16) % 4
        surface.SetMaterial(MAT_SCRAMBLER_RING)
        surface.SetDrawColor(255, 120, 120, 180)
        surface.DrawTexturedRectUV(x + 14, y + 14, size - 28, size - 28, frame * 0.25, 0, (frame + 1) * 0.25, 1)

        surface.SetMaterial(MAT_SCANLINES)
        surface.SetDrawColor(255, 255, 255, 130)
        surface.DrawTexturedRect(x, y, size, size)
        return
    end

    refreshCandidates(ply)

    local sweepFrac = (now % SWEEP_PERIOD) / SWEEP_PERIOD
    local sweepIndex = math.floor(now / SWEEP_PERIOD)
    local sweepRadius = sweepFrac * RADAR_RANGE
    if sweepIndex ~= lastSweepIndex then
        lastSweepIndex = sweepIndex
        for k, b in pairs(blips) do
            if now - b.time > PING_FADE then blips[k] = nil end
        end
    end

    local myPos = ply:GetPos()
    local myYawDeg = ply:EyeAngles().y
    local yaw = math.rad(myYawDeg)
    local fwdX, fwdY = math.cos(yaw), math.sin(yaw)
    local rightX, rightY = math.sin(yaw), -math.cos(yaw)

    local perks = rawget(_G, "mwc_perks")
    for _, ent in ipairs(candidates) do
        if IsValid(ent) and isAlive(ent)
            and not (ent:IsPlayer() and perks and perks.Has(ent, "specialty_heartbreaker")) then
            local pos = ent:GetPos()
            local delta = pos - myPos
            local dist = math.sqrt(delta.x * delta.x + delta.y * delta.y)
            if dist <= RADAR_RANGE and dist <= sweepRadius then
                local key = ent:EntIndex()
                local existing = blips[key]
                if not existing or existing.sweep ~= sweepIndex then
                    blips[key] = {
                        pos = pos,
                        yaw = ent:GetAngles().y,
                        friendly = isFriendly(ply, ent),
                        time = now,
                        sweep = sweepIndex
                    }
                end
            end
        end
    end

    local sweepSize = math.max(8, sweepFrac * (size - 12))
    surface.SetMaterial(MAT_SWEEP)
    surface.SetDrawColor(255, 255, 255, math.floor(215 * (1 - sweepFrac)))
    surface.DrawTexturedRect(cx - sweepSize * 0.5, cy - sweepSize * 0.5, sweepSize, sweepSize)

    surface.SetMaterial(MAT_SCANLINES)
    surface.SetDrawColor(255, 255, 255, 85)
    surface.DrawTexturedRect(x, y, size, size)

    local pad = half - 10
    for key, b in pairs(blips) do
        local age = now - b.time
        if age > PING_FADE then
            blips[key] = nil
        else
            local alpha = math.floor(255 * (1 - age / PING_FADE))
            local d = b.pos - myPos
            local lx = math.Clamp((d.x * rightX + d.y * rightY) / RADAR_RANGE, -1, 1)
            local ly = math.Clamp(-(d.x * fwdX + d.y * fwdY) / RADAR_RANGE, -1, 1)
            local bx, by = cx + lx * pad, cy + ly * pad

            if b.friendly then
                surface.SetMaterial(MAT_FRIENDLY)
                surface.SetDrawColor(255, 255, 255, alpha)
                surface.DrawTexturedRectRotated(bx, by, 22, 22, b.yaw - myYawDeg)
            else
                local dz = d.z
                if dz > ELEVATION_THRESHOLD then
                    surface.SetMaterial(MAT_ENEMY_ABOVE)
                elseif dz < -ELEVATION_THRESHOLD then
                    surface.SetMaterial(MAT_ENEMY_BELOW)
                else
                    surface.SetMaterial(MAT_ENEMY)
                end
                surface.SetDrawColor(255, 255, 255, alpha)
                surface.DrawTexturedRect(bx - 12, by - 12, 24, 24)
            end
        end
    end

    surface.SetMaterial(MAT_PLAYER)
    surface.SetDrawColor(255, 255, 255, 255)
    surface.DrawTexturedRect(cx - 12, cy - 12, 24, 24)
end)
