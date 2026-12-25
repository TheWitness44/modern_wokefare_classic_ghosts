AddCSLuaFile()
include("animations.lua")
include("ads_motion.lua")
include("customization.lua")
AddCSLuaFile("mwc_iw4/gun.lua")
include("mwc_iw4/gun.lua")
AddCSLuaFile("mwc_iw4/riotshield.lua")
include("mwc_iw4/riotshield.lua")

SWEP.Base = "mwc_base"
SWEP.PrintName = "Riot Shield (Ghosts)"
SWEP.Category = "Classic CoD"
SWEP.SubCategory = "Riot Shield"
SWEP.IWTracer = "iw6/assaultrifle"
SWEP.Spawnable = true
SWEP.AdminSpawnable = true
SWEP.Slot = 0
SWEP.HoldType = "Shield"
SWEP.UseHands = true
SWEP.VModel = Model("models/weapons/mwc/c_iw6_riotshield.mdl")
SWEP.WorldModel = Model("models/weapons/mwc/w_iw6_riotshield.mdl")
SWEP.IsMelee = true
SWEP.IW4AnimType = "riotshield"
SWEP.IW4WeaponClass = "rifle"
SWEP.IW4NoAds = true

SWEP.Trigger = {Time = 0}
SWEP.Primary.Sound = Sound("")
SWEP.DryFire = {Game = "iw6", Kind = "smg"}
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
SWEP.MoveSpeedMultiplier = 0.8
SWEP.QuickKnifeOwn = {
    Animation = "Melee_Own", ChargeAnimation = "Melee_Own",
    SwipeDelay = 0.23, ChargeDelay = 0.23, SwipeTime = 1.36, ChargeTime = 1.36,
    Damage = 50, NoQuickRaise = true, NoKnifeBlood = true,
    SwingSound = "mwc_ghosts_riotshield.swing_plr", SwingSoundOthers = "mwc_ghosts_riotshield.swing",
    HitSound = "mwc_ghosts_riotshield.impact_plr", MissSound = "mwc_ghosts_riotshield.other_plr"
}
SWEP.IW4RiotShield = {
    Center = Vector(-3.2584, 2.3442, -3.2774),
    Angles = Angle(-8.7681, 69.5371, 7.9655),
    Extents = Vector(3.8511, 14.2683, 24.2887),
    BlastProtection = {{0.966, 0.95}, {0.866, 0.8}, {0.5, 0.55}, {0, 0.15}}
}
SWEP.Firemodes = {
    {Name = "Semi Auto", OnSet = function(self) self.Primary.Automatic = false return "Firemode_Semi" end}
}

SWEP.Projectile = {Class = "mwc_bullet", Speed = 12205, Gravity = 8, Penetrate = true}
SWEP.IWSpread = {Stand = {3, 6}, Ducked = {2.5, 5}, Prone = {2, 4},
    DecayRate = 4, FireAdd = 1, TurnAdd = 0, MoveAdd = 4.5, DuckedDecay = 1, ProneDecay = 1, Ads = 0}
SWEP.AdsMoveSpeedMultiplier = 1
SWEP.Cone = {Hip = 0.7, Ads = 0, Increase = 0.012, AdsMultiplier = 0, Max = 1.4, DecaySpeed = 0.8}
SWEP.Recoil = {
    ViewKick = {
        Hip = {Pitch = {15, 35}, Yaw = {25, -25}, CenterSpeed = 750},
        Ads = {Pitch = {15, 35}, Yaw = {25, -25}, CenterSpeed = 750}
    },
    GunKick = {
        Hip = {Pitch = {-30, -35}, Yaw = {-2, 18}, Accel = 1000, SpeedMax = 1200, SpeedDecay = 100, StaticDecay = 2},
        Ads = {Pitch = {0, 0}, Yaw = {0, 0}, Accel = 0, SpeedMax = 2000, SpeedDecay = 25, StaticDecay = 50,
            ReducedKick = {Bullets = 0, Percent = 0}},
        MaxPitch = 10, MaxYaw = 25
    },
    Shake = 0.5, AdsShakeMultiplier = 0.5
}
SWEP.Bullet = {
    Damage = {0, 0}, DropOffStartRange = 1 * 0.0254, EffectiveRange = (1 - 1) * 0.0254,
    Range = 200, Tracer = true, NumBullets = 1, PhysicsMultiplier = 1,
    HeadshotMultiplier = 1.2 / 2,
    Penetration = {DamageMultiplier = 1, MaxCount = 0, Thickness = 0}
}
SWEP.ParticleEffects = {
    MuzzleFlash = "mwb_muzzle_ar_0", MuzzleFlash_Suppressed = "mwb_suppressor_0",
    Ejection = "mwb_shell_eject", Overheating = "AC_muzzle_pistol_smoke_barrel"
}
SWEP.Shell = "mwc_shelleject_556"

SWEP.Zoom = {
    CanHoldBreath = false, IdleSway = 1, FovMultiplier = 65 / 65,
    ViewModelFovMultiplier = 1, BreathingMultiplier = 1, MovementMultiplier = 1,
    AdsZoomInFrac = 0.42, AdsZoomOutFrac = 0.08,
    AdsViewBobMult = 0.25,
    Blur = {EyeFocusDistance = 10}
}
SWEP.ViewModelOffsets = {
    Aim = {Angles = Angle(0, 0, 0), Pos = Vector(0, 0, 0)},
    Idle = {Angles = Angle(0, 0, 0), Pos = Vector(0, 0, 0)}
}
SWEP.WorldModelOffsets = {Bone = "ValveBiped.Bip01_L_Hand", Angles = Angle(0, 0, 0), Pos = Vector(0, 0, 0)}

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
    CrouchFactor = 0.8, ProneFactor = 0.6, AdsLerp = {Start = 0, Time = 0}
}
SWEP.IWSway = {
    Hip = {MaxAngle = 20, LerpSpeed = 4, PitchScale = -1, YawScale = -1, HorizScale = 0.3, VertScale = 0.1},
    Ads = {MaxAngle = 6, LerpSpeed = 6, PitchScale = 0.1, YawScale = 0.1, HorizScale = 0.25, VertScale = 0.25}
}
SWEP.ClassicSprintLoop = true
SWEP.DisableTacStance = true

local function BaseClass()
    return weapons.GetStored("mwc_base")
end

require("mwc_ghosts_attachments")
mwc_ghosts_attachments.ConfigureWeapon(SWEP, "iw6", "shield", {
    Families = {rshieldspikes = true, rshieldradar = true, rshieldscrambler = true},
    Mounts = {}
})

if CLIENT then
    local icon = Material("mwc/icons/ghosts_riotshield/weapon")
    SWEP.WepSelectIcon = surface.GetTextureID("mwc/icons/ghosts_riotshield/weapon")
    killicon.Add("mwc_iw6_riotshield", "mwc/icons/ghosts_riotshield/kill", Color(255, 80, 0, 255))

    function SWEP:DrawWeaponSelection(x, y, width, height, alpha)
        local w = math.min(width - 12, (height - 12) * 2)
        surface.SetMaterial(icon)
        surface.SetDrawColor(255, 255, 255, alpha)
        surface.DrawTexturedRect(x + (width - w) * 0.5, y + (height - w * 0.5) * 0.5, w, w * 0.5)
    end
end
