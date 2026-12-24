AddCSLuaFile("cl_init.lua")
AddCSLuaFile("shared.lua")
include("shared.lua")

require("mwc_hitreg")

local MAX_LIFETIME = 4.0
local MAX_LIFETIME_AIR = 12.0
local MIN_HIT_SCALE = 0.05

local EXPLOSIVE_HIT_SCALE = 0.5
local FUSE = 0.8
local STUCK_FLESH_DAMAGE = 200
local RADIUS = 60
local INNER, OUTER = 60, 15
local FORCE_SCALE = 300
local EXPLODE_FX = "mwc_aps_dart_pop"
local EXPLODE_ALIAS = "iw6_grenade_explode_"
local FLESH_MATS = {[MAT_FLESH] = true, [MAT_BLOODYFLESH] = true, [MAT_ALIENFLESH] = true, [MAT_ANTLION] = true}
local LIFT = 1

function ENT:Initialize()
    self:SetModel("models/weapons/ar2_grenade.mdl")
    self:SetMoveType(MOVETYPE_NONE)
    self:SetSolid(SOLID_NONE)
    self:SetNoDraw(false)
    self:DrawShadow(false)

    self.SpawnTime = CurTime()
    self.LastThink = self.SpawnTime
    self.Travelled = 0
    self.Energy = 1
    self.Speed = self.Speed or 2600
    self.FlightVel = self.FlightVel or (self:GetForward() * self.Speed)
    self.LaunchSpeed = self.FlightVel:Length()
    self:SetLaunchPos(self:GetPos())
    self:SetLaunchVel(self.FlightVel)
    self:SetLaunchTime(self.SpawnTime)
    self:SetTumbleSeed(math.random(1, 2097151))
    self:SetLaunchedDry(self.LaunchedDry == true)
    self:SetWaterSpeedCap(self.WaterSpeedCap or 0)
    self:SetDartKind(self.DartKind or self.KIND_STANDARD)
    self.Flight = self.NewFlight(self.FlightVel, self:GetTumbleSeed(), self:GetLaunchedDry(), self:GetWaterSpeedCap(),
        self:GetDartKind())
    self:NextThink(self.SpawnTime)
end

local function impactSurface(tr, pos)
    local iw4 = _G.IW4
    local footsteps = iw4 and iw4.Footsteps
    if footsteps and footsteps.TraceSurface and footsteps.SURFACE_NAMES then
        return footsteps.SURFACE_NAMES[footsteps.TraceSurface(tr, pos)] or "default"
    end
    return "concrete"
end

local function playAlias(name, pos, ent)
    local iw4 = _G.IW4
    local aliases = iw4 and iw4.SOUND_ALIASES
    if not aliases or not aliases[name] or not iw4.PlayAliasAt then return false end
    iw4.PlayAliasAt(name, pos, ent)
    return true
end

local function blastSees(dart, origin, target, point)
    local tr = util.TraceLine({start = origin, endpos = target:WorldSpaceCenter(), filter = dart, mask = MASK_SHOT })
    if not tr.Hit or tr.Entity == target then return true end
    local trNear = util.TraceLine({start = origin, endpos = point, filter = dart, mask = MASK_SHOT })
    return not trNear.Hit or trNear.Entity == target
end

local function blastDamage(target, damage, point, origin, attacker, inflictor)
    local info = DamageInfo()
    info:SetAttacker(attacker)
    info:SetInflictor(inflictor)
    info:SetDamage(damage)
    local damageType = target:GetClass() == "npc_strider" and DMG_GENERIC or bit.bor(DMG_BLAST, DMG_AIRBOAT)
    info:SetDamageType(damageType )
    info:SetDamagePosition(point)
    local push = point - origin
    push:Normalize()
    info:SetDamageForce(push * damage * FORCE_SCALE)
    target:TakeDamageInfo(info)
end

local function blast(dart, origin, attacker, inflictor, skip)
    for _, target in ipairs(ents.FindInSphere(origin, RADIUS)) do
        if target ~= dart and target ~= skip and IsValid(target) then
            local point = target:NearestPoint(origin)
            if blastSees(dart, origin, target, point) then
                local damage = Lerp(math.min(origin:Distance(point) / RADIUS, 1), INNER, OUTER)
                blastDamage(target, damage, point, origin, attacker, inflictor)
            end
        end
    end
end

function ENT:Explode()
    if self.m_Exploded then return end
    self.m_Exploded = true
    local normal = self.StickNormal or -self:GetForward()
    local pos = self:GetPos() + normal * LIFT
    local owner = self:GetOwner()
    local weapon = self.Weapon
    local attacker, inflictor = IsValid(owner) and owner or self, IsValid(weapon) and weapon or self
    local stuckIn = self.StickFlesh and IsValid(self.StickEnt) and self.StickEnt or nil
    if stuckIn then
        blastDamage(stuckIn, STUCK_FLESH_DAMAGE, self:GetPos(), pos, attacker, inflictor)
    end
    blast(self, pos, attacker, inflictor, stuckIn)

    local surface = self.StickSurface or "default"
    if self.InWater(pos) then surface = "water" end
    local ef = EffectData()
    ef:SetOrigin(pos)
    ef:SetNormal(normal)
    util.Effect(EXPLODE_FX, ef, true, true)
    if not playAlias(EXPLODE_ALIAS .. surface, pos, self) and not playAlias(EXPLODE_ALIAS .. "default", pos, self) then
        sound.Play("MWC.ExplosionGrenade", pos)
    end
    self:Remove()
end

function ENT:Stick(tr)
    self:SetPos(tr.HitPos)
    self.StickNormal = tr.HitNormal and tr.HitNormal:LengthSqr() > 0.5 and tr.HitNormal or -self:GetForward()
    self.StickSurface = self.InWater(tr.HitPos) and "water" or impactSurface(tr, tr.HitPos)
    local ent = tr.Entity
    if IsValid(ent) and not tr.HitWorld then
        self.StickEnt = ent
        self.StickLocalPos = ent:WorldToLocal(tr.HitPos)
        self.StickLocalAng = ent:WorldToLocalAngles(self:GetAngles())
        self.StickFlesh = ent:IsPlayer() or ent:IsNPC() or ent:IsNextBot() or FLESH_MATS[tr.MatType] == true
    end
    self.StuckAt = CurTime()
    self.FuseAt = self.StuckAt + FUSE
    self.m_FlashWasOn = false
    self:SetStuck(true)
end

function ENT:FollowStick()
    local ent = self.StickEnt
    if not ent then return end
    if not IsValid(ent) then
        self.StickEnt = nil
        return
    end
    self:SetPos(ent:LocalToWorld(self.StickLocalPos))
    self:SetAngles(ent:LocalToWorldAngles(self.StickLocalAng))
end

function ENT:Think()
    local now = CurTime()
    local dt = math.Clamp(now - (self.LastThink or now), 0, 0.1)
    self.LastThink = now

    if self:GetStuck() then
        self:FollowStick()
        if now >= (self.FuseAt or now) then
            self:Explode()
            return
        end
        local stuckFor = now - (self.StuckAt or now)
        local lit = math.sin(stuckFor * (12 + stuckFor * 40)) > 0
        if lit and not self.m_FlashWasOn then
            local frac = math.Clamp(stuckFor / FUSE, 0, 1)
            self:EmitSound("mwc_ghosts_venomx.warning_beep", 62, math.floor(108 + frac * 18), 0.32, CHAN_STATIC)
        end
        self.m_FlashWasOn = lit
        self:NextThink(now)
        return true
    end

    local lifetime = self.LaunchedDry and MAX_LIFETIME_AIR or MAX_LIFETIME
    if now - (self.SpawnTime or now) > lifetime then
        self:Remove()
        return
    end

    local owner = self:GetOwner()
    local weapon = self.Weapon
    if not IsValid(owner) or not IsValid(weapon) then
        self:Remove()
        return
    end

    if dt > 0 then
        local pos = self:GetPos()
        local speed = self.FlightVel:Length()
        local nextPos, vel, inWater = self.FlightStep(pos, self.FlightVel, dt, self.Flight)
        self.FlightVel = vel
        local stepDist = pos:Distance(nextPos)
        local explosive = self:GetDartKind() == self.KIND_EXPLOSIVE

        local scale = 1
        if self.LaunchedDry and self.LaunchSpeed > 0 then
            scale = math.Clamp(speed / self.LaunchSpeed, MIN_HIT_SCALE, 1)
        end
        if explosive then scale = scale * EXPLOSIVE_HIT_SCALE end
        weapon.m_ApsDartHitScale = scale < 1 and scale or nil
        local hitreg = _G.mwc_hitreg
        local hit, lastTr, remEnergy = hitreg.TraceProjectileStep(
            weapon, owner, pos, nextPos, self.Travelled, self.Energy
        )
        weapon.m_ApsDartHitScale = nil
        self.Energy = remEnergy or self.Energy

        if hit and lastTr and lastTr.Hit then
            local dbg = _G.mwc_debug_draw
            if dbg and dbg.SendProjectileSegment then
                dbg.SendProjectileSegment(owner, pos, lastTr.HitPos, 1, 0, speed)
            end
            if explosive then
                self:Stick(lastTr)
                self:NextThink(now)
                return true
            end
            self:SetPos(lastTr.HitPos)
            if inWater then
                local ef = EffectData()
                ef:SetOrigin(lastTr.HitPos)
                ef:SetNormal(lastTr.HitNormal or -self:GetForward())
                ef:SetScale(2)
                util.Effect("watersplash", ef, true, true)
            end
            self:Remove()
            return
        end

        local dbg = _G.mwc_debug_draw
        if dbg and dbg.SendProjectileSegment then
            dbg.SendProjectileSegment(owner, pos, nextPos, 0, 0, speed)
        end

        self.Travelled = self.Travelled + stepDist
        self:SetPos(nextPos)
        if self.FlightVel:LengthSqr() > 1 then
            self:SetAngles(self.FlightVel:Angle())
        end
    end

    self:NextThink(now)
    return true
end
