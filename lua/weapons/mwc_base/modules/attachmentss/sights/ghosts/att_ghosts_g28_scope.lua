ATTACHMENT.Base = "att_optic"
ATTACHMENT.Name = "G28 Scope"
ATTACHMENT.Description = "The G28's standard 3x marksman scope."
ATTACHMENT.Model = Model("models/weapons/mwc/ghosts_shared/g28_scope.mdl")
ATTACHMENT.Icon = Material("mwc/icons/ghosts_g28/weapon")
ATTACHMENT.Bodygroups = {}
ATTACHMENT.AttachmentBodygroups = {}
ATTACHMENT.AimPos = Vector(0, 0, 0)
ATTACHMENT.AimAng = Angle(0, 0, 0)
ATTACHMENT.Magnification = 3
ATTACHMENT.Optic = {
    HideModel = Model("models/weapons/mwc/ghosts_shared/g28_scope_hide.mdl"),
    LensHideMaterial = Material("models/mwc/ghosts_iw6_scopes/g28_lens_rt"),
    LensBodygroup = "lens", FOV = 22, Thermal = false, HideWeapon = false
}
ATTACHMENT.Reticle = {
    Material = Material("models/mwc/ghosts_iw6_scopes/reticle_standard"), Size = 3000, Distance = 100,
    Color = Color(255, 255, 255, 255), Attachment = "reticle", LensRadius = 0.6238, LensScale = 1.15,
    Surround = Color(0, 0, 0, 255)
}

local BaseClass = MWC_GetAttachmentBaseClass(ATTACHMENT.Base)

function ATTACHMENT:Stats(weapon)
    BaseClass.Stats(self, weapon)
    weapon.Zoom.GhostsADSFOV = 22
    weapon.Zoom.FovMultiplier = 22 / 65
    weapon.Zoom.CanHoldBreath = true
    if weapon.Animations.Ads_In then weapon.Animations.Ads_In.Fps = 30 * weapon.Animations.Ads_In.Length / 0.38 end
    if weapon.Animations.Ads_Out then weapon.Animations.Ads_Out.Fps = 30 * weapon.Animations.Ads_Out.Length / 0.38 end
end
