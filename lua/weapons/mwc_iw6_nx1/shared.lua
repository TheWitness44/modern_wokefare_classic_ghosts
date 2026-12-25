AddCSLuaFile()
include("animations.lua")
include("ads_motion.lua")
include("customization.lua")
AddCSLuaFile("mwc_iw4/gun.lua")
include("mwc_iw4/gun.lua")
AddCSLuaFile("mwc_iw4/launcher.lua")
include("mwc_iw4/launcher.lua")

SWEP.Base = "mwc_base"
SWEP.PrintName = "NX-1 Disruptor"
SWEP.Category = "Classic CoD"
SWEP.SubCategory = "Wonder Weapons"
SWEP.Spawnable = true
SWEP.AdminSpawnable = true
SWEP.Slot = 4
SWEP.HoldType = "RPG"
SWEP.UseHands = true
SWEP.VModel = Model("models/weapons/mwc/c_iw6_nx1.mdl")
SWEP.WorldModel = Model("models/weapons/mwc/w_iw6_nx1.mdl")
SWEP.IW4AnimType = "rocketlauncher"
SWEP.IW4WeaponClass = "rocketlauncher"
SWEP.GhostsCrosshair = "none"

SWEP.Trigger = {Time = 0}
SWEP.Primary.Sound = Sound("mwc_ghosts_nx1.fire_small")
SWEP.Primary.TrailingSound = Sound("mwc_ghosts_nx1.fire_small_layer")
SWEP.DryFire = {Game = "iw6", Kind = "smg"}
SWEP.Primary.Ammo = "none"
SWEP.Primary.ClipSize = 10
SWEP.Primary.DefaultClip = 10
SWEP.Primary.MaxAmmo = 0
SWEP.Primary.Automatic = false
SWEP.Primary.RPM = 86
SWEP.CanChamberRound = false
SWEP.CanDisableAimReload = false
SWEP.ReloadRechambers = false
SWEP.Firemodes = {
    {Name = "Disruptor", OnSet = function(self) self.Primary.Automatic = false return "Firemode_Semi" end}
}

SWEP.Projectile = {Class = "mwc_ghosts_nx1_bolt", Speed = 950, ArmTime = 0}

SWEP.IWSpread = {
    Stand = {3.0, 5}, Ducked = {2.2, 4.5}, Prone = {1.5, 4},
    DecayRate = 3.0, FireAdd = 0.4, TurnAdd = 0, MoveAdd = 1.5,
    DuckedDecay = 1.375, ProneDecay = 1.6, Ads = 0.8
}
SWEP.AdsMoveSpeedMultiplier = 0.85
SWEP.Cone = {Hip = 0.45, Ads = 0.15, Increase = 0.01, AdsMultiplier = 0, Max = 1.1, DecaySpeed = 1.0}

SWEP.Recoil = {
    ViewKick = {
        Hip = {Pitch = {45, 65}, Yaw = {-18, 18}, CenterSpeed = 1000},
        Ads = {Pitch = {35, 55}, Yaw = {-14, 14}, CenterSpeed = 1050}
    },
    GunKick = {
        Hip = {Pitch = {35, 50}, Yaw = {-10, 10}, Accel = 250, SpeedMax = 500, SpeedDecay = 15, StaticDecay = 1},
        Ads = {Pitch = {30, 45}, Yaw = {-8, 8}, Accel = 250, SpeedMax = 800, SpeedDecay = 10, StaticDecay = 1,
            ReducedKick = {Bullets = 0, Percent = 0}},
        MaxPitch = 8, MaxYaw = 15
    },
    Shake = 0.4, AdsShakeMultiplier = 0.5
}

SWEP.Bullet = {
    Damage = {1000, 1000}, DropOffStartRange = 200, EffectiveRange = 200,
    Range = 200, Tracer = false, NumBullets = 1, PhysicsMultiplier = 1,
    HeadshotMultiplier = 1,
    Penetration = {DamageMultiplier = 1, MaxCount = 0, Thickness = 0}
}

SWEP.ParticleEffects = {
    MuzzleFlash = "", MuzzleFlash_Suppressed = "",
    Ejection = "", Overheating = ""
}
SWEP.Shell = ""

SWEP.Zoom = {
    CanHoldBreath = false, IdleSway = 1, FovMultiplier = 1,
    ViewModelFovMultiplier = 1, BreathingMultiplier = 1, MovementMultiplier = 1,
    AdsZoomInFrac = 0.5, AdsZoomOutFrac = 0.1,
    Blur = {EyeFocusDistance = 10}
}

SWEP.ViewModelOffsets = {
    Aim = {Angles = Angle(0, 0, 0), Pos = Vector(0, 0, 0)},
    Idle = {Angles = Angle(0, 0, 0), Pos = Vector(0, 0, 0)}
}
SWEP.WorldModelOffsets = {Bone = "ValveBiped.Bip01_R_Hand", Angles = Angle(0, 0, 0), Pos = Vector(0, 0, 0)}

SWEP.ProceduralMoveBob = true
SWEP.ProceduralIdleSway = true
SWEP.IdleSwayScale = 1
SWEP.IWMotion = {
    StandMove = {0, 0, -0.5}, StandRot = {0, 0, 0},
    StrafeMove = {0, 0, 0}, StrafeRot = {0, 0, 0},
    DuckedOfs = {0, 0.8, 0}, DuckedMove = {-0.5, 0, 0}, DuckedRot = {0, 0, 0},
    ProneOfs = {-2, 1, -1}, ProneMove = {-160, 3, -120}, ProneRot = {0, 300, -300},
    PosMoveRate = 6, PosProneMoveRate = 0, PosRotRate = 6, PosProneRotRate = 0,
    StandMoveMinSpeed = 0, DuckedMoveMinSpeed = 0, ProneMoveMinSpeed = 0,
    AdsAimPitch = 0
}
SWEP.IWIdle = {
    Hip = {Amount = 14, Speed = 5}, Ads = {Amount = 20, Speed = 1},
    CrouchFactor = 0.5, ProneFactor = 0.15, AdsLerp = {Start = 0, Time = 0}
}
SWEP.IWSway = {
    Hip = {MaxAngle = 30, LerpSpeed = 6, PitchScale = 0.1, YawScale = 0.1, HorizScale = 0.1, VertScale = 0.1},
    Ads = {MaxAngle = 30, LerpSpeed = 6, PitchScale = 0.1, YawScale = 0.1, HorizScale = 0.1, VertScale = 0.1}
}
SWEP.ClassicSprintLoop = true
SWEP.DisableTacStance = true

local CHARGE_STEP = 0.35
local CHARGE_FULL_TIME = 1.45
local CHARGE_INTERRUPT_BLOCK = 0.25
local BIG_ORB_COST = 10
local REGEN_DELAY = 5.0
local REGEN_INTERVAL = 1.0

local function getBase()
    return baseclass.Get("mwc_base")
end

function SWEP:CanAim()
    return false
end

function SWEP:TrySetTask(name, ...)
    if name == "Reload" or name == "Firemode" or name == "Aim" then return end
    if name == "PrimaryFire" and not self.m_NX1AllowTask then return end
    local bc = getBase()
    if bc and bc.TrySetTask then
        return bc.TrySetTask(self, name, ...)
    end
end

function SWEP:FireNX1(isBig)
    local owner = self:GetOwner()
    if not IsValid(owner) or not owner:IsPlayer() then return end

    local cost = isBig and BIG_ORB_COST or 1
    local clip = self:Clip1()
    if clip < cost then
        if SERVER then self:EmitSound("mwc_ghosts_nx1.no_ammo") end
        return
    end

    local now = CurTime()
    self.m_NextFireTime = now + (isBig and 0.65 or 0.70)
    self.m_NextRegen = now + REGEN_DELAY
    self:SetClip1(math.max(0, clip - cost))
    self:SetNW2Float("NX1LastFire", now)

    if self.PlayViewModelAnimation then self:PlayViewModelAnimation(isBig and "Fire_Charged" or "Fire") end

    if isBig then
        owner:ViewPunch(Angle(-4.4, math.Rand(-1.2, 1.2), 0))
    else
        owner:ViewPunch(Angle(-1.9, math.Rand(-0.6, 0.6), 0))
    end

    if SERVER then
        if isBig then
            self:EmitSound("mwc_ghosts_nx1.fire_big")
            self:EmitSound("mwc_ghosts_nx1.fire_big_lfe")
            self:EmitSound("mwc_ghosts_nx1.fire_small_spin")
        else
            self:EmitSound("mwc_ghosts_nx1.fire_small")
            self:EmitSound("mwc_ghosts_nx1.fire_small_layer")
            self:EmitSound("mwc_ghosts_nx1.fire_small_lfe")
            self:EmitSound("mwc_ghosts_nx1.fire_small_spin")
        end

        local ang = owner:EyeAngles()
        local start = owner:EyePos() + ang:Forward() * 20 + ang:Right() * 5.5 - ang:Up() * 4.5
        local bolt = ents.Create("mwc_ghosts_nx1_bolt")
        if IsValid(bolt) then
            bolt.m_NX1Weapon = self
            bolt:SetIsBigOrb(isBig)
            bolt:SetPos(start)
            bolt:SetAngles(ang)
            bolt:SetOwner(owner)
            bolt:Spawn()
        end

        local ef = EffectData()
        ef:SetOrigin(start + ang:Forward() * 8)
        ef:SetNormal(ang:Forward())
        ef:SetScale(isBig and 1.55 or 1.05)
        ef:SetFlags(2)
        util.Effect("mwc_ghosts_nx1_fx", ef, true, true)
    end
end

local CHARGE_ANIM_UP = 61 / 30
local CHARGE_ANIM_DOWN = 21 / 30
function SWEP:PlayChargeDown(held)
    local up = math.Clamp((held or 0) / CHARGE_ANIM_UP, 0, 1)
    if self.PlayViewModelAnimation then self:PlayViewModelAnimation("Charge_Down", (1 - up) * CHARGE_ANIM_DOWN) end
end

function SWEP:CancelCharge(playDown)
    if self.m_ChargeSoundStarted then
        self:StopSound("mwc_ghosts_nx1.charge_up")
        if playDown and SERVER then
            self:EmitSound("mwc_ghosts_nx1.charge_down")
        end
    end
    self.m_Charging = false
    self.m_ChargeSoundStarted = false
    self:SetNW2Float("NX1Charge", 0)
end

function SWEP:TriggerLogic()
    local owner = self:GetOwner()
    if not IsValid(owner) or not owner:IsPlayer() then return end
    local now = CurTime()

    if SERVER and not self.m_Charging and self:Clip1() < self.Primary.ClipSize then
        if now >= (self.m_NextRegen or 0) then
            self:SetClip1(math.min(self.Primary.ClipSize, self:Clip1() + 1))
            self.m_NextRegen = now + REGEN_INTERVAL
        end
    end

    if self:HasFlag("Sprinting") or self:HasFlag("Holstering") or self:HasFlag("Drawing") then
        if self.m_Charging then self:CancelCharge(true) end
        return
    end

    if owner:KeyPressed(IN_ATTACK) and not self.m_Charging then
        if now < (self.m_NextFireTime or 0) then return end
        if self:Clip1() <= 0 then
            if SERVER then self:EmitSound("mwc_ghosts_nx1.no_ammo") end
            self.m_NextFireTime = now + 0.30
            return
        end
        self:FireNX1(false)
        return
    end

    local rmbDown = owner:KeyDown(IN_ATTACK2)
    local rmbPressed = owner:KeyPressed(IN_ATTACK2)

    if rmbPressed and not self.m_Charging then
        if now < (self.m_NextFireTime or 0) or now < (self.m_NextChargeTime or 0) then return end
        if self:Clip1() < BIG_ORB_COST then
            if SERVER then self:EmitSound("mwc_ghosts_nx1.no_ammo") end
            self.m_NextFireTime = now + 0.35
            return
        end
        self.m_Charging = true
        self.m_ChargeStart = now
        self.m_ChargeSoundStarted = true
        self:SetNW2Float("NX1Charge", 0.01)
        if SERVER then
            self:EmitSound("mwc_ghosts_nx1.charge_up")
        end
        if self.PlayViewModelAnimation then self:PlayViewModelAnimation("Charge") end
    end

    if self.m_Charging then
        local held = now - (self.m_ChargeStart or now)
        if not rmbDown then
            self:CancelCharge(true)
            self:PlayChargeDown(held)
            self.m_NextChargeTime = now + CHARGE_INTERRUPT_BLOCK
            return
        end

        local frac = math.Clamp(held / (CHARGE_STEP * 4), 0.01, 1)
        self:SetNW2Float("NX1Charge", frac)

        if held >= CHARGE_FULL_TIME then
            self:CancelCharge(false)
            self:FireNX1(true)
        end
    end
end

local baseHolster = SWEP.Holster
function SWEP:Holster(...)
    if self.m_Charging then self:CancelCharge(false) end
    if baseHolster then return baseHolster(self, ...) end
    local bc = getBase()
    return bc and bc.Holster and bc.Holster(self, ...) or true
end

if CLIENT then
    local icon = Material("mwc/icons/ghosts_nx1/weapon")
    local cookMat = Material("mwc/ghosts_nx1_fx/reticle_cook", "smooth")
    local energyMat = Material("models/mwc/ghosts_nx1/cortex_launcher_energy")
    if energyMat and not energyMat:IsError() then energyMat:SetVector("$color2", Vector(1, 1, 1)) end

    SWEP.Icon = "entities/mwc_iw6_nx1.png"
    SWEP.IconOverride = "entities/mwc_iw6_nx1.png"
    SWEP.WepSelectIcon = surface.GetTextureID("mwc/icons/ghosts_nx1/weapon")
    killicon.Add("mwc_iw6_nx1", "mwc/icons/ghosts_nx1/kill", Color(120, 225, 255, 255))
    killicon.Add("mwc_ghosts_nx1_bolt", "mwc/icons/ghosts_nx1/kill", Color(120, 225, 255, 255))

    function SWEP:DrawWeaponSelection(x, y, width, height, alpha)
        local w = math.min(width - 12, (height - 12) * 2)
        surface.SetMaterial(icon)
        surface.SetDrawColor(255, 255, 255, alpha)
        surface.DrawTexturedRect(x + (width - w) * 0.5, y + (height - w * 0.5) * 0.5, w, w * 0.5)
    end

    local XHAIR_R, XHAIR_G, XHAIR_B = 228, 161, 21
    local XHAIR_IDLE_ALPHA = 92
    local XHAIR_SIZE = 25.3
    local XHAIR_QUARTERS = {{0, 0}, {0.5, 0}, {0.5, 0.5}, {0, 0.5}}

    function SWEP:DrawGhostsCrosshair(x, y)
        local bc = getBase()
        if bc and bc.DrawGhostsCrosshair then
            bc.DrawGhostsCrosshair(self, x, y)
        end

        if not self:CanDrawCrosshair() then return end
        local aim = math.Clamp(self:GetAimDelta(), 0, 1)
        if aim >= 1 then return end
        local fade = 1 - aim

        local sz = XHAIR_SIZE * ScrH() / 480
        local x0, y0 = x - sz * 0.5, y - sz * 0.5
        surface.SetMaterial(cookMat)
        surface.SetDrawColor(XHAIR_R, XHAIR_G, XHAIR_B, XHAIR_IDLE_ALPHA * fade)
        surface.DrawTexturedRect(x0, y0, sz, sz)

        local lit = math.min(4, math.floor(self:GetNW2Float("NX1Charge", 0) * 4 + 0.001))
        if lit > 0 then
            local half = sz * 0.5
            surface.SetDrawColor(XHAIR_R, XHAIR_G, XHAIR_B, 255 * fade)
            for i = 1, lit do
                local u, v = XHAIR_QUARTERS[i][1], XHAIR_QUARTERS[i][2]
                surface.DrawTexturedRectUV(x0 + u * sz, y0 + v * sz, half, half, u, v, u + 0.5, v + 0.5)
            end
        end
        surface.SetDrawColor(255, 255, 255, 255)
    end
end
