AddCSLuaFile()
include("animations.lua")
include("ads_motion.lua")
include("customization.lua")

SWEP.Base = "mwc_base"
SWEP.PrintName = "R700 USR"
SWEP.Category = "Classic CoD"
SWEP.SubCategory = "Sniper Rifles"
SWEP.IWTracer = "iw6/sniper"
SWEP.Spawnable = true
SWEP.AdminSpawnable = true
SWEP.Slot = 3
SWEP.HoldType = "Rifle"
SWEP.UseHands = true
SWEP.VModel = Model("models/weapons/mwc/c_iw6_usr.mdl")
SWEP.WorldModel = Model("models/weapons/mwc/w_iw6_usr.mdl")

SWEP.Trigger = {Time = 0}
SWEP.Primary.Sound = Sound("mwc_ghosts_usr.fire")
SWEP.Primary.TrailingSound = Sound("mwc_ghosts_usr.mechanical")
SWEP.SuppressedSound = Sound("mwc_ghosts_attachment.silenced_sniper")
SWEP.DryFire = {Game = "iw6", Kind = "rifle"}
SWEP.Primary.Ammo = "SniperPenetratedRound"
SWEP.Primary.ClipSize = 10
SWEP.Primary.DefaultClip = 30
SWEP.Primary.MaxAmmo = 60
SWEP.Primary.Automatic = false
SWEP.Primary.BurstRounds = 1
SWEP.Primary.BurstDelay = 0
SWEP.Primary.RPM = 60 / (0.267 + 0.8)
SWEP.CanChamberRound = false
SWEP.CanDisableAimReload = false
SWEP.ReloadRechambers = false
SWEP.EmptyReloadRechambers = true

function SWEP:GetPrimaryDelay()
    return math.max(1 / 60, weapons.GetStored("mwc_base").GetPrimaryDelay(self) - self:GetAnimLength("Rechamber"))
end
SWEP.Firemodes = {
    {Name = "Bolt-Action", OnSet = function(self) self.Primary.Automatic = false return "Firemode_Semi" end}
}

SWEP.Projectile = {Class = "mwc_bullet", Speed = 33465, Gravity = 8, Penetrate = true}
SWEP.IWSpread = {Stand = {16, 18}, Ducked = {14, 16}, Prone = {12, 14},
    DecayRate = 5, FireAdd = 1, TurnAdd = 0, MoveAdd = 5, DuckedDecay = 1, ProneDecay = 1, Ads = 0}
SWEP.AdsMoveSpeedMultiplier = 1
SWEP.Cone = {Hip = 0.7, Ads = 0, Increase = 0.012, AdsMultiplier = 0, Max = 1.4, DecaySpeed = 0.8}
SWEP.Recoil = {
    ViewKick = {
        Hip = {Pitch = {35, 70}, Yaw = {-10, -65}, CenterSpeed = 750},
        Ads = {Pitch = {55, 70}, Yaw = {-10, -65}, MagMin = 70, CenterSpeed = 600}
    },
    GunKick = {
        Hip = {Pitch = {80, 85}, Yaw = {-35, 35}, Accel = 1000, SpeedMax = 1200, SpeedDecay = 100, StaticDecay = 100},
        Ads = {Pitch = {0, 0}, Yaw = {0, 0}, Accel = 600, SpeedMax = 600, SpeedDecay = 100, StaticDecay = 100,
            ReducedKick = {Bullets = 0, Percent = 0}},
        MaxPitch = 10, MaxYaw = 25
    },
    Shake = 0.5, AdsShakeMultiplier = 0.5
}
SWEP.Bullet = {
    Damage = {98, 98}, DropOffStartRange = 1024 * 0.0254, EffectiveRange = (1792 - 1024) * 0.0254,
    Range = 500, Tracer = true, NumBullets = 1, PhysicsMultiplier = 1,
    HeadshotMultiplier = 1.5 / 2,
    Penetration = {DamageMultiplier = 1, MaxCount = 3, Thickness = 20}
}
SWEP.GhostsRelativeLocationDamage = {
    [HITGROUP_GENERIC] = 1, [HITGROUP_HEAD] = 1.5,
    [HITGROUP_CHEST] = 1.1, [HITGROUP_STOMACH] = 1.1,
    [HITGROUP_LEFTARM] = 1, [HITGROUP_RIGHTARM] = 1,
    [HITGROUP_LEFTLEG] = 1, [HITGROUP_RIGHTLEG] = 1
}
SWEP.ParticleEffects = {
    MuzzleFlash = "mwb_muzzle_sr_0", MuzzleFlash_Suppressed = "mwb_suppressor_0",
    Ejection = "mwb_shell_eject", Overheating = "AC_muzzle_pistol_smoke_barrel"
}
SWEP.GhostsMuzzleFX = {Class = "snp", ViewAttachment = "muzzle", WorldAttachment = "muzzle"}
SWEP.Shell = "mwc_shelleject_308"

SWEP.Zoom = {
    CanHoldBreath = true, IdleSway = 1, FovMultiplier = 15 / 65,
    GhostsADSFOV = 15,
    ViewModelFovMultiplier = 1, BreathingMultiplier = 1, MovementMultiplier = 1,
    AdsZoomInFrac = 0.5, AdsZoomOutFrac = 0.4,
    AdsViewBobMult = 0.5,
    Blur = {EyeFocusDistance = 10}
}
SWEP.ViewModelOffsets = {
    Aim = {Angles = Angle(0, 0, 0), Pos = Vector(-5.0689, -11.8229, -0.0712)},
    Idle = {Angles = Angle(0, 0, 0), Pos = Vector(0, 0, 0)}
}
SWEP.WorldModelOffsets = {Bone = "ValveBiped.Bip01_R_Hand", Angles = Angle(0, 0, 0), Pos = Vector(0, 0, 0)}

SWEP.UniversalSightMounts = {
    att_ghosts_usr_scope = {Bone = "tag_scope", Position = Vector(), AimPos = Vector(), AimAng = Angle()},
    att_ghosts_acog = {Bone = "tag_acog_2", Position = Vector(), AimPos = Vector(0.0039, 2.7301, 0.0806), AimAng = Angle(0, 0, 0)},
    att_ghosts_thermal_hybrid = {Bone = "tag_thermal_scope", Position = Vector(), AimPos = Vector(-0.0005, 2.1603, 0.117), AimAng = Angle(0, 0, 0)}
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
    Hip = {Amount = 15, Speed = 5}, Ads = {Amount = 35, Speed = 1.25},
    CrouchFactor = 0.9, ProneFactor = 0.5, AdsLerp = {Start = 0, Time = 0.5}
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
        if index == "Rechamber" and anims and anims.Rechamber_Ads then return "Rechamber_Ads" end
    end
    return index
end

function SWEP:PostAttachment(attachment)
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
    Families = {xmags = true, fmj = true, acog = true, thermal = true, silencer = true, barrelbored = true},
    Mounts = {muzzle = {Bone = "tag_silencer", Position = Vector(), Angles = Angle()}}
})
table.insert(SWEP.Customization, {"att_ghosts_scope_lens", "att_ghosts_variable_lens"})
mwc_ghosts_attachments.AddSharedScopes(SWEP)

require("mwc_ghosts_compensator")
SWEP.RecoilCompensator = {Slot = 1, Sights = {att_ghosts_usr_scope = true}}
function SWEP:GetRecoilMultiplier()
    return weapons.GetStored("mwc_base").GetRecoilMultiplier(self) * mwc_ghosts_compensator.Scale(self)
end
if CLIENT then
    local icon = Material("mwc/icons/ghosts_usr/weapon")
    SWEP.WepSelectIcon = surface.GetTextureID("mwc/icons/ghosts_usr/weapon")
    killicon.Add("mwc_iw6_usr", "mwc/icons/ghosts_usr/kill", Color(255, 80, 0, 255))

    function SWEP:DrawWeaponSelection(x, y, width, height, alpha)
        local w = math.min(width - 12, (height - 12) * 2)
        surface.SetMaterial(icon)
        surface.SetDrawColor(255, 255, 255, alpha)
        surface.DrawTexturedRect(x + (width - w) * 0.5, y + (height - w * 0.5) * 0.5, w, w * 0.5)
    end
end
