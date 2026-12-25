AddCSLuaFile()
include("animations.lua")
include("ads_motion.lua")
include("customization.lua")

SWEP.Base = "mwc_base"
SWEP.PrintName = "IA-2"
SWEP.Category = "Classic CoD"
SWEP.SubCategory = "Marksman Rifles"
SWEP.IWTracer = "iw6/sniper"
SWEP.Spawnable = true
SWEP.AdminSpawnable = true
SWEP.Slot = 2
SWEP.HoldType = "Rifle"
SWEP.UseHands = true
SWEP.VModel = Model("models/weapons/mwc/c_ghosts_ia2.mdl")
SWEP.WorldModel = Model("models/weapons/mwc/w_ghosts_ia2.mdl")
SWEP.GripPoseParameters = {"grip_ang_offset", "grip_vert_offset"}

SWEP.Trigger = {Time = 0}
SWEP.Primary.Sound = Sound("mwc_ghosts_ia2.fire")
SWEP.Primary.TrailingSound = Sound("mwc_ghosts_ia2.mechanical")
SWEP.DryFire = {Game = "iw6", Kind = "smg"}
SWEP.Primary.Ammo = "SniperPenetratedRound"
SWEP.Primary.ClipSize = 20
SWEP.Primary.DefaultClip = SWEP.Primary.ClipSize * 4
SWEP.Primary.MaxAmmo = 108
SWEP.Primary.Automatic = false
SWEP.Primary.BurstRounds = 1
SWEP.Primary.BurstDelay = 0
SWEP.Primary.RPM = 545
SWEP.CanChamberRound = false
SWEP.CanDisableAimReload = false
SWEP.ReloadRechambers = false
SWEP.Firemodes = {
    {Name = "Semi-Automatic", OnSet = function(self)
        self.Primary.Automatic = false
        self.Primary.BurstRounds = 1
        return "Firemode_Semi"
    end}
}

SWEP.Projectile = {Class = "mwc_bullet", Speed = 30709, Gravity = 8, Penetrate = true}
SWEP.IWSpread = {Stand = {8.5, 10.5}, Ducked = {7.5, 9.5}, Prone = {6.5, 8.5},
    DecayRate = 5, FireAdd = 1, TurnAdd = 0, MoveAdd = 5, DuckedDecay = 1, ProneDecay = 1,
    Ads = 0}
SWEP.AdsMoveSpeedMultiplier = 1
SWEP.Cone = {Hip = 2.0, Ads = 0, Increase = 0.45, AdsMultiplier = 0, Max = 4}
SWEP.Recoil = {
    ViewKick = {
        Hip = {Pitch = {-30, 50}, Yaw = {40, -45}, CenterSpeed = 1400},
        Ads = {Pitch = {-20, 70}, Yaw = {55, -55}, MagMin = 20, CenterSpeed = 1200}
    },
    GunKick = {
        Hip = {Pitch = {5, -15}, Yaw = {5, -5}, Accel = 1000, SpeedMax = 1200, SpeedDecay = 100, StaticDecay = 100},
        Ads = {Pitch = {0, 0}, Yaw = {0, 0}, Accel = 600, SpeedMax = 600, SpeedDecay = 100, StaticDecay = 100},
        MaxPitch = 30, MaxYaw = 15
    },
    Shake = 0.7, AdsShakeMultiplier = 0.5
}
SWEP.Bullet = {
    Damage = {65, 49}, EffectiveRange = 100, DropOffStartRange = 55,
    Range = 250, Tracer = true, NumBullets = 1, PhysicsMultiplier = 1,
    HeadshotMultiplier = 1.56 / 2,
    Penetration = {DamageMultiplier = 1, MaxCount = 3, Thickness = 22}
}
SWEP.ParticleEffects = {
    MuzzleFlash = "mwb_muzzle_sr_0", MuzzleFlash_Suppressed = "mwb_suppressor_0",
    Ejection = "mwb_shell_eject", Overheating = "AC_muzzle_pistol_smoke_barrel"
}
SWEP.GhostsMuzzleFX = {Class = "dmr", ViewAttachment = "muzzle", WorldAttachment = "muzzle"}
SWEP.BarrelSmoke = {
    Particle = "AC_muzzle_minigun_smoke_barrel", Attachment = "muzzle",
    ShotTemperatureIncrease = 30, TemperatureThreshold = 100, TemperatureCooldown = 65
}
SWEP.Shell = "mwc_shelleject_308"
SWEP.ShellEject = {View = "iw6:vfx/gameplay/shell_eject/ar/vfx_se_ar_view", World = "iw6:vfx/gameplay/shell_eject/ar/vfx_se_ar_world"}
SWEP.Zoom = {
    CanHoldBreath = false, IdleSway = 1, FovMultiplier = 0.8,
    ViewModelFovMultiplier = 1, BreathingMultiplier = 1, MovementMultiplier = 0,
    AdsZoomInFrac = 0.5, AdsZoomOutFrac = 0.4,
    Blur = {EyeFocusDistance = 10}
}
SWEP.ViewModelOffsets = {
    Aim = {Angles = Angle(0, 0, 0), Pos = Vector(-5.13359, -4.61067, 1.86539)},
    Idle = {Angles = Angle(0, 0, 0), Pos = Vector(0, 0, 0)}
}
SWEP.WorldModelOffsets = {
    Bone = "ValveBiped.Bip01_R_Hand", Angles = Angle(0, 0, 0), Pos = Vector(0, 0, 0)
}
SWEP.UniversalSightMounts = {
    att_ghosts_cqt = {
        Bone = "tag_scope", Position = Vector(0, 0, 0),
        AimPos = Vector(0.00078, -0.20950, -1.27141),
        WorldPosition = Vector(-0.209605, -6.453045, -1.787231)
    },
    att_iw5_reddot = {
        Bone = "tag_scope", Position = Vector(0.20758, 0, -0.37),
        AimPos = Vector(0.00078, -4.09922, -0.83601),
        ReticleOffset = Vector(0.7613, -0.0001, 1.0757),
        WorldPosition = Vector(-0.002025, -6.453045, -2.157231)
    },
    att_iw4_reddot = {
        Bone = "tag_scope", Position = Vector(0.20758, 0, -0.52),
        AimPos = Vector(0.00078, -4.14662, -0.68601),
        ReticleOffset = Vector(1.3433, 0, 1.0757),
        WorldPosition = Vector(-0.002025, -6.453045, -2.307231)
    },
    att_iw4_m200_scope = {
        Bone = "tag_scope", Position = Vector(0.20758, 4.8503, 1.4366),
        AimPos = Vector(0.00078, -2.7392, -1.36114),
        WorldPosition = Vector(-0.002025, -1.602745, -0.350631)
    },
    att_iw5_mk14_scope = {
        Bone = "tag_scope", Position = Vector(0.20758, 0.42868, 1.00725),
        AimPos = Vector(0.00078, -1.3179, -0.99652),
        WorldPosition = Vector(-0.002025, -6.024365, -0.779981)
    }
}

SWEP.ProceduralMoveBob = true
SWEP.ProceduralIdleSway = true
SWEP.IdleSwayScale = 1
SWEP.IWMotion = {
    StandMove = {0, 0, -0.5}, StandRot = {0, 0, 0},
    StrafeMove = {0, 0.5, 0}, StrafeRot = {0, 0, 5},
    DuckedOfs = {0, 0.8, 0}, DuckedMove = {-0.5, 0, 0}, DuckedRot = {0, 0, 0},
    ProneOfs = {0, 1.5, -1}, ProneMove = {-55, 3, -145}, ProneRot = {0, 220, -200},
    PosMoveRate = 6, PosProneMoveRate = 0, PosRotRate = 6, PosProneRotRate = 0,
    StandMoveMinSpeed = 0, DuckedMoveMinSpeed = 0, ProneMoveMinSpeed = 0,
    AdsAimPitch = 0
}
SWEP.IWIdle = {
    Hip = {Amount = 15, Speed = 5}, Ads = {Amount = 20, Speed = 1.5},
    CrouchFactor = 1, ProneFactor = 0.4, AdsLerp = {Start = 0.25, Time = 4}
}
SWEP.IWSway = {
    Hip = {MaxAngle = 20, LerpSpeed = 4, PitchScale = -1, YawScale = -1, HorizScale = 0.3, VertScale = 0.1},
    Ads = {MaxAngle = 1.25, LerpSpeed = 8, PitchScale = 0.1, YawScale = 0.1, HorizScale = 0.14, VertScale = 0.25}
}

function SWEP:GetTranslatedAnimIndex(index)
    if self:GetAimDelta() > 0.5 then
        local sight = self:GetSight()
        local prefix = sight and sight.Optic and "Fire_Ads" or "Fire_Iron_Ads"
        if index == "Fire" then return prefix end
        if index == "Fire_Last" then return prefix .. "_Last" end
    end
    return index
end

function SWEP:GetIdleAnimation()
    if self:HasFlag("Sprinting") then
        return self:HasFlag("SuperSprint") and "Super_Sprint_Loop" or "Sprint_Loop"
    end
    return "Idle"
end

SWEP.ClassicSprintLoop = true
SWEP.DisableTacStance = true

if CLIENT then
    local icon = Material("mwc/icons/ghosts_ia2/weapon")
    SWEP.WepSelectIcon = surface.GetTextureID("mwc/icons/ghosts_ia2/weapon")
    killicon.Add("mwc_iw6_ia2", "mwc/icons/ghosts_ia2/kill", Color(255, 80, 0, 255))
    function SWEP:DrawWeaponSelection(x, y, width, height, alpha)
        local w = math.min(width - 12, (height - 12) * 2)
        local h = w * 0.5
        surface.SetMaterial(icon)
        surface.SetDrawColor(255, 255, 255, alpha)
        surface.DrawTexturedRect(x + (width - w) * 0.5, y + (height - h) * 0.5, w, h)
    end
end

require("mwc_ghosts_attachments")
mwc_ghosts_attachments.ConfigureWeapon(SWEP, "iw6", "dmr", {
    Optics = true,
    OpticRail = {Height = -0.322, Forward = {default = 0, att_ghosts_variable_zoom = 3.1}},
    Families = {barrelbored = true, firetypeburst = true, firetypeauto = true, silencer = true, barrelrange = true,
        flashsuppress = true, xmags = true, fmj = true},
    Mounts = {muzzle = {Bone = "tag_flash", Position = Vector(), Angles = Angle()}}
})
mwc_ghosts_attachments.AddSharedScopes(SWEP)
