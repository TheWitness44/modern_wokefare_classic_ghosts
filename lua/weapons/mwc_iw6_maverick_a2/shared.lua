AddCSLuaFile()
include("animations.lua")
include("ads_motion.lua")
include("customization.lua")

SWEP.Base = "mwc_base"
SWEP.PrintName = "RM-22 SPR"
SWEP.Category = "Classic CoD"
SWEP.SubCategory = "Marksman Rifles"
SWEP.IWTracer = "iw6/sniper"
SWEP.Spawnable = true
SWEP.AdminSpawnable = true
SWEP.Slot = 3
SWEP.HoldType = "Rifle"
SWEP.UseHands = true
SWEP.VModel = Model("models/weapons/mwc/c_iw6_maverick_a2.mdl")
SWEP.WorldModel = Model("models/weapons/mwc/w_iw6_maverick_a2.mdl")

SWEP.Trigger = {Time = 0}
SWEP.Primary.Sound = Sound("mwc_ghosts_maverick_a2.fire_silenced")
SWEP.Primary.TrailingSound = Sound("mwc_ghosts_maverick_a2.mechanical_silenced")
SWEP.GhostsSuppressedSoundClass = "maverick_a2"
SWEP.GhostsOpenBarrel = {Sound = Sound("mwc_ghosts_maverick_a2.fire"), TrailingSound = Sound("mwc_ghosts_maverick_a2.mechanical"),
    MuzzleFlash = "mwb_muzzle_sr_0"}
SWEP.DryFire = {Game = "iw6", Kind = "rifle"}
SWEP.Primary.Ammo = "SniperPenetratedRound"
SWEP.Primary.ClipSize = 20
SWEP.Primary.DefaultClip = 60
SWEP.Primary.MaxAmmo = 100
SWEP.Primary.Automatic = false
SWEP.Primary.BurstRounds = 1
SWEP.Primary.BurstDelay = 0
SWEP.Primary.RPM = 60000 / 150
SWEP.CanChamberRound = false
SWEP.CanDisableAimReload = false
SWEP.ReloadRechambers = false
SWEP.Firemodes = {
    {Name = "Semi Auto", OnSet = function(self) self.Primary.Automatic = false return "Firemode_Semi" end}
}

SWEP.Projectile = {Class = "mwc_bullet", Speed = 35433, Gravity = 8, Penetrate = true}
SWEP.IWSpread = {Stand = {16, 18}, Ducked = {14, 16}, Prone = {12, 14},
    DecayRate = 5, FireAdd = 1, TurnAdd = 0, MoveAdd = 5, DuckedDecay = 1, ProneDecay = 1, Ads = 0}
SWEP.AdsMoveSpeedMultiplier = 1
SWEP.Cone = {Hip = 0.7, Ads = 0, Increase = 0.012, AdsMultiplier = 0, Max = 1.4, DecaySpeed = 0.8}
SWEP.Recoil = {
    ViewKick = {
        Hip = {Pitch = {25, 45}, Yaw = {38.73, -38.73}, CenterSpeed = 750},
        Ads = {Pitch = {25, 45}, Yaw = {38.73, -38.73}, MagMin = 25, CenterSpeed = 750}
    },
    GunKick = {
        Hip = {Pitch = {0, 0}, Yaw = {10, 0}, Accel = 600, SpeedMax = 600, SpeedDecay = 100, StaticDecay = 100},
        Ads = {Pitch = {0, 0}, Yaw = {10, 0}, Accel = 600, SpeedMax = 600, SpeedDecay = 100, StaticDecay = 100,
            ReducedKick = {Bullets = 0, Percent = 0}},
        MaxPitch = 10, MaxYaw = 25
    },
    Shake = 0.4, AdsShakeMultiplier = 0.5
}
SWEP.Bullet = {
    Damage = {60, 60}, DropOffStartRange = 40, EffectiveRange = 60,
    Range = 500, Tracer = true, NumBullets = 1, PhysicsMultiplier = 1,
    HeadshotMultiplier = 1.25 / 2,
    Penetration = {DamageMultiplier = 1, MaxCount = 3, Thickness = 20}
}
SWEP.GhostsRelativeLocationDamage = {
    [HITGROUP_GENERIC] = 1, [HITGROUP_HEAD] = 1.25,
    [HITGROUP_CHEST] = 1, [HITGROUP_STOMACH] = 0.8,
    [HITGROUP_LEFTARM] = 1, [HITGROUP_RIGHTARM] = 1,
    [HITGROUP_LEFTLEG] = 0.75, [HITGROUP_RIGHTLEG] = 0.75,
    LowerArm = 0.75, LowerLeg = 0.75
}
SWEP.ParticleEffects = {
    MuzzleFlash = "mwb_suppressor_0", MuzzleFlash_Suppressed = "mwb_suppressor_0",
    Ejection = "mwb_shell_eject", Overheating = "AC_muzzle_pistol_smoke_barrel"
}
SWEP.GhostsMuzzleFX = {Class = "snp", ViewAttachment = "muzzle", WorldAttachment = "muzzle", Suppressed = true}
SWEP.Shell = "mwc_shelleject_308"

SWEP.Zoom = {
    CanHoldBreath = false, IdleSway = 1, FovMultiplier = 50 / 65,
    ViewModelFovMultiplier = 1, BreathingMultiplier = 1, MovementMultiplier = 1,
    AdsZoomInFrac = 0.5, AdsZoomOutFrac = 0.4,
    AdsViewBobMult = 0.5,
    Blur = {EyeFocusDistance = 10}
}
SWEP.ViewModelOffsets = {
    Aim = {Angles = Angle(0, 0, 0), Pos = Vector(-2.9686, -2.7408, 0.1218)},
    Idle = {Angles = Angle(0, 0, 0), Pos = Vector(0, 0, 0)}
}
SWEP.WorldModelOffsets = {Bone = "ValveBiped.Bip01_R_Hand", Angles = Angle(0, 0, 0), Pos = Vector(0, 0, 0)}

SWEP.UniversalSightMounts = {
    att_ghosts_maverick_a2_scope = {Bone = "tag_scope", Position = Vector(), AimPos = Vector(0.0031, -4.3619, -0.1994), AimAng = Angle(0, 0, 0)},
    att_ghosts_reflex = {Bone = "tag_red_dot", Position = Vector(), AimPos = Vector(-0.0056, 0.3011, -0.3364), AimAng = Angle(0, 0, 0)},
    att_ghosts_eotech = {Bone = "tag_eotech", Position = Vector(), AimPos = Vector(-0.0056, 0.5913, -0.2176), AimAng = Angle(0, 0, 0)},
    att_ghosts_acog = {Bone = "tag_acog_2", Position = Vector(), AimPos = Vector(-0.0056, 2.8347, -0.1583), AimAng = Angle(0, 0, 0)},
    att_ghosts_thermal_hybrid = {Bone = "tag_thermal_scope", Position = Vector(), AimPos = Vector(0.0015, 1.4377, -0.2265), AimAng = Angle(0, 0, 0)},
    att_ghosts_vmr = {Bone = "tag_variable_zoom_reflex", Position = Vector(), AimPos = Vector(0.0015, -0.945, -0.4717), AimAng = Angle(0, 0, 0)},
    att_ghosts_tracker = {Bone = "tag_target_finder", Position = Vector(), AimPos = Vector(0.0011, -0.9018, -0.3248), AimAng = Angle(0, 0, 0)}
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
    Hip = {Amount = 15, Speed = 5}, Ads = {Amount = 42, Speed = 1.1},
    CrouchFactor = 0.9, ProneFactor = 0.5, AdsLerp = {Start = 0, Time = 0.85}
}
SWEP.IWSway = {
    Hip = {MaxAngle = 20, LerpSpeed = 4, PitchScale = -1, YawScale = -1, HorizScale = 0.3, VertScale = 0.1},
    Ads = {MaxAngle = 1, LerpSpeed = 6, PitchScale = 0.1, YawScale = 0.1, HorizScale = 0.14, VertScale = 0.25}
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
    end
    return index
end

function SWEP:PostAttachment(attachment)
    if attachment.Slot == 1 then self:DoBodygroup("irons", attachment.Reticle and 1 or 0) end
    if attachment.ClassName == "att_ghosts_maverick_a2_scope" then self.Animations.Fire_Ads = self.Animations.Fire_Ads_Scope end
    if attachment.GhostsMount == "muzzle" then
        local open = self.GhostsOpenBarrel
        self:DoBodygroup("silencer", 1)
        self.Primary.Sound, self.Primary.AdsSound, self.Primary.TrailingSound = open.Sound, open.Sound, open.TrailingSound
        self.ParticleEffects.MuzzleFlash = open.MuzzleFlash
        self.GhostsMuzzleFX.Suppressed = nil
    end
    if attachment.ReticleHybrid and not attachment.HybridOffset and self.UniversalSightMounts and self.UniversalSightMounts[attachment.ClassName] then
        attachment.HybridAimPos, attachment.HybridAimAng = attachment.AimPos, Angle()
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
mwc_ghosts_attachments.ConfigureWeapon(SWEP, "iw6", "sniper", {
    Families = {xmags = true, fmj = true, reflex = true, acog = true, eotech = true, thermal = true, hybrid = true,
        tracker = true, flashsuppress = true},
    Mounts = {muzzle = {Bone = "tag_silencer", Position = Vector(), Angles = Angle()}}
})
table.insert(SWEP.Customization, {"att_ghosts_fire_control", "att_ghosts_maverick_a2_burst", "att_ghosts_maverick_a2_auto"})
table.insert(SWEP.Customization, {"att_ghosts_scope_lens", "att_ghosts_variable_lens"})
mwc_ghosts_attachments.AddSharedScopes(SWEP)

if CLIENT then
    local icon = Material("mwc/icons/ghosts_maverick_a2/weapon")
    SWEP.WepSelectIcon = surface.GetTextureID("mwc/icons/ghosts_maverick_a2/weapon")
    killicon.Add("mwc_iw6_maverick_a2", "mwc/icons/ghosts_maverick_a2/kill", Color(255, 80, 0, 255))

    function SWEP:DrawWeaponSelection(x, y, width, height, alpha)
        local w = math.min(width - 12, (height - 12) * 2)
        surface.SetMaterial(icon)
        surface.SetDrawColor(255, 255, 255, alpha)
        surface.DrawTexturedRect(x + (width - w) * 0.5, y + (height - w * 0.5) * 0.5, w, w * 0.5)
    end
end
