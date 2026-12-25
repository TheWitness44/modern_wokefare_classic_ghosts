AddCSLuaFile()
include("animations.lua")
include("ads_motion.lua")
include("customization.lua")

SWEP.Base = "mwc_base"
SWEP.PrintName = "SC-2010"
SWEP.Category = "Classic CoD"
SWEP.SubCategory = "Battle Rifles"
SWEP.IWTracer = "iw6/assaultrifle"
SWEP.Spawnable = true
SWEP.AdminSpawnable = true
SWEP.Slot = 2
SWEP.HoldType = "Rifle"
SWEP.UseHands = true
SWEP.VModel = Model("models/weapons/mwc/c_iw6_sc2010.mdl")
SWEP.WorldModel = Model("models/weapons/mwc/w_iw6_sc2010.mdl")

SWEP.Trigger = {Time = 0}
SWEP.Primary.Sound = Sound("mwc_ghosts_sc2010.fire")
SWEP.Primary.TrailingSound = Sound("mwc_ghosts_sc2010.mechanical")
SWEP.SuppressedSound = Sound("mwc_ghosts_attachment.silenced_ar")
SWEP.DryFire = {Game = "iw6", Kind = "rifle"}
SWEP.Primary.Ammo = "ar2"
SWEP.Primary.ClipSize = 20
SWEP.Primary.DefaultClip = SWEP.Primary.ClipSize * 4
SWEP.Primary.MaxAmmo = 120
SWEP.Primary.Automatic = true
SWEP.Primary.BurstRounds = 1
SWEP.Primary.BurstDelay = 0
SWEP.Primary.RPM = 60000 / 80
SWEP.CanChamberRound = false
SWEP.CanDisableAimReload = false
SWEP.ReloadRechambers = false
SWEP.Firemodes = {
    {Name = "Full Auto", OnSet = function(self) self.Primary.Automatic = true return "Firemode_Auto" end}
}

SWEP.Projectile = {Class = "mwc_bullet", Speed = 33465, Gravity = 8, Penetrate = true}
SWEP.IWSpread = {Stand = {3.5, 7}, Ducked = {3, 6}, Prone = {2.5, 5},
    DecayRate = 4, FireAdd = 0.6, TurnAdd = 0, MoveAdd = 5, DuckedDecay = 1.05, ProneDecay = 1.1, Ads = 0}
SWEP.AdsMoveSpeedMultiplier = 1
SWEP.Cone = {Hip = 0.7, Ads = 0, Increase = 0.012, AdsMultiplier = 0, Max = 1.4, DecaySpeed = 0.8}
SWEP.Recoil = {
    ViewKick = {
        Hip = {Pitch = {-20, 40}, Yaw = {50, -50}, CenterSpeed = 1500},
        Ads = {Pitch = {-20, 40}, Yaw = {45, -45}, CenterSpeed = 1400}
    },
    GunKick = {
        Hip = {Pitch = {5, -15}, Yaw = {5, -5}, Accel = 800, SpeedMax = 2000, SpeedDecay = 16, StaticDecay = 20},
        Ads = {Pitch = {0, 15}, Yaw = {-5, 15}, Accel = 800, SpeedMax = 2000, SpeedDecay = 32, StaticDecay = 40,
            ReducedKick = {Bullets = 1, Percent = 80}},
        MaxPitch = 10, MaxYaw = 25
    },
    Shake = 0.5, AdsShakeMultiplier = 0.5
}
SWEP.Bullet = {
    Damage = {35, 20}, DropOffStartRange = 896 * 0.0254, EffectiveRange = (1700 - 896) * 0.0254,
    Range = 200, Tracer = true, NumBullets = 1, PhysicsMultiplier = 1,
    HeadshotMultiplier = 1.5 / 2,
    Penetration = {DamageMultiplier = 1, MaxCount = 2, Thickness = 16}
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
SWEP.GhostsMuzzleFX = {Class = "ar", ViewAttachment = "muzzle", WorldAttachment = "muzzle"}
SWEP.Shell = "mwc_shelleject_556"
SWEP.ShellEject = {View = "iw6:vfx/gameplay/shell_eject/ar/vfx_se_ar_view", World = "iw6:vfx/gameplay/shell_eject/ar/vfx_se_ar_world"}

SWEP.Zoom = {
    CanHoldBreath = false, IdleSway = 1, FovMultiplier = 50 / 65,
    ViewModelFovMultiplier = 1, BreathingMultiplier = 1, MovementMultiplier = 1,
    AdsZoomInFrac = 0.5, AdsZoomOutFrac = 0.4,
    AdsViewBobMult = 0.2,
    Blur = {EyeFocusDistance = 10}
}
SWEP.ViewModelOffsets = {
    Aim = {Angles = Angle(-1.2555, 0, 0), Pos = Vector(-2.7748, -2.2676, 0.5117)},
    Idle = {Angles = Angle(0, 0, 0), Pos = Vector(0, 0, 0)}
}
SWEP.WorldModelOffsets = {Bone = "ValveBiped.Bip01_R_Hand", Angles = Angle(0, 0, 0), Pos = Vector(0, 0, 0)}

SWEP.UniversalSightMounts = {
    att_ghosts_reflex = {Bone = "tag_red_dot", Position = Vector(), AimPos = Vector(-0.0193, 1.3509, -0.8252), AimAng = Angle(0.0175, 0, 0)},
    att_ghosts_eotech = {Bone = "tag_eotech", Position = Vector(), AimPos = Vector(-0.0193, 1.0454, -0.6461), AimAng = Angle(0.007, 0, 0)},
    att_ghosts_acog = {Bone = "tag_acog_2", Position = Vector(), AimPos = Vector(-0.022, 2.1514, -0.6152), AimAng = Angle(0.007, 0, 0)},
    att_ghosts_thermal_hybrid = {Bone = "tag_thermal_scope", Position = Vector(), AimPos = Vector(-0.0315, 2.3424, -0.658), AimAng = Angle(-0.028, 0, 0)},
    att_ghosts_vmr = {Bone = "tag_variable_zoom_reflex", Position = Vector(), AimPos = Vector(-0.042, -0.118, -0.9834), AimAng = Angle(-0.1259, 0, 0)},
    att_ghosts_tracker = {Bone = "tag_target_finder", Position = Vector(), AimPos = Vector(-0.0313, -1.2793, -0.828), AimAng = Angle(-0.6225, 0, 0)}
}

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
    Hip = {Amount = 15, Speed = 5}, Ads = {Amount = 40, Speed = 2},
    CrouchFactor = 1, ProneFactor = 0.4, AdsLerp = {Start = 0.25, Time = 4}
}
SWEP.IWSway = {
    Hip = {MaxAngle = 15, LerpSpeed = 4, PitchScale = -1, YawScale = -1, HorizScale = 0.3, VertScale = 0.1},
    Ads = {MaxAngle = 0.7, LerpSpeed = 8, PitchScale = 0.1, YawScale = 0.1, HorizScale = 0.14, VertScale = 0.2}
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
    if attachment.Slot == 1 then self:DoBodygroup("irons", attachment.Reticle and 1 or 0) end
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
mwc_ghosts_attachments.ConfigureWeapon(SWEP, "iw6", "ar", {
    Families = {xmags = true, fmj = true, firetypesingle = true, firetypeburst = true, grip = true, shotgun = true, gl = true, reflex = true, acog = true, eotech = true, thermal = true, flashsuppress = true, silencer = true, barrelrange = true, hybrid = true, tracker = true},
    Mounts = {muzzle = {Bone = "tag_silencer", Position = Vector(), Angles = Angle()}, grip = {Bone = "tag_folding_grip", Position = Vector(), Angles = Angle()}}
})
table.insert(SWEP.Customization, {"att_ghosts_scope_lens", "att_ghosts_variable_lens"})
mwc_ghosts_attachments.AddDerivedOptics(SWEP, "att_ghosts_reflex", {"att_iw7_reflex", "att_iw7_elo", "att_iw7_phase", "att_iw7_scout", "att_iw7_thermal", "att_iw4_acog", "att_iw4_eotech"})

if CLIENT then
    local icon = Material("mwc/icons/ghosts_sc2010/weapon")
    SWEP.WepSelectIcon = surface.GetTextureID("mwc/icons/ghosts_sc2010/weapon")
    killicon.Add("mwc_iw6_sc2010", "mwc/icons/ghosts_sc2010/kill", Color(255, 80, 0, 255))

    function SWEP:DrawWeaponSelection(x, y, width, height, alpha)
        local w = math.min(width - 12, (height - 12) * 2)
        surface.SetMaterial(icon)
        surface.SetDrawColor(255, 255, 255, alpha)
        surface.DrawTexturedRect(x + (width - w) * 0.5, y + (height - w * 0.5) * 0.5, w, w * 0.5)
    end
end
