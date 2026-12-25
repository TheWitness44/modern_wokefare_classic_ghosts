AddCSLuaFile()
include("animations.lua")
include("ads_motion.lua")
include("customization.lua")

SWEP.Base = "mwc_base"
SWEP.PrintName = "Honey Badger"
SWEP.Category = "Classic CoD"
SWEP.SubCategory = "Carbines"
SWEP.IWTracer = "iw6/assaultrifle"
SWEP.Spawnable = true
SWEP.AdminSpawnable = true
SWEP.Slot = 2
SWEP.HoldType = "Rifle"
SWEP.UseHands = true
SWEP.VModel = Model("models/weapons/mwc/c_ghosts_honeybadger.mdl")
SWEP.WorldModel = Model("models/weapons/mwc/w_ghosts_honeybadger.mdl")

SWEP.Trigger = {Time = 0}
SWEP.Primary.Sound = Sound("mwc_ghosts_honeybadger.fire")
SWEP.Primary.TrailingSound = Sound("mwc_ghosts_honeybadger.mechanical")
SWEP.DryFire = {Game = "iw6", Kind = "pistol"}
SWEP.Primary.Ammo = "ar2"
SWEP.Primary.ClipSize = 30
SWEP.Primary.DefaultClip = SWEP.Primary.ClipSize * 4
SWEP.Primary.MaxAmmo = 180
SWEP.Primary.Automatic = true
SWEP.Primary.BurstRounds = 1
SWEP.Primary.BurstDelay = 0
SWEP.Primary.RPM = 60000 / 75
SWEP.CanChamberRound = false
SWEP.CanDisableAimReload = false
SWEP.ReloadRechambers = false
SWEP.Firemodes = {
    {Name = "Full Auto", OnSet = function(self)
        self.Primary.Automatic = true
        self.Primary.BurstRounds = 1
        return "Firemode_Auto"
    end}
}

SWEP.Projectile = {Class = "mwc_bullet", Speed = 12205, Gravity = 8, Penetrate = true}
SWEP.IWSpread = {Stand = {3.5, 7}, Ducked = {3, 6}, Prone = {2.5, 5},
    DecayRate = 4, FireAdd = 0.6, TurnAdd = 0, MoveAdd = 5, DuckedDecay = 1.05, ProneDecay = 1.1,
    Ads = 0}
SWEP.AdsMoveSpeedMultiplier = 1
SWEP.Cone = {Hip = 0.7, Ads = 0, Increase = 0.012, AdsMultiplier = 0, Max = 1.4, DecaySpeed = 0.8}
SWEP.Recoil = {
    ViewKick = {
        Hip = {Pitch = {-30, 50}, Yaw = {40, -40}, CenterSpeed = 1500},
        Ads = {Pitch = {-58, 63}, Yaw = {58, -58}, CenterSpeed = 1600}
    },
    GunKick = {
        Hip = {Pitch = {5, -15}, Yaw = {5, -5}, Accel = 800, SpeedMax = 2000, SpeedDecay = 16, StaticDecay = 20},
        Ads = {
            Pitch = {-40, 0}, Yaw = {0, -35}, Accel = 650, SpeedMax = 2000, SpeedDecay = 32, StaticDecay = 40,
            ReducedKick = {Bullets = 1, Percent = 70}
        },
        MaxPitch = 8, MaxYaw = 25
    },
    Shake = 0.5, AdsShakeMultiplier = 0.5
}
SWEP.Bullet = {
    Damage = {42, 20}, DropOffStartRange = 750 * 0.0254, EffectiveRange = (1300 - 750) * 0.0254,
    Range = 200, Tracer = true, NumBullets = 1, PhysicsMultiplier = 1,
    HeadshotMultiplier = 1.2 / 2,
    Penetration = {DamageMultiplier = 1, MaxCount = 2, Thickness = 16}
}
SWEP.ParticleEffects = {
    MuzzleFlash = "mwb_suppressor_0", MuzzleFlash_Suppressed = "mwb_suppressor_0",
    Ejection = "mwb_shell_eject", Overheating = "AC_muzzle_pistol_smoke_barrel"
}
SWEP.GhostsMuzzleFX = {Class = "ar", ViewAttachment = "muzzle", WorldAttachment = "muzzle", Suppressed = true}
SWEP.BarrelSmoke = {
    Particle = "AC_muzzle_minigun_smoke_barrel", Attachment = "muzzle",
    ShotTemperatureIncrease = 8, TemperatureThreshold = 100, TemperatureCooldown = 65
}
SWEP.Shell = "mwc_shelleject_556"
SWEP.ShellEject = {View = "iw6:vfx/gameplay/shell_eject/ar/vfx_se_ar_view", World = "iw6:vfx/gameplay/shell_eject/ar/vfx_se_ar_world"}

SWEP.Zoom = {
    CanHoldBreath = false, IdleSway = 1, FovMultiplier = 50 / 65,
    ViewModelFovMultiplier = 1, BreathingMultiplier = 1, MovementMultiplier = 1,
    AdsZoomInFrac = 0.5, AdsZoomOutFrac = 0.4,
    Blur = {EyeFocusDistance = 10}
}
SWEP.ViewModelOffsets = {
    Aim = {Angles = Angle(0, 0, 0), Pos = Vector(-3.049, -4.5529, 0.5406)},
    Idle = {Angles = Angle(0, 0, 0), Pos = Vector(0, 0, 0)}
}
SWEP.WorldModelOffsets = {
    Bone = "ValveBiped.Bip01_R_Hand", Angles = Angle(0, 0, 0), Pos = Vector(0, 0, 0)
}

SWEP.UniversalSightMounts = {
    att_iw4_thermal = {Bone = "tag_thermal_scope", Position = Vector(0, 1.0313, 0.3579),
        AimPos = Vector(0, -1.29322, 0.3313)},
    att_ghosts_reflex = {Bone = "tag_red_dot", Position = Vector(0, 0.03, 0),
        AimPos = Vector(-0.00115, 0.07709, -0.13368)},
    att_ghosts_eotech = {Bone = "tag_eotech", Position = Vector(), AimPos = Vector(-0.00115, 2.23764, -0.15666)},
    att_ghosts_acog = {Bone = "tag_acog_2", Position = Vector(0, 0.455, 0),
        AimPos = Vector(-0.00115, 3.28036, 0.06406)},
    att_ghosts_thermal_hybrid = {Bone = "tag_thermal_scope", Position = Vector(),
        AimPos = Vector(-0.00115, 2.02759, 0.07097)},
    att_iw5_reddot = {Bone = "tag_red_dot", Position = Vector(0, 0.055, 0.21187),
        AimPos = Vector(-0.0012, 0.74055, 0.20964), ReticleOffset = Vector(0.7613, -0.0001, 1.0757)},
    att_iw4_reddot = {Bone = "tag_red_dot", Position = Vector(0, 0.055, 0.09125),
        AimPos = Vector(0, -1.83954, 0.32823), ReticleOffset = Vector(1.3433, 0, 1.0757)}
}
local IRON_AIM_PITCH = -0.3497

SWEP.ProceduralMoveBob = true
SWEP.ProceduralIdleSway = true
SWEP.IdleSwayScale = 1
SWEP.IWMotion = {
    StandMove = {0, 0, -0.5}, StandRot = {0, 0, 0},
    StrafeMove = {0, 0.5, 0}, StrafeRot = {0, 0, 5},
    DuckedOfs = {0, 0.8, 0}, DuckedMove = {-0.5, 0, 0}, DuckedRot = {0, 0, 0},
    ProneOfs = {-2, 1.5, 0}, ProneMove = {-160, 3, -120}, ProneRot = {0, 300, -300},
    PosMoveRate = 6, PosProneMoveRate = 0, PosRotRate = 6, PosProneRotRate = 0,
    StandMoveMinSpeed = 0, DuckedMoveMinSpeed = 0, ProneMoveMinSpeed = 0,
    AdsAimPitch = 0
}
SWEP.IWIdle = {
    Hip = {Amount = 15, Speed = 5}, Ads = {Amount = 34, Speed = 3},
    CrouchFactor = 1, ProneFactor = 0.4, AdsLerp = {Start = 0.25, Time = 4}
}
SWEP.IWSway = {
    Hip = {MaxAngle = 15, LerpSpeed = 4, PitchScale = -1, YawScale = -1, HorizScale = 0.3, VertScale = 0.1},
    Ads = {MaxAngle = 1.25, LerpSpeed = 8, PitchScale = 0.1, YawScale = 0.1, HorizScale = 0.14, VertScale = 0.25}
}
SWEP.ClassicSprintLoop = true
SWEP.DisableTacStance = true

local function BaseClass()
    return weapons.GetStored("mwc_base")
end

function SWEP:GetTranslatedAnimIndex(index)
    index = BaseClass().GetTranslatedAnimIndex(self, index)
    if self:GetAimDelta() > 0.5 and (index == "Fire" or index == "Fire_Last") then
        return "Fire_Ads"
    end
    return index
end

function SWEP:GetIdleAnimation()
    if self:HasFlag("Sprinting") then
        return self:HasFlag("SuperSprint") and "Super_Sprint_Loop" or "Sprint_Loop"
    end
    return self:HasFlag("UsingUnderbarrel") and "Underbarrel_Idle" or "Idle"
end

local function showSight(self, sight)
    self:DoBodygroup("irons", sight.Reticle and 1 or 0)
    if not sight.Reticle then
        self.ViewModelOffsets.Aim.Angles = Angle(IRON_AIM_PITCH, 0, 0)
    end
end

function SWEP:PostAttachment(attachment)
    if attachment.Slot == 1 then showSight(self, attachment) end
    if attachment.ReticleHybrid and not attachment.HybridOffset and self.UniversalSightMounts[attachment.ClassName] then
        attachment.HybridAimPos, attachment.HybridAimAng = attachment.AimPos, Angle()
    end
end

require("mwc_ghosts_attachments")
mwc_ghosts_attachments.ConfigureWeapon(SWEP, "iw6", "ar", {
    Families = {reflex = true, eotech = true, acog = true, thermal = true, xmags = true, fmj = true,
        firetypesingle = true, firetypeburst = true, grip = true},
    Mounts = {grip = {Bone = "tag_folding_grip", Position = Vector(), Angles = Angle()}}
})
table.insert(SWEP.Customization, {"att_ghosts_scope_lens", "att_ghosts_variable_lens"})
mwc_ghosts_attachments.AddDerivedOptics(SWEP, "att_ghosts_reflex",
    {"att_iw7_reflex", "att_iw7_elo", "att_iw7_phase", "att_iw7_scout", "att_iw7_thermal", "att_iw4_acog",
        "att_iw4_eotech"},
    {att_iw7_reflex = 1.0, att_iw7_elo = 0.765, att_iw7_phase = 0.71, att_iw7_scout = 0.905, att_iw7_thermal = 0.345,
        att_iw4_acog = 1.285})

if CLIENT then
    local icon = Material("mwc/icons/ghosts_honeybadger/weapon")
    SWEP.WepSelectIcon = surface.GetTextureID("mwc/icons/ghosts_honeybadger/weapon")
    killicon.Add("mwc_iw6_honeybadger", "mwc/icons/ghosts_honeybadger/kill", Color(255, 80, 0, 255))

    local ICON_U0, ICON_V0, ICON_U1, ICON_V1 = 9 / 512, 1 / 256, 503 / 512, 252 / 256
    local ICON_ASPECT = 494 / 251

    function SWEP:DrawWeaponSelection(x, y, width, height, alpha)
        local w = math.min(width - 12, (height - 12) * ICON_ASPECT)
        local h = w / ICON_ASPECT
        surface.SetMaterial(icon)
        surface.SetDrawColor(255, 255, 255, alpha)
        surface.DrawTexturedRectUV(x + (width - w) * 0.5, y + (height - h) * 0.5, w, h,
            ICON_U0, ICON_V0, ICON_U1, ICON_V1)
    end
end
