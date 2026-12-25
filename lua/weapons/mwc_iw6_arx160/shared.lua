AddCSLuaFile()
include("animations.lua")
include("ads_motion.lua")
include("customization.lua")

SWEP.Base = "mwc_base"
SWEP.PrintName = "ARX-160 (Ghosts)"
SWEP.Category = "Classic CoD"
SWEP.SubCategory = "Carbines"
SWEP.IWTracer = "iw6/assaultrifle"
SWEP.Spawnable = true
SWEP.AdminSpawnable = true
SWEP.Slot = 2
SWEP.HoldType = "Rifle"
SWEP.UseHands = true
SWEP.VModel = Model("models/weapons/mwc/c_iw6_arx160.mdl")
SWEP.WorldModel = Model("models/weapons/mwc/w_iw6_arx160.mdl")

SWEP.Trigger = {Time = 0}
SWEP.Primary.Sound = Sound("mwc_ghosts_arx160.fire")
SWEP.Primary.TrailingSound = Sound("mwc_ghosts_arx160.mechanical")
SWEP.SuppressedSound = Sound("mwc_ghosts_attachment.silenced_ar")
SWEP.DryFire = {Game = "iw6", Kind = "rifle"}
SWEP.Primary.Ammo = "ar2"
SWEP.Primary.ClipSize = 30
SWEP.Primary.DefaultClip = SWEP.Primary.ClipSize * 4
SWEP.Primary.MaxAmmo = 180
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

SWEP.Projectile = {Class = "mwc_bullet", Speed = 35039, Gravity = 8, Penetrate = true}
SWEP.IWSpread = {Stand = {3, 6}, Ducked = {2.5, 5.25}, Prone = {2.25, 4.5},
    DecayRate = 3.5, FireAdd = 0.56, TurnAdd = 0, MoveAdd = 4.5, DuckedDecay = 1.05, ProneDecay = 1.1, Ads = 0}
SWEP.AdsMoveSpeedMultiplier = 1
SWEP.Cone = {Hip = 0.7, Ads = 0, Increase = 0.012, AdsMultiplier = 0, Max = 1.4, DecaySpeed = 0.8}
SWEP.Recoil = {
    ViewKick = {
        Hip = {Pitch = {10, 62}, Yaw = {40, -40}, MagMin = 30, CenterSpeed = 1500},
        Ads = {Pitch = {10, 60}, Yaw = {54, -54}, MagMin = 30, CenterSpeed = 1500}
    },
    GunKick = {
        Hip = {Pitch = {5, -15}, Yaw = {5, -5}, Accel = 800, SpeedMax = 2000, SpeedDecay = 16, StaticDecay = 20},
        Ads = {Pitch = {-25, 0}, Yaw = {0, -25}, Accel = 900, SpeedMax = 2000, SpeedDecay = 32, StaticDecay = 40,
            ReducedKick = {Bullets = 2, Percent = 85}},
        MaxPitch = 10, MaxYaw = 25
    },
    Shake = 0.5, AdsShakeMultiplier = 0.5
}
SWEP.Bullet = {
    Damage = {43, 17}, DropOffStartRange = 800 * 0.0254, EffectiveRange = (1400 - 800) * 0.0254,
    Range = 200, Tracer = true, NumBullets = 1, PhysicsMultiplier = 1,
    HeadshotMultiplier = 1.2 / 2,
    Penetration = {DamageMultiplier = 1, MaxCount = 2, Thickness = 16}
}
SWEP.GhostsRelativeLocationDamage = {
    [HITGROUP_GENERIC] = 1, [HITGROUP_HEAD] = 1.2,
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
    Aim = {Angles = Angle(-0.2308, 0, 0), Pos = Vector(-2.9007, -2.7913, 0.1957)},
    Idle = {Angles = Angle(0, 0, 0), Pos = Vector(0, 0, 0)}
}
SWEP.WorldModelOffsets = {Bone = "ValveBiped.Bip01_R_Hand", Angles = Angle(0, 0, 0), Pos = Vector(0, 0, 0)}

SWEP.UniversalSightMounts = {
    att_ghosts_reflex = {Bone = "tag_red_dot", Position = Vector(), AimPos = Vector(0, 0.415, -0.1584), AimAng = Angle(0.1679, 0, 0)},
    att_ghosts_eotech = {Bone = "tag_eotech", Position = Vector(), AimPos = Vector(-0.0156, 1.1993, -0.1263), AimAng = Angle(0.1853, 0, 0)},
    att_ghosts_acog = {Bone = "tag_acog_2", Position = Vector(), AimPos = Vector(0, 2.8358, 0.0843), AimAng = Angle(0.2483, 0, 0)},
    att_ghosts_thermal_hybrid = {Bone = "tag_thermal_scope", Position = Vector(), AimPos = Vector(-0.0019, 1.6573, -0.05), AimAng = Angle(0.2308, 0, 0)},
    att_ghosts_vmr = {Bone = "tag_variable_zoom_reflex", Position = Vector(), AimPos = Vector(0.0105, -0.9364, -0.2266), AimAng = Angle(0.2308, 0.035, 0)},
    att_ghosts_tracker = {Bone = "tag_target_finder", Position = Vector(), AimPos = Vector(-0.0029, -0.9936, -0.1989), AimAng = Angle(-0.0839, 0, 0)}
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
    Hip = {Amount = 15, Speed = 5}, Ads = {Amount = 35, Speed = 1.25},
    CrouchFactor = 1, ProneFactor = 0.4, AdsLerp = {Start = 0.35, Time = 6}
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

SWEP.SlideLock = {
    Bone = "reload0_jnt",
    Back = 1.1384,
    Clips = {fire = 2 / 5, fire_gl = 2 / 5, fire_shotty = 2 / 5, grip_fire = 2 / 5, fire_last = 2 / 5, fire_last_gl = 2 / 5, fire_last_shotty = 2 / 5, grip_fire_last = 2 / 5, reload_empty = false, grip_reload_empty = false, reload_empty_gl = false, reload_empty_shotty = false}
}
if CLIENT then
    require("mwc_slidelock")
    local slidelock = rawget(_G, "mwc_slidelock")
    function SWEP:BuildViewModelBonePositions(vm, numbones)
        if BaseClass().BuildViewModelBonePositions then BaseClass().BuildViewModelBonePositions(self, vm, numbones) end
        local lock = self.SlideLock
        if not lock or not slidelock then return end
        slidelock.Hold(vm, lock, lock.Bone, self:Clip1(), vm:GetSequenceName(vm:GetSequence()), vm:GetCycle())
    end
end

require("mwc_ghosts_attachments")
mwc_ghosts_attachments.ConfigureWeapon(SWEP, "iw6", "ar", {
    Families = {xmags = true, fmj = true, firetypesingle = true, firetypeburst = true, grip = true, shotgun = true, gl = true, reflex = true, acog = true, eotech = true, thermal = true, flashsuppress = true, silencer = true, barrelrange = true, hybrid = true, tracker = true},
    Mounts = {muzzle = {Bone = "tag_silencer", Position = Vector(), Angles = Angle()}, grip = {Bone = "tag_folding_grip", Position = Vector(), Angles = Angle()}},
    Variants = {gl = "glarx160"}
})
table.insert(SWEP.Customization, {"att_ghosts_scope_lens", "att_ghosts_variable_lens"})
table.insert(SWEP.Customization, {"att_ghosts_arx160_laserlight"})

function SWEP:Initialize()
    BaseClass().Initialize(self)
    self:AddFlag("LaserOn")
end

mwc_ghosts_attachments.AddDerivedOptics(SWEP, "att_ghosts_reflex", {"att_iw7_reflex", "att_iw7_elo", "att_iw7_phase", "att_iw7_scout", "att_iw7_thermal", "att_iw4_acog", "att_iw4_eotech"})

if CLIENT then
    require("mwc_lasers")
    require("mwc_iw_lasers")

    local function laserReady(self)
        if self:HasFlag("Reloading") or self:HasFlag("Holstering") or self:HasFlag("Drawing") then return false end
        if self:HasFlag("Sprinting") or self:HasFlag("UsingUnderbarrel") then return false end
        if not self:HasFlag("LaserOn") then return false end
        local owner = self:GetOwner()
        return IsValid(owner) and owner:Alive()
    end

    function SWEP:DrawViewModelOverlay(vm)
        if not IsValid(vm) or not laserReady(self) then return end
        local attId = vm:LookupAttachment("laser")
        local att = attId and attId > 0 and vm:GetAttachment(attId) or nil
        if not att or not att.Ang then return end
        mwc_lasers.BeginView()
        mwc_iw_lasers.Draw("iw4", self, att.Pos, att.Ang:Forward(), true)
    end

    function SWEP:RenderOverride(flags)
        BaseClass().RenderOverride(self, flags)
        if not laserReady(self) then return end
        local owner = self:GetOwner()
        if owner == LocalPlayer() and not owner:ShouldDrawLocalPlayer() then return end
        local attId = self:LookupAttachment("laser")
        local att = attId and attId > 0 and self:GetAttachment(attId) or nil
        if not att or not att.Ang then return end
        mwc_iw_lasers.Draw("iw4", self, att.Pos, att.Ang:Forward(), false)
    end

    local icon = Material("mwc/icons/ghosts_arx160/weapon")
    SWEP.WepSelectIcon = surface.GetTextureID("mwc/icons/ghosts_arx160/weapon")
    killicon.Add("mwc_iw6_arx160", "mwc/icons/ghosts_arx160/kill", Color(255, 80, 0, 255))

    function SWEP:DrawWeaponSelection(x, y, width, height, alpha)
        local w = math.min(width - 12, (height - 12) * 2)
        surface.SetMaterial(icon)
        surface.SetDrawColor(255, 255, 255, alpha)
        surface.DrawTexturedRect(x + (width - w) * 0.5, y + (height - w * 0.5) * 0.5, w, w * 0.5)
    end
end
