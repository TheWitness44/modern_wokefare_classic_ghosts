AddCSLuaFile()
include("animations.lua")
include("ads_motion.lua")
include("customization.lua")

SWEP.Base = "mwc_base"
SWEP.PrintName = "CBJ-MS"
SWEP.Category = "Classic CoD"
SWEP.SubCategory = "Submachine Guns"
SWEP.IWTracer = "iw6/smg"
SWEP.Spawnable = true
SWEP.AdminSpawnable = true
SWEP.Slot = 2
SWEP.HoldType = "Rifle"
SWEP.UseHands = true
SWEP.VModel = Model("models/weapons/mwc/c_iw6_cbjms.mdl")
SWEP.WorldModel = Model("models/weapons/mwc/w_iw6_cbjms.mdl")

SWEP.Trigger = {Time = 0}
SWEP.Primary.Sound = Sound("mwc_ghosts_cbjms.fire")
SWEP.Primary.TrailingSound = Sound("mwc_ghosts_cbjms.mechanical")
SWEP.SuppressedSound = Sound("mwc_ghosts_attachment.silenced_smg")
SWEP.DryFire = {Game = "iw6", Kind = "smg"}
SWEP.Primary.Ammo = "smg1"
SWEP.Primary.ClipSize = 30
SWEP.Primary.DefaultClip = 90
SWEP.Primary.MaxAmmo = 180
SWEP.Primary.Automatic = true
SWEP.Primary.BurstRounds = 1
SWEP.Primary.BurstDelay = 0
SWEP.Primary.RPM = 60000 / 60
SWEP.CanChamberRound = false
SWEP.CanDisableAimReload = false
SWEP.ReloadRechambers = false
SWEP.Firemodes = {
    {Name = "Full Auto", OnSet = function(self) self.Primary.Automatic = true return "Firemode_Auto" end}
}

SWEP.Projectile = {Class = "mwc_bullet", Speed = 32677, Gravity = 8, Penetrate = true}
SWEP.IWSpread = {Stand = {3, 5}, Ducked = {2, 4.5}, Prone = {1.5, 4},
    DecayRate = 3, FireAdd = 0.52, TurnAdd = 0, MoveAdd = 4, DuckedDecay = 1, ProneDecay = 1, Ads = 0}
SWEP.AdsMoveSpeedMultiplier = 2
SWEP.Cone = {Hip = 0.7, Ads = 0, Increase = 0.012, AdsMultiplier = 0, Max = 1.4, DecaySpeed = 0.8}
SWEP.Recoil = {
    ViewKick = {
        Hip = {Pitch = {20, 60}, Yaw = {25, -60}, CenterSpeed = 1600},
        Ads = {Pitch = {0, 55}, Yaw = {55, -55}, MagMin = 30, CenterSpeed = 1300}
    },
    GunKick = {
        Hip = {Pitch = {0, -25}, Yaw = {0, -25}, Accel = 1000, SpeedMax = 1200, SpeedDecay = 100, StaticDecay = 100},
        Ads = {Pitch = {0, -25}, Yaw = {0, -25}, Accel = 700, SpeedMax = 2000, SpeedDecay = 35, StaticDecay = 10,
            ReducedKick = {Bullets = 2, Percent = 80}},
        MaxPitch = 10, MaxYaw = 25
    },
    Shake = 0.5, AdsShakeMultiplier = 0.5
}
SWEP.Bullet = {
    Damage = {35, 17}, DropOffStartRange = 414 * 0.0254, EffectiveRange = (856 - 414) * 0.0254,
    Range = 200, Tracer = true, NumBullets = 1, PhysicsMultiplier = 1,
    HeadshotMultiplier = 1.5 / 2,
    Penetration = {DamageMultiplier = 1, MaxCount = 1, Thickness = 12}
}
SWEP.GhostsRelativeLocationDamage = {
    [HITGROUP_GENERIC] = 1, [HITGROUP_HEAD] = 1.5,
    [HITGROUP_CHEST] = 1, [HITGROUP_STOMACH] = 1,
    [HITGROUP_LEFTARM] = 1, [HITGROUP_RIGHTARM] = 1,
    [HITGROUP_LEFTLEG] = 1, [HITGROUP_RIGHTLEG] = 1
}
SWEP.ParticleEffects = {
    MuzzleFlash = "mwb_muzzle_ar_0", MuzzleFlash_Suppressed = "mwb_suppressor_0",
    Ejection = "mwb_shell_eject", Overheating = "AC_muzzle_pistol_smoke_barrel"
}
SWEP.GhostsMuzzleFX = {Class = "smg", ViewAttachment = "muzzle", WorldAttachment = "muzzle"}
SWEP.Shell = "mwc_shelleject_9mm"
SWEP.ShellEject = {View = "iw6:fx/shellejects/pistol_view", World = "iw6:fx/shellejects/pistol"}

SWEP.Zoom = {
    CanHoldBreath = false, IdleSway = 1, FovMultiplier = 55 / 65,
    ViewModelFovMultiplier = 1, BreathingMultiplier = 1, MovementMultiplier = 1,
    AdsZoomInFrac = 0.7, AdsZoomOutFrac = 0.4,
    AdsViewBobMult = 0.25,
    Blur = {EyeFocusDistance = 10}
}
SWEP.ViewModelOffsets = {
    Aim = {Angles = Angle(-0.8253, 0, 0), Pos = Vector(-3.3295, -0.8759, 0.5427)},
    Idle = {Angles = Angle(0, 0, 0), Pos = Vector(0, 0, 0)}
}
SWEP.WorldModelOffsets = {Bone = "ValveBiped.Bip01_R_Hand", Angles = Angle(0, 0, 0), Pos = Vector(0, 0, 0)}

SWEP.UniversalSightMounts = {
    att_ghosts_reflex = {Bone = "tag_red_dot", Position = Vector(), AimPos = Vector(0.0053, -0.6492, -0.9174), AimAng = Angle(0.7554, 0.0385, 0)},
    att_ghosts_eotech = {Bone = "tag_eotech", Position = Vector(), AimPos = Vector(0.0055, -0.6076, -0.7378), AimAng = Angle(0.7519, 0.0385, 0)},
    att_ghosts_acog = {Bone = "tag_acog_2", Position = Vector(), AimPos = Vector(0, 1.1158, -0.6678), AimAng = Angle(0.7694, 0, 0)},
    att_ghosts_thermal_hybrid = {Bone = "tag_thermal_scope", Position = Vector(), AimPos = Vector(0.0003, 0.0283, -0.7528), AimAng = Angle(0.7869, 0, 0)},
    att_ghosts_vmr = {Bone = "tag_variable_zoom_reflex", Position = Vector(), AimPos = Vector(-0.0211, -2.1986, -1.0195), AimAng = Angle(0.8533, 0, 0)},
    att_ghosts_tracker = {Bone = "tag_target_finder", Position = Vector(), AimPos = Vector(-0.0027, -2.0716, -1.0053), AimAng = Angle(0.2483, 0, 0)}
}

SWEP.ProceduralMoveBob = true
SWEP.ProceduralIdleSway = true
SWEP.IdleSwayScale = 1
SWEP.IWMotion = {
    StandMove = {0, 0, -0.5}, StandRot = {0, 0, 0},
    StrafeMove = {0, 0.5, 0}, StrafeRot = {0, 0, 5},
    DuckedOfs = {0, 0.8, 0}, DuckedMove = {-0.5, 0, 0}, DuckedRot = {0, 0, 0},
    ProneOfs = {0, 1.5, 0}, ProneMove = {-50, 3, -105}, ProneRot = {0, 280, -200},
    PosMoveRate = 6, PosProneMoveRate = 0, PosRotRate = 6, PosProneRotRate = 0,
    StandMoveMinSpeed = 0, DuckedMoveMinSpeed = 0, ProneMoveMinSpeed = 0,
    AdsAimPitch = 0
}
SWEP.IWIdle = {
    Hip = {Amount = 15, Speed = 5}, Ads = {Amount = 25, Speed = 3},
    CrouchFactor = 0.75, ProneFactor = 0.4, AdsLerp = {Start = 0.15, Time = 1.75}
}
SWEP.IWSway = {
    Hip = {MaxAngle = 15, LerpSpeed = 4, PitchScale = -1, YawScale = -1, HorizScale = 0.3, VertScale = 0.1},
    Ads = {MaxAngle = 0.6, LerpSpeed = 8, PitchScale = 0.1, YawScale = 0.1, HorizScale = 0.3, VertScale = 0.2}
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

function SWEP:PostAttachment(attachment)
    if attachment.ReticleHybrid and not attachment.HybridOffset and self.UniversalSightMounts and self.UniversalSightMounts[attachment.ClassName] then
        local offset = attachment.HybridOffset
        attachment.HybridAimPos = offset and (attachment.AimPos + offset.Pos) or attachment.AimPos
        attachment.HybridAimAng = offset and (attachment.AimAng + offset.Angles) or attachment.AimAng
    end
end

function SWEP:GetIdleAnimation()
    if self:HasFlag("Sprinting") then
        return self:HasFlag("SuperSprint") and "Super_Sprint_Loop" or "Sprint_Loop"
    end
    if self:Clip1() <= 0 and self.Animations and self.Animations.Idle_Empty then return "Idle_Empty" end
    return self:HasFlag("UsingUnderbarrel") and "Underbarrel_Idle" or "Idle"
end

require("mwc_ghosts_attachments")
mwc_ghosts_attachments.ConfigureWeapon(SWEP, "iw6", "smg", {
    Variants = {hybrid = "hybridsmg", tracker = "trackersmg"},
    Families = {xmags = true, rof = true, firetypeburst = true, firetypesingle = true, grip = true, reflex = true, acog = true, eotech = true, thermal = true, flashsuppress = true, silencer = true, barrelrange = true, hybrid = true, tracker = true},
    Mounts = {muzzle = {Bone = "tag_silencer", Position = Vector(), Angles = Angle()}},
    HiddenGrip = true
})
SWEP.Bullet.Penetration = {DamageMultiplier = 1, MaxCount = 2, Thickness = 16}
SWEP.Bullet.GhostsPenetrationMultiplier = 2
SWEP.Bullet.GhostsStreakDamageMultiplier = 1.05
table.insert(SWEP.Customization, {"att_ghosts_scope_lens", "att_ghosts_variable_lens"})
table.insert(SWEP.Customization, {"att_ghosts_cbjms_flashlight"})
mwc_ghosts_attachments.AddDerivedOptics(SWEP, "att_ghosts_reflex", {"att_iw7_reflex", "att_iw7_elo", "att_iw7_phase", "att_iw7_scout", "att_iw7_thermal", "att_iw4_acog", "att_iw4_eotech"})

if CLIENT then
    local icon = Material("mwc/icons/ghosts_cbjms/weapon")
    SWEP.WepSelectIcon = surface.GetTextureID("mwc/icons/ghosts_cbjms/weapon")
    killicon.Add("mwc_iw6_cbjms", "mwc/icons/ghosts_cbjms/kill", Color(255, 80, 0, 255))

    function SWEP:DrawWeaponSelection(x, y, width, height, alpha)
        local w = math.min(width - 12, (height - 12) * 2)
        surface.SetMaterial(icon)
        surface.SetDrawColor(255, 255, 255, alpha)
        surface.DrawTexturedRect(x + (width - w) * 0.5, y + (height - w * 0.5) * 0.5, w, w * 0.5)
    end
end
