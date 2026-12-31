AddCSLuaFile()
include("animations.lua")
include("ads_motion.lua")
include("customization.lua")

SWEP.Base = "mwc_base"
SWEP.PrintName = "AWM"
SWEP.Category = "Classic CoD"
SWEP.SubCategory = "Sniper Rifles"
SWEP.IWTracer = "iw6/sniper"
SWEP.Spawnable = true
SWEP.AdminSpawnable = true
SWEP.Slot = 3
SWEP.HoldType = "Rifle"
SWEP.UseHands = true
SWEP.VModel = Model("models/weapons/mwc/c_ghosts_l115.mdl")
SWEP.WorldModel = Model("models/weapons/mwc/w_ghosts_l115.mdl")

SWEP.Trigger = {Time = 0}
SWEP.Primary.Sound = Sound("mwc_ghosts_l115.fire")
SWEP.Primary.TrailingSound = Sound("mwc_ghosts_l115.mechanical")
SWEP.DryFire = {Game = "iw6", Kind = "rifle"}
SWEP.Primary.Ammo = "SniperPenetratedRound"
SWEP.Primary.ClipSize = 5
SWEP.Primary.DefaultClip = SWEP.Primary.ClipSize * 4
SWEP.Primary.MaxAmmo = 40
SWEP.Primary.Automatic = false
SWEP.Primary.BurstRounds = 1
SWEP.Primary.BurstDelay = 0
SWEP.Primary.RPM = 60 / (0.266 + 1.1)
SWEP.CanChamberRound = false
SWEP.CanDisableAimReload = false
SWEP.ReloadRechambers = false
SWEP.EmptyReloadRechambers = true

function SWEP:GetPrimaryDelay()
    return math.max(1 / 60, weapons.GetStored("mwc_base").GetPrimaryDelay(self) - self:GetAnimLength("Rechamber"))
end

SWEP.Firemodes = {
    {Name = "Bolt-Action", OnSet = function(self)
        self.Primary.Automatic = false
        self.Primary.BurstRounds = 1
        return "Firemode_Semi"
    end}
}

SWEP.Projectile = {Class = "mwc_bullet", Speed = 36850, Gravity = 8, Penetrate = true}
SWEP.IWSpread = {Stand = {16, 18}, Ducked = {14, 16}, Prone = {12, 14},
    DecayRate = 5, FireAdd = 1, TurnAdd = 0, MoveAdd = 5, DuckedDecay = 1, ProneDecay = 1,
    Ads = 0}
SWEP.AdsMoveSpeedMultiplier = 1
SWEP.Cone = {Hip = 3.2, Ads = 0, Increase = 0.2, AdsMultiplier = 0, Max = 6}
SWEP.Recoil = {
    ViewKick = {
        Hip = {Pitch = {40, 80}, Yaw = {45, -75}, CenterSpeed = 500},
        Ads = {Pitch = {60, 80}, Yaw = {45, -75}, CenterSpeed = 600}
    },
    GunKick = {
        Hip = {Pitch = {80, 85}, Yaw = {-35, 35}, Accel = 1000, SpeedMax = 1200, SpeedDecay = 100, StaticDecay = 100},
        Ads = {Pitch = {0, 0}, Yaw = {0, 0}, Accel = 600, SpeedMax = 600, SpeedDecay = 100, StaticDecay = 100},
        MaxPitch = 30, MaxYaw = 15
    },
    Shake = 1, AdsShakeMultiplier = 0.5
}
SWEP.Bullet = {
    Damage = {98, 98}, DropOffStartRange = 26.0096, EffectiveRange = 19.5072, Range = 500,
    Tracer = true, NumBullets = 1, PhysicsMultiplier = 1, HeadshotMultiplier = 1,
    Penetration = {DamageMultiplier = 1, MaxCount = 3, Thickness = 30}
}
SWEP.GhostsRelativeLocationDamage = {
    [HITGROUP_GENERIC] = 1, [HITGROUP_HEAD] = 2, [HITGROUP_CHEST] = 1.1, [HITGROUP_STOMACH] = 1.1,
    [HITGROUP_LEFTARM] = 1, [HITGROUP_RIGHTARM] = 1, [HITGROUP_LEFTLEG] = 1, [HITGROUP_RIGHTLEG] = 1
}

SWEP.ParticleEffects = {
    MuzzleFlash = "mwb_muzzle_sr_0", MuzzleFlash_Suppressed = "mwb_suppressor_0", Ejection = "mwb_shell_eject",
    Overheating = "AC_muzzle_pistol_smoke_barrel"
}
SWEP.GhostsMuzzleFX = {Class = "snp", ViewAttachment = "muzzle", WorldAttachment = "muzzle"}
SWEP.Shell = "mwc_shelleject_308"
SWEP.ShellEject = {View = "iw6:vfx/gameplay/shell_eject/ar/vfx_se_ar_view", World = "iw6:vfx/gameplay/shell_eject/ar/vfx_se_ar_world"}
SWEP.BarrelSmoke = {
    Particle = "AC_muzzle_minigun_smoke_barrel", Attachment = "muzzle", ShotTemperatureIncrease = 30,
    TemperatureThreshold = 100, TemperatureCooldown = 65
}

SWEP.Zoom = {
    CanHoldBreath = true, IdleSway = 1, FovMultiplier = 15 / 65, GhostsADSFOV = 15, ViewModelFovMultiplier = 1,
    BreathingMultiplier = 1, MovementMultiplier = 0,
    AdsZoomInFrac = 0.5, AdsZoomOutFrac = 0.4,
    Blur = {EyeFocusDistance = 10}
}
SWEP.ViewModelOffsets = {
    Aim = {Angles = Angle(), Pos = Vector()},
    Idle = {Angles = Angle(), Pos = Vector()}
}
SWEP.WorldModelOffsets = {Bone = "ValveBiped.Bip01_R_Hand", Angles = Angle(), Pos = Vector()}

SWEP.UniversalSightMounts = {
    att_ghosts_cqt = {Bone = "tag_scope", Position = Vector(-0.207574, 0, -0.9322386),
        AimPos = Vector(-5.7121486, -6.3666425, 0.674953)},
    att_iw5_reddot = {Bone = "tag_scope", Position = Vector(0, 0, -1.4024246),
        AimPos = Vector(-5.7122005, -7.2573467, 1.2105392), ReticleOffset = Vector(0.7613, -0.0001, 1.0757)},
    att_iw4_reddot = {Bone = "tag_scope", Position = Vector(0, 0, -1.5524246),
        AimPos = Vector(-5.7121472, -7.8393804, 1.3605374), ReticleOffset = Vector(1.3433, 0, 1.0757)},
    att_iw5_mk14_scope = {Bone = "tag_scope", Position = Vector(0, -1.52632, 0.1848254),
        AimPos = Vector(-5.7121425, -5.5200479, 0.8400249)},
    att_iw4_m200_scope = {Bone = "tag_scope", Position = Vector(0, 0.7003, 0.4041754),
        AimPos = Vector(-5.7121425, -4.7463477, 0.6854049)}
}

local WORLD_SCALE = 1
local WORLD_DELTA = Vector(0, 0, 0)

SWEP.ProceduralMoveBob = true
SWEP.ProceduralIdleSway = true
SWEP.IdleSwayScale = 1
SWEP.IWMotion = {
    StandMove = {0, 0, -0.5}, StandRot = {0, 0, 0},
    StrafeMove = {0, 0.5, 0}, StrafeRot = {0, 0, 5},
    DuckedOfs = {0, 0.8, 0}, DuckedMove = {-0.5, 0, 0}, DuckedRot = {0, 0, 0},
    ProneOfs = {-2, 1.5, 0.8}, ProneMove = {-55, 3, -250}, ProneRot = {0, 220, -200},
    PosMoveRate = 6, PosProneMoveRate = 0, PosRotRate = 6, PosProneRotRate = 0,
    StandMoveMinSpeed = 0, DuckedMoveMinSpeed = 0, ProneMoveMinSpeed = 0,
    AdsAimPitch = 0
}
SWEP.IWIdle = {
    Hip = {Amount = 15, Speed = 5}, Ads = {Amount = 40, Speed = 1.25},
    CrouchFactor = 0.9, ProneFactor = 0.5, AdsLerp = {Start = 0, Time = 0.5}
}
SWEP.IWSway = {
    Hip = {MaxAngle = 20, LerpSpeed = 4, PitchScale = -1, YawScale = -1, HorizScale = 0.3, VertScale = 0.1},
    Ads = {MaxAngle = 1.25, LerpSpeed = 6, PitchScale = 0.1, YawScale = 0.1, HorizScale = 0.14, VertScale = 0.25}
}
SWEP.ClassicSprintLoop = true
SWEP.DisableTacStance = true

function SWEP:GetIdleAnimation()
    if self:HasFlag("Sprinting") then
        return self:HasFlag("SuperSprint") and "Super_Sprint_Loop" or "Sprint_Loop"
    end
    return "Idle"
end

function SWEP:MoveVElement(model, attachment)
    weapons.GetStored("mwc_base").MoveVElement(self, model, attachment)
    if not self.UniversalSightMounts[attachment.ClassName] and attachment.GhostsMount ~= "muzzle" then return end
    local world = model == self
    local entity = world and attachment.m_TpModel or attachment.m_Model
    if IsValid(entity) then entity:SetModelScale(world and WORLD_SCALE or 1, 0) end
end

require("mwc_ghosts_attachments")
mwc_ghosts_attachments.ConfigureWeapon(SWEP, "iw6", "sniper", {
    Optics = true,
    OpticRail = {
        Height = {default = -1.3544246, att_iw7_reflex = -1.246, att_iw7_elo = -1.246, att_iw7_phase = -1.246,
            att_iw7_scout = -1.246, att_iw7_thermal = -1.246, att_iw4_acog = -1.246, att_iw4_eotech = -1.246},
        Forward = 0
    },
    Families = {barrelbored = true, silencer = true, barrelrange = true, flashsuppress = true, xmags = true, fmj = true},
    Mounts = {
        muzzle = {Bone = "tag_silencer", WorldBone = "tag_silencer", Position = Vector(), Angles = Angle()},
        att_ghosts_silencer = {Bone = "tag_silencer", WorldBone = "tag_silencer", Position = Vector(), Angles = Angle(),
            Model = Model("models/weapons/mwc/ghosts_shared/silencer_l115.mdl")}
    }
})
for _, name in ipairs({"att_iw5_reddot", "att_iw4_reddot", "att_iw5_mk14_scope", "att_iw4_m200_scope"}) do
    if not table.HasValue(SWEP.Customization[1], name) then table.insert(SWEP.Customization[1], name) end
end
mwc_ghosts_attachments.AddSharedScopes(SWEP)
for _, mount in pairs(SWEP.UniversalSightMounts) do
    mount.WorldPosition = mount.Position * WORLD_SCALE + WORLD_DELTA
end

require("mwc_ghosts_compensator")
SWEP.RecoilCompensator = {Slot = 1, Sights = {att_ghosts_variable_zoom = true}}
function SWEP:GetRecoilMultiplier()
    return weapons.GetStored("mwc_base").GetRecoilMultiplier(self) * mwc_ghosts_compensator.Scale(self)
end
if SERVER then return end

local icon = Material("mwc/icons/ghosts_l115/weapon")
SWEP.WepSelectIcon = surface.GetTextureID("mwc/icons/ghosts_l115/weapon")
killicon.Add("mwc_iw6_l115", "mwc/icons/ghosts_l115/kill", Color(255, 80, 0, 255))

function SWEP:DrawWeaponSelection(x, y, width, height, alpha)
    local w = math.min(width - 12, (height - 12) * 2)
    local h = w * 0.5
    surface.SetMaterial(icon)
    surface.SetDrawColor(255, 255, 255, alpha)
    surface.DrawTexturedRect(x + (width - w) * 0.5, y + (height - h) * 0.5, w, h)
end
