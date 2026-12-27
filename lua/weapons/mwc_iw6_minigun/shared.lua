AddCSLuaFile()
include("animations.lua")
include("ads_motion.lua")
include("recoil_motion.lua")
include("customization.lua")

SWEP.Base = "mwc_base"
SWEP.SourceGame = "iw6"
SWEP.BlocksProne = true
SWEP.BlocksSprint = true
SWEP.SprintDurationScale = 0
SWEP.MoveSpeedMultiplier = 0.8
SWEP.PrintName = "Minigun"
SWEP.Category = "Classic CoD"
SWEP.SubCategory = "Light Machine Guns"
SWEP.IWTracer = "iw6/fmj_tracer"
SWEP.Spawnable = true
SWEP.AdminSpawnable = true
SWEP.Slot = 2
SWEP.HoldType = "Saw"
SWEP.UseHands = true
SWEP.VModel = Model("models/weapons/mwc/c_iw6_minigun.mdl")
SWEP.WorldModel = Model("models/weapons/mwc/w_iw6_minigun.mdl")

SWEP.Trigger = {Time = 0}
SWEP.Primary.Sound = Sound("mwc_ghosts_minigun.fire")
SWEP.Primary.TrailingSound = Sound("mwc_ghosts_minigun.mechanical")
SWEP.Primary.NPCSound = Sound("mwc_ghosts_minigun.fire_npc")
SWEP.DryFire = {Game = "iw6", Kind = "rifle"}
SWEP.Primary.Ammo = "ar2"
SWEP.Primary.ClipSize = -1
SWEP.Primary.DefaultClip = 255
SWEP.Primary.MaxAmmo = 255
SWEP.Primary.Automatic = true
SWEP.Primary.BurstRounds = 1
SWEP.Primary.BurstDelay = 0
SWEP.Primary.RPM = 1159
SWEP.CanChamberRound = false
SWEP.CanDisableAimReload = false
SWEP.ReloadRechambers = false
SWEP.Firemodes = {
    {Name = "Full Auto", OnSet = function(self) self.Primary.Automatic = true return "Firemode_Auto" end}
}

SWEP.Projectile = {Class = "mwc_bullet", Speed = 33583, Gravity = 8, Penetrate = true}
SWEP.IWSpread = {
    Stand = {3, 3}, Ducked = {2, 2}, Prone = {1, 1},
    DecayRate = 3, FireAdd = 0.3, TurnAdd = 0, MoveAdd = 1,
    DuckedDecay = 0.5, ProneDecay = 0.5, Ads = 1
}
SWEP.AdsMoveSpeedMultiplier = 1
SWEP.Cone = {Hip = 0.9, Ads = 0.3, Increase = 0.012, AdsMultiplier = 0, Max = 1.6, DecaySpeed = 0.8}
SWEP.AdsShouldShowCrosshair = true
SWEP.Recoil = {
    ViewKick = {
        Hip = {Pitch = {-30, 60}, Yaw = {65, -65}, CenterSpeed = 1500},
        Ads = {Pitch = {-20, 50}, Yaw = {55, -55}, CenterSpeed = 1500}
    },
    GunKick = {
        Hip = {Pitch = {5, 15}, Yaw = {5, -5}, Accel = 800, SpeedMax = 2000, SpeedDecay = 16, StaticDecay = 20},
        Ads = {Pitch = {-40, 0}, Yaw = {0, -40}, Accel = 700, SpeedMax = 2000, SpeedDecay = 32, StaticDecay = 40,
            ReducedKick = {Bullets = 0, Percent = 100}},
        MaxPitch = 8, MaxYaw = 25
    },
    Shake = 0.7, AdsShakeMultiplier = 0.6
}
SWEP.Bullet = {
    Damage = {50, 32},
    DropOffStartRange = 900 * 0.0254,
    EffectiveRange = (1536 - 900) * 0.0254,
    Range = 250, Tracer = true, NumBullets = 1, PhysicsMultiplier = 1,
    HeadshotMultiplier = 1.4 / 2,
    Penetration = {DamageMultiplier = 1, MaxCount = 3, Thickness = 25}
}
SWEP.GhostsRelativeLocationDamage = {
    [HITGROUP_GENERIC] = 1, [HITGROUP_HEAD] = 1.4,
    [HITGROUP_CHEST] = 1.1, [HITGROUP_STOMACH] = 1.1,
    [HITGROUP_LEFTARM] = 1, [HITGROUP_RIGHTARM] = 1,
    [HITGROUP_LEFTLEG] = 1, [HITGROUP_RIGHTLEG] = 1
}
SWEP.ParticleEffects = {
    MuzzleFlash = "mwb_muzzle_ar_0", MuzzleFlash_Suppressed = "mwb_suppressor_0",
    Ejection = "mwb_shell_eject", Overheating = "AC_muzzle_pistol_smoke_barrel"
}
SWEP.GhostsMuzzleFX = {Class = "minigun", ViewAttachment = "muzzle", WorldAttachment = "muzzle"}
SWEP.Shell = "mwc_shelleject_308"
SWEP.ShellEject = {
    View = "iw6:vfx/gameplay/shell_eject/ar/vfx_se_ar_view",
    World = "iw6:vfx/gameplay/shell_eject/ar/vfx_se_ar_world"
}
SWEP.EjectPoints = {eject = Vector(11.85, -1.8, -0.4)}
SWEP.EjectAngles = {eject = Angle(70, -90, 0)}
SWEP.EjectSpeedScale = 0.8

SWEP.Zoom = {
    CanHoldBreath = false, IdleSway = 1, FovMultiplier = 55 / 65,
    ViewModelFovMultiplier = 1, BreathingMultiplier = 1, MovementMultiplier = 1,
    AdsZoomInFrac = 0.5, AdsZoomOutFrac = 0.4,
    AdsViewBobMult = 0.2,
    Blur = {EyeFocusDistance = 10}
}
SWEP.ViewModelOffsets = {
    Aim = {Angles = Angle(0, 0, 0), Pos = Vector(0, 3.3978, 0)},
    Idle = {Angles = Angle(0, 0, 0), Pos = Vector(0, 0, 0)}
}
SWEP.WorldModelOffsets = {Bone = "ValveBiped.Bip01_R_Hand", Angles = Angle(0, 0, 0), Pos = Vector(0, 0, 0)}

SWEP.ProceduralMoveBob = true
SWEP.ProceduralIdleSway = true
SWEP.IdleSwayScale = 1
SWEP.IWMotion = {
    StandMove = {0, 0, -0.5}, StandRot = {0, 0, 0},
    StrafeMove = {0, 0.5, 0}, StrafeRot = {0, 0, 5},
    DuckedOfs = {0, 0.8, 0}, DuckedMove = {-0.5, 0, 0}, DuckedRot = {0, 0, 0},
    ProneOfs = {-2, 1.5, 0.5}, ProneMove = {-160, 3, -120}, ProneRot = {0, 300, -300},
    PosMoveRate = 6, PosProneMoveRate = 25, PosRotRate = 6, PosProneRotRate = 30,
    StandMoveMinSpeed = 0, DuckedMoveMinSpeed = 0, ProneMoveMinSpeed = 0,
    AdsAimPitch = 0
}
SWEP.IWIdle = {
    Hip = {Amount = 15, Speed = 5}, Ads = {Amount = 35, Speed = 3},
    CrouchFactor = 0.75, ProneFactor = 0.4, AdsLerp = {Start = 0.25, Time = 2.5}
}
SWEP.IWSway = {
    Hip = {MaxAngle = 20, LerpSpeed = 4, PitchScale = -1, YawScale = -1, HorizScale = 0, VertScale = 0.1},
    Ads = {MaxAngle = 2, LerpSpeed = 6, PitchScale = 0.1, YawScale = 0.1, HorizScale = 0.3, VertScale = 0.25}
}
SWEP.ClassicSprintLoop = true
SWEP.DisableTacStance = true

function SWEP:CanSprint()
    return false
end

function SWEP:GetIdleAnimation()
    if self:HasFlag("Sprinting") then
        return self:HasFlag("SuperSprint") and "Super_Sprint_Loop" or "Sprint_Loop"
    end
    return "Idle"
end

if CLIENT then
    local icon = Material("mwc/icons/ghosts_minigun/weapon")
    SWEP.WepSelectIcon = surface.GetTextureID("mwc/icons/ghosts_minigun/weapon")
    killicon.Add("mwc_iw6_minigun", "mwc/icons/ghosts_minigun/kill", Color(255, 80, 0, 255))

    function SWEP:DrawWeaponSelection(x, y, width, height, alpha)
        local w = math.min(width - 12, (height - 12) * 2)
        surface.SetMaterial(icon)
        surface.SetDrawColor(255, 255, 255, alpha)
        surface.DrawTexturedRect(x + (width - w) * 0.5, y + (height - w * 0.5) * 0.5, w, w * 0.5)
    end

    local SPIN_SPEED = 1200
    local SPOOL_UP = 6.0
    local SPOOL_DOWN = 1.0

    function SWEP:BuildViewModelBonePositions(vm, numbones)
        local bone = vm:LookupBone("j_spin")
        if not bone then return end

        local frame = FrameNumber()
        if self.m_SpinFrame ~= frame then
            self.m_SpinFrame = frame
            local firing = self:GetSprayRounds() > 0 or (CurTime() - self:LastShootTime()) < 0.14
            local target = firing and 1 or 0
            local speed = self.m_SpinSpeed or 0
            local dt = FrameTime()
            speed = math.Approach(speed, target, dt * (target > speed and SPOOL_UP or SPOOL_DOWN))
            self.m_SpinSpeed = speed
            self.m_SpinAngle = ((self.m_SpinAngle or 0) + dt * speed * SPIN_SPEED) % 360
        end

        vm:ManipulateBoneAngles(bone, Angle(0, 0, self.m_SpinAngle or 0))
    end
end
