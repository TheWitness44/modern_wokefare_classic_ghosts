AddCSLuaFile()
include("animations.lua")
include("ads_motion.lua")
include("customization.lua")
AddCSLuaFile("mwc_iw4/gun.lua")
include("mwc_iw4/gun.lua")

SWEP.Base = "mwc_base"
SWEP.PrintName = "UTS-15"
SWEP.Category = "Classic CoD"
SWEP.SubCategory = "Shotguns"
SWEP.GhostsCrosshair = "shotgun"
SWEP.IWTracer = "iw6/sniper"
SWEP.Spawnable = true
SWEP.AdminSpawnable = true
SWEP.Slot = 2
SWEP.HoldType = "Shotgun"
SWEP.UseHands = true
SWEP.VModel = Model("models/weapons/mwc/c_iw6_uts15.mdl")
SWEP.WorldModel = Model("models/weapons/mwc/w_iw6_uts15.mdl")

SWEP.Trigger = {Time = 0}
SWEP.Primary.Sound = Sound("mwc_ghosts_uts15.fire")
SWEP.Primary.TrailingSound = Sound("mwc_ghosts_uts15.mechanical")
SWEP.SuppressedSound = Sound("mwc_ghosts_attachment.silenced_shotgun")
SWEP.DryFire = {Game = "iw6", Kind = "rifle"}
SWEP.Primary.Ammo = "buckshot"
SWEP.Primary.ClipSize = 14
SWEP.Primary.DefaultClip = 42
SWEP.Primary.MaxAmmo = 84
SWEP.Primary.Automatic = false
SWEP.Primary.BurstRounds = 1
SWEP.Primary.BurstDelay = 0
SWEP.Primary.RPM = 60 / (0.333 + 0.37)
SWEP.CanChamberRound = false
SWEP.CanDisableAimReload = false
SWEP.ReloadRechambers = false
SWEP.EmptyReloadRechambers = true

function SWEP:GetPrimaryDelay()
    return math.max(1 / 60, weapons.GetStored("mwc_base").GetPrimaryDelay(self) - self:GetAnimLength("Rechamber"))
end
SWEP.Firemodes = {
    {Name = "Pump-Action", OnSet = function(self) self.Primary.Automatic = false return "Firemode_Semi" end}
}

SWEP.Projectile = {Class = "mwc_bullet", Speed = 15551, Gravity = 8, Penetrate = true}
SWEP.IWSpread = {Stand = {8, 9}, Ducked = {8, 9}, Prone = {8, 9},
    DecayRate = 5, FireAdd = 0.6, TurnAdd = 0, MoveAdd = 0, DuckedDecay = 1, ProneDecay = 1, Ads = 4}
SWEP.AdsMoveSpeedMultiplier = 1
SWEP.Cone = {Hip = 0.7, Ads = 0.8, Increase = 0.012, AdsMultiplier = 0, Max = 1.4, DecaySpeed = 0.8}
SWEP.Recoil = {
    ViewKick = {
        Hip = {Pitch = {90, 100}, Yaw = {-85, -50}, MagMin = 40, CenterSpeed = 1050},
        Ads = {Pitch = {90, 100}, Yaw = {-85, -50}, MagMin = 40, CenterSpeed = 1050}
    },
    GunKick = {
        Hip = {Pitch = {50, 60}, Yaw = {-30, 30}, Accel = 1000, SpeedMax = 1200, SpeedDecay = 100, StaticDecay = 2},
        Ads = {Pitch = {35, 45}, Yaw = {-25, 25}, Accel = 260, SpeedMax = 600, SpeedDecay = 50, StaticDecay = 10,
            ReducedKick = {Bullets = 0, Percent = 100}},
        MaxPitch = 10, MaxYaw = 25
    },
    Shake = 0.5, AdsShakeMultiplier = 0.5
}
SWEP.Bullet = {
    Damage = {400, 160}, DropOffStartRange = 200 * 0.0254, EffectiveRange = (500 - 200) * 0.0254,
    Range = 200, Tracer = true, NumBullets = 8, PhysicsMultiplier = 1,
    HeadshotMultiplier = 1 / 2,
    Penetration = {DamageMultiplier = 1, MaxCount = 1, Thickness = 12}
}
SWEP.GhostsRelativeLocationDamage = {
    [HITGROUP_GENERIC] = 1, [HITGROUP_HEAD] = 1,
    [HITGROUP_CHEST] = 1, [HITGROUP_STOMACH] = 1,
    [HITGROUP_LEFTARM] = 1, [HITGROUP_RIGHTARM] = 1,
    [HITGROUP_LEFTLEG] = 1, [HITGROUP_RIGHTLEG] = 1
}
SWEP.ParticleEffects = {
    MuzzleFlash = "mwb_muzzle_ar_0", MuzzleFlash_Suppressed = "mwb_suppressor_0",
    Ejection = "mwb_shell_eject", Overheating = "AC_muzzle_pistol_smoke_barrel"
}
SWEP.GhostsMuzzleFX = {Class = "snp", ViewAttachment = "muzzle", WorldAttachment = "muzzle"}
SWEP.Shell = "mwc_shelleject_12g"
SWEP.ShellEject = {View = "iw6:fx/shellejects/shotgun_view", World = "iw6:fx/shellejects/shotgun"}

SWEP.Zoom = {
    CanHoldBreath = false, IdleSway = 1, FovMultiplier = 55 / 65,
    ViewModelFovMultiplier = 1, BreathingMultiplier = 1, MovementMultiplier = 1,
    AdsZoomInFrac = 0.5, AdsZoomOutFrac = 0.4,
    AdsViewBobMult = 0.25,
    Blur = {EyeFocusDistance = 10}
}
SWEP.ViewModelOffsets = {
    Aim = {Angles = Angle(-0.4022, 0, 0), Pos = Vector(-3.3665, -6.3255, -0.8319)},
    Idle = {Angles = Angle(0, 0, 0), Pos = Vector(0, 0, 0)}
}
SWEP.WorldModelOffsets = {Bone = "ValveBiped.Bip01_R_Hand", Angles = Angle(0, 0, 0), Pos = Vector(0, 0, 0)}

SWEP.UniversalSightMounts = {
    att_ghosts_reflex = {Bone = "tag_red_dot", Position = Vector(), AimPos = Vector(0.0065, 2.363, 0.6104), AimAng = Angle(0.4022, 0, 0)},
    att_ghosts_eotech = {Bone = "tag_eotech", Position = Vector(), AimPos = Vector(0.0047, 2.7889, 0.5619), AimAng = Angle(0.4022, 0, 0)},
    att_ghosts_acog = {Bone = "tag_eotech", Position = Vector(0, 0, -0.256), AimPos = Vector(0.0047, 3.7189, 0.7226), AimAng = Angle(0.4022, 0, 0)},
    att_ghosts_vmr = {Bone = "tag_eotech", Position = Vector(0, 0.4, -0.333), AimPos = Vector(0.0047, 0.9589, 0.3713), AimAng = Angle(0.4022, 0, 0)},
    att_ghosts_tracker = {Bone = "tag_eotech", Position = Vector(0, 0.1, -0.394), AimPos = Vector(0.0047, 0.1589, 0.4616), AimAng = Angle(0.4022, 0, 0)}
}

SWEP.ProceduralMoveBob = true
SWEP.ProceduralIdleSway = true
SWEP.IdleSwayScale = 1
SWEP.IWMotion = {
    StandMove = {0, 0, -0.5}, StandRot = {0, 0, 0},
    StrafeMove = {0, 0.5, 0}, StrafeRot = {0, 0, 5},
    DuckedOfs = {0, 0.8, 0}, DuckedMove = {-0.5, 0, 0}, DuckedRot = {0, 0, 0},
    ProneOfs = {-0.5, 2, 0.8}, ProneMove = {-100, 3, -105}, ProneRot = {0, 220, -300},
    PosMoveRate = 6, PosProneMoveRate = 0, PosRotRate = 6, PosProneRotRate = 0,
    StandMoveMinSpeed = 0, DuckedMoveMinSpeed = 0, ProneMoveMinSpeed = 0,
    AdsAimPitch = -0.1
}
SWEP.IWIdle = {
    Hip = {Amount = 15, Speed = 5}, Ads = {Amount = 25, Speed = 3},
    CrouchFactor = 0.8, ProneFactor = 0.4, AdsLerp = {Start = 0.25, Time = 3}
}
SWEP.IWSway = {
    Hip = {MaxAngle = 20, LerpSpeed = 4, PitchScale = -1, YawScale = -1, HorizScale = 0.3, VertScale = 0.1},
    Ads = {MaxAngle = 0.8, LerpSpeed = 8, PitchScale = 0.1, YawScale = 0.1, HorizScale = 0.2, VertScale = 0.25}
}
SWEP.ClassicSprintLoop = true
SWEP.DisableTacStance = true

local function BaseClass()
    return weapons.GetStored("mwc_base")
end

function SWEP:PostAttachment(attachment)
    if attachment.Slot == 1 then self:DoBodygroup("irons", attachment.Reticle and 1 or 0) end
    if attachment.ReticleHybrid and not attachment.HybridOffset and self.UniversalSightMounts and self.UniversalSightMounts[attachment.ClassName] then
        attachment.HybridAimPos, attachment.HybridAimAng = attachment.AimPos, attachment.AimAng
    end
end

require("mwc_ghosts_attachments")
mwc_ghosts_attachments.ConfigureWeapon(SWEP, "iw6", "shotgun", {
    Families = {grip = true, silencer = true, barrelrange = true, reflex = true, eotech = true, acog = true, hybrid = true, tracker = true, ammoslug = true, xmags = true},
    Mounts = {muzzle = {Bone = "tag_silencer", Position = Vector(), Angles = Angle()}, grip = {Bone = "tag_folding_grip", Position = Vector(), Angles = Angle()}},
    Variants = {ammoslug = "ammoslugpump"}
})
mwc_ghosts_attachments.AddDerivedOptics(SWEP, "att_ghosts_reflex", {"att_iw7_reflex", "att_iw7_elo", "att_iw4_eotech"})

if CLIENT then
    local icon = Material("mwc/icons/ghosts_uts15/weapon")
    SWEP.WepSelectIcon = surface.GetTextureID("mwc/icons/ghosts_uts15/weapon")
    killicon.Add("mwc_iw6_uts15", "mwc/icons/ghosts_uts15/kill", Color(255, 80, 0, 255))

    function SWEP:DrawWeaponSelection(x, y, width, height, alpha)
        local w = math.min(width - 12, (height - 12) * 2)
        surface.SetMaterial(icon)
        surface.SetDrawColor(255, 255, 255, alpha)
        surface.DrawTexturedRect(x + (width - w) * 0.5, y + (height - w * 0.5) * 0.5, w, w * 0.5)
    end
end
