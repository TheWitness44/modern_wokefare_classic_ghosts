ATTACHMENT.Base = "att_underbarrel_gl"
ATTACHMENT.Name = "Grenade Launcher (Ghosts)"
ATTACHMENT.Description = "An underbarrel 40mm grenade launcher. The underbarrel key switches to it."
ATTACHMENT.Model = Model("models/weapons/mwc/ghosts_shared/gl.mdl")
ATTACHMENT.WorldModel = Model("models/weapons/mwc/ghosts_shared/gl_world.mdl")
ATTACHMENT.Icon = Material("mwc/icons/ghosts_shared/weapon_glauncher_360.png")
ATTACHMENT.SourceGame = "iw6"
ATTACHMENT.GameExclusive = true
ATTACHMENT.GhostsFamily = "gl"
ATTACHMENT.Bodygroups = {}
ATTACHMENT.AttachmentBodygroups = {}

local BaseClass = MWC_GetAttachmentBaseClass(ATTACHMENT.Base)

local AMMO, CLIP, SPARE = "SMG1_Grenade", 1, 1
local SPEED, ARM_DISTANCE = 2400, 300
local FIRE_TIME = 0.467
local SHAKE = 3
local VIEW_KICK = {
    Hip = {Pitch = {100, 100}, Yaw = {-50, -80}, CenterSpeed = 1500},
    Ads = {Pitch = {20, 95}, Yaw = {-10, 30}, CenterSpeed = 2500}
}

function ATTACHMENT:Stats(weapon)
    local times = weapon.GhostsUnderbarrelFireTime
    weapon.Secondary.Automatic = false
    weapon.Secondary.Ammo = AMMO
    weapon.Secondary.ClipSize = CLIP
    weapon.Secondary.RPM = 60 / (times and times.gl or FIRE_TIME)
    weapon.Secondary.Sound = Sound("mwc_ghosts_attachment.gl_fire")
    weapon.Secondary.GhostsCrosshair = "grenade"
end

function ATTACHMENT:PostProcess(weapon)
    BaseClass.PostProcess(self, weapon)
    local secondary = weapon.Secondary
    secondary.Bullet = nil
    secondary.Projectile = {Class = "mwc_ghosts_gl_grenade", Speed = SPEED, ArmTime = ARM_DISTANCE / SPEED}
    secondary.Cone = {Hip = 0, Increase = 0, Max = 0}
    local gunKick = table.Copy(weapon.Recoil.GunKick)
    secondary.Recoil = {ViewKick = table.Copy(VIEW_KICK), GunKick = gunKick, Shake = SHAKE}
    secondary.TranslateAnimations = {
        Underbarrel_Fire = "Underbarrel_Fire", Inspect = "Underbarrel_Idle", Inspect_Empty = "Underbarrel_Idle"
    }

    local owner = weapon:GetOwner()
    if SERVER and weapon.m_GhostsUnderbarrel ~= self.ClassName and IsValid(owner) and owner.GiveAmmo ~= nil then
        weapon.m_GhostsUnderbarrel = self.ClassName
        weapon:SetClip2(CLIP)
        if not weapon.m_GhostsGLAmmoGiven then
            owner:GiveAmmo(SPARE, AMMO)
            weapon.m_GhostsGLAmmoGiven = true
        end
    end
end

function ATTACHMENT:PostInitModels(weapon)
    if CLIENT and IsValid(self.m_TpModel) and self.WorldModel ~= nil then
        self.m_TpModel:SetModel(self.WorldModel)
    end
end
