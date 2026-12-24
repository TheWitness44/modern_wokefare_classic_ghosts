ATTACHMENT.Base = "att_optic"
ATTACHMENT.Name = "Lynx Scope (Ghosts)"
ATTACHMENT.Description = "The GM6 Lynx's standard sniper scope. Supports three zoom levels with the Variable Zoom Lens."
ATTACHMENT.Model = Model("models/weapons/mwc/ghosts_shared/gm6_scope.mdl")
ATTACHMENT.Icon = Material("mwc/icons/ghosts_gm6/weapon")
ATTACHMENT.Bodygroups = {}
ATTACHMENT.AttachmentBodygroups = {}
ATTACHMENT.AimPos = Vector(0, 0, 0)
ATTACHMENT.AimAng = Angle(0, 0, 0)
ATTACHMENT.Magnification = 6
ATTACHMENT.Optic = {
    HideModel = Model("models/weapons/mwc/ghosts_shared/gm6_scope_hide.mdl"),
    LensHideMaterial = Material("models/mwc/ghosts_iw6_scopes/gm6_lens_rt"),
    LensBodygroup = "lens", FOV = 15, Thermal = false, HideWeapon = false
}
ATTACHMENT.Reticle = {
    Material = Material("models/mwc/ghosts_iw6_scopes/reticle_range"), Size = 3000, Distance = 100,
    Color = Color(255, 255, 255, 255), Attachment = "reticle", LensRadius = 0.7633, LensScale = 1.15,
    Surround = Color(0, 0, 0, 255)
}
ATTACHMENT.GhostsVariableZoomFOVs = {25, 15, 8}

local BaseClass = MWC_GetAttachmentBaseClass(ATTACHMENT.Base)

function ATTACHMENT:Stats(weapon)
    BaseClass.Stats(self, weapon)
    weapon.Zoom.GhostsADSFOV = 15
    weapon.Zoom.FovMultiplier = 15 / 65
    weapon.Zoom.CanHoldBreath = true
end
