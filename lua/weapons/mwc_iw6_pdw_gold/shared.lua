AddCSLuaFile()
include("animations.lua")
include("ads_motion.lua")
include("customization.lua")

SWEP.Base = "mwc_base"
SWEP.PrintName = "Gold PDW (Ghosts)"
SWEP.Category = "Classic CoD"
SWEP.SubCategory = "Machine Pistols"
SWEP.IWTracer = "iw6/smg"
SWEP.Spawnable = true
SWEP.AdminSpawnable = true
SWEP.Slot = 1
SWEP.HoldType = "Rifle"
SWEP.UseHands = true
SWEP.VModel = Model("models/weapons/mwc/c_iw6_pdw.mdl")
SWEP.WorldModel = Model("models/weapons/mwc/w_iw6_pdw.mdl")

SWEP.Trigger = {Time = 0}
SWEP.Primary.Sound = Sound("mwc_ghosts_pdw.fire")
SWEP.Primary.TrailingSound = Sound("mwc_ghosts_pdw.mechanical")
SWEP.SuppressedSound = Sound("mwc_ghosts_attachment.silenced_smg")
SWEP.DryFire = {Game = "iw6", Kind = "smg"}
SWEP.Primary.Ammo = "smg1"
SWEP.Primary.ClipSize = 20
SWEP.Primary.DefaultClip = 60
SWEP.Primary.MaxAmmo = 120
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

SWEP.Projectile = {Class = "mwc_bullet", Speed = 21654, Gravity = 8, Penetrate = true}
SWEP.IWSpread = {Stand = {3.5, 6}, Ducked = {2.5, 5.25}, Prone = {2.25, 4.5},
    DecayRate = 3, FireAdd = 0.52, TurnAdd = 0, MoveAdd = 4, DuckedDecay = 1, ProneDecay = 1, Ads = 0}
SWEP.AdsMoveSpeedMultiplier = 2
SWEP.Cone = {Hip = 0.7, Ads = 0, Increase = 0.012, AdsMultiplier = 0, Max = 1.4, DecaySpeed = 0.8}
SWEP.Tactical = false
SWEP.GhostsTactical = false
SWEP.QuickKnifeOwn = false
SWEP.TacticalStats = {
    Aim = {Pos = Vector(-3.1315, 4.5698, 0.4123), Angles = Angle(0.6015, 0, 0)},
    Melee = {Animation = "Melee_Own", ChargeAnimation = "Melee_Own", SwipeDelay = 0.08, ChargeDelay = 0.08, SwipeTime = 0.53, ChargeTime = 0.53}
}
SWEP.Recoil = {
    ViewKick = {
        Hip = {Pitch = {5, 50}, Yaw = {38, -38}, MagMin = 15, CenterSpeed = 1600},
        Ads = {Pitch = {12, 50}, Yaw = {40, -40}, MagMin = 40, CenterSpeed = 1200}
    },
    GunKick = {
        Hip = {Pitch = {10, -5}, Yaw = {20, -5}, Accel = 1000, SpeedMax = 1200, SpeedDecay = 100, StaticDecay = 100},
        Ads = {Pitch = {5, -5}, Yaw = {20, 0}, Accel = 700, SpeedMax = 2000, SpeedDecay = 35, StaticDecay = 10,
            ReducedKick = {Bullets = 0, Percent = 100}},
        MaxPitch = 10, MaxYaw = 25
    },
    Shake = 0.5, AdsShakeMultiplier = 0.5
}
SWEP.Bullet = {
    Damage = {45, 17}, DropOffStartRange = 256 * 0.0254, EffectiveRange = (768 - 256) * 0.0254,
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
    Aim = {Angles = Angle(0.6015, 0, 0), Pos = Vector(-3.1254, 1.7619, 0.4311)},
    Idle = {Angles = Angle(0, 0, 0), Pos = Vector(0, 0, 0)}
}
SWEP.WorldModelOffsets = {Bone = "ValveBiped.Bip01_R_Hand", Angles = Angle(0, 0, 0), Pos = Vector(0, 0, 0)}

SWEP.UniversalSightMounts = {
    att_ghosts_reflex = {Bone = "tag_red_dot", Position = Vector(), AimPos = Vector(-0.0007, -10.8515, -1.0234), AimAng = Angle(0.8778, 0, 0)},
    att_ghosts_eotech = {Bone = "tag_eotech", Position = Vector(), AimPos = Vector(-0.0007, -8.1633, -0.9382), AimAng = Angle(0.8778, 0, 0)},
    att_ghosts_acog = {Bone = "tag_acog_2", Position = Vector(), AimPos = Vector(-0.0007, -5.1076, -0.7921), AimAng = Angle(0.8813, 0, 0)}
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
    Hip = {Amount = 15, Speed = 5}, Ads = {Amount = 35, Speed = 3.5},
    CrouchFactor = 0.75, ProneFactor = 0.4, AdsLerp = {Start = 0.15, Time = 1.75}
}
SWEP.IWSway = {
    Hip = {MaxAngle = 5, LerpSpeed = 4, PitchScale = -1, YawScale = -1, HorizScale = 0.3, VertScale = 0.1},
    Ads = {MaxAngle = 0.6, LerpSpeed = 6, PitchScale = 0.1, YawScale = 0.1, HorizScale = 0.1, VertScale = 0.25}
}
SWEP.ClassicSprintLoop = true
SWEP.DisableTacStance = true

local function BaseClass()
    return weapons.GetStored("mwc_base")
end

local GOLD_MAT = "models/mwc/ghosts_pdw/vbr_gold"

local function applyGoldMaterial(ent)
    if not IsValid(ent) then return end
    local mats = ent:GetMaterials()
    if not mats then return end
    for i = 1, #mats do
        if string.lower(mats[i]) == "models/mwc/ghosts_pdw/vbr" then
            ent:SetSubMaterial(i - 1, GOLD_MAT)
        end
    end
end

function SWEP:Initialize()
    BaseClass().Initialize(self)
    applyGoldMaterial(self)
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
        applyGoldMaterial(self)
        local vm = self:GetViewModel()
        if IsValid(vm) then
            applyGoldMaterial(vm)
            if vm.UpdateAnimation ~= nil and isstring(vm.m_LastSequenceIndex) then
                local set = (self.IsAkimbo and self:IsAkimbo()) and "akimbo" or (self.Tactical and "tactical" or "plain")
                if vm.m_GhostsClipSet ~= set then
                    vm.m_GhostsClipSet = set
                    vm:UpdateAnimation()
                end
            end
        end
    end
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
    Families = {flashsuppress = true, silencer = true, barrelrange = true, xmags = true, fmj = true, reflex = true, acog = true, eotech = true},
    Mounts = {muzzle = {Bone = "tag_silencer", Position = Vector(), Angles = Angle()}},
    Variants = {eotech = "eotechsmg", reflex = "reflexsmg"}
})
for i = #SWEP.Customization, 1, -1 do
    local slot = SWEP.Customization[i]
    if istable(slot) and slot[1] == "att_camo" then
        table.remove(SWEP.Customization, i)
    end
end
table.insert(SWEP.Customization, {"att_iw4_none_akimbo", "att_ghosts_tactical"})
table.insert(SWEP.Customization, {"att_ghosts_scope_lens", "att_ghosts_variable_lens"})
mwc_ghosts_attachments.AddDerivedOptics(SWEP, "att_ghosts_reflex", {"att_iw7_reflex", "att_iw7_elo", "att_iw7_phase", "att_iw7_scout", "att_iw7_thermal", "att_iw4_acog", "att_iw4_eotech"})

if CLIENT then
    local icon = Material("mwc/icons/ghosts_pdw/weapon")
    SWEP.WepSelectIcon = surface.GetTextureID("mwc/icons/ghosts_pdw/weapon")
    killicon.Add("mwc_iw6_pdw_gold", "mwc/icons/ghosts_pdw/kill", Color(255, 200, 50, 255))

    function SWEP:DrawWeaponSelection(x, y, width, height, alpha)
        local w = math.min(width - 12, (height - 12) * 2)
        surface.SetMaterial(icon)
        surface.SetDrawColor(255, 210, 70, alpha)
        surface.DrawTexturedRect(x + (width - w) * 0.5, y + (height - w * 0.5) * 0.5, w, w * 0.5)
    end
end
