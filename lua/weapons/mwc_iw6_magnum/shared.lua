AddCSLuaFile()
include("animations.lua")
include("ads_motion.lua")
include("customization.lua")
AddCSLuaFile("mwc_iw4/akimbo.lua")
include("mwc_iw4/akimbo.lua")

SWEP.Base = "mwc_base"
SWEP.PrintName = ".454 Roaring Wolf"
SWEP.Category = "Classic CoD"
SWEP.SubCategory = "Pistols"
SWEP.IWTracer = "iw6/pistol"
SWEP.Spawnable = true
SWEP.AdminSpawnable = true
SWEP.Slot = 1
SWEP.HoldType = "Pistol"
SWEP.UseHands = true
SWEP.VModel = Model("models/weapons/mwc/c_iw6_magnum.mdl")
SWEP.WorldModel = Model("models/weapons/mwc/w_iw6_magnum.mdl")

SWEP.Trigger = {Time = 0}
SWEP.Primary.Sound = Sound("mwc_ghosts_magnum.fire")
SWEP.Primary.TrailingSound = Sound("mwc_ghosts_magnum.mechanical")
SWEP.SuppressedSound = Sound("mwc_ghosts_attachment.silenced_pistol")
SWEP.AkimboSound = SWEP.Primary.Sound
SWEP.AkimboSuppressedSound = SWEP.SuppressedSound
SWEP.DryFire = {Game = "iw6", Kind = "pistol"}
SWEP.Primary.Ammo = "pistol"
SWEP.Primary.ClipSize = 6
SWEP.Primary.DefaultClip = 36
SWEP.Primary.MaxAmmo = 72
SWEP.Primary.Automatic = false
SWEP.Primary.BurstRounds = 1
SWEP.Primary.BurstDelay = 0
SWEP.Primary.RPM = 60000 / 300
SWEP.CanChamberRound = false
SWEP.CanDisableAimReload = false
SWEP.ReloadRechambers = false
SWEP.Firemodes = {
    {Name = "Semi Auto", OnSet = function(self) self.Primary.Automatic = false return "Firemode_Semi" end}
}

SWEP.Projectile = {Class = "mwc_bullet", Speed = 17323, Gravity = 8, Penetrate = true}
SWEP.IWSpread = {Stand = {4, 7}, Ducked = {3.5, 6}, Prone = {2.5, 5},
    DecayRate = 4, FireAdd = 1, TurnAdd = 0, MoveAdd = 4.5, DuckedDecay = 1, ProneDecay = 1, Ads = 0}
SWEP.AdsMoveSpeedMultiplier = 2
SWEP.Cone = {Hip = 0.7, Ads = 0, Increase = 0.012, AdsMultiplier = 0, Max = 1.4, DecaySpeed = 0.8}
SWEP.AkimboStats = {
    IWSpread = {Stand = {5, 8.75}, Ducked = {4.375, 7.5}, Prone = {3.125, 6.25}},
    MaxAmmo = 144,
    IWMotion = {DuckedOfs = {0, 0, 0}, ProneOfs = {2, 0, -1.6}}
}
SWEP.Tactical = false
SWEP.GhostsTactical = false
SWEP.QuickKnifeOwn = false
SWEP.TacticalStats = {
    Aim = {Pos = Vector(-2.5903, -0.0092, 0.6308), Angles = Angle(0.8323, 0, 0)},
    Melee = {Animation = "Melee_Own", ChargeAnimation = "Melee_Own", SwipeDelay = 0.08, ChargeDelay = 0.08, SwipeTime = 0.53, ChargeTime = 0.53}
}
SWEP.Recoil = {
    ViewKick = {
        Hip = {Pitch = {25, 45}, Yaw = {55, -55}, CenterSpeed = 750},
        Ads = {Pitch = {60, 35}, Yaw = {-65, -40}, CenterSpeed = 600}
    },
    GunKick = {
        Hip = {Pitch = {0, 0}, Yaw = {0, 0}, Accel = 1000, SpeedMax = 1200, SpeedDecay = 100, StaticDecay = 2},
        Ads = {Pitch = {0, 0}, Yaw = {0, 0}, Accel = 0, SpeedMax = 0, SpeedDecay = 25, StaticDecay = 50,
            ReducedKick = {Bullets = 0, Percent = 100}},
        MaxPitch = 10, MaxYaw = 25
    },
    Shake = 0.5, AdsShakeMultiplier = 0.5
}
SWEP.Bullet = {
    Damage = {73, 34}, DropOffStartRange = 192 * 0.0254, EffectiveRange = (1200 - 192) * 0.0254,
    Range = 200, Tracer = true, NumBullets = 1, PhysicsMultiplier = 1,
    HeadshotMultiplier = 1.6 / 2,
    Penetration = {DamageMultiplier = 1, MaxCount = 1, Thickness = 12}
}
SWEP.GhostsRelativeLocationDamage = {
    [HITGROUP_GENERIC] = 1, [HITGROUP_HEAD] = 1.6,
    [HITGROUP_CHEST] = 1.4, [HITGROUP_STOMACH] = 1,
    [HITGROUP_LEFTARM] = 1, [HITGROUP_RIGHTARM] = 1,
    [HITGROUP_LEFTLEG] = 1, [HITGROUP_RIGHTLEG] = 1
}
SWEP.ParticleEffects = {
    MuzzleFlash = "mwb_muzzle_ar_0", MuzzleFlash_Suppressed = "mwb_suppressor_0",
    Ejection = "mwb_shell_eject", Overheating = "AC_muzzle_pistol_smoke_barrel"
}
SWEP.GhostsMuzzleFX = {Class = "smg", ViewAttachment = "muzzle", WorldAttachment = "muzzle"}
SWEP.Shell = "mwc_shelleject_9mm"

SWEP.Zoom = {
    CanHoldBreath = false, IdleSway = 1, FovMultiplier = 65 / 65,
    ViewModelFovMultiplier = 1, BreathingMultiplier = 1, MovementMultiplier = 1,
    AdsZoomInFrac = 0.42, AdsZoomOutFrac = 0.08,
    AdsViewBobMult = 0.25,
    Blur = {EyeFocusDistance = 10}
}
SWEP.ViewModelOffsets = {
    Aim = {Angles = Angle(0.6295, 0, 0), Pos = Vector(-4.8106, -0.0183, 1.6654)},
    Idle = {Angles = Angle(0, 0, 0), Pos = Vector(0, 0, 0)}
}
SWEP.WorldModelOffsets = {Bone = "ValveBiped.Bip01_R_Hand", Angles = Angle(0, 0, 0), Pos = Vector(0, 0, 0)}

SWEP.UniversalSightMounts = {
    att_ghosts_reflex = {Bone = "tag_red_dot", Position = Vector(), AimPos = Vector(0.001, -11.3468, -1.5748), AimAng = Angle(-0.6295, 0, 0)},
    att_ghosts_acog = {Bone = "tag_acog_2", Position = Vector(), AimPos = Vector(0.0005, -6.0554, -1.3809), AimAng = Angle(-0.6295, 0, 0)},
    att_ghosts_vmr = {Bone = "tag_acog_2", Position = Vector(0, 2.35, -0.1), AimPos = Vector(0.001, -11.9298, -1.709), AimAng = Angle(-0.6295, 0, 0)},
    att_ghosts_tracker = {Bone = "tag_acog_2", Position = Vector(0, 1.95, -0.1), AimPos = Vector(0.001, -12.5298, -1.6818), AimAng = Angle(-0.6295, 0, 0)},
    att_ghosts_thermal_hybrid = {Bone = "tag_acog_2", Position = Vector(0, 1.85, -0.1), AimPos = Vector(0.001, -7.06, -1.4328), AimAng = Angle(-0.6295, 0, 0)},
    att_ghosts_cqt = {Bone = "tag_acog_2", Position = Vector(-0.20758, 2, 0.422), AimPos = Vector(0.001, -5.38, -1.5557), AimAng = Angle(-0.6295, 0, 0)}
}

SWEP.ProceduralMoveBob = true
SWEP.ProceduralIdleSway = true
SWEP.IdleSwayScale = 1
SWEP.IWMotion = {
    StandMove = {0, 0, -0.5}, StandRot = {0, 0, 0},
    StrafeMove = {0, 0.5, 0}, StrafeRot = {0, 0, 5},
    DuckedOfs = {0, 0, 0}, DuckedMove = {-0.5, 0, 0}, DuckedRot = {0, 0, 0},
    ProneOfs = {2, 0, -1.6}, ProneMove = {-20, -25, -95}, ProneRot = {0, 270, -300},
    PosMoveRate = 6, PosProneMoveRate = 0, PosRotRate = 6, PosProneRotRate = 0,
    StandMoveMinSpeed = 0, DuckedMoveMinSpeed = 0, ProneMoveMinSpeed = 0,
    AdsAimPitch = 0
}
SWEP.IWIdle = {
    Hip = {Amount = 15, Speed = 5}, Ads = {Amount = 15, Speed = 1},
    CrouchFactor = 0.8, ProneFactor = 0.6, AdsLerp = {Start = 0.5, Time = 4}
}
SWEP.IWSway = {
    Hip = {MaxAngle = 5, LerpSpeed = 4, PitchScale = 0.1, YawScale = 0.1, HorizScale = 0.3, VertScale = 0.5},
    Ads = {MaxAngle = 6, LerpSpeed = 6, PitchScale = 0.1, YawScale = 0.1, HorizScale = 0.1, VertScale = 0.25}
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

function SWEP:SetupDataTables()
    BaseClass().SetupDataTables(self)
    if self.SetupAkimboDataTables then self:SetupAkimboDataTables() end
end

function SWEP:Think()
    BaseClass().Think(self)
    if self.AkimboThink then self:AkimboThink() end
end

function SWEP:CanAim()
    if self.IsAkimbo and self:IsAkimbo() then return false end
    return BaseClass().CanAim(self)
end

function SWEP:GetAdsMotion()
    if self.Tactical and self:GetSight() == nil and self.AdsMotions and self.AdsMotions.tactical then
        return self.AdsMotions.tactical
    end
    return BaseClass().GetAdsMotion(self)
end

function SWEP:PostAttachment(attachment)
    if self.UpdateAkimbo then self:UpdateAkimbo() end
    self:DoBodygroup("knife", self.Tactical and 1 or 0)
    if CLIENT then
        local vm = self:GetViewModel()
        if IsValid(vm) and vm.UpdateAnimation ~= nil and isstring(vm.m_LastSequenceIndex) then
            local set = (self.IsAkimbo and self:IsAkimbo()) and "akimbo" or (self.Tactical and "tactical" or "plain")
            if vm.m_GhostsClipSet ~= set then
                vm.m_GhostsClipSet = set
                vm:UpdateAnimation()
            end
        end
    end
    if attachment.ReticleHybrid and not attachment.HybridOffset and self.UniversalSightMounts and self.UniversalSightMounts[attachment.ClassName] then
        attachment.HybridAimPos, attachment.HybridAimAng = attachment.AimPos, attachment.AimAng
    end
end

function SWEP:GetIdleAnimation()
    if self:HasFlag("Sprinting") then
        return self:HasFlag("SuperSprint") and "Super_Sprint_Loop" or "Sprint_Loop"
    end
    if self:Clip1() <= 0 and self.Animations and self.Animations.Idle_Empty then return "Idle_Empty" end
    return self:HasFlag("UsingUnderbarrel") and "Underbarrel_Idle" or "Idle"
end

if CLIENT then
    local HAMMER_BONE, HAMMER_BONE_L = "j_hammer", "lgun_j_hammer"
    local HAMMER_EMPTY_ANG = Angle(0, 0, 0)

    local function setBoneLocalAngle(vm, boneName, targetAng)
        local bone = vm:LookupBone(boneName)
        if not bone or bone < 0 then return end
        local parent = vm:GetBoneParent(bone)
        if not parent or parent < 0 then return end
        local own, base = vm:GetBoneMatrix(bone), vm:GetBoneMatrix(parent)
        if not own or not base then return end
        local relative = base:GetInverseTR() * own
        relative:SetAngles(targetAng)
        vm:SetBoneMatrix(bone, base * relative)
    end

    function SWEP:BuildViewModelBonePositions(vm, numbones)
        if BaseClass().BuildViewModelBonePositions then BaseClass().BuildViewModelBonePositions(self, vm, numbones) end
        if self.BuildAkimboBonePositions then self:BuildAkimboBonePositions(vm, numbones) end
        local sequence = vm:GetSequenceName(vm:GetSequence()) or ""
        local inEmptyReload = string.find(sequence, "reload_empty", 1, true) ~= nil
        if self:Clip1() <= 0 and not self:HasFlag("Reloading") and not inEmptyReload then
            setBoneLocalAngle(vm, HAMMER_BONE, HAMMER_EMPTY_ANG)
        end
        if self.IsAkimbo and self:IsAkimbo() then
            if self:GetAkimboClip() <= 0 and not (self.GetAkimboReloading and self:GetAkimboReloading()) then
                setBoneLocalAngle(vm, HAMMER_BONE_L, HAMMER_EMPTY_ANG)
            end
        end
    end
end

require("mwc_ghosts_attachments")
mwc_ghosts_attachments.ConfigureWeapon(SWEP, "iw6", "pistol", {
    Families = {flashsuppress = true, silencer = true, barrelrange = true, acog = true, fmj = true, reflex = true, hybrid = true, tracker = true, thermal = true},
    Mounts = {muzzle = {Bone = "tag_silencer", Position = Vector(), Angles = Angle()}}
})
table.insert(SWEP.Customization, {"att_iw4_none_akimbo", "att_ghosts_akimbo", "att_ghosts_tactical"})
table.insert(SWEP.Customization, {"att_ghosts_scope_lens", "att_ghosts_variable_lens"})

if CLIENT then
    function SWEP:RenderOverride(flags)
        BaseClass().RenderOverride(self, flags)
        if self.DrawAkimboWorldModel then self:DrawAkimboWorldModel(flags) end
    end

    function SWEP:DrawViewModelOverlay(vm)
        if self.DrawAkimboViewModelParts then self:DrawAkimboViewModelParts(vm) end
    end

    function SWEP:DrawViewModelCustomizing(vm)
        if self.DrawAkimboViewModelParts then self:DrawAkimboViewModelParts(vm) end
    end

    local icon = Material("mwc/icons/ghosts_magnum/weapon")
    SWEP.WepSelectIcon = surface.GetTextureID("mwc/icons/ghosts_magnum/weapon")
    killicon.Add("mwc_iw6_magnum", "mwc/icons/ghosts_magnum/kill", Color(255, 80, 0, 255))

    function SWEP:DrawWeaponSelection(x, y, width, height, alpha)
        local w = math.min(width - 12, (height - 12) * 2)
        surface.SetMaterial(icon)
        surface.SetDrawColor(255, 255, 255, alpha)
        surface.DrawTexturedRect(x + (width - w) * 0.5, y + (height - w * 0.5) * 0.5, w, w * 0.5)
    end
end
