AddCSLuaFile()
include("animations.lua")
include("ads_motion.lua")
include("customization.lua")

SWEP.Base = "mwc_base"
SWEP.PrintName = "APS"
SWEP.Category = "Classic CoD"
SWEP.SubCategory = "Assault Rifles"
SWEP.IWTracer = "iw6/assaultrifle"
SWEP.Spawnable = true
SWEP.AdminSpawnable = true
SWEP.Slot = 2
SWEP.HoldType = "Rifle"
SWEP.UseHands = true
SWEP.CanFireUnderwater = true
SWEP.CanFireAboveWater = false
SWEP.VModel = Model("models/weapons/mwc/c_iw6_aps.mdl")
SWEP.WorldModel = Model("models/weapons/mwc/w_iw6_aps.mdl")

SWEP.Trigger = {Time = 0}
SWEP.Primary.Sound = Sound("mwc_ghosts_ak12.fire")
SWEP.Primary.TrailingSound = Sound("mwc_ghosts_ak12.mechanical")
SWEP.Primary.UnderwaterSound = Sound("mwc_ghosts_aps.fire")
SWEP.Primary.UnderwaterTrailingSound = Sound("mwc_ghosts_aps.mechanical")
SWEP.Primary.LandSound = Sound("mwc_ghosts_ak12.fire")
SWEP.Primary.LandTrailingSound = Sound("mwc_ghosts_ak12.mechanical")
SWEP.DryFire = {Game = "iw6", Kind = "rifle"}
SWEP.Primary.Ammo = "ar2"
SWEP.Primary.ClipSize = 26
SWEP.Primary.DefaultClip = SWEP.Primary.ClipSize * 4
SWEP.Primary.MaxAmmo = 360
SWEP.Primary.Automatic = true
SWEP.Primary.BurstRounds = 1
SWEP.Primary.BurstDelay = 0
SWEP.Primary.RPM = 60000 / 150
SWEP.CanChamberRound = false
SWEP.CanDisableAimReload = false
SWEP.ReloadRechambers = false
SWEP.Firemodes = {
    {Name = "Full Auto", OnSet = function(self) self.Primary.Automatic = true return "Firemode_Auto" end}
}

SWEP.Projectile = {Class = "mwc_bullet", Speed = 10000, Gravity = 4, Penetrate = false}
SWEP.UnderwaterDartSpeed = 2600
SWEP.LandDartSpeed = 355 * 39.37
SWEP.ApsDartKind = 0

SWEP.IWSpread = {
    Stand = {4, 10}, Ducked = {3, 10}, Prone = {2, 10},
    DecayRate = 1.5, FireAdd = 0.25, TurnAdd = 0, MoveAdd = 0,
    DuckedDecay = 1.375, ProneDecay = 1.6, Ads = 0
}
SWEP.AdsMoveSpeedMultiplier = 1
SWEP.Cone = {Hip = 0.8, Ads = 0, Increase = 0.015, AdsMultiplier = 0, Max = 2.0, DecaySpeed = 0.6}

SWEP.Recoil = {
    ViewKick = {
        Hip = {Pitch = {-35, 70}, Yaw = {70, -80}, CenterSpeed = 1700},
        Ads = {Pitch = {-30, 70}, Yaw = {70, -80}, CenterSpeed = 1700}
    },
    GunKick = {
        Hip = {Pitch = {35, 40}, Yaw = {-25, 25}, Accel = 1000, SpeedMax = 1200, SpeedDecay = 100, StaticDecay = 100},
        Ads = {Pitch = {5, 15}, Yaw = {-5, 10}, Accel = 700, SpeedMax = 2000, SpeedDecay = 35, StaticDecay = 10},
        MaxPitch = 15, MaxYaw = 25
    },
    Shake = 0.5, AdsShakeMultiplier = 0.5
}

SWEP.Bullet = {
    Damage = {70, 70},
    DropOffStartRange = 15000 * 0.0254,
    EffectiveRange = (16000 - 15000) * 0.0254,
    Range = 250, Tracer = true, NumBullets = 1, PhysicsMultiplier = 1,
    HeadshotMultiplier = 1.4 / 2,
    Penetration = {DamageMultiplier = 0.75, MaxCount = 1, Thickness = 8},
    GhostsPenetrationMultiplier = 1
}
SWEP.GhostsRelativeLocationDamage = {
    [HITGROUP_GENERIC] = 1, [HITGROUP_HEAD] = 1.4,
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
SWEP.ShellEject = {
    View = "iw6:vfx/gameplay/shell_eject/ar/vfx_se_ar_view",
    World = "iw6:vfx/gameplay/shell_eject/ar/vfx_se_ar_world"
}

SWEP.Zoom = {
    CanHoldBreath = false, IdleSway = 1, FovMultiplier = 55 / 65,
    GhostsADSFOV = false,
    GhostsADSFOVAlt = false,
    ViewModelFovMultiplier = 1, BreathingMultiplier = 1, MovementMultiplier = 1,
    AdsZoomInFrac = 0.8, AdsZoomOutFrac = 0.6,
    AdsViewBobMult = 0.0,
    GhostsADSSpeedMultiplier = 1,
    GhostsADSOutSpeedMultiplier = 1,
    Blur = {EyeFocusDistance = 10}
}
SWEP.ViewModelOffsets = {
    Aim = {Angles = Angle(-1.0492, 0, 0), Pos = Vector(-3.3694, -4.7053, 0.4167)},
    Idle = {Angles = Angle(0, 0, 0), Pos = Vector(0, 0, 0)}
}
SWEP.WorldModelOffsets = {Bone = "ValveBiped.Bip01_R_Hand", Angles = Angle(0, 0, 0), Pos = Vector(0, 0, 0)}

SWEP.SourceGame = "iw6"
SWEP.GhostsAttachmentClass = "ar"
SWEP.GhostsAttachmentFamilies = {reflex = true, acog = true, thermal = true, hybrid = true}
SWEP.UniversalSightMounts = {
    att_ghosts_reflex = {Bone = "j_gun", Position = Vector(0, 2.40, 2.10), AimPos = Vector(0.0021, -0.7933, -0.6698), AimAng = Angle(1.0492, 0, 0)},
    att_ghosts_acog = {Bone = "j_gun", Position = Vector(0, 2.40, 2.1555), AimPos = Vector(0.0010, 3.9406, -0.4787), AimAng = Angle(1.0492, 0, 0)},
    att_ghosts_thermal_hybrid = {Bone = "j_gun", Position = Vector(0, 2.40, 2.0648), AimPos = Vector(-0.0023, 3.1805, -0.5407), AimAng = Angle(1.0492, 0, 0)},
    att_ghosts_vmr = {Bone = "j_gun", Position = Vector(0, 2.80, 2.0781), AimPos = Vector(-0.0217, 1.0384, -0.8513), AimAng = Angle(1.0492, 0, 0)}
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
    StandMoveMinSpeed = 110, DuckedMoveMinSpeed = 60, ProneMoveMinSpeed = 0,
    AdsAimPitch = 0
}
SWEP.IWIdle = {
    Hip = {Amount = 20, Speed = 1.0}, Ads = {Amount = 6, Speed = 1.0},
    CrouchFactor = 1, ProneFactor = 0.4, AdsLerp = {Start = 0.35, Time = 6}
}
SWEP.IWSway = {
    Hip = {MaxAngle = 20, LerpSpeed = 4, PitchScale = -1, YawScale = -1, HorizScale = 0.3, VertScale = 0.1},
    Ads = {MaxAngle = 2.0, LerpSpeed = 6, PitchScale = 0.1, YawScale = 0.1, HorizScale = 0.15, VertScale = 0.2}
}
SWEP.ClassicSprintLoop = true
SWEP.DisableTacStance = true

local function BaseClass()
    return weapons.GetStored("mwc_base")
end

local function isSubmerged(weapon)
    local owner = weapon:GetOwner()
    return IsValid(owner) and owner:WaterLevel() == 3
end

function SWEP:CanFireNow()
    if isSubmerged(self) then return self.CanFireUnderwater ~= false end
    return self.CanFireAboveWater == true
end

hook.Add("MWC_AllowAttachment", "mwc_iw6_aps_required_attachment", function(weapon, attachment)
    local required = attachment.RequiresAttachment
    if required and weapon.HasAttachment and not weapon:HasAttachment(required) then return false end
end)

function SWEP:PrimaryAttack()
    if not self:CanFireNow() then
        local now = CurTime()
        if now >= (self.NextDryWaterClick or 0) then
            self.NextDryWaterClick = now + 0.25
            if IsFirstTimePredicted() then
                self:EmitSound("Weapon_AR2.Empty")
            end
        end
        return
    end
    if isSubmerged(self) then
        self.Primary.Sound = self.Primary.UnderwaterSound
        self.Primary.TrailingSound = self.Primary.UnderwaterTrailingSound
    else
        self.Primary.Sound = self.Primary.LandSound
        self.Primary.TrailingSound = self.Primary.LandTrailingSound
    end
    return BaseClass().PrimaryAttack(self)
end

function SWEP:Projectiles()
    if CLIENT then return end
    local owner = self:GetOwner()
    if not IsValid(owner) then return end

    local base = BaseClass()
    local breath = base.GetBreathingSwayAngle(self)
    local punch = base.GetFireViewPunchAngles(self)
    local scopes = _G.mwc_scopes
    local sightKick = (scopes and scopes.SightKick) and scopes.SightKick(self) or Angle()
    local baseAngles = base.GetFireEyeAngles(self) + punch + breath + sightKick
    local src = owner:GetShootPos()
    if self.ApplyThirdPersonAim then
        baseAngles = self:ApplyThirdPersonAim(src, baseAngles)
    end

    local cone = base.GetEffectiveCone(self)
    local theta = math.Rand(0, math.pi * 2)
    local r = math.tan(math.rad(math.Clamp(cone * 5, 0, 80))) * math.Rand(0, 1)
    local dir = (baseAngles:Forward() + baseAngles:Right() * (math.cos(theta) * r)
        + baseAngles:Up() * (math.sin(theta) * r)):GetNormalized()

    local dart = ents.Create("mwc_aps_dart")
    if not IsValid(dart) then return end
    dart.Weapon = self
    local submerged = isSubmerged(self)
    dart.Speed = submerged and (self.UnderwaterDartSpeed or 2600) or (self.LandDartSpeed or 13976)
    dart.FlightVel = dir * dart.Speed
    dart.LaunchedDry = not submerged
    dart.WaterSpeedCap = self.UnderwaterDartSpeed or 2600
    dart.DartKind = self.ApsDartKind or 0
    dart:SetPos(src + dir * 8)
    dart:SetAngles(dir:Angle())
    dart:SetOwner(owner)
    dart:Spawn()
end

function SWEP:BulletCallbackInternal(tbl, attacker, tr, dmgInfo)
    BaseClass().BulletCallbackInternal(self, tbl, attacker, tr, dmgInfo)
    local scale = self.m_ApsDartHitScale
    if scale and scale < 1 then
        dmgInfo:ScaleDamage(scale)
        dmgInfo:SetDamageForce(dmgInfo:GetDamageForce() * scale)
    end
end

local UW_MAP = {
    Idle = "Idle_UW",
    Inspect = "Inspect_UW",
    Equip = "Equip_UW",
    Draw = "Draw_UW",
    Draw_Quick = "Draw_Quick_UW",
    Holster = "Holster_UW",
    Holster_Quick = "Holster_Quick_UW",
    Fire = "Fire_UW",
    Fire_Last = "Fire_UW",
    Fire_Ads = "Fire_Ads_UW",
    Fire_Settle = "Idle_UW",
    Reload = "Reload_UW",
    Reload_Empty = "Reload_Empty_UW",
    Sprint_In = "Sprint_In_UW",
    Sprint_Loop = "Sprint_Loop_UW",
    Sprint_Out = "Sprint_Out_UW",
    Super_Sprint_In = "Sprint_In_UW",
    Super_Sprint_Loop = "Sprint_Loop_UW",
    Super_Sprint_Out = "Sprint_Out_UW",
    Ads_In = "Ads_In_UW",
    Ads_Out = "Ads_Out_UW",
    Jog_Out = "Jog_Out_UW",
    Jump = "Jump_UW",
    Land = "Land_UW",
    Firemode_Auto = "Firemode_Auto_UW",
    Firemode_Semi = "Firemode_Semi_UW"
}

local function animSubmerged(weapon)
    local owner = weapon:GetOwner()
    if not IsValid(owner) then return false end
    local level = owner:WaterLevel()
    if level >= 3 then
        weapon.m_ApsAnimUnderwater = true
    elseif level <= 1 then
        weapon.m_ApsAnimUnderwater = false
    end
    return weapon.m_ApsAnimUnderwater == true
end

function SWEP:GetAdsMotion()
    local motions = self.AdsMotions
    if not motions then return end
    return animSubmerged(self) and motions.Underwater or motions.Default
end

function SWEP:Think()
    animSubmerged(self)
    return BaseClass().Think(self)
end

function SWEP:GetTranslatedAnimIndex(index)
    index = BaseClass().GetTranslatedAnimIndex(self, index)
    if self:GetAimDelta() > 0.5 then
        if index == "Fire" or index == "Fire_Last" then
            index = "Fire_Ads"
        end
    end
    if animSubmerged(self) then
        return UW_MAP[index] or index
    end
    return index
end

function SWEP:PostAttachment(attachment)
    if attachment.ReticleHybrid and not attachment.HybridOffset and self.UniversalSightMounts and self.UniversalSightMounts[attachment.ClassName] then
        attachment.HybridAimPos, attachment.HybridAimAng = attachment.AimPos, attachment.AimAng or Angle()
    end
end

function SWEP:GetIdleAnimation()
    if self:HasFlag("Sprinting") then
        return self:HasFlag("SuperSprint") and "Super_Sprint_Loop" or "Sprint_Loop"
    end
    return "Idle"
end

if CLIENT then
    local RESTING = {}
    for _, name in ipairs({"Idle", "Inspect", "Ads_In", "Ads_Out", "Jog_Out", "Jump", "Land", "Firemode_Auto",
        "Firemode_Semi", "Sprint_Loop", "Super_Sprint_Loop", "Sprint_Out", "Super_Sprint_Out"}) do
        RESTING[name] = true
        if UW_MAP[name] then RESTING[UW_MAP[name]] = true end
    end
    RESTING.Fire_Settle = true
    RESTING.Sprint_Out_UW = true

    hook.Add("Think", "mwc_iw6_aps_water_anim_set", function()
        local ply = LocalPlayer()
        if not IsValid(ply) then return end
        local w = ply:GetActiveWeapon()
        if not IsValid(w) or w:GetClass() ~= "mwc_iw6_aps" then return end
        local vm = w:GetViewModel()
        if not IsValid(vm) or not vm.PlayAnimation then return end

        local underwater = animSubmerged(w)
        local was = vm.m_ApsShownUnderwaterSet
        vm.m_ApsShownUnderwaterSet = underwater
        if was == nil or was == underwater then return end

        local sprinting = w:HasFlag("Sprinting")
        if not sprinting and w:GetCurrentTask() ~= 0 then return end
        if not RESTING[vm.m_LastSequenceIndex or ""] then return end
        vm:PlayAnimation(w:GetIdleAnimation(), true)
    end)

    local icon = Material("mwc/icons/ghosts_aps/weapon")
    SWEP.WepSelectIcon = surface.GetTextureID("mwc/icons/ghosts_aps/weapon")
    killicon.Add("mwc_iw6_aps", "mwc/icons/ghosts_aps/kill", Color(255, 255, 255, 255))

    function SWEP:DrawWeaponSelection(x, y, width, height, alpha)
        local w = math.min(width - 12, (height - 12) * 2)
        surface.SetMaterial(icon)
        surface.SetDrawColor(255, 255, 255, alpha)
        surface.DrawTexturedRect(x + (width - w) * 0.5, y + (height - w * 0.5) * 0.5, w, w * 0.5)
    end
end
