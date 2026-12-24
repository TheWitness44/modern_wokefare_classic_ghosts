AddCSLuaFile()

local KILLS_KEY = "mwc_l115_life_kills"
local MAX_KILLS = 4

local function playerOwner(ent)
    for _ = 1, 4 do
        if not IsValid(ent) then return end
        if ent:IsPlayer() then return ent end
        ent = ent:GetOwner()
    end
end

local function hasFamily(weapon, families)
    if not IsValid(weapon) or not weapon.GetAllAttachmentsInUse then return false end

    for _, att in pairs(weapon:GetAllAttachmentsInUse() or {}) do
        if families[att.GhostsFamily] then return true end
    end

    return false
end

if SERVER then
    local SCOPE_COMPUTER = {l115a3scope = true, l115a3vzscope = true, usrscope = true}

    local function creditKill(victim, attacker, inflictor)
        if not IsValid(victim) or victim.m_MWCL115KillCredited then return end
        if victim.MWCSentryProxy or victim:GetClass() == "npc_bullseye" then return end
        if not (victim:IsPlayer() or victim:IsNPC() or victim:IsNextBot()) then return end
        victim.m_MWCL115KillCredited = true

        local ply = playerOwner(attacker)
        if not IsValid(ply) or ply == victim or not ply:Alive() then return end
        if not IsValid(inflictor) or not inflictor:IsWeapon() then return end
        if inflictor.HasFlag and inflictor:HasFlag("UsingUnderbarrel") then return end
        if not hasFamily(inflictor, SCOPE_COMPUTER) then return end

        ply:SetNW2Int(KILLS_KEY, math.min(ply:GetNW2Int(KILLS_KEY, 0) + 1, MAX_KILLS))
    end

    hook.Add("PlayerSpawn", "MWCL115_ResetLifeKills", function(ply)
        ply.m_MWCL115KillCredited = nil
        ply:SetNW2Int(KILLS_KEY, 0)
    end)

    hook.Add("PlayerDeath", "MWCL115_LifeKills", function(victim, inflictor, attacker)
        creditKill(victim, attacker, inflictor)
        victim:SetNW2Int(KILLS_KEY, 0)
    end)

    hook.Add("PlayerSilentDeath", "MWCL115_ResetLifeKills", function(ply)
        ply:SetNW2Int(KILLS_KEY, 0)
    end)

    hook.Add("OnNPCKilled", "MWCL115_LifeKills", creditKill)

    hook.Add("EntityTakeDamage", "MWCL115_NextBotLifeKills", function(ent)
        if ent:IsNextBot() then ent.m_MWCL115AliveBeforeDamage = ent:Health() > 0 end
    end)

    hook.Add("PostEntityTakeDamage", "MWCL115_NextBotLifeKills", function(ent, dmg, took)
        if not ent:IsNextBot() then return end

        local wasAlive = ent.m_MWCL115AliveBeforeDamage
        ent.m_MWCL115AliveBeforeDamage = nil
        if took and wasAlive and ent:Health() <= 0 then
            creditKill(ent, dmg:GetAttacker(), dmg:GetInflictor())
        end
    end)

    return
end

local KILL_BLINK = 0.56

matproxy.Add({
    name = "MWCGhostsScopeCPU",
    init = function(self)
        self.panels = {}
        for panel = 0, 6 do
            local transform = Matrix()
            transform:Translate(Vector(panel / 8, 0, 0))
            self.panels[panel] = transform
        end
    end,
    bind = function(self, mat, ent)
        local ply = playerOwner(ent)
        local kills = IsValid(ply) and math.Clamp(ply:GetNW2Int(KILLS_KEY, 0), 0, MAX_KILLS) or 0
        local blink = math.floor(CurTime() / KILL_BLINK) % 2
        local panel = kills == 0 and blink or kills == MAX_KILLS and 5 + blink or kills + 1
        mat:SetMatrix("$basetexturetransform", self.panels[panel])
    end
})

local RANGE_UPDATE = 0.05
local TRACE_LENGTH = 8192
local BAR_STEPS = 24
local BAR_EASE = 0.25
local ROW_MIN, ROW_MAX, ROW_EMP = 1, 23, 25
local ROW_V = 1 / 32
local HOLO = {eotech = true}

local rangeState = {}

local function aimAngles(ply, weapon)
    if not weapon.GetFireEyeAngles then return ply:EyeAngles() end

    local ang = weapon:GetFireEyeAngles() + weapon:GetFireViewPunchAngles()
    if weapon.GetBreathingSwayAngle then ang:Add(weapon:GetBreathingSwayAngle()) end
    if mwc_scopes and mwc_scopes.SightKick then ang:Add(mwc_scopes.SightKick(weapon)) end
    return ang
end

local function crosshairDistance(ply, weapon)
    local start = ply:EyePos()
    local tr = util.TraceLine({start = start, endpos = start + aimAngles(ply, weapon):Forward() * TRACE_LENGTH,
        filter = ply, mask = MASK_SHOT})
    return tr.Fraction < 1 and tr.Fraction * TRACE_LENGTH or 0
end

local function effectiveness(weapon, dist)
    local bullet = weapon.Bullet
    if not bullet or not weapon.MetersToHU then return 0 end

    local fullRange = bullet.DropOffStartRange and weapon:MetersToHU(bullet.DropOffStartRange) or 0
    local minRange = fullRange + weapon:MetersToHU(bullet.EffectiveRange or 0)
    if minRange == fullRange then return 0 end
    if dist == 0 then dist = minRange end
    return 1 - math.Clamp((dist - fullRange) / (minRange - fullRange), 0, 1)
end

local function updateRange(ply)
    local weapon = ply:GetActiveWeapon()
    if not hasFamily(weapon, HOLO) then
        rangeState[ply] = nil
        return
    end

    local s = rangeState[ply]
    if not s or s.weapon ~= weapon then
        s = {weapon = weapon, shown = 0, row = ROW_MIN}
        rangeState[ply] = s
    end

    if CurTime() < ply:GetNWFloat("MW19_EMPEffect", 0) then
        s.row = ROW_EMP
        return
    end

    s.shown = s.shown + (effectiveness(weapon, crosshairDistance(ply, weapon)) - s.shown) * BAR_EASE
    s.row = math.Clamp(math.floor(s.shown * BAR_STEPS), ROW_MIN, ROW_MAX)
end

timer.Create("MWCGhostsEotechRange", RANGE_UPDATE, 0, function()
    for ply in pairs(rangeState) do
        if not IsValid(ply) then rangeState[ply] = nil end
    end

    for _, ply in player.Iterator() do
        if ply:Alive() and not ply:IsDormant() then updateRange(ply) end
    end
end)

matproxy.Add({
    name = "MWCGhostsEotechRange",
    init = function(self)
        self.rows = {}
        for row = 0, ROW_EMP do
            local transform = Matrix()
            transform:Translate(Vector(0, row * ROW_V, 0))
            self.rows[row] = transform
        end
    end,
    bind = function(self, mat, ent)
        local ply = playerOwner(ent)
        local s = IsValid(ply) and rangeState[ply]
        mat:SetMatrix("$basetexturetransform", self.rows[s and s.row or ROW_MIN])
    end
})
