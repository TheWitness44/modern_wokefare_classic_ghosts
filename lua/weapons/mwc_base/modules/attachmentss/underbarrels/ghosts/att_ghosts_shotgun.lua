ATTACHMENT.Base = "att_underbarrel_gl"
ATTACHMENT.Name = "Shotgun (Ghosts)"
ATTACHMENT.Description = "An underbarrel semi-automatic shotgun. The underbarrel key fires it."
ATTACHMENT.Model = Model("models/weapons/mwc/ghosts_shared/maul.mdl")
ATTACHMENT.WorldModel = Model("models/weapons/mwc/ghosts_shared/maul_world.mdl")
ATTACHMENT.Icon = Material("mwc/icons/ghosts_shared/weapon_attachment_shotgun_360.png")
ATTACHMENT.SourceGame = "iw6"
ATTACHMENT.GameExclusive = true
ATTACHMENT.GhostsFamily = "shotgun"
ATTACHMENT.FiresFromKey = true
ATTACHMENT.Bodygroups = {}
ATTACHMENT.AttachmentBodygroups = {}

local BaseClass = MWC_GetAttachmentBaseClass(ATTACHMENT.Base)

local AMMO, CLIP, SPARE = "Buckshot", 5, 8
local FIRE_TIME = 0.125
local PELLETS = 6
local INCH = 0.0254
local CONE_DEGREES = 5
local SHAKE = 2
local RECOIL = {
    ViewKick = {
        Hip = {Pitch = {55, 65}, Yaw = {-35, 35}, CenterSpeed = 2000},
        Ads = {Pitch = {55, 65}, Yaw = {-35, 35}, CenterSpeed = 1400}
    },
    GunKick = {
        Hip = {Pitch = {50, 60}, Yaw = {-30, 30}, Accel = 1000, SpeedMax = 1200, SpeedDecay = 100, StaticDecay = 2},
        Ads = {Pitch = {0, 0}, Yaw = {0, 0}, Accel = 260, SpeedMax = 600, SpeedDecay = 50, StaticDecay = 10}
    }
}
local KEY_TASK = "UnderbarrelKey"
local RELOAD_ANIMATION = "Underbarrel_Reload"

local function bullet()
    return {
        Damage = {34 * PELLETS, 5 * PELLETS}, NumBullets = PELLETS,
        DropOffStartRange = 256 * INCH, EffectiveRange = (512 - 256) * INCH,
        Range = 200, Tracer = true, PhysicsMultiplier = 1, HeadshotMultiplier = 0.5,
        Penetration = {DamageMultiplier = 1, MaxCount = 1, Thickness = 8},
        GhostsLocationDamage = {
            [HITGROUP_GENERIC] = 1, [HITGROUP_HEAD] = 1, [HITGROUP_CHEST] = 1, [HITGROUP_STOMACH] = 1,
            [HITGROUP_LEFTARM] = 1, [HITGROUP_RIGHTARM] = 1, [HITGROUP_LEFTLEG] = 1, [HITGROUP_RIGHTLEG] = 1
        }
    }
end

function ATTACHMENT:Stats(weapon)
    weapon.Secondary.Automatic = false
    weapon.Secondary.Ammo = AMMO
    weapon.Secondary.ClipSize = CLIP
    weapon.Secondary.RPM = 60 / FIRE_TIME
    weapon.Secondary.Sound = Sound("mwc_ghosts_attachment.shotgun_fire")
    weapon.Secondary.GhostsCrosshair = "gun"
end

local function finishKey(wpn)
    if wpn:HasFlag("Reloading") then
        wpn:RemoveFlag("Reloading")
        wpn:RemoveFlag("UsingUnderbarrel")
    end
end

local function startReload(wpn)
    wpn:AddFlag("Reloading")
    wpn:RemoveFlag("MagInserted")
    wpn:PlayUnderbarrelAnimation(RELOAD_ANIMATION)
    local animation = wpn:GetAnimation(RELOAD_ANIMATION)
    local length = wpn:GetAnimLength(RELOAD_ANIMATION)
    local shellsIn = animation.MagLength and wpn:GetAnimLength(RELOAD_ANIMATION, animation.MagLength) or length
    wpn:SetNextPrimaryFire(CurTime() + length)
    wpn:SetNextSecondaryFire(CurTime() + shellsIn)
    wpn:PlayerGesture(GESTURE_SLOT_ATTACK_AND_RELOAD, wpn.HoldTypes[wpn:GetCurrentHoldType()].Reload)
end

local function keyTask()
    local task = {Name = KEY_TASK, Priority = 5, bCanAim = true, bCanBipod = true}

    function task:CanBeSet(wpn)
        if CurTime() < wpn:GetNextPrimaryFire() or wpn:HasFlag("Sprinting") or wpn:HasFlag("UsingUnderbarrel") then
            return false
        end
        return wpn:Clip2() > 0 or (wpn:Ammo2() > 0 and wpn:Clip2() < CLIP)
    end

    function task:OnSet(wpn)
        if wpn:Clip2() <= 0 then
            startReload(wpn)
            return
        end
        wpn:AddFlag("UsingUnderbarrel")
        wpn:GetTaskByName("UnderbarrelPrimaryFire"):OnSet(wpn)
        wpn:RemoveFlag("UsingUnderbarrel")
    end

    function task:Think(wpn)
        if wpn:HasFlag("Reloading") and not wpn:HasFlag("MagInserted") and CurTime() > wpn:GetNextSecondaryFire() then
            local shells = math.min(CLIP - wpn:Clip2(), wpn:Ammo2())
            wpn:SetClip2(wpn:Clip2() + shells)
            wpn:GetOwner():SetAmmo(wpn:Ammo2() - shells, wpn:GetSecondaryAmmoType())
            wpn:AddFlag("MagInserted")
        end
        if CurTime() <= wpn:GetNextPrimaryFire() then return false end
        finishKey(wpn)
        return true
    end

    function task:OnInterrupted(wpn)
        finishKey(wpn)
    end

    return task
end

function ATTACHMENT:PostProcess(weapon)
    BaseClass.PostProcess(self, weapon)
    weapon:RegisterTask(keyTask())
    local secondary = weapon.Secondary
    secondary.Projectile = nil
    secondary.Bullet = bullet()
    secondary.Cone = {Hip = 5 / CONE_DEGREES, Increase = 0, Max = 7 / CONE_DEGREES}
    local recoil = table.Copy(RECOIL)
    recoil.GunKick.MaxPitch, recoil.GunKick.MaxYaw = weapon.Recoil.GunKick.MaxPitch, weapon.Recoil.GunKick.MaxYaw
    recoil.Shake = SHAKE
    secondary.Recoil = recoil
    secondary.TranslateAnimations = {
        Underbarrel_Fire = "Underbarrel_Fire", Inspect = "Underbarrel_Idle", Inspect_Empty = "Underbarrel_Idle"
    }

    local owner = weapon:GetOwner()
    if SERVER and weapon.m_GhostsUnderbarrel ~= self.ClassName and IsValid(owner) and owner.GiveAmmo ~= nil then
        weapon.m_GhostsUnderbarrel = self.ClassName
        weapon:SetClip2(CLIP)
        if not weapon.m_GhostsShotgunAmmoGiven then
            owner:GiveAmmo(SPARE, AMMO)
            weapon.m_GhostsShotgunAmmoGiven = true
        end
    end
end

function ATTACHMENT:PostInitModels(weapon)
    if CLIENT and IsValid(self.m_TpModel) and self.WorldModel ~= nil then
        self.m_TpModel:SetModel(self.WorldModel)
    end
end
