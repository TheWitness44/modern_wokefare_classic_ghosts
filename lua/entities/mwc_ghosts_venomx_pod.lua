AddCSLuaFile()

DEFINE_BASECLASS("mwc_ghosts_gl_grenade")
ENT.Base = "mwc_ghosts_gl_grenade"
ENT.Spawnable = false
ENT.RenderGroup = RENDERGROUP_TRANSLUCENT
ENT.Model = Model("models/weapons/w_eq_fraggrenade_thrown.mdl")
ENT.ExplosionRadius = 200
ENT.CloudRadius = 200
ENT.CloudDuration = 5.0
ENT.CloudEmitDuration = 2.8
ENT.CloudEmitInterval = 0.20
ENT.CloudTickInterval = 0.50
ENT.CloudTickDamage = 28
ENT.ImpactDamage = 85
ENT.PlayerImpactDamage = 25
ENT.InnerDamage = 210
ENT.OuterDamage = 95
ENT.PlayerBlastDamage = 30
ENT.FuseTime = 3.0
ENT.MaxLifetime = 5.0

function ENT:SetupDataTables()
    if BaseClass.SetupDataTables then BaseClass.SetupDataTables(self) end
    self:NetworkVar("Float", 0, "StuckTime")
    self:NetworkVar("Vector", 0, "StickNormal")
    self:NetworkVar("Bool", 1, "CloudActive")
end

if CLIENT then
    local MAT_CORE = Material("mwc/ghosts_nx1_fx/orb_core")
    local MAT_HALO = Material("mwc/ghosts_nx1_fx/orb_halo")
    local MAT_VEIN_1 = "mwc/ghosts_venomx_fx/veiny_gas_01"
    local MAT_VEIN_2 = "mwc/ghosts_venomx_fx/veiny_gas_02"
    local MAT_GLOW_SOFT = "mwc/ghosts_nx1_fx/orb_halo"
    local MAT_SPRAY = "mwc/ghosts_venomx_fx/acid_splash_03"

    function ENT:Initialize()
        self.m_NextTrail = 0
    end

    function ENT:Think()
        if self:GetCloudActive() then return end
        local now = CurTime()
        if now < (self.m_NextTrail or 0) then return end

        local stuck = self:GetStuckTime() > 0
        self.m_NextTrail = now + (stuck and 0.12 or 0.033)

        local pos = self:GetPos()
        local emitter = ParticleEmitter(pos, false)
        if not emitter then return end

        if not stuck then
            local veinMat = math.random(1, 2) == 1 and MAT_VEIN_1 or MAT_VEIN_2
            local p = emitter:Add(veinMat, pos + VectorRand() * 2)
            if p then
                p:SetVelocity(VectorRand() * 14 + Vector(0, 0, -8))
                p:SetDieTime(math.Rand(0.35, 0.50))
                p:SetStartAlpha(125)
                p:SetEndAlpha(0)
                p:SetStartSize(math.Rand(10, 16))
                p:SetEndSize(math.Rand(20, 28))
                p:SetRoll(math.Rand(0, 360))
                p:SetRollDelta(math.Rand(-1.8, 1.8))
                p:SetColor(186, 242, 79)
                p:SetAirResistance(70)
                p:SetGravity(Vector(0, 0, -24))
            end

            local s = emitter:Add(MAT_SPRAY, pos + VectorRand() * 3)
            if s then
                s:SetVelocity(VectorRand() * 32 + Vector(0, 0, -14))
                s:SetDieTime(math.Rand(0.20, 0.28))
                s:SetStartAlpha(195)
                s:SetEndAlpha(0)
                s:SetStartSize(math.Rand(6, 10))
                s:SetEndSize(math.Rand(14, 22))
                s:SetRoll(math.Rand(0, 360))
                s:SetColor(225, 248, 130)
                s:SetAirResistance(85)
                s:SetGravity(Vector(0, 0, -75))
            end
        else
            local outN = -self:GetStickNormal()
            if outN:LengthSqr() < 0.01 then outN = Vector(0, 0, 1) end
            local p = emitter:Add(MAT_VEIN_1, pos + outN * 3 + VectorRand() * 2)
            if p then
                p:SetVelocity(outN * 12 + Vector(math.Rand(-6, 6), math.Rand(-6, 6), math.Rand(8, 18)))
                p:SetDieTime(math.Rand(0.40, 0.65))
                p:SetStartAlpha(90)
                p:SetEndAlpha(0)
                p:SetStartSize(5)
                p:SetEndSize(16)
                p:SetRoll(math.Rand(0, 360))
                p:SetRollDelta(math.Rand(-1.2, 1.2))
                p:SetColor(153, 227, 66)
                p:SetAirResistance(45)
            end
        end

        emitter:Finish()
    end

    function ENT:Draw()
    end

    function ENT:DrawTranslucent()
        if self:GetCloudActive() then
            local dl = DynamicLight(self:EntIndex())
            if dl then
                dl.pos = self:GetPos() + Vector(0, 0, 28)
                dl.r = 165
                dl.g = 240
                dl.b = 45
                dl.brightness = 3.0
                dl.Decay = 500
                dl.Size = 260
                dl.DieTime = CurTime() + 0.14
            end
            return
        end

        local stuck = self:GetStuckTime()
        local outNormal = -self:GetStickNormal()
        if outNormal:LengthSqr() < 0.01 then outNormal = Vector(0, 0, 1) end
        local pos = self:GetPos() + (stuck > 0 and outNormal * 3.5 or vector_origin)

        local pulse = 1.0
        if stuck > 0 then
            local age = CurTime() - stuck
            local frac = math.Clamp(age / self.FuseTime, 0, 1)
            local hz = frac > 0.75 and 8.5 or (frac > 0.45 and 4.5 or 2.5)
            pulse = 0.58 + 0.42 * math.sin(age * hz * math.pi * 2)
        else
            pulse = 0.85 + 0.15 * math.sin(CurTime() * 18)
        end

        render.SetMaterial(MAT_HALO)
        local haloSz = (stuck > 0 and 26 or 24) + 14 * pulse
        render.DrawSprite(pos, haloSz, haloSz, Color(195, 245, 78, math.floor(165 + 85 * pulse)))

        render.SetMaterial(MAT_CORE)
        local coreSz = (stuck > 0 and 18 or 16) + 8 * pulse
        render.DrawSprite(pos, coreSz, coreSz, Color(230, 248, 110, math.floor(215 + 40 * pulse)))

        render.DrawSprite(pos, coreSz * 0.5, coreSz * 0.5, Color(255, 250, 205, 255))

        local dl = DynamicLight(self:EntIndex())
        if dl then
            dl.pos = pos
            dl.r = 215
            dl.g = 246
            dl.b = 88
            dl.brightness = 2.6 + 1.5 * pulse
            dl.Decay = 1000
            dl.Size = 130 + 45 * pulse
            dl.DieTime = CurTime() + 0.08
        end
    end

    return
end

function ENT:Initialize()
    BaseClass.Initialize(self)
    self.m_SpawnTime = CurTime()
    self.m_Stuck = false
    self.m_Detonated = false
    self.m_CloudEnd = 0
    self.m_NextCloudTick = 0
    self.m_CloudPos = self:GetPos()
    self.m_CloudNormal = Vector(0, 0, 1)
    util.SpriteTrail(self, 0, Color(215, 248, 88, 200), true, 12, 1, 0.28, 0.08, "mwc/ghosts_nx1_fx/orb_halo")
end

function ENT:DetonateVenom()
    if self.m_Detonated then return end
    self.m_Detonated = true

    local pos = self:GetPos()
    local normal = self.m_StickNormal or Vector(0, 0, 1)
    if normal:LengthSqr() < 0.01 then normal = Vector(0, 0, 1) end
    self.m_CloudPos = pos
    self.m_CloudNormal = normal

    local owner = IsValid(self:GetOwner()) and self:GetOwner() or self
    local inflictor = IsValid(self.Weapon) and self.Weapon or self

    for _, ent in ipairs(ents.FindInSphere(pos, self.ExplosionRadius)) do
        if IsValid(ent) and ent ~= self and (ent:IsNPC() or ent:IsPlayer() or ent:IsNextBot() or ent:Health() > 0) then
            local dist = ent:GetPos():Distance(pos)
            local frac = math.Clamp(1 - dist / self.ExplosionRadius, 0, 1)
            local dmgAmt = ent:IsPlayer() and self.PlayerBlastDamage or Lerp(frac, self.OuterDamage, self.InnerDamage)
            if ent == owner then dmgAmt = math.min(dmgAmt, self.PlayerBlastDamage * 0.5) end
            local dmg = DamageInfo()
            dmg:SetAttacker(owner)
            dmg:SetInflictor(inflictor)
            dmg:SetDamage(dmgAmt)
            dmg:SetDamageType(bit.bor(DMG_ACID, DMG_BLAST))
            dmg:SetDamagePosition(pos)
            ent:TakeDamageInfo(dmg)
        end
    end

    util.ScreenShake(pos, 5, 5, 1.0, 512)
    self:EmitSound("mwc_ghosts_venomx.explode_goop")
    self:EmitSound("mwc_ghosts_venomx.egg_destroy")

    local ef = EffectData()
    ef:SetOrigin(pos)
    ef:SetNormal(normal)
    ef:SetScale(1.0)
    ef:SetFlags(0)
    util.Effect("mwc_ghosts_venomx_cloud", ef, true, true)

    self:SetCloudActive(true)
    self:SetParent(NULL)
    self:SetPos(pos)
    self:SetMoveType(MOVETYPE_NONE)
    self:SetSolid(SOLID_NONE)
    self:SetNoDraw(false)
    local phys = self:GetPhysicsObject()
    if IsValid(phys) then
        phys:EnableMotion(false)
        phys:Sleep()
    end

    local now = CurTime()
    self.m_CloudEnd = now + self.CloudDuration
    self.m_CloudEmitEnd = now + self.CloudEmitDuration
    self.m_NextCloudEmit = now + 0.05
    self.m_NextCloudTick = now + 0.50
end

function ENT:Think()
    local now = CurTime()

    if self.m_Detonated then
        if now >= self.m_CloudEnd then
            self:Remove()
            return
        end

        if now < (self.m_CloudEmitEnd or 0) and now >= (self.m_NextCloudEmit or 0) then
            self.m_NextCloudEmit = now + self.CloudEmitInterval
            local ef = EffectData()
            ef:SetOrigin(self.m_CloudPos)
            ef:SetNormal(self.m_CloudNormal)
            ef:SetScale(1.0)
            ef:SetFlags(1)
            util.Effect("mwc_ghosts_venomx_cloud", ef, true, true)
        end

        if now >= self.m_NextCloudTick then
            self.m_NextCloudTick = now + self.CloudTickInterval
            local pos = self.m_CloudPos
            local owner = IsValid(self:GetOwner()) and self:GetOwner() or self
            local inflictor = IsValid(self.Weapon) and self.Weapon or self

            for _, ent in ipairs(ents.FindInSphere(pos, self.CloudRadius)) do
                if IsValid(ent) and ent ~= self and (ent:IsNPC() or ent:IsPlayer() or ent:IsNextBot()) then
                    if ent ~= owner then
                        local dmg = DamageInfo()
                        dmg:SetAttacker(owner)
                        dmg:SetInflictor(inflictor)
                        dmg:SetDamage(self.CloudTickDamage)
                        dmg:SetDamageType(DMG_ACID)
                        dmg:SetDamagePosition(ent:WorldSpaceCenter())
                        ent:TakeDamageInfo(dmg)

                        local vel = ent:GetVelocity()
                        if vel:Length2DSqr() > 400 then
                            ent:SetVelocity(Vector(-vel.x * 0.45, -vel.y * 0.45, 0))
                        end
                    end
                end
            end
        end

        self:NextThink(now + 0.05)
        return true
    end

    if self.m_Stuck then
        if now >= self.m_DetonateAt then
            self:DetonateVenom()
            return true
        end
        if now >= (self.m_NextBeep or 0) then
            local age = now - (self.m_StickAt or now)
            local frac = math.Clamp(age / self.FuseTime, 0, 1)
            local interval = frac > 0.75 and 0.13 or (frac > 0.45 and 0.24 or 0.42)
            local pitch = math.floor(100 + frac * 20)
            self:EmitSound("mwc_ghosts_venomx.warning_beep", 78, pitch, 0.75, CHAN_STATIC)
            self.m_NextBeep = now + interval
        end
    elseif now - (self.m_SpawnTime or now) >= self.MaxLifetime then
        self:DetonateVenom()
        return true
    end

    self:NextThink(now + 0.05)
    return true
end

function ENT:PhysicsCollide(colData, physobj)
    if self.m_Stuck or self.m_Detonated then return end
    local hitEnt = colData.HitEntity
    if hitEnt == self:GetOwner() and CurTime() - (self.m_SpawnTime or 0) < 0.1 then return end

    self.m_Stuck = true
    self.m_StickAt = CurTime()
    self.m_NextBeep = CurTime() + 0.15
    self.m_StickNormal = -colData.HitNormal
    self.m_DetonateAt = CurTime() + self.FuseTime
    if self.SetCollided then self:SetCollided(true) end
    self:SetStuckTime(CurTime())
    self:SetStickNormal(colData.HitNormal)

    if IsValid(hitEnt) and not hitEnt:IsWorld() then
        local dmg = DamageInfo()
        dmg:SetAttacker(IsValid(self:GetOwner()) and self:GetOwner() or self)
        dmg:SetInflictor(IsValid(self.Weapon) and self.Weapon or self)
        dmg:SetDamage(hitEnt:IsPlayer() and self.PlayerImpactDamage or self.ImpactDamage)
        dmg:SetDamageType(DMG_ACID)
        dmg:SetDamagePosition(colData.HitPos)
        hitEnt:TakeDamageInfo(dmg)
    end

    self:EmitSound("mwc_ghosts_venomx.egg_land")

    local hitPos = colData.HitPos
    local hitNormal = colData.HitNormal
    timer.Simple(0, function()
        if not IsValid(self) or self.m_Detonated then return end
        local phys = self:GetPhysicsObject()
        if IsValid(phys) then
            phys:EnableMotion(false)
            phys:Sleep()
        end
        self:SetMoveType(MOVETYPE_NONE)
        self:SetCollisionGroup(COLLISION_GROUP_IN_VEHICLE)
        self:SetPos(hitPos - hitNormal * 2.0)
        if IsValid(hitEnt) and not hitEnt:IsWorld() then
            self:SetParent(hitEnt)
        end
    end)
end
