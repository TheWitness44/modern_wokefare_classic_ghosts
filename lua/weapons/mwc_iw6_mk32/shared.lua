AddCSLuaFile()
include("animations.lua")
include("ads_motion.lua")
include("customization.lua")
AddCSLuaFile("mwc_iw4/gun.lua")
include("mwc_iw4/gun.lua")
AddCSLuaFile("mwc_iw4/launcher.lua")
include("mwc_iw4/launcher.lua")

SWEP.Base = "mwc_base"
SWEP.PrintName = "MK32"
SWEP.Category = "Classic CoD"
SWEP.SubCategory = "Launchers"
SWEP.IWTracer = "iw6/assaultrifle"
SWEP.Spawnable = true
SWEP.AdminSpawnable = true
SWEP.Slot = 4
SWEP.HoldType = "Rifle"
SWEP.UseHands = true
SWEP.VModel = Model("models/weapons/mwc/c_iw6_mk32.mdl")
SWEP.WorldModel = Model("models/weapons/mwc/w_iw6_mk32.mdl")
SWEP.IW4AnimType = "autorifle"
SWEP.IW4WeaponClass = "grenade"

SWEP.Trigger = {Time = 0}
SWEP.Primary.Sound = Sound("mwc_ghosts_mk32.fire")
SWEP.Primary.TrailingSound = Sound("mwc_ghosts_mk32.mechanical")
SWEP.DryFire = {Game = "iw6", Kind = "smg"}
SWEP.Primary.Ammo = "SMG1_Grenade"
SWEP.Primary.ClipSize = 6
SWEP.Primary.DefaultClip = SWEP.Primary.ClipSize * 2
SWEP.Primary.MaxAmmo = 6
SWEP.Primary.Automatic = false
SWEP.Primary.BurstRounds = 2
SWEP.Primary.BurstDelay = 0.8
SWEP.Primary.RPM = 60000 / 200
SWEP.CanChamberRound = false
SWEP.CanDisableAimReload = false
SWEP.ReloadRechambers = false
SWEP.Firemodes = {
    {Name = "2-Round Burst", OnSet = function(self) self.Primary.Automatic = false return "Firemode_Semi" end}
}

SWEP.Projectile = {Class = "mwc_ghosts_mk32_semtex", Speed = 2400, ArmTime = 0}
SWEP.IW4FlashEffect = {View = "muzzleflashes/m203_flshview", World = "muzzleflashes/m203_flshview"}
SWEP.IWSpread = {Stand = {5, 6}, Ducked = {3.5, 6}, Prone = {2, 6},
    DecayRate = 2.5, FireAdd = 0.4, TurnAdd = 0, MoveAdd = 2.3, DuckedDecay = 1.375, ProneDecay = 1.6, Ads = 1.7}
SWEP.AdsMoveSpeedMultiplier = 1
SWEP.Cone = {Hip = 0.7, Ads = 0.34, Increase = 0.012, AdsMultiplier = 0, Max = 1.4, DecaySpeed = 0.8}
SWEP.Recoil = {
    ViewKick = {
        Hip = {Pitch = {90, 110}, Yaw = {30, -60}, CenterSpeed = 850},
        Ads = {Pitch = {90, 110}, Yaw = {30, -60}, CenterSpeed = 850}
    },
    GunKick = {
        Hip = {Pitch = {65, 75}, Yaw = {-15, -15}, Accel = 250, SpeedMax = 500, SpeedDecay = 15, StaticDecay = 1},
        Ads = {Pitch = {65, 75}, Yaw = {-15, 15}, Accel = 250, SpeedMax = 1000, SpeedDecay = 10, StaticDecay = 1,
            ReducedKick = {Bullets = 0, Percent = 0}},
        MaxPitch = 10, MaxYaw = 25
    },
    Shake = 0.5, AdsShakeMultiplier = 0.5
}
SWEP.Bullet = {
    Damage = {120, 120}, DropOffStartRange = 15000 * 0.0254, EffectiveRange = (16000 - 15000) * 0.0254,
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
    CanHoldBreath = false, IdleSway = 1, FovMultiplier = 55 / 65,
    ViewModelFovMultiplier = 1, BreathingMultiplier = 1, MovementMultiplier = 1,
    AdsZoomInFrac = 0.5, AdsZoomOutFrac = 0.1,
    Blur = {EyeFocusDistance = 10}
}
SWEP.ViewModelOffsets = {
    Aim = {Angles = Angle(-8.7349, 1.4519, 1.6122), Pos = Vector(0.1901, -3.4879, -1.8196)},
    Idle = {Angles = Angle(0, 0, 0), Pos = Vector(0, 0, 0)}
}
SWEP.WorldModelOffsets = {Bone = "ValveBiped.Bip01_R_Hand", Angles = Angle(0, 0, 0), Pos = Vector(0, 0, 0)}

SWEP.UniversalSightMounts = {
    att_ghosts_eotech = {Bone = "tag_eotech", Position = Vector(0, 1.15, -1.1807), AimPos = Vector(-3.4654, -1.2427, 1.5368), AimAng = Angle(8.7349, -1.4519, -1.6122)},
    att_ghosts_vmr = {Bone = "tag_eotech", Position = Vector(0, 0.7, -1.514), AimPos = Vector(-3.4654, -2.2227, 1.3465), AimAng = Angle(8.7349, -1.4519, -1.6122)}
}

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

function SWEP:TrySetTask(name, ...)
    if name == "Reload" and self:Clip1() > 0 then return false end
    return BaseClass().TrySetTask(self, name, ...)
end

function SWEP:PostAttachment(attachment)
    if attachment.ReticleHybrid and not attachment.HybridOffset and self.UniversalSightMounts and self.UniversalSightMounts[attachment.ClassName] then
        local offset = attachment.HybridOffset
        attachment.HybridAimPos = offset and (attachment.AimPos + offset.Pos) or attachment.AimPos
        attachment.HybridAimAng = offset and (attachment.AimAng + offset.Angles) or attachment.AimAng
    end
end

require("mwc_ghosts_attachments")
mwc_ghosts_attachments.ConfigureWeapon(SWEP, "iw6", "launcher", {
    Families = {eotech = true, reflex = true, acog = true, thermal = true, hybrid = true},
    Mounts = {}
})
table.insert(SWEP.Customization, {"att_ghosts_mk32_ammo", "att_ghosts_mk32_he"})
mwc_ghosts_attachments.AddDerivedOptics(SWEP, "att_ghosts_eotech", {"att_ghosts_reflex", "att_ghosts_acog", "att_ghosts_thermal_hybrid", "att_ghosts_vmr", "att_iw4_eotech", "att_iw4_acog", "att_iw4_thermal", "att_iw7_reflex", "att_iw7_elo", "att_iw7_phase", "att_iw7_scout", "att_iw7_thermal"})

if CLIENT then
    local icon = Material("mwc/icons/ghosts_mk32/weapon")
    SWEP.WepSelectIcon = surface.GetTextureID("mwc/icons/ghosts_mk32/weapon")
    killicon.Add("mwc_iw6_mk32", "mwc/icons/ghosts_mk32/kill", Color(255, 80, 0, 255))

    function SWEP:DrawWeaponSelection(x, y, width, height, alpha)
        local w = math.min(width - 12, (height - 12) * 2)
        surface.SetMaterial(icon)
        surface.SetDrawColor(255, 255, 255, alpha)
        surface.DrawTexturedRect(x + (width - w) * 0.5, y + (height - w * 0.5) * 0.5, w, w * 0.5)
    end
end
