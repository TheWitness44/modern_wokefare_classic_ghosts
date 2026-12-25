AddCSLuaFile()
include("animations.lua")
include("ads_motion.lua")
include("customization.lua")

SWEP.Base = "mwc_base"
SWEP.PrintName = "Chain SAW"
SWEP.Category = "Classic CoD"
SWEP.SubCategory = "Light Machine Guns"
SWEP.IWTracer = "iw6/lmg"
SWEP.Spawnable = true
SWEP.AdminSpawnable = true
SWEP.Slot = 2
SWEP.HoldType = "Rifle"
SWEP.UseHands = true
SWEP.VModel = Model("models/weapons/mwc/c_iw6_kac.mdl")
SWEP.WorldModel = Model("models/weapons/mwc/w_iw6_kac.mdl")

SWEP.Trigger = {Time = 0}
SWEP.Primary.Sound = Sound("mwc_ghosts_kac.fire")
SWEP.Primary.TrailingSound = Sound("mwc_ghosts_kac.mechanical")
SWEP.SuppressedSound = Sound("mwc_ghosts_attachment.silenced_lmg")
SWEP.DryFire = {Game = "iw6", Kind = "rifle"}
SWEP.Primary.Ammo = "ar2"
SWEP.Primary.ClipSize = 100
SWEP.Primary.DefaultClip = SWEP.Primary.ClipSize * 4
SWEP.Primary.MaxAmmo = 300
SWEP.Primary.Automatic = true
SWEP.Primary.BurstRounds = 1
SWEP.Primary.BurstDelay = 0
SWEP.Primary.RPM = 60000 / 70
SWEP.CanChamberRound = false
SWEP.CanDisableAimReload = false
SWEP.ReloadRechambers = false
SWEP.Firemodes = {
    {Name = "Full Auto", OnSet = function(self) self.Primary.Automatic = true return "Firemode_Auto" end}
}

SWEP.Projectile = {Class = "mwc_bullet", Speed = 35433, Gravity = 8, Penetrate = true}
SWEP.IWSpread = {Stand = {2.7, 3.8}, Ducked = {2.6, 3.55}, Prone = {2.5, 3.3},
    DecayRate = 3, FireAdd = 0.3, TurnAdd = 0, MoveAdd = 0.25, DuckedDecay = 0.5, ProneDecay = 0.5, Ads = 1.5}
SWEP.AdsMoveSpeedMultiplier = 1
SWEP.Cone = {Hip = 0.7, Ads = 0.3, Increase = 0.012, AdsMultiplier = 0, Max = 1.4, DecaySpeed = 0.8}
SWEP.AdsShouldShowCrosshair = true
SWEP.Recoil = {
    ViewKick = {
        Hip = {Pitch = {-45, 45}, Yaw = {-45, 45}, MagMin = 10, CenterSpeed = 800},
        Ads = {Pitch = {-25, 25}, Yaw = {25, -25}, CenterSpeed = 800}
    },
    GunKick = {
        Hip = {Pitch = {-25, 15}, Yaw = {5, -25}, Accel = 800, SpeedMax = 2000, SpeedDecay = 16, StaticDecay = 20},
        Ads = {Pitch = {30, 0}, Yaw = {0, -30}, Accel = 700, SpeedMax = 2000, SpeedDecay = 32, StaticDecay = 40,
            ReducedKick = {Bullets = 6, Percent = 145}},
        MaxPitch = 10, MaxYaw = 25
    },
    Shake = 0.5, AdsShakeMultiplier = 0.5
}
SWEP.Bullet = {
    Damage = {34, 24}, DropOffStartRange = 444 * 0.0254, EffectiveRange = (1900 - 444) * 0.0254,
    Range = 200, Tracer = true, NumBullets = 1, PhysicsMultiplier = 1,
    HeadshotMultiplier = 1.4 / 2,
    Penetration = {DamageMultiplier = 1, MaxCount = 3, Thickness = 20}
}
SWEP.GhostsRelativeLocationDamage = {
    [HITGROUP_GENERIC] = 1, [HITGROUP_HEAD] = 1.4,
    [HITGROUP_CHEST] = 1, [HITGROUP_STOMACH] = 1,
    [HITGROUP_LEFTARM] = 1, [HITGROUP_RIGHTARM] = 1,
    [HITGROUP_LEFTLEG] = 1, [HITGROUP_RIGHTLEG] = 1
}
SWEP.ParticleEffects = {
    MuzzleFlash = "mwb_muzzle_ar_0", MuzzleFlash_Suppressed = "mwb_suppressor_0",
    Ejection = "mwb_shell_eject", Overheating = "AC_muzzle_pistol_smoke_barrel"
}
SWEP.GhostsMuzzleFX = {Class = "lmg", ViewAttachment = "muzzle", WorldAttachment = "muzzle"}
SWEP.Shell = "mwc_shelleject_556"
SWEP.ShellEject = {View = "iw6:vfx/gameplay/shell_eject/ar/vfx_se_ar_view", World = "iw6:vfx/gameplay/shell_eject/ar/vfx_se_ar_world"}

SWEP.Zoom = {
    CanHoldBreath = false, IdleSway = 1, FovMultiplier = 55 / 65,
    ViewModelFovMultiplier = 1, BreathingMultiplier = 1, MovementMultiplier = 1,
    AdsZoomInFrac = 0.5, AdsZoomOutFrac = 0.4,
    AdsViewBobMult = 0.2,
    Blur = {EyeFocusDistance = 10}
}
SWEP.ViewModelOffsets = {
    Aim = {Angles = Angle(-2.5862, -0.16, 1.5076), Pos = Vector(-1.6696, -0.2584, -1.4291)},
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
    ProneOfs = {-2, 1.5, 0.5}, ProneMove = {-160, 3, -120}, ProneRot = {0, 300, -300},
    PosMoveRate = 6, PosProneMoveRate = 0, PosRotRate = 6, PosProneRotRate = 0,
    StandMoveMinSpeed = 0, DuckedMoveMinSpeed = 0, ProneMoveMinSpeed = 0,
    AdsAimPitch = 0
}
SWEP.IWIdle = {
    Hip = {Amount = 15, Speed = 5}, Ads = {Amount = 5, Speed = 3},
    CrouchFactor = 0.75, ProneFactor = 0.4, AdsLerp = {Start = 0.15, Time = 2}
}
SWEP.IWSway = {
    Hip = {MaxAngle = 15, LerpSpeed = 4, PitchScale = -1, YawScale = -1, HorizScale = 0, VertScale = 0.1},
    Ads = {MaxAngle = 2, LerpSpeed = 6, PitchScale = 0.1, YawScale = 0.1, HorizScale = 0.15, VertScale = 0.2}
}
SWEP.ClassicSprintLoop = true
SWEP.DisableTacStance = true

local function BaseClass()
    return weapons.GetStored("mwc_base")
end

function SWEP:GetTranslatedAnimIndex(index)
    index = BaseClass().GetTranslatedAnimIndex(self, index)
    if self:GetAimDelta() > 0.5 then
        local anims = self.Animations
        if index == "Fire" then return "Fire_Ads" end
        if index == "Fire_Last" then return anims and anims.Fire_Last_Ads and "Fire_Last_Ads" or "Fire_Ads" end
        if index == "Rechamber" and anims and anims.Rechamber_Ads then return "Rechamber_Ads" end
    end
    return index
end

function SWEP:GetIdleAnimation()
    if self:HasFlag("Sprinting") then
        return self:HasFlag("SuperSprint") and "Super_Sprint_Loop" or "Sprint_Loop"
    end
    if self:Clip1() <= 0 and self.Animations and self.Animations.Idle_Empty then return "Idle_Empty" end
    return self:HasFlag("UsingUnderbarrel") and "Underbarrel_Idle" or "Idle"
end

SWEP.AmmoBelt = {
    Bones = {"bulletchain0_jnt", "bulletchain1_jnt", "bulletchain2_jnt", "bulletchain3_jnt", "bulletchain4_jnt", "bulletchain5_jnt", "bulletchain6_jnt", "bulletchain7_jnt", "bulletchain8_jnt", "bulletchain9_jnt", "bulletchain10_jnt", "mag_bullets_jnt"},
    Rounds = {1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1},
    Refill = {reload = 0.44, reload_empty = 0.4}
}

require("mwc_ghosts_attachments")
mwc_ghosts_attachments.ConfigureWeapon(SWEP, "iw6", "lmg", {
    Families = {xmags = true, fmj = true, rof = true, firetypeburst = true, firetypesingle = true, silencer = true, barrelrange = true, gl = true},
    Mounts = {muzzle = {Bone = "tag_silencer", Position = Vector(), Angles = Angle()}}
})

if CLIENT then
    local icon = Material("mwc/icons/ghosts_kac/weapon")
    SWEP.WepSelectIcon = surface.GetTextureID("mwc/icons/ghosts_kac/weapon")
    killicon.Add("mwc_iw6_kac", "mwc/icons/ghosts_kac/kill", Color(255, 80, 0, 255))

    function SWEP:DrawWeaponSelection(x, y, width, height, alpha)
        local w = math.min(width - 12, (height - 12) * 2)
        surface.SetMaterial(icon)
        surface.SetDrawColor(255, 255, 255, alpha)
        surface.DrawTexturedRect(x + (width - w) * 0.5, y + (height - w * 0.5) * 0.5, w, w * 0.5)
    end
end
