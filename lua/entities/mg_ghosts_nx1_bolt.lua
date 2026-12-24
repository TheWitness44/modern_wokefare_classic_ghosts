AddCSLuaFile()
AddCSLuaFile("mwc_nx1_gamefx.lua")

ENT.Type = "anim"
ENT.Base = "base_anim"
ENT.PrintName = "NX-1 Disruptor Bolt"
ENT.Spawnable = false
ENT.RenderGroup = RENDERGROUP_TRANSLUCENT

local SPEED_SMALL, SPEED_BIG = 950, 300
local LIFE_SMALL, LIFE_BIG = 8, 15

function ENT:SetupDataTables()
    self:NetworkVar("Bool", 0, "IsBigOrb")
end

if CLIENT then
    include("mwc_nx1_gamefx.lua")

    function ENT:Initialize()
        self.m_FXState = {}
        self:SetNextClientThink(CurTime())
    end

    function ENT:StopGameTrail()
        if self.m_GameTrail and NX1GameFX then
            NX1GameFX.TrailStop(self.m_GameTrail)
        end
        self.m_GameTrail = nil
    end

    function ENT:Think()
        local FX = NX1GameFX
        if not FX then return end
        if self:GetNoDraw() then
            self:StopGameTrail()
            return
        end

        local now = CurTime()
        local pos = self:GetPos()
        local big = self:GetIsBigOrb()
        local fwd = self:GetForward()
        local defs = big and FX.TRAIL_BIG or FX.TRAIL_SMALL

        FX.Loop(self.m_FXState, defs, pos, FX.Axes(fwd), now, fwd * (big and SPEED_BIG or SPEED_SMALL), self)

        if not self.m_GameTrail then
            for _, d in ipairs(defs) do
                if d.kind == "trail" then self.m_GameTrail = FX.NewTrail(d, self) end
            end
        end
        if self.m_GameTrail then FX.TrailUpdate(self.m_GameTrail, pos, now) end

        self:SetNextClientThink(now)
        return true
    end

    function ENT:OnRemove()
        self:StopGameTrail()
    end

    function ENT:Draw()
    end

    function ENT:DrawTranslucent()
    end

    return
end

function ENT:Initialize()
    self:SetModel("models/weapons/w_eq_fraggrenade_thrown.mdl")
    self:SetMoveType(MOVETYPE_NONE)
    self:SetSolid(SOLID_NONE)
    self:SetNoDraw(false)
    self:DrawShadow(false)

    local big = self:GetIsBigOrb()
    self.m_SpawnTime = CurTime()
    self.m_LastThink = self.m_SpawnTime
    self.m_Speed = big and SPEED_BIG or SPEED_SMALL
    self.m_MaxLife = big and LIFE_BIG or LIFE_SMALL
    self.m_Detonated = false
    self.m_Dir = self:GetForward()

    self.m_LoopSound = CreateSound(self, big and "mwc_ghosts_nx1.proj_big_lp" or "mwc_ghosts_nx1.proj_small_lp")
    if self.m_LoopSound then
        self.m_LoopSound:Play()
    end

    self:NextThink(self.m_SpawnTime)
end

function ENT:OnRemove()
    if self.m_LoopSound then
        self.m_LoopSound:Stop()
    end
end

function ENT:ShockDamage(target, dmgAmt, hitPos)
    local owner = IsValid(self:GetOwner()) and self:GetOwner() or self
    local inflictor = IsValid(self.m_NX1Weapon) and self.m_NX1Weapon or self
    local dmg = DamageInfo()
    dmg:SetAttacker(owner)
    dmg:SetInflictor(inflictor)
    dmg:SetDamage(dmgAmt)
    dmg:SetDamageType(bit.bor(DMG_SHOCK, DMG_ENERGYBEAM))
    dmg:SetDamagePosition(hitPos or target:WorldSpaceCenter())
    target:TakeDamageInfo(dmg)

    if target:IsNPC() or target:IsPlayer() or target:IsNextBot() then
        local vel = target:GetVelocity()
        if vel:Length2DSqr() > 250 then
            target:SetVelocity(Vector(-vel.x * 0.55, -vel.y * 0.55, 0))
        end
    end
end

function ENT:Detonate(hitPos, hitNormal, hitEnt)
    if self.m_Detonated then return end
    self.m_Detonated = true

    local pos = hitPos or self:GetPos()
    local normal = (hitNormal and hitNormal:LengthSqr() > 0.01) and hitNormal or -self.m_Dir
    local big = self:GetIsBigOrb()

    sound.Play(big and "mwc_ghosts_nx1.impact_big" or "mwc_ghosts_nx1.impact_small", pos)

    local ef = EffectData()
    ef:SetOrigin(pos)
    ef:SetNormal(normal)
    ef:SetScale(big and 1.25 or 1.0)
    ef:SetFlags(big and 1 or 0)
    util.Effect("mwc_ghosts_nx1_fx", ef, true, true)

    if not big then
        self:ApplyBlast(pos, hitEnt, false)
        self:Remove()
        return
    end

    self:SetNoDraw(true)
    self:SetPos(pos)
    if self.m_LoopSound then self.m_LoopSound:Stop() end
    timer.Simple(0.5, function()
        if not IsValid(self) then return end
        self:ApplyBlast(pos, hitEnt, true)
        self:Remove()
    end)
end

local GAME_DMG = {
    [false] = {direct = 1000, radius = 64, inner = 1000, outer = 500},
    [true] = {direct = 2000, radius = 250, inner = 3000, outer = 1500}
}
local SELF_DMG = {
    [false] = {radius = 135, inner = 155, outer = 65},
    [true] = {radius = 320, inner = 340, outer = 145}
}

function ENT:ApplyBlast(pos, hitEnt, big)
    local owner = IsValid(self:GetOwner()) and self:GetOwner() or self
    local g = GAME_DMG[big]
    local s = SELF_DMG[big]

    if IsValid(hitEnt) and hitEnt ~= owner and (hitEnt:IsNPC() or hitEnt:IsPlayer() or hitEnt:IsNextBot() or hitEnt:Health() > 0) then
        self:ShockDamage(hitEnt, g.direct, pos)
    end

    for _, ent in ipairs(ents.FindInSphere(pos, math.max(g.radius, s.radius))) do
        if IsValid(ent) and ent ~= self and ent ~= hitEnt and (ent:IsNPC() or ent:IsPlayer() or ent:IsNextBot() or ent:Health() > 0) then
            local dist = ent:WorldSpaceCenter():Distance(pos)
            local amt = 0
            if ent == owner then
                if dist <= s.radius then
                    amt = Lerp(math.Clamp(1 - dist / s.radius, 0, 1), s.outer, s.inner) * 0.12
                end
            elseif dist <= g.radius then
                amt = Lerp(math.Clamp(1 - dist / g.radius, 0, 1), g.outer, g.inner)
            end
            if amt > 0 then
                self:ShockDamage(ent, amt, ent:WorldSpaceCenter())
            end
        end
    end
end

function ENT:Think()
    if self.m_Detonated then return end
    local now = CurTime()
    local dt = math.Clamp(now - (self.m_LastThink or now), 0, 0.1)
    self.m_LastThink = now

    if now - (self.m_SpawnTime or now) >= self.m_MaxLife then
        self:Detonate(self:GetPos(), -self.m_Dir, nil)
        return
    end

    local pos = self:GetPos()
    local nextPos = pos + self.m_Dir * (self.m_Speed * dt)
    local owner = self:GetOwner()
    local big = self:GetIsBigOrb()
    local tr
    if big then
        tr = util.TraceHull({
            start = pos,
            endpos = nextPos,
            mins = Vector(-10, -10, -10),
            maxs = Vector(10, 10, 10),
            filter = {self, owner},
            mask = MASK_SHOT
        })
    else
        tr = util.TraceLine({
            start = pos,
            endpos = nextPos,
            filter = {self, owner},
            mask = MASK_SHOT
        })
    end

    if tr.Hit then
        self:Detonate(tr.HitPos, tr.HitNormal, tr.Entity)
        return
    end

    self:SetPos(nextPos)

    self:NextThink(now)
    return true
end
