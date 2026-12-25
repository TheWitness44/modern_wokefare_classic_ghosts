AddCSLuaFile()
include("animations.lua")
include("ads_motion.lua")
include("recoil_motion.lua")
include("customization.lua")

SWEP.Base = "mwc_base"
SWEP.PrintName = "Evo Pro III"
SWEP.Category = "Classic CoD"
SWEP.SubCategory = "Submachine Guns"
SWEP.IWTracer = "iw6/smg"
SWEP.Spawnable = true
SWEP.AdminSpawnable = true
SWEP.Slot = 2
SWEP.HoldType = "Rifle"
SWEP.VModel = Model("models/weapons/mwc/c_iw6_ripper.mdl")
SWEP.WorldModel = Model("models/weapons/mwc/w_iw6_ripper.mdl")

SWEP.Trigger = {Time = 0}
SWEP.Primary.Sound = Sound("mwc_ghosts_ripper.fire")
SWEP.Primary.TrailingSound = Sound("mwc_ghosts_ripper.mechanical")
SWEP.DryFire = {Game = "iw6", Kind = "pistol"}
SWEP.Primary.Ammo = "smg1"
SWEP.Primary.ClipSize = 32
SWEP.Primary.DefaultClip = SWEP.Primary.ClipSize * 4
SWEP.Primary.MaxAmmo = 192
SWEP.Primary.Automatic = true
SWEP.Primary.BurstRounds = 1
SWEP.Primary.BurstDelay = 0
SWEP.Primary.RPM = 60000 / 62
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

SWEP.Projectile = {Class = "mwc_bullet", Speed = 26772, Gravity = 8, Penetrate = true}
SWEP.IWSpread = {Stand = {3, 6}, Ducked = {2.5, 5.25}, Prone = {2.25, 4.5},
    DecayRate = 3, FireAdd = 0.52, TurnAdd = 0, MoveAdd = 4, DuckedDecay = 1, ProneDecay = 1,
    Ads = 0}
SWEP.AdsMoveSpeedMultiplier = 2
SWEP.Cone = {Hip = 0.6, Ads = 0, Increase = 0.0104, AdsMultiplier = 0, Max = 1.2, DecaySpeed = 0.6}
SWEP.Recoil = {
    ViewKick = {
        Hip = {Pitch = {-40, 60}, Yaw = {50, -50}, CenterSpeed = 1600},
        Ads = {Pitch = {-40, 60}, Yaw = {50, -50}, MagMin = 10, CenterSpeed = 1500}
    },
    GunKick = {
        Hip = {Pitch = {-25, 0}, Yaw = {0, -30}, Accel = 1000, SpeedMax = 1200, SpeedDecay = 100, StaticDecay = 100},
        Ads = {Pitch = {-5, 0}, Yaw = {15, -15}, Accel = 700, SpeedMax = 2600, SpeedDecay = 35, StaticDecay = 10},
        MaxPitch = 6, MaxYaw = 6
    },
    Shake = 0.4, AdsShakeMultiplier = 0.5
}
SWEP.Bullet = {
    Damage = {34, 24}, DropOffStartRange = 384 * 0.0254, EffectiveRange = (768 - 384) * 0.0254,
    Range = 150, Tracer = true, NumBullets = 1, PhysicsMultiplier = 1,
    HeadshotMultiplier = 0.75,
    Penetration = {DamageMultiplier = 1, MaxCount = 2, Thickness = 12}
}
SWEP.ParticleEffects = {
    MuzzleFlash = "mwb_muzzle_sr_0", MuzzleFlash_Suppressed = "mwb_suppressor_0",
    Ejection = "mwb_shell_eject", Overheating = "AC_muzzle_pistol_smoke_barrel"
}
SWEP.GhostsMuzzleFX = {Class = "smg", ViewAttachment = "muzzle", WorldAttachment = "muzzle"}
SWEP.BarrelSmoke = {
    Particle = "AC_muzzle_minigun_smoke_barrel", Attachment = "muzzle",
    ShotTemperatureIncrease = 8, TemperatureThreshold = 100, TemperatureCooldown = 65
}
SWEP.Shell = "mwc_shelleject_9mm"
SWEP.ShellEject = {View = "iw6:fx/shellejects/pistol_view", World = "iw6:fx/shellejects/pistol"}
SWEP.EjectPoints = {eject = Vector(-6.7, -0.70, 1.3)}
SWEP.Zoom = {
    CanHoldBreath = false, IdleSway = 1, FovMultiplier = 55 / 65,
    ViewModelFovMultiplier = 1, BreathingMultiplier = 1, MovementMultiplier = 1,
    AdsZoomInFrac = 0.5, AdsZoomOutFrac = 0.4,
    Blur = {EyeFocusDistance = 10}
}
SWEP.ViewModelOffsets = {
    Aim = {Angles = Angle(0, 0, 0), Pos = Vector(-3.00581, -5.13836, 0.0004)},
    Idle = {Angles = Angle(0, 0, 0), Pos = Vector(0, 0, 0)}
}
SWEP.WorldModelOffsets = {
    Bone = "ValveBiped.Bip01_R_Hand", Angles = Angle(0, 0, 0), Pos = Vector(0, 0, 0)
}
SWEP.UniversalSightMounts = {
    att_ghosts_reflex = {Bone = "tag_scope", WorldBone = "tag_evo_scope", Position = Vector(0, 0.4, -0.388), Bodygroups = {sight = 1}, AimPos = Vector(0, 1.0014, -0.3803), AimAng = Angle(0, 0, 0)},
    att_ghosts_eotech = {Bone = "tag_scope", WorldBone = "tag_evo_scope", Position = Vector(0, 0.55, 0.02), Bodygroups = {sight = 1}, AimPos = Vector(0, 2.0514, -0.4503), AimAng = Angle(0, 0, 0)},
    att_ghosts_acog = {Bone = "tag_scope", WorldBone = "tag_evo_scope", Position = Vector(0, 0.1, -0.333), Bodygroups = {sight = 1}, AimPos = Vector(0, 3.8014, -0.1926), AimAng = Angle(0, 0, 0)},
    att_ghosts_vmr = {Bone = "tag_scope", WorldBone = "tag_evo_scope", Position = Vector(0, 0.4, -0.41), Bodygroups = {sight = 1}, AimPos = Vector(0, 1.5014, -0.5438), AimAng = Angle(0, 0, 0)},
    att_ghosts_tracker = {Bone = "tag_scope", WorldBone = "tag_evo_scope", Position = Vector(0, -0.25, -0.471), Bodygroups = {sight = 1}, AimPos = Vector(0, 1.1514, -0.4536), AimAng = Angle(0, 0, 0)},
    att_ghosts_thermal_hybrid = {Bone = "tag_scope", WorldBone = "tag_evo_scope", Position = Vector(0, -0.2, -0.506), Bodygroups = {sight = 1}, AimPos = Vector(0, 3.1014, -0.1715), AimAng = Angle(0, 0, 0)}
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
    Hip = {Amount = 15, Speed = 5}, Ads = {Amount = 30, Speed = 4},
    CrouchFactor = 0.75, ProneFactor = 0.4, AdsLerp = {Start = 0.25, Time = 2.5}
}
SWEP.IWSway = {
    Hip = {MaxAngle = 15, LerpSpeed = 4, PitchScale = -1, YawScale = -1, HorizScale = 0.3, VertScale = 0.1},
    Ads = {MaxAngle = 0.25, LerpSpeed = 8, PitchScale = 0.1, YawScale = 0.1, HorizScale = 0.3, VertScale = 0.2}
}
SWEP.ClassicSprintLoop = true
SWEP.DisableTacStance = true

function SWEP:GetTranslatedAnimIndex(index)
    if self:GetAimDelta() > 0.5 and (index == "Fire" or index == "Fire_Last") then
        return "Fire_Ads"
    end
    return index
end

function SWEP:GetIdleAnimation()
    if self:HasFlag("Sprinting") then
        return self:HasFlag("SuperSprint") and "Super_Sprint_Loop" or "Sprint_Loop"
    end
    return "Idle"
end

local GHOSTS_FOV = 65
local ZOOM_SMG = 55 / GHOSTS_FOV
local ZOOM_ASLT = 50 / GHOSTS_FOV
local ASLT_FIRE_TIME_SCALE = 1.44
local ASLT_RANGE_SCALE = 2.5
local FLIP_POSE = "evo_flip"
local FRONT_POSE = "evo_front"
local BACKUP_FRONT_POSE = 0.60

local function BaseClass()
    return weapons.GetStored("mwc_base")
end

function SWEP:SetupDataTables()
    BaseClass().SetupDataTables(self)
    self:CustomNetworkVar("Bool", "Aslt")
    self:CustomNetworkVar("Float", "AsltToggleTime")
end

function SWEP:InAsltFire()
    return self:GetAslt() and self:HasFlag("Aiming")
end

include("hybrid.lua")

function SWEP:GetPrimaryDelay()
    local delay = BaseClass().GetPrimaryDelay(self)
    return self:GetAslt() and delay * ASLT_FIRE_TIME_SCALE or delay
end

function SWEP:GetStatPrimaryModifiers()
    if self:GetAslt() then
        return {Range = ASLT_RANGE_SCALE, FireDelay = ASLT_FIRE_TIME_SCALE, Label = "Ripper: rifle mode while aiming"}
    end
    return {Label = "Ripper: SMG mode"}
end

function SWEP:BulletCallbackInternal(tbl, attacker, tr, dmgInfo)
    tbl = tbl or self.Bullet

    if self:InAsltFire() then
        local scaled = table.Copy(tbl)
        scaled.DropOffStartRange = tbl.DropOffStartRange * ASLT_RANGE_SCALE
        scaled.EffectiveRange = tbl.EffectiveRange * ASLT_RANGE_SCALE
        tbl = scaled
    end

    return BaseClass().BulletCallbackInternal(self, tbl, attacker, tr, dmgInfo)
end

function SWEP:PostAttachment(attachment)
    if attachment.ReticleHybrid and not attachment.HybridOffset
        and self.UniversalSightMounts and self.UniversalSightMounts[attachment.ClassName] then
        attachment.HybridAimPos, attachment.HybridAimAng = attachment.AimPos, attachment.AimAng
    end
end

function SWEP:BuildCustomizedGun()
    BaseClass().BuildCustomizedGun(self)
    if self.SyncHybridAimMode then self:SyncHybridAimMode() end
end

function SWEP:Think()
    BaseClass().Think(self)

    if self:GetCurrentTask() == 0 and self.SyncHybridAimMode then
        self:SyncHybridAimMode()
    end

    if CLIENT then
        self:UpdateHybridFlip()
    end
end

if CLIENT then
    local STOWED_MATERIALS = {ghosts_ripper_screen = true, ghosts_ripper_reticle = true}
    local STOW_FRAME_UP, STOW_FRAME_DOWN = 8.4, 15.85
    local STOWED_OVERRIDE = "!mwc_ripper_stowed"
    CreateMaterial("mwc_ripper_stowed", "UnlitGeneric", {["$no_draw"] = "1", ["$translucent"] = "1",
        ["$alpha"] = "0"})

    local function stowedIndices(vm)
        local model = vm:GetModel()
        if vm.m_RipperStowModel ~= model then
            vm.m_RipperStowModel, vm.m_RipperStowIndices = model, {}
            for i, mat in ipairs(vm:GetMaterials()) do
                if STOWED_MATERIALS[string.GetFileFromFilename(mat)] then
                    table.insert(vm.m_RipperStowIndices, i - 1)
                end
            end
        end
        return vm.m_RipperStowIndices
    end

    function SWEP:UpdateScreenStow(vm, frame)
        local hide = frame < STOW_FRAME_UP or frame > STOW_FRAME_DOWN
        for _, index in ipairs(stowedIndices(vm)) do
            vm:SetSubMaterial(index, hide and STOWED_OVERRIDE or nil)
        end
    end

    function SWEP:UpdateHybridFlip(vm)
        vm = vm or self:GetViewModel()
        local reloading = self:HasFlag("Reloading")
            or IsValid(vm) and string.StartWith(tostring(vm.m_LastSequenceIndex), "Reload")
        local flip = self:GetHybridFlipFraction()
        local front = reloading and 0 or self:GetAimDelta()

        self.m_HybridFlip, self.m_HybridFront = flip, front
        local hasSight = self:GetSight() ~= nil
        if not hasSight then
            self.Zoom.FovMultiplier = Lerp(flip, ZOOM_SMG, ZOOM_ASLT)
            self.Zoom.ViewModelFovMultiplier = self.Zoom.FovMultiplier
        end

        if IsValid(vm) then
            if hasSight then
                vm:SetPoseParameter(FLIP_POSE, 0)
                self:UpdateScreenStow(vm, 0)
                vm:SetPoseParameter(FRONT_POSE, 0)
            elseif self.RipperBackupIrons then
                vm:SetPoseParameter(FLIP_POSE, 0)
                self:UpdateScreenStow(vm, 0)
                vm:SetPoseParameter(FRONT_POSE, BACKUP_FRONT_POSE)
            else
                vm:SetPoseParameter(FLIP_POSE, self:GetHybridSightFrame())
                self:UpdateScreenStow(vm, self:GetHybridSightFrame())
                vm:SetPoseParameter(FRONT_POSE, front)
            end
            if vm.m_LastSequenceIndex == self:GetHybridSwitchAnimation() then
                vm:SetCycle(self:GetHybridSwitchFraction())
            end
        end
    end

    function SWEP:SetPoseParameters(vm)
        BaseClass().SetPoseParameters(self, vm)
        self:UpdateHybridFlip(vm)
    end

    local icon = Material("mwc/icons/ghosts_ripper/weapon")
    SWEP.WepSelectIcon = surface.GetTextureID("mwc/icons/ghosts_ripper/weapon")
    killicon.Add("mwc_iw6_ripper", "mwc/icons/ghosts_ripper/kill", Color(255, 80, 0, 255))

    function SWEP:DrawWeaponSelection(x, y, width, height, alpha)
        local w = math.min(width - 12, (height - 12) * 2)
        local h = w * 0.5
        surface.SetMaterial(icon)
        surface.SetDrawColor(255, 255, 255, alpha)
        surface.DrawTexturedRect(x + (width - w) * 0.5, y + (height - h) * 0.5, w, h)
    end
end

require("mwc_ghosts_attachments")
mwc_ghosts_attachments.ConfigureWeapon(SWEP, "iw6", "smg", {
    HiddenGrip = true,
    SoundClass = "ripper",
    Variants = {grip = "griphide", hybrid = "hybridsmg", tracker = "trackersmg", thermal = "thermalsmg"},
    Families = {firetypeburst = true, firetypesingle = true, silencer = true, barrelrange = true, flashsuppress = true,
        grip = true, xmags = true, fmj = true, rof = true,
        reflex = true, eotech = true, acog = true, hybrid = true, tracker = true, thermal = true},
    Mounts = {muzzle = {Bone = "tag_flash", Position = Vector(), Angles = Angle()}}
})
