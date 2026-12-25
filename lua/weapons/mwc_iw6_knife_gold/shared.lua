AddCSLuaFile()
include("animations.lua")
include("ads_motion.lua")
include("customization.lua")
AddCSLuaFile("mwc_iw4/gun.lua")
include("mwc_iw4/gun.lua")

SWEP.Base = "mwc_base"
SWEP.PrintName = "Gold Combat Knife (Ghosts)"
SWEP.Category = "Classic CoD"
SWEP.SubCategory = "Melee"
SWEP.Spawnable = true
SWEP.AdminSpawnable = true
SWEP.Slot = 0
SWEP.HoldType = "Knife"
SWEP.UseHands = true
SWEP.VModel = Model("models/weapons/mwc/c_iw6_knife_gold.mdl")
SWEP.WorldModel = Model("models/weapons/mwc/w_iw6_knife_gold.mdl")
SWEP.IsMelee = true
SWEP.IW4NoAds = true

SWEP.Trigger = {Time = 0}
SWEP.Primary.Sound = Sound("")
SWEP.Primary.Ammo = "none"
SWEP.Primary.ClipSize = -1
SWEP.Primary.DefaultClip = 0
SWEP.Primary.MaxAmmo = 0
SWEP.Primary.Automatic = false
SWEP.Primary.BurstRounds = 1
SWEP.Primary.BurstDelay = 0
SWEP.Primary.RPM = 60
SWEP.CanChamberRound = false
SWEP.CanDisableAimReload = false
SWEP.ReloadRechambers = false

SWEP.MoveSpeedMultiplier = 1.0
SWEP.SprintDurationScale = 1.75
SWEP.QuickKnifeGhosts = {
    Model = "models/weapons/mwc/c_quick_knife_iw6_gold.mdl",
    Damage = 200,
    Fast = true,
    SwipeTime = 0.5
}

SWEP.Firemodes = {
    {Name = "Fast Melee", OnSet = function() return "Idle" end}
}

SWEP.Projectile = nil
SWEP.ParticleEffects = {}
SWEP.Cone = {Hip = 0, Ads = 0, Increase = 0, AdsMultiplier = 0, Max = 0}
SWEP.Recoil = {
    ViewKick = {
        Hip = {Pitch = {0, 0}, Yaw = {0, 0}, CenterSpeed = 0},
        Ads = {Pitch = {0, 0}, Yaw = {0, 0}, CenterSpeed = 0}
    },
    Shake = 0, AdsShakeMultiplier = 0
}
SWEP.Bullet = {
    Damage = {200, 200}, DropOffStartRange = 0, EffectiveRange = 0, Range = 1,
    Tracer = false, NumBullets = 1, PhysicsMultiplier = 1,
    Penetration = {DamageMultiplier = 1, MaxCount = 0, Thickness = 0}
}
SWEP.Zoom = {
    CanHoldBreath = false, IdleSway = 1, FovMultiplier = 1,
    ViewModelFovMultiplier = 1, BreathingMultiplier = 1, MovementMultiplier = 1,
    AdsZoomInFrac = 0.42, AdsZoomOutFrac = 0.08, AdsViewBobMult = 0.25,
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
    StrafeMove = {0, 0.5, 0}, StrafeRot = {0, 0, 5},
    DuckedOfs = {0, 0.8, 0}, DuckedMove = {-0.5, 0, 0}, DuckedRot = {0, 0, 0},
    ProneOfs = {2, 2, -1.6}, ProneMove = {-20, -25, -95}, ProneRot = {0, 270, -300},
    PosMoveRate = 6, PosProneMoveRate = 0, PosRotRate = 6, PosProneRotRate = 0,
    StandMoveMinSpeed = 0, DuckedMoveMinSpeed = 0, ProneMoveMinSpeed = 0,
    AdsAimPitch = 0
}
SWEP.IWIdle = {
    Hip = {Amount = 15, Speed = 5}, Ads = {Amount = 28, Speed = 1},
    CrouchFactor = 0.75, ProneFactor = 0.4, AdsLerp = {Start = 0.15, Time = 1.75}
}
SWEP.IWSway = {
    Hip = {MaxAngle = 20, LerpSpeed = 4, PitchScale = -1, YawScale = -1, HorizScale = 0.3, VertScale = 0.1},
    Ads = {MaxAngle = 1, LerpSpeed = 6, PitchScale = 0.1, YawScale = 0.1, HorizScale = 0.16, VertScale = 0.16}
}
SWEP.ClassicSprintLoop = true
SWEP.DisableTacStance = true

function SWEP:TriggerLogic()
    local owner = self:GetOwner()
    if not IsValid(owner) or not owner:IsPlayer() then return end
    if self:HasFlag("Holstering") then return end

    if owner:KeyPressed(IN_ATTACK) or owner:KeyPressed(IN_ATTACK2) then
        self:TrySetTask("QuickKnife")
    end
end

function SWEP:GetIdleAnimation()
    if self:HasFlag("Sprinting") then
        return self:HasFlag("SuperSprint") and "Super_Sprint_Loop" or "Sprint_Loop"
    end
    return "Idle"
end

if CLIENT then
    local icon = Material("mwc/icons/ghosts_knife_gold/weapon")
    SWEP.WepSelectIcon = surface.GetTextureID("mwc/icons/ghosts_knife_gold/weapon")
    killicon.Add("mwc_iw6_knife_gold", "mwc/icons/ghosts_knife/kill", Color(255, 200, 50, 255))

    function SWEP:DrawWeaponSelection(x, y, width, height, alpha)
        local w = math.min(width - 12, (height - 12) * 2)
        surface.SetMaterial(icon)
        surface.SetDrawColor(255, 255, 255, alpha)
        surface.DrawTexturedRect(x + (width - w) * 0.5, y + (height - w * 0.5) * 0.5, w, w * 0.5)
    end
end
