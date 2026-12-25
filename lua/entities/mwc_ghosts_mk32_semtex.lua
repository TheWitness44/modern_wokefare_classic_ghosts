AddCSLuaFile()

DEFINE_BASECLASS("mwc_ghosts_gl_grenade")
ENT.Base = "mwc_ghosts_gl_grenade"
ENT.Spawnable = false
ENT.RenderGroup = RENDERGROUP_TRANSLUCENT
ENT.Model = Model("models/weapons/mwc/m320_grenade.mdl")
ENT.ExplosionRadius = 256
ENT.ImpactDamage = 120
ENT.PlayerImpactDamage = 30
ENT.Damage = 0
ENT.InnerDamage = 135
ENT.OuterDamage = 49
ENT.FuseTime = 2.095
ENT.MaxLifetime = 5.0
ENT.BeepSound = "mwc/ghosts_sfx/semtexwarning/weap_semtex_beep_2sec.wav"

function ENT:SetupDataTables()
    if BaseClass.SetupDataTables then BaseClass.SetupDataTables(self) end
    self:NetworkVar("Float", 0, "StuckTime")
    self:NetworkVar("Vector", 0, "StickNormal")
end

if CLIENT then
    local GLOW = Material("sprites/light_glow02_add")

    function ENT:DrawTranslucent(flags)
        self:DrawModel(flags)
        local stuck = self:GetStuckTime()
        if stuck <= 0 then return end

        local age = CurTime() - stuck
        local frac = math.Clamp(age / self.FuseTime, 0, 1)
        local hz = frac > 0.7 and 10 or (frac > 0.35 and 5.5 or 3.2)
        local blink = (age * hz) % 1
        local on = blink < 0.42
        if not on then return end

        local outNormal = -self:GetStickNormal()
        if outNormal:LengthSqr() < 0.01 then outNormal = self:GetUp() end
        local lightPos = self:GetPos() + outNormal * 2.5

        render.SetMaterial(GLOW)
        render.DrawSprite(lightPos, 24, 24, Color(255, 40, 25, 255))
        render.DrawSprite(lightPos, 10, 10, Color(255, 200, 180, 255))

        local dl = DynamicLight(self:EntIndex())
        if dl then
            dl.pos = lightPos
            dl.r = 255
            dl.g = 35
            dl.b = 20
            dl.brightness = 3
            dl.Decay = 1200
            dl.Size = 96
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
end

function ENT:DetonateSemtex(colData)
    if self.m_Detonated then return end
    self.m_Detonated = true
    local data = colData or {
        HitPos = self:GetPos(),
        HitNormal = self.m_StickNormal or Vector(0, 0, -1),
        HitEntity = IsValid(self:GetParent()) and self:GetParent() or game.GetWorld()
    }
    self:Explode(data)
end

function ENT:Think()
    if self.m_Detonated then return end
    local now = CurTime()
    if self.m_Stuck then
        if now >= self.m_DetonateAt then
            self:DetonateSemtex()
            return
        end
    elseif now - (self.m_SpawnTime or now) >= self.MaxLifetime then
        self:DetonateSemtex()
        return
    end
    self:NextThink(now + 0.05)
    return true
end

function ENT:PhysicsCollide(colData, physobj)
    if self.m_Stuck or self.m_Detonated then return end
    local hitEnt = colData.HitEntity
    if hitEnt == self:GetOwner() and CurTime() - (self.m_SpawnTime or 0) < 0.1 then return end

    self.m_Stuck = true
    self.m_StickNormal = colData.HitNormal
    self.m_DetonateAt = CurTime() + self.FuseTime
    self:SetCollided(true)
    self:SetStuckTime(CurTime())
    self:SetStickNormal(colData.HitNormal)

    if IsValid(hitEnt) and not hitEnt:IsWorld() then
        local dmg = DamageInfo()
        dmg:SetAttacker(IsValid(self:GetOwner()) and self:GetOwner() or self)
        dmg:SetInflictor(IsValid(self.Weapon) and self.Weapon or self)
        dmg:SetDamage(hitEnt:IsPlayer() and self.PlayerImpactDamage or self.ImpactDamage)
        dmg:SetDamageType(DMG_CLUB)
        dmg:SetDamagePosition(colData.HitPos)
        hitEnt:TakeDamageInfo(dmg)
    end

    self:EmitSound(self.BeepSound, 75, 100, 0.9, CHAN_STATIC)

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
        self:SetPos(hitPos - hitNormal * 1.5)
        if IsValid(hitEnt) and not hitEnt:IsWorld() then
            self:SetParent(hitEnt)
        end
    end)
end
