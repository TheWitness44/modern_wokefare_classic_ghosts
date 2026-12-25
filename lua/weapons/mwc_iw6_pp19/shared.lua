AddCSLuaFile()
include("animations.lua")
include("ads_motion.lua")
include("customization.lua")

SWEP.Base = "mwc_base"
SWEP.PrintName = "PP-19 Bizon"
SWEP.Category = "Classic CoD"
SWEP.SubCategory = "Submachine Guns"
SWEP.IWTracer = "iw6/smg"
SWEP.Spawnable = true
SWEP.AdminSpawnable = true
SWEP.Slot = 2
SWEP.HoldType = "Rifle"
SWEP.UseHands = true
SWEP.VModel = Model("models/weapons/mwc/c_iw6_pp19.mdl")
SWEP.WorldModel = Model("models/weapons/mwc/w_iw6_pp19.mdl")

SWEP.Trigger = {Time = 0}
SWEP.Primary.Sound = Sound("mwc_ghosts_pp19.fire")
SWEP.Primary.TrailingSound = Sound("mwc_ghosts_pp19.mechanical")
SWEP.SuppressedSound = Sound("mwc_ghosts_attachment.silenced_smg")
SWEP.DryFire = {Game = "iw6", Kind = "smg"}
SWEP.Primary.Ammo = "smg1"
SWEP.Primary.ClipSize = 64
SWEP.Primary.DefaultClip = 192
SWEP.Primary.MaxAmmo = 384
SWEP.Primary.Automatic = true
SWEP.Primary.BurstRounds = 1
SWEP.Primary.BurstDelay = 0
SWEP.Primary.RPM = 60000 / 64
SWEP.CanChamberRound = false
SWEP.CanDisableAimReload = false
SWEP.ReloadRechambers = false
SWEP.Firemodes = {
    {Name = "Full Auto", OnSet = function(self) self.Primary.Automatic = true return "Firemode_Auto" end}
}

SWEP.Projectile = {Class = "mwc_bullet", Speed = 12598, Gravity = 8, Penetrate = true}
SWEP.IWSpread = {Stand = {3, 5}, Ducked = {2, 4.5}, Prone = {1.5, 4},
    DecayRate = 3, FireAdd = 0.52, TurnAdd = 0, MoveAdd = 4, DuckedDecay = 1, ProneDecay = 1, Ads = 0}
SWEP.AdsMoveSpeedMultiplier = 2
SWEP.Cone = {Hip = 0.7, Ads = 0, Increase = 0.012, AdsMultiplier = 0, Max = 1.4, DecaySpeed = 0.8}
SWEP.Recoil = {
    ViewKick = {
        Hip = {Pitch = {5, 60}, Yaw = {45, -45}, MagMin = 20, CenterSpeed = 1500},
        Ads = {Pitch = {10, 62}, Yaw = {32, -55}, MagMin = 30, CenterSpeed = 1600}
    },
    GunKick = {
        Hip = {Pitch = {5, -20}, Yaw = {5, -28}, Accel = 1000, SpeedMax = 1200, SpeedDecay = 100, StaticDecay = 100},
        Ads = {Pitch = {5, -20}, Yaw = {0, -28}, Accel = 850, SpeedMax = 2000, SpeedDecay = 35, StaticDecay = 10,
            ReducedKick = {Bullets = 0, Percent = 100}},
        MaxPitch = 10, MaxYaw = 25
    },
    Shake = 0.5, AdsShakeMultiplier = 0.5
}
SWEP.Bullet = {
    Damage = {42, 17}, DropOffStartRange = 400 * 0.0254, EffectiveRange = (828 - 400) * 0.0254,
    Range = 200, Tracer = true, NumBullets = 1, PhysicsMultiplier = 1,
    HeadshotMultiplier = 1.3 / 2,
    Penetration = {DamageMultiplier = 1, MaxCount = 1, Thickness = 12}
}
SWEP.GhostsRelativeLocationDamage = {
    [HITGROUP_GENERIC] = 1, [HITGROUP_HEAD] = 1.3,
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
    Aim = {Angles = Angle(-0.2588, 0, 0), Pos = Vector(-5.6451, -4.5, 1.995)},
    Idle = {Angles = Angle(0, 0, 0), Pos = Vector(0, 0, 0)}
}
SWEP.WorldModelOffsets = {Bone = "ValveBiped.Bip01_R_Hand", Angles = Angle(0, 0, 0), Pos = Vector(0, 0, 0)}

SWEP.UniversalSightMounts = {
    att_ghosts_reflex = {Bone = "tag_red_dot", Position = Vector(), AimPos = Vector(0.0114, 0, -0.9324), AimAng = Angle(0.2588, 0, 0)},
    att_ghosts_eotech = {Bone = "tag_eotech", Position = Vector(), AimPos = Vector(0.0054, 0, -0.8801), AimAng = Angle(0.2588, 0, 0)},
    att_ghosts_acog = {Bone = "tag_acog_2", Position = Vector(), AimPos = Vector(0.0127, 0.7924, -0.8022), AimAng = Angle(0.2588, 0, 0)},
    att_ghosts_thermal_hybrid = {Bone = "tag_thermal_scope", Position = Vector(), AimPos = Vector(0.0131, 1.5033, -0.819), AimAng = Angle(0.2658, 0.0874, 0)},
    att_ghosts_vmr = {Bone = "tag_variable_zoom_reflex", Position = Vector(), AimPos = Vector(-0.0077, 1.9559, -1.1655), AimAng = Angle(0.2413, 0, 0)},
    att_ghosts_tracker = {Bone = "tag_target_finder", Position = Vector(), AimPos = Vector(0.01, -0.8855, -0.9759), AimAng = Angle(0.1399, 0, 0)}
}

SWEP.ProceduralMoveBob = true
SWEP.ProceduralIdleSway = true
SWEP.IdleSwayScale = 1
SWEP.IWMotion = {
    StandMove = {0, 0, -0.5}, StandRot = {0, 0, 0},
    StrafeMove = {0, 0.5, 0}, StrafeRot = {0, 0, 5},
    DuckedOfs = {0, 0.8, 0}, DuckedMove = {-0.5, 0, 0}, DuckedRot = {0, 0, 0},
    ProneOfs = {0, 1.5, 0}, ProneMove = {-50, 3, -105}, ProneRot = {0, 280, -300},
    PosMoveRate = 6, PosProneMoveRate = 0, PosRotRate = 6, PosProneRotRate = 0,
    StandMoveMinSpeed = 0, DuckedMoveMinSpeed = 0, ProneMoveMinSpeed = 0,
    AdsAimPitch = 0
}
SWEP.IWIdle = {
    Hip = {Amount = 15, Speed = 5}, Ads = {Amount = 25, Speed = 3.5},
    CrouchFactor = 0.75, ProneFactor = 0.4, AdsLerp = {Start = 0.15, Time = 1.75}
}
SWEP.IWSway = {
    Hip = {MaxAngle = 15, LerpSpeed = 4, PitchScale = -1, YawScale = -1, HorizScale = 0.3, VertScale = 0.1},
    Ads = {MaxAngle = 0.25, LerpSpeed = 8, PitchScale = 0.1, YawScale = 0.1, HorizScale = 0.3, VertScale = 0.2}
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
    Families = {xmags = true, fmj = true, rof = true, firetypeburst = true, firetypesingle = true, grip = true, reflex = true, acog = true, eotech = true, thermal = true, flashsuppress = true, silencer = true, barrelrange = true, hybrid = true, tracker = true},
    Mounts = {muzzle = {Bone = "tag_silencer", Position = Vector(), Angles = Angle()}},
    HiddenGrip = true
})
table.insert(SWEP.Customization, {"att_ghosts_scope_lens", "att_ghosts_variable_lens"})
mwc_ghosts_attachments.AddDerivedOptics(SWEP, "att_ghosts_reflex", {"att_iw7_reflex", "att_iw7_elo", "att_iw7_phase", "att_iw7_scout", "att_iw7_thermal", "att_iw4_acog", "att_iw4_eotech"})

if CLIENT then
    local icon = Material("mwc/icons/ghosts_pp19/weapon")
    SWEP.WepSelectIcon = surface.GetTextureID("mwc/icons/ghosts_pp19/weapon")
    killicon.Add("mwc_iw6_pp19", "mwc/icons/ghosts_pp19/kill", Color(255, 80, 0, 255))

    function SWEP:DrawWeaponSelection(x, y, width, height, alpha)
        local w = math.min(width - 12, (height - 12) * 2)
        surface.SetMaterial(icon)
        surface.SetDrawColor(255, 255, 255, alpha)
        surface.DrawTexturedRect(x + (width - w) * 0.5, y + (height - w * 0.5) * 0.5, w, w * 0.5)
    end
end
