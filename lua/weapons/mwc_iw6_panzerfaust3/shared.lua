AddCSLuaFile()
include("animations.lua")
include("ads_motion.lua")
include("customization.lua")
AddCSLuaFile("mwc_iw4/gun.lua")
include("mwc_iw4/gun.lua")
AddCSLuaFile("mwc_iw4/launcher.lua")
include("mwc_iw4/launcher.lua")

SWEP.Base = "mwc_base"
SWEP.PrintName = "Panzerfaust 3"
SWEP.Category = "Classic CoD"
SWEP.SubCategory = "Launchers"
SWEP.IWTracer = "iw6/assaultrifle"
SWEP.Spawnable = true
SWEP.AdminSpawnable = true
SWEP.Slot = 4
SWEP.HoldType = "RPG"
SWEP.UseHands = true
SWEP.VModel = Model("models/weapons/mwc/c_iw6_panzerfaust3.mdl")
SWEP.WorldModel = Model("models/weapons/mwc/w_iw6_panzerfaust3.mdl")
SWEP.IW4AnimType = "rocketlauncher"
SWEP.IW4WeaponClass = "rocketlauncher"

SWEP.Trigger = {Time = 0}
SWEP.Primary.Sound = Sound("mwc_ghosts_panzerfaust3.fire")
SWEP.Primary.TrailingSound = Sound("mwc_ghosts_panzerfaust3.mechanical")
SWEP.DryFire = {Game = "iw6", Kind = "smg"}
SWEP.Primary.Ammo = "RPG_Round"
SWEP.Primary.ClipSize = 1
SWEP.Primary.DefaultClip = SWEP.Primary.ClipSize * 2
SWEP.Primary.MaxAmmo = 2
SWEP.Primary.Automatic = false
SWEP.Primary.BurstRounds = 1
SWEP.Primary.BurstDelay = 0
SWEP.Primary.RPM = 60000 / 500
SWEP.CanChamberRound = false
SWEP.CanDisableAimReload = false
SWEP.ReloadRechambers = false
SWEP.Firemodes = {
    {Name = "Single-Shot", OnSet = function(self) self.Primary.Automatic = false return "Firemode_Semi" end}
}

SWEP.Projectile = {Class = "mwc_iw4_missile"}
SWEP.IW4Missile = {
    Model = Model("models/weapons/mwc/projectile_at4.mdl"),
    Speed = 1600, Lifetime = 5, Guidance = "none",
    MaxSteeringAccel = 0, IgnitionDelay = 0,
    DestabilizationRateTime = 0, DestabilizationCurvatureMax = 0, DestabilizeDistance = 0,
    ImpactDamage = 1000, HeadshotMultiplier = 2,
    InnerDamage = 135, OuterDamage = 49, Radius = 256, ActivateDist = 0,
    LoopSound = "weap_rpg_loop", TrailEffect = "smoke/smoke_geotrail_rpg"
}
SWEP.IW4FlashEffect = {View = "muzzleflashes/at4_flash", World = "muzzleflashes/at4_flash"}
SWEP.IWSpread = {Stand = {5, 6}, Ducked = {3.5, 6}, Prone = {2, 6},
    DecayRate = 2.5, FireAdd = 0.4, TurnAdd = 0, MoveAdd = 2.3, DuckedDecay = 1.375, ProneDecay = 1.6, Ads = 1.7}
SWEP.AdsMoveSpeedMultiplier = 1
SWEP.Cone = {Hip = 0.7, Ads = 0.34, Increase = 0.012, AdsMultiplier = 0, Max = 1.4, DecaySpeed = 0.8}
SWEP.Recoil = {
    ViewKick = {
        Hip = {Pitch = {100, 100}, Yaw = {-50, -80}, CenterSpeed = 1500},
        Ads = {Pitch = {20, 95}, Yaw = {-10, 30}, CenterSpeed = 2500}
    },
    GunKick = {
        Hip = {Pitch = {-5, -3}, Yaw = {-15, 15}, Accel = 250, SpeedMax = 500, SpeedDecay = 15, StaticDecay = 1},
        Ads = {Pitch = {-30, -20}, Yaw = {-17, 17}, Accel = 250, SpeedMax = 1000, SpeedDecay = 10, StaticDecay = 1,
            ReducedKick = {Bullets = 0, Percent = 0}},
        MaxPitch = 10, MaxYaw = 25
    },
    Shake = 0.5, AdsShakeMultiplier = 0.5
}
SWEP.Bullet = {
    Damage = {1000, 30}, DropOffStartRange = 15000 * 0.0254, EffectiveRange = (16000 - 15000) * 0.0254,
    Range = 200, Tracer = true, NumBullets = 1, PhysicsMultiplier = 1,
    HeadshotMultiplier = 1.2 / 2,
    Penetration = {DamageMultiplier = 1, MaxCount = 0, Thickness = 0}
}
SWEP.ParticleEffects = {
    MuzzleFlash = "", MuzzleFlash_Suppressed = "mwb_suppressor_0",
    Ejection = "mwb_shell_eject", Overheating = "AC_muzzle_pistol_smoke_barrel"
}
SWEP.Shell = "mwc_shelleject_556"

SWEP.Zoom = {
    CanHoldBreath = false, IdleSway = 1, FovMultiplier = 45 / 65,
    ViewModelFovMultiplier = 1, BreathingMultiplier = 1, MovementMultiplier = 1,
    AdsZoomInFrac = 0.5, AdsZoomOutFrac = 0.1,
    Blur = {EyeFocusDistance = 10}
}
SWEP.ViewModelOffsets = {
    Aim = {Angles = Angle(-15.4913, -13.2157, 12.1979), Pos = Vector(-3.4234, -7.9881, 1.4778)},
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

local function BaseClass()
    return weapons.GetStored("mwc_base")
end

require("mwc_ghosts_attachments")
mwc_ghosts_attachments.ConfigureWeapon(SWEP, "iw6", "launcher", {
    Families = {},
    Mounts = {}
})

if CLIENT then
    local icon = Material("mwc/icons/ghosts_panzerfaust3/weapon")
    SWEP.WepSelectIcon = surface.GetTextureID("mwc/icons/ghosts_panzerfaust3/weapon")
    killicon.Add("mwc_iw6_panzerfaust3", "mwc/icons/ghosts_panzerfaust3/kill", Color(255, 80, 0, 255))

    function SWEP:DrawWeaponSelection(x, y, width, height, alpha)
        local w = math.min(width - 12, (height - 12) * 2)
        surface.SetMaterial(icon)
        surface.SetDrawColor(255, 255, 255, alpha)
        surface.DrawTexturedRect(x + (width - w) * 0.5, y + (height - w * 0.5) * 0.5, w, w * 0.5)
    end
end
