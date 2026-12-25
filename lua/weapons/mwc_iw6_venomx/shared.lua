AddCSLuaFile()
include("animations.lua")
include("ads_motion.lua")
include("customization.lua")
AddCSLuaFile("mwc_iw4/gun.lua")
include("mwc_iw4/gun.lua")
AddCSLuaFile("mwc_iw4/launcher.lua")
include("mwc_iw4/launcher.lua")

SWEP.Base = "mwc_base"
SWEP.PrintName = "Venom-X (Ghosts)"
SWEP.Category = "Classic CoD"
SWEP.SubCategory = "Wonder Weapons"
SWEP.Spawnable = true
SWEP.AdminSpawnable = true
SWEP.Slot = 4
SWEP.HoldType = "RPG"
SWEP.UseHands = true
SWEP.VModel = Model("models/weapons/mwc/c_iw6_venomx.mdl")
SWEP.WorldModel = Model("models/weapons/mwc/w_iw6_venomx.mdl")
SWEP.IW4AnimType = "rocketlauncher"
SWEP.IW4WeaponClass = "rocketlauncher"
SWEP.GhostsCrosshair = "rpg"

SWEP.Trigger = {Time = 0}
SWEP.Primary.Sound = Sound("mwc_ghosts_venomx.fire")
SWEP.Primary.TrailingSound = Sound("mwc_ghosts_venomx.fire_layer")
SWEP.DryFire = {Game = "iw6", Kind = "smg"}
SWEP.Primary.Ammo = "SMG1_Grenade"
SWEP.Primary.ClipSize = 2
SWEP.Primary.DefaultClip = 4
SWEP.Primary.MaxAmmo = 4
SWEP.Primary.Automatic = false
SWEP.Primary.RPM = 60000 / 500
SWEP.CanChamberRound = false
SWEP.CanDisableAimReload = false
SWEP.ReloadRechambers = false
SWEP.Firemodes = {
    {Name = "Venom Pod", OnSet = function(self) self.Primary.Automatic = false return "Firemode_Semi" end}
}

SWEP.Projectile = {Class = "mwc_ghosts_venomx_pod", Speed = 1200, ArmTime = 0}

SWEP.IWSpread = {
    Stand = {0.5, 2.0}, Ducked = {0.5, 2.0}, Prone = {0, 1.0},
    DecayRate = 2.5, FireAdd = 0.4, TurnAdd = 0, MoveAdd = 2.3,
    DuckedDecay = 1.375, ProneDecay = 1.6, Ads = 1.7
}
SWEP.AdsMoveSpeedMultiplier = 1.0
SWEP.Cone = {Hip = 0.65, Ads = 0.25, Increase = 0.015, AdsMultiplier = 0, Max = 1.4, DecaySpeed = 0.8}

SWEP.Recoil = {
    ViewKick = {
        Hip = {Pitch = {100, 100}, Yaw = {-50, -80}, CenterSpeed = 1500},
        Ads = {Pitch = {20, 95}, Yaw = {-10, 30}, CenterSpeed = 2500}
    },
    GunKick = {
        Hip = {Pitch = {-5, -3}, Yaw = {-15, 15}, Accel = 250, SpeedMax = 500, SpeedDecay = 15, StaticDecay = 1},
        Ads = {Pitch = {-30, -20}, Yaw = {-17, 17}, Accel = 250, SpeedMax = 1000, SpeedDecay = 10, StaticDecay = 1,
            ReducedKick = {Bullets = 0, Percent = 0}},
        MaxPitch = 10, MaxYaw = 20
    },
    Shake = 0.5, AdsShakeMultiplier = 0.5
}

SWEP.Bullet = {
    Damage = {100, 100}, DropOffStartRange = 200, EffectiveRange = 200,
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
    CanHoldBreath = false, IdleSway = 1, FovMultiplier = 45 / 65,
    ViewModelFovMultiplier = 1, BreathingMultiplier = 1, MovementMultiplier = 1,
    AdsZoomInFrac = 0.5, AdsZoomOutFrac = 0.1,
    Blur = {EyeFocusDistance = 10}
}

SWEP.ViewModelOffsets = {
    Aim = {Angles = Angle(0, 0, 0), Pos = Vector(-4.0758, -6.5927, 1.1791)},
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
    Hip = {Amount = 15, Speed = 5}, Ads = {Amount = 25, Speed = 1},
    CrouchFactor = 0.5, ProneFactor = 0.15, AdsLerp = {Start = 0, Time = 0}
}
SWEP.IWSway = {
    Hip = {MaxAngle = 30, LerpSpeed = 6, PitchScale = 0.1, YawScale = 0.1, HorizScale = 0.1, VertScale = 0.1},
    Ads = {MaxAngle = 30, LerpSpeed = 6, PitchScale = 0.1, YawScale = 0.1, HorizScale = 0.1, VertScale = 0.1}
}
SWEP.ClassicSprintLoop = true
SWEP.DisableTacStance = true

local function getBase()
    return baseclass.Get("mwc_base")
end

local function getActiveVenomPods(owner)
    local active = {}
    if not IsValid(owner) then return active end
    for _, ent in ipairs(ents.FindByClass("mwc_ghosts_venomx_pod")) do
        if IsValid(ent) and ent:GetOwner() == owner and not ent:GetCloudActive() then
            active[#active + 1] = ent
        end
    end
    return active
end

local function hasActiveVenomPods(owner)
    if not IsValid(owner) then return false end
    for _, ent in ipairs(ents.FindByClass("mwc_ghosts_venomx_pod")) do
        if IsValid(ent) and ent:GetOwner() == owner and not ent:GetCloudActive() then
            return true
        end
    end
    return false
end

local baseTrySetTask = SWEP.TrySetTask
function SWEP:TrySetTask(taskName, ...)
    if taskName == "Reload" and self:Clip1() > 0 then return false end
    if baseTrySetTask then return baseTrySetTask(self, taskName, ...) end
    local bc = getBase()
    return bc and bc.TrySetTask and bc.TrySetTask(self, taskName, ...) or false
end

local baseCanAim = SWEP.CanAim
function SWEP:CanAim()
    if (self.m_VenomDetonateBlockUntil or 0) > CurTime() then return false end
    local owner = self:GetOwner()
    if IsValid(owner) and owner:IsPlayer() and owner:KeyPressed(IN_ATTACK2) and hasActiveVenomPods(owner) then
        self.m_VenomDetonateBlockUntil = CurTime() + 0.2
        return false
    end
    if baseCanAim then return baseCanAim(self) end
    local bc = getBase()
    return bc and bc.CanAim and bc.CanAim(self) or false
end

local baseTriggerLogic = SWEP.TriggerLogic
function SWEP:TriggerLogic()
    local owner = self:GetOwner()
    if IsValid(owner) and owner:IsPlayer() and owner:KeyPressed(IN_ATTACK2) then
        local pods = getActiveVenomPods(owner)
        if #pods > 0 then
            self.m_VenomDetonateBlockUntil = CurTime() + 0.2
            if SERVER then
                for _, pod in ipairs(pods) do
                    if IsValid(pod) and pod.DetonateVenom then
                        pod:DetonateVenom()
                    end
                end
            end
            return
        end
    end
    if baseTriggerLogic then
        baseTriggerLogic(self)
    else
        local bc = getBase()
        if bc and bc.TriggerLogic then bc.TriggerLogic(self) end
    end
end

local baseProjectiles = SWEP.Projectiles
function SWEP:Projectiles(shotIndex)
    if baseProjectiles then
        baseProjectiles(self, shotIndex)
    end
    if SERVER then
        local owner = self:GetOwner()
        if IsValid(owner) then
            local ang = owner:EyeAngles()
            local muzzlePos = owner:EyePos() + ang:Forward() * 22 + ang:Right() * 6 - ang:Up() * 5
            local ef = EffectData()
            ef:SetOrigin(muzzlePos)
            ef:SetNormal(ang:Forward())
            ef:SetScale(1.0)
            ef:SetFlags(2)
            util.Effect("mwc_ghosts_venomx_cloud", ef, true, true)
        end
    end
end

if CLIENT then
    local icon = Material("mwc/icons/ghosts_venomx/kill")
    SWEP.Icon = "entities/mwc_iw6_venomx.png"
    SWEP.IconOverride = "entities/mwc_iw6_venomx.png"
    SWEP.WepSelectIcon = surface.GetTextureID("mwc/icons/ghosts_venomx/kill")
    killicon.Add("mwc_iw6_venomx", "mwc/icons/ghosts_venomx/kill", Color(185, 245, 75, 255))
    killicon.Add("mwc_ghosts_venomx_pod", "mwc/icons/ghosts_venomx/kill", Color(185, 245, 75, 255))

    function SWEP:DrawWeaponSelection(x, y, width, height, alpha)
        local w = math.min(width - 12, (height - 12) * 2)
        surface.SetMaterial(icon)
        surface.SetDrawColor(255, 255, 255, alpha)
        surface.DrawTexturedRect(x + (width - w) * 0.5, y + (height - w * 0.5) * 0.5, w, w * 0.5)
    end
end
